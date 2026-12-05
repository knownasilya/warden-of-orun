import { IFSession, MemDialog, blorbMetadata } from './engine.js';
import { extractDictionary } from './dictionary.js';
import { Assistant, assistedTurn, isParserError } from './assistant.js';
import { LocalLLM, MODELS, bundledModelAvailable } from './llm.js';

const $ = (id) => document.getElementById(id);
const els = {
  log: $('log'), stage: document.querySelector('.stage'), cmd: $('cmd'), form: $('inputBar'), mode: $('mode'),
  title: $('gameTitle'), status: $('statusLine'), panel: $('panel'), panelBtn: $('panelBtn'), dot: $('llmDot'),
  modelSel: $('modelSel'), loadBtn: $('loadBtn'), gguf: $('ggufFile'), drop: $('drop'), progress: $('progress'),
  bar: $('bar'), llmState: $('llmState'), facts: $('facts'), storyFile: $('storyFile'),
};

const store = {
  get(k, d) { try { return localStorage.getItem(k) ?? d; } catch { return d; } },
  set(k, v) { try { localStorage.setItem(k, v); } catch {} },
  del(k) { try { localStorage.removeItem(k); } catch {} },
};

const loadEngine = async (format) =>
  (await import(format === 'glulx' ? '../vendor/emglken/glulxe.js' : '../vendor/emglken/bocfel.js')).default;

const STORY_URL = 'The Warden of Orun.gblorb';
const STORY_NAME = 'The Warden of Orun';

const llm = new LocalLLM();
let session = null;
let assistant = null;
let gameId = '';
let busy = false;
let history = [];
let histPos = 0;
let warnedNoModel = false;

// ---------- transcript rendering ----------

let sink = null;
let para = null;
let lastBlock = null;

function scroll() { els.stage.scrollTop = els.stage.scrollHeight; }

function block(cls) {
  const d = document.createElement('div');
  d.className = `blk ${cls}`;
  els.log.append(d);
  return d;
}

function onOutput(out) {
  if (!sink) { sink = block('game'); para = null; }
  for (const r of out) {
    if (r.clear) { sink.textContent = ''; para = null; continue; }
    if (r.newPara !== undefined) {
      if (r.newPara || !para) { para = document.createElement('p'); sink.append(para); }
      continue;
    }
    if (r.style === 'input') continue; // the interpreter's echo of the typed command
    if (!para) { para = document.createElement('p'); sink.append(para); }
    const span = document.createElement('span');
    span.className = `s-${r.style}`;
    span.textContent = r.text;
    para.append(span);
  }
  // drop the echoed command and the trailing prompt from the story window
  for (const p of sink.querySelectorAll('p')) {
    if (!p.textContent.trim() || p.textContent.trim() === '>') { p.remove(); if (p === para) para = null; }
  }
  scroll();
}

function line(cls, parts) {
  const d = document.createElement('div');
  d.className = `cmdline ${cls}`;
  for (const [c, text] of parts) {
    const s = document.createElement('span');
    s.className = c;
    s.textContent = text;
    d.append(s);
  }
  els.log.append(d);
  scroll();
  return d;
}

function note(text, cls = 'note') {
  const p = document.createElement('p');
  p.className = cls;
  p.textContent = text;
  els.log.append(p);
  scroll();
  return p;
}

// a raw send that renders the game's reply into its own block
async function send(cmd) {
  sink = block('game');
  para = null;
  lastBlock = sink;
  const out = await session.sendLine(cmd);
  stripEcho(lastBlock, cmd);
  return out;
}

function stripEcho(blk, cmd) {
  const first = blk.querySelector('p');
  if (first && first.textContent.trim().toLowerCase() === cmd.trim().toLowerCase()) first.remove();
}

// ---------- turns ----------

