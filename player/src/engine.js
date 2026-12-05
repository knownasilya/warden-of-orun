// Drives an Emglken interpreter (Glulxe for Inform 7 / Glulx, Bocfel for Z-code)
// through a minimal GlkOte implementation, so the rest of the app sees a simple
// "send a line, get text back" interface. Works in browsers and in Node (tests).

const DEFAULT_METRICS = {
  buffercharheight: 1, buffercharwidth: 1, buffermarginx: 0, buffermarginy: 0,
  graphicsmarginx: 0, graphicsmarginy: 0, gridcharheight: 1, gridcharwidth: 1,
  gridmarginx: 0, gridmarginy: 0, height: 60, width: 80,
  inspacingx: 0, inspacingy: 0, outspacingx: 0, outspacingy: 0,
};

// ---------- story format detection ----------

export function detectFormat(bytes) {
  const tag = (o) => String.fromCharCode(bytes[o], bytes[o + 1], bytes[o + 2], bytes[o + 3]);
  if (tag(0) === 'Glul') return 'glulx';
  if (tag(0) === 'FORM' && tag(8) === 'IFRS') {
    const exec = blorbChunk(bytes, ['GLUL', 'ZCOD']);
    if (exec) return exec.id === 'GLUL' ? 'glulx' : 'zcode';
  }
  if (bytes[0] >= 1 && bytes[0] <= 8) return 'zcode';
  return null;
}

/** Find the first chunk with one of the given ids in a Blorb file. */
export function blorbChunk(bytes, ids) {
  const dv = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength);
  let p = 12;
  while (p + 8 <= bytes.length) {
    const id = String.fromCharCode(bytes[p], bytes[p + 1], bytes[p + 2], bytes[p + 3]);
    const len = dv.getUint32(p + 4);
    if (ids.includes(id)) return { id, data: bytes.subarray(p + 8, p + 8 + len) };
    p += 8 + len + (len & 1);
  }
  return null;
}

/** The raw story program (unwrapped from Blorb if needed). */
export function storyImage(bytes) {
  if (String.fromCharCode(...bytes.subarray(0, 4)) === 'FORM') {
    const c = blorbChunk(bytes, ['GLUL', 'ZCOD']);
    if (c) return c.data;
  }
  return bytes;
}

/** iFiction metadata (title, author, blurb) from a Blorb, if present. */
export function blorbMetadata(bytes) {
  if (String.fromCharCode(...bytes.subarray(0, 4)) !== 'FORM') return {};
  const c = blorbChunk(bytes, ['IFmd']);
  if (!c) return {};
  const xml = new TextDecoder().decode(c.data);
  const get = (t) => {
    const m = xml.match(new RegExp(`<${t}>([\\s\\S]*?)</${t}>`));
    return m ? m[1].replace(/<br\s*\/?>/g, '\n').replace(/<[^>]+>/g, '')
      .replace(/&amp;/g, '&').replace(/&lt;/g, '<').replace(/&gt;/g, '>').trim() : undefined;
  };
  return { title: get('title'), author: get('author'), headline: get('headline'), blurb: get('description') };
}

// ---------- in-memory Dialog (file system for the interpreter) ----------

export class MemDialog {
  constructor({ store } = {}) {
    this.async = true;
    this.files = new Map();
    this.store = store || null; // optional {load(): {path: Uint8Array}, save(path, data), remove(path)}
    if (this.store) for (const [p, d] of Object.entries(this.store.load())) this.files.set(p, d);
    this.onPrompt = null; // async (extension, isSave) => filename | null
  }
  async init() {}
  async delete(path) { this.files.delete(path); this.store?.remove(path); }
  async exists(path) { return this.files.has(path); }
  get_dirs() { return { storyfile: '/story', system_cwd: '/usr', temp: '/tmp', working: '/usr' }; }
  async prompt(extension, isSave) {
    if (!this.onPrompt) return isSave ? `save${extension}` : (this.list(extension)[0] || null);
    return this.onPrompt(extension, isSave);
  }
  list(extension = '') {
    return [...this.files.keys()].filter((p) => p.startsWith('/usr/') && p.endsWith(extension))
      .map((p) => p.slice(5));
  }
  async read(path) { return this.files.get(path) ?? null; }
  set_storyfile_dir(path) { return { storyfile: path, working: '/usr' }; }
  async write(files) {
    for (const [path, data] of Object.entries(files)) {
      const copy = new Uint8Array(data); // data may be a view into wasm memory
      this.files.set(path, copy);
      if (path.startsWith('/usr/')) this.store?.save(path, copy);
    }
  }
}

// ---------- minimal GlkOte ----------

function runsOf(content) {
  // RemGlk content is either [{style, text}, ...] or legacy [style, text, style, text, ...]
  const out = [];
  if (!content) return out;
  for (let i = 0; i < content.length; i++) {
    const c = content[i];
    if (typeof c === 'string') { out.push({ style: c, text: content[i + 1] ?? '' }); i++; }
    else if (c && typeof c.text === 'string') out.push({ style: c.style || 'normal', text: c.text });
  }
  return out;
}

class MiniGlkOte {
  constructor(session) {
    this.session = session;
    this.generation = 0;
    this.windows = new Map();
    this.timer = null;
    this.accept = null;
  }
  init(options) {
    this.options = options;
    this.accept = options.accept;
    this.send({ type: 'init', metrics: { ...DEFAULT_METRICS }, support: ['timer'] });
  }
  send(ev) { ev.gen = this.generation; this.accept(ev); }
  inited() { return !!this.accept; }
  getinterface() { return this.options; }
  getlibrary(name) { return name === 'Dialog' ? this.session.dialog : null; }
  log(msg) { this.session.debug?.(msg); }
  warning(msg) { this.session.debug?.(msg); }
  error(err) { this.session._error(err instanceof Error ? err : new Error(String(err))); }
  extevent(value) { this.send({ type: 'external', value }); }
  save_allstate() {}
  getdomcontext() {}
  setdomcontext() {}