async function submit(text, { raw = false } = {}) {
  if (busy || !session?.input) return;
  busy = true;
  els.cmd.disabled = true;
  history.push(text); histPos = history.length;

  const mode = llm.ready ? els.mode.value : 'off';
  line('', [['you', text]]);
  let thinking = null;
  const showThinking = () => {
    thinking ??= note('The assistant is reading the scene…', 'thinking');
    els.cmd.placeholder = 'The assistant is thinking…';
    setDot('busy');
  };
  try {
    const wrappedSend = async (cmd) => {
      thinking?.remove(); thinking = null;
      return send(cmd);
    };
    const proxy = assistant && llm.ready ? new Proxy(assistant, {
      get(t, k) {
        if (['translate', 'disambiguate', 'guide'].includes(k)) return (...a) => { showThinking(); return t[k](...a); };
        return Reflect.get(t, k);
      },
    }) : assistant;

    const steps = await assistedTurn({
      input: raw ? `>${text}` : text, mode, assistant: proxy, send: wrappedSend,
      onStep: (s) => {
        if (s.source === 'guide') {
          thinking?.remove(); thinking = null;
          const g = document.createElement('div');
          g.className = 'guide';
          g.innerHTML = `<b>${s.via === 'model' ? 'Guide · written by the local model, not the game' : 'Guide · from what the story has shown you so far'}</b>`;
          g.append(document.createTextNode(s.out));
          els.log.append(g); scroll();
          return;
        }
        const blk = lastBlock;
        if (s.source === 'llm') {
          blk.classList.add('llm');
          blk.before(line('', [['chip', 'assistant'], ['mono', s.cmd]]));
        }
        if (s.rejected) {
          blk.classList.add('rejected');
          blk.title = 'The parser did not understand this; the assistant tried again.';
        }
      },
    });
    if (mode === 'off' && !llm.ready && !warnedNoModel && steps.some((s) => isParserError(s.out))) {
      warnedNoModel = true;
      note('Tip: open Assistant and load a model to have commands the parser does not understand rephrased for you.');
    }
  } catch (err) {
    console.error(err);
    note(`Something went wrong: ${err.message || err}`);
  } finally {
    thinking?.remove();
    els.cmd.placeholder = 'What do you do?';
    setDot();
    busy = false;
    if (session?.input?.type === 'line') { els.cmd.disabled = false; els.cmd.focus(); }
  }
}

els.form.addEventListener('submit', (e) => {
  e.preventDefault();
  if (inlineAsk) return inlineAsk();
  const text = els.cmd.value.trim();
  els.cmd.value = '';
  if (session?.input?.type === 'line') submit(text);
});

els.cmd.addEventListener('keydown', (e) => {
  if (e.key === 'ArrowUp' && histPos > 0) { els.cmd.value = history[--histPos]; e.preventDefault(); }
  if (e.key === 'ArrowDown') { histPos = Math.min(history.length, histPos + 1); els.cmd.value = history[histPos] ?? ''; e.preventDefault(); }
});

// single-key input ("press any key", menus)
const KEYMAP = { Enter: 'return', Escape: 'escape', Backspace: 'delete', Tab: 'tab', ArrowUp: 'up', ArrowDown: 'down',
  ArrowLeft: 'left', ArrowRight: 'right', PageUp: 'pageup', PageDown: 'pagedown', Home: 'home', End: 'end' };
let keyNote = null;
document.addEventListener('keydown', async (e) => {
  if (session?.input?.type !== 'char' || e.metaKey || e.ctrlKey || e.altKey) return;
  const key = KEYMAP[e.key] || (e.key.length === 1 ? e.key : null);
  if (!key) return;
  e.preventDefault();
  keyNote?.remove(); keyNote = null;
  sink = block('game'); para = null;
  await session.sendKey(key);
});
els.stage.addEventListener('click', () => { if (session?.input?.type === 'char') { sink = block('game'); para = null; session.sendKey(' '); } });

function onInputChange(input, exited) {
  if (exited) {
    els.cmd.disabled = true;
    els.cmd.placeholder = 'The story has ended. Open a story or reload to play again.';
    return;
  }
  if (input?.type === 'char') {
    els.cmd.disabled = true;
    keyNote = note('Press any key (or tap the story) to continue.', 'keywait');
  } else if (input?.type === 'line' && !busy) {
    els.cmd.disabled = false;
    els.cmd.focus();
  }
}

// inline prompt for save/restore file names
let inlineAsk = null;
function askInline(placeholder, fallback) {
  return new Promise((resolve) => {
    const prev = { ph: els.cmd.placeholder, dis: els.cmd.disabled };
    els.cmd.disabled = false;
    els.cmd.placeholder = placeholder;
    els.cmd.value = fallback || '';
    els.cmd.focus(); els.cmd.select();
    inlineAsk = () => {
      const v = els.cmd.value.trim().replace(/[^\w.-]/g, '_');
      els.cmd.value = ''; els.cmd.placeholder = prev.ph; els.cmd.disabled = prev.dis;
      inlineAsk = null;
      resolve(v || null);
    };
  });
}

// ---------- story loading ----------

function savesStore(id) {
  const prefix = `ifllm:save:${id}:`;
  return {
    load() {
      const out = {};
      try {
        for (let i = 0; i < localStorage.length; i++) {
          const k = localStorage.key(i);
          if (k.startsWith(prefix)) out[k.slice(prefix.length)] = Uint8Array.from(atob(localStorage.getItem(k)), (c) => c.charCodeAt(0));
        }
      } catch {}
      return out;
    },
    save(path, data) {
      let s = '';
      for (let i = 0; i < data.length; i += 0x8000) s += String.fromCharCode(...data.subarray(i, i + 0x8000));
      store.set(prefix + path, btoa(s));
    },
    remove(path) { store.del(prefix + path); },
  };
}

function hashBytes(b) {
  let h = 2166136261;
  for (let i = 0; i < Math.min(b.length, 65536); i++) h = Math.imul(h ^ b[i], 16777619);
  return (h >>> 0).toString(36) + b.length.toString(36);
}

async function startStory(bytes, name) {
  els.log.textContent = '';
  els.status.textContent = '';
  els.cmd.disabled = true;
  gameId = hashBytes(bytes);
  const meta = blorbMetadata(bytes);
  const title = meta.title && meta.title !== 'Untitled' ? meta.title : name.replace(/\.[^.]+$/, '');
  els.title.textContent = title;
  document.title = `${title} · Play`;

  const dict = extractDictionary(bytes);
  const dialog = new MemDialog({ store: savesStore(gameId) });
  dialog.onPrompt = (ext, isSave) => {
    const saved = dialog.list(ext);
    return askInline(isSave ? 'Name this save, then press Enter' : `Restore which save? ${saved.join(', ') || '(none yet)'}`,
      isSave ? 'save1' : saved[saved.length - 1]).then((n) => (n ? n + (n.endsWith(ext) ? '' : ext) : null));
  };

  session = new IFSession({
    loadEngine, bytes, dialog, onOutput, onInputChange,
    onStatus: (lines) => { els.status.textContent = lines.map((l) => l.trimEnd()).filter(Boolean).join('  ·  ').replace(/\s{3,}/g, '   '); },
  });
  assistant = new Assistant({ llm, dict, metadata: { ...meta, title } });
  renderFacts(dict);
  sink = block('game'); para = null;
  const intro = await session.start();
  assistant.record('', intro);
}

async function openFile(file) {
  const bytes = new Uint8Array(await file.arrayBuffer());
  try { await startStory(bytes, file.name); } catch (err) { note(`Could not open ${file.name}: ${err.message}`); }
}