  update(data) {
    if (data.type === 'error') return this.error(data.message);
    if (data.type === 'pass') return;
    if (data.type === 'retry') { setTimeout(() => this.send({ type: 'refresh' }), 1000); return; }
    if (data.type !== 'update') return;
    this.generation = data.gen;

    if (data.windows) {
      this.windows = new Map(data.windows.map((w) => [w.id, { ...w, lines: this.windows.get(w.id)?.lines || [] }]));
    }
    const out = []; // [{text, style, newPara}]
    let status = null;
    for (const c of data.content || []) {
      const win = this.windows.get(c.id);
      if (!win) continue;
      if (win.type === 'buffer') {
        if (c.clear) out.push({ clear: true });
        for (const para of c.text || []) {
          out.push({ newPara: !para.append });
          for (const r of runsOf(para.content)) out.push(r);
        }
      } else if (win.type === 'grid') {
        if (c.clear) win.lines = [];
        for (const l of c.lines || []) win.lines[l.line] = runsOf(l.content).map((r) => r.text).join('');
        status = win.lines.map((l) => l || '');
      }
    }

    if (data.timer !== undefined) {
      clearInterval(this.timer);
      this.timer = data.timer ? setInterval(() => this.send({ type: 'timer' }), data.timer) : null;
    }

    let input = null;
    for (const req of data.input || []) {
      const win = this.windows.get(req.id);
      if (req.type === 'line' && (!input || win?.type === 'buffer')) input = req;
      else if (req.type === 'char' && !input) input = req;
    }
    this.session._update({ out, status, input, exited: !!data.disable && !data.specialinput });

    if (data.specialinput?.type === 'fileref_prompt') {
      const sp = data.specialinput;
      this.session.dialog.prompt(sp.filetype === 'save' ? '.glksave' : sp.filetype === 'transcript' ? '.txt' : '.glkdata',
        sp.filemode !== 'read')
        .then((name) => {
          const path = name ? (name.startsWith('/') ? name : `/usr/${name}`) : null;
          this.send({ type: 'specialresponse', response: 'fileref_prompt', value: path ? { filename: path } : null });
        });
    }
  }
}

// ---------- session ----------

/**
 * A running game.
 *   const s = new IFSession({ loadEngine, bytes, onOutput, onStatus });
 *   const intro = await s.start();
 *   const reply = await s.sendLine('take lamp');
 */
export class IFSession {
  constructor({ loadEngine, bytes, dialog, onOutput, onStatus, onInputChange, debug }) {
    this.loadEngine = loadEngine; // async (format) => Emglken module factory
    this.bytes = bytes;
    this.format = detectFormat(bytes);
    if (!this.format) throw new Error('Not a Glulx or Z-code story file');
    this.dialog = dialog || new MemDialog();
    this.onOutput = onOutput || (() => {});
    this.onStatus = onStatus || (() => {});
    this.onInputChange = onInputChange || (() => {});
    this.debug = debug;
    this.glkote = new MiniGlkOte(this);
    this.input = null;
    this.exited = false;
    this._pending = null;
    this._buffer = '';
  }

  async start() {
    const path = this.format === 'glulx' ? '/story/game.gblorb' : '/story/game.zblorb';
    this.dialog.files.set(path, this.bytes);
    const factory = await this.loadEngine(this.format);
    const vm = await factory();
    const done = this._waitForInput();
    vm.start({ arguments: [path], Dialog: this.dialog, GlkOte: this.glkote });
    return done;
  }

  /** Send a line of input; resolves with the text printed in response. */
  sendLine(text) {
    if (this.exited) return Promise.resolve('');
    if (!this.input || this.input.type !== 'line') throw new Error('Game is not waiting for a line of input');
    const done = this._waitForInput();
    const req = this.input;
    this.input = null;
    this.glkote.send({ type: 'line', window: req.id, value: text });
    // the interpreter echoes the command into the story window; drop it
    return done.then((out) => {
      const first = out.split('\n', 1)[0].trim();
      return first.toLowerCase() === text.trim().toLowerCase() ? out.slice(out.indexOf('\n') + 1 || out.length).trim() : out;
    });
  }

  /** Send a single keypress (for "press any key" prompts and menus). */
  sendKey(key) {
    if (!this.input || this.input.type !== 'char') return Promise.resolve('');
    const done = this._waitForInput();
    const req = this.input;
    this.input = null;
    this.glkote.send({ type: 'char', window: req.id, value: key });
    return done;
  }

  _waitForInput() {
    this._buffer = '';
    return new Promise((resolve, reject) => { this._pending = { resolve, reject }; });
  }

  _update({ out, status, input, exited }) {
    for (const r of out) {
      if (r.clear) { this._buffer = ''; continue; }
      if (r.newPara !== undefined) { if (r.newPara) this._buffer += '\n'; continue; }
      this._buffer += r.text;
    }
    if (out.length) this.onOutput(out);
    if (status) this.onStatus(status);
    if (exited) this.exited = true;
    if (input || exited) {
      this.input = input;
      this.onInputChange(input, exited);
      const p = this._pending;
      this._pending = null;
      p?.resolve(cleanText(this._buffer));
    }
  }

  _error(err) {
    const p = this._pending;
    this._pending = null;
    if (p) p.reject(err); else console.error(err);
  }
}

export function cleanText(s) {
  return s.replace(/\r/g, '').replace(/\n?>\s*$/, '').replace(/\n{3,}/g, '\n\n').trim();
}