els.storyFile.addEventListener('change', () => { const f = els.storyFile.files[0]; if (f) { showPanel(null); openFile(f); } });
document.addEventListener('dragover', (e) => e.preventDefault());
document.addEventListener('drop', (e) => {
  e.preventDefault();
  const f = e.dataTransfer?.files?.[0];
  if (!f) return;
  if (/\.gguf$/i.test(f.name)) loadModelFile(f); else openFile(f);
});

// ---------- assistant panel ----------

function setDot(state) {
  els.dot.className = `dot ${state === 'busy' ? 'busy' : llm.ready ? 'on' : ''}`;
  $('assistState').textContent = state === 'busy' && !llm.ready ? 'Loading…' : llm.ready ? `On · ${llm.name}` : 'Not loaded';
}

// ---------- panels: Settings opens How to play and Assistant ----------

const panels = { settings: $('settings'), help: $('help'), panel: els.panel };
const settingsBtn = $('settingsBtn');
function showPanel(name) {
  for (const [k, el] of Object.entries(panels)) el.hidden = k !== name;
  settingsBtn.setAttribute('aria-expanded', String(!!name));
  if (name) panels[name].querySelector('.back, [data-close]')?.focus({ preventScroll: true });
  else if (!els.cmd.disabled) els.cmd.focus();
}
const openPanel = () => Object.keys(panels).find((k) => !panels[k].hidden);
function togglePanel(open = els.panel.hidden) { showPanel(open ? 'panel' : null); }
settingsBtn.addEventListener('click', () => showPanel(openPanel() ? null : 'settings'));
$('helpBtn').addEventListener('click', () => showPanel('help'));
// Save and restore run the story's own SAVE and RESTORE commands.
for (const [id, cmd] of [['saveBtn', 'save'], ['restoreBtn', 'restore']]) {
  $(id).addEventListener('click', () => {
    showPanel(null);
    if (busy || session?.input?.type !== 'line' || inlineAsk) return note('Wait until the story asks for a command, then try again.');
    submit(cmd, { raw: true });
  });
}
els.panelBtn.addEventListener('click', () => showPanel('panel'));
for (const b of document.querySelectorAll('[data-back]')) b.addEventListener('click', () => showPanel('settings'));
for (const b of document.querySelectorAll('[data-close]')) b.addEventListener('click', () => showPanel(null));
document.addEventListener('keydown', (e) => {
  if (e.key === 'Escape' && openPanel()) showPanel(null);
});

// keep the phone keyboard open when the send button is tapped
$('sendBtn').addEventListener('pointerdown', (e) => e.preventDefault());

function renderFacts(dict) {
  const rows = [
    ['Model', llm.name || 'none'],
    ['Game words', dict ? `${dict.words.length} (${dict.verbs.length} verbs)` : '–'],
    ['Constrained', assistant?.grammar ? 'yes, to the game dictionary' : 'no dictionary found'],
  ];
  els.facts.replaceChildren(...rows.flatMap(([k, v]) => {
    const dt = document.createElement('dt'); dt.textContent = k;
    const dd = document.createElement('dd'); dd.textContent = v;
    return [dt, dd];
  }));
}

const mb = (n) => `${(n / 1048576).toFixed(0)} MB`;

// A line in the story window that shows the model loading, with a small progress bar.
function loadNote() {
  const d = document.createElement('div');
  d.className = 'loadnote';
  d.setAttribute('role', 'status');
  d.innerHTML = '<span class="spin" aria-hidden="true"></span><span class="txt"></span><div class="mini" aria-hidden="true"><div></div></div>';
  els.log.append(d);
  scroll();
  const txt = d.querySelector('.txt');
  const bar = d.querySelector('.mini div');
  return {
    set(t, pct) { txt.textContent = t; if (pct != null) bar.style.width = `${pct}%`; },
    remove() { d.remove(); },
  };
}

async function loadModel(fn, label) {
  els.loadBtn.disabled = true;
  els.progress.hidden = false;
  els.bar.style.width = '0';
  els.llmState.textContent = `Loading ${label}…`;
  const status = loadNote();
  status.set('Loading the assistant. You can play while it loads.', 0);
  setDot('busy');
  try {
    await fn((loaded, total) => {
      const pct = total ? Math.round((100 * loaded) / total) : null;
      els.bar.style.width = pct != null ? `${pct}%` : '50%';
      if (total && loaded >= total) {
        els.llmState.textContent = `Starting ${label}…`;
        status.set('Starting the assistant…', 100);
      } else {
        els.llmState.textContent = total ? `Downloading ${label}: ${mb(loaded)} of ${mb(total)}` : `Downloading ${label}: ${mb(loaded)}`;
        status.set(`Loading the assistant: ${pct != null ? `${pct}%` : mb(loaded)}. You can play while it loads.`, pct);
      }
    });
    els.bar.style.width = '100%';
    els.llmState.textContent = `Ready: ${llm.name}. Everything runs on this device.`;
    status.remove();
    note(`Assistant ready (${llm.name}).`);
  } catch (err) {
    console.error(err);
    status.remove();
    note('The assistant could not load. The game still works. Open Assistant to try again.');
    els.llmState.textContent = `Could not load the model: ${err.message || err}. If this page cannot reach the internet, choose a .gguf file instead.`;
  } finally {
    els.loadBtn.disabled = false;
    setTimeout(() => { els.progress.hidden = true; }, 800);
    setDot();
    renderFacts(assistant?.dict);
  }
}

function loadModelFile(file) {
  togglePanel(true);
  return loadModel(() => llm.loadFile(file), file.name);
}

els.loadBtn.addEventListener('click', () => {
  const m = MODELS.find((x) => x.id === els.modelSel.value);
  store.set('ifllm:model', m.id);
  loadModel((p) => llm.loadUrl(m.url, p), m.label.split(',')[0]);
});
els.gguf.addEventListener('change', () => { const f = els.gguf.files[0]; if (f) loadModelFile(f); });
els.drop.addEventListener('dragover', () => els.drop.classList.add('over'));
els.drop.addEventListener('dragleave', () => els.drop.classList.remove('over'));

els.mode.value = store.get('ifllm:mode', 'rescue');
els.mode.addEventListener('change', () => store.set('ifllm:mode', els.mode.value));

// ---------- phone keyboard ----------
// Size the page to the visible area, so the input bar sits on top of the on-screen
// keyboard and the header stays at the top. Android does this with the viewport meta;
// iOS Safari needs the visualViewport size.
const vv = window.visualViewport;
if (vv) {
  const fit = () => {
    document.documentElement.style.setProperty('--app-height', `${vv.height}px`);
    if (window.scrollY) window.scrollTo(0, 0);
    scroll();
  };
  vv.addEventListener('resize', fit);
  vv.addEventListener('scroll', fit);
  fit();
}

// ---------- boot ----------

(async () => {
  const hasBundled = await bundledModelAvailable();
  const list = MODELS.filter((m) => m.id !== 'local' || hasBundled);
  els.modelSel.replaceChildren(...list.map((m) => new Option(m.label, m.id)));
  const remembered = store.get('ifllm:model');
  els.modelSel.value = hasBundled ? 'local' : (list.some((m) => m.id === remembered) ? remembered : list[0].id);

  try {
    // the story file sits beside the page in the built site (see scripts/build-site.sh)
    const res = await fetch(STORY_URL);
    if (!res.ok) throw new Error(`${STORY_URL}: HTTP ${res.status}`);
    await startStory(new Uint8Array(await res.arrayBuffer()), STORY_NAME);
  } catch (err) {
    console.error(err);
    els.log.textContent = '';
    note('The story did not load. Reload the page, or open a story file (.gblorb, .ulx, .z5, .z8).');
  }

  // bring the assistant back automatically if it was used before (cached, works offline)
  if (hasBundled || remembered) els.loadBtn.click();
})();
