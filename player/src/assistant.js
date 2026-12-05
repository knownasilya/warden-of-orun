// The "interpreter's interpreter": sits between the player and the parser.
//
// Design rules:
//  * The game is always the source of truth. The LLM never invents game text;
//    it only rewrites the player's words into parser commands.
//  * Parser-first: input goes to the game untouched when it looks like a command.
//    Only when the parser rejects it (parser errors cost no game turn in Inform)
//    does the LLM step in and retry.
//  * Output is grammar-constrained to the game's own dictionary, so a small model
//    can only emit verbs and words the parser knows.

export const PARSER_ERRORS = [
  /That's not a verb I recogni[sz]e/i,
  /I didn't understand that sentence/i,
  /I only understood you as far as/i,
  /You can't see any such thing/i,
  /You seem to have said too little/i,
  /That noun did not make sense in this context/i,
  /I didn't understand the way that finished/i,
  /You can't use multiple objects with that verb/i,
  /You can only use multiple objects with/i,
  /I didn't understand that number/i,
  /You excepted something not included anyway/i,
  /That's not something you need to refer to/i,
  /You seem to want to talk to someone, but I can't see whom/i,
  /To talk to someone, try "someone, hello"/i,
  /I don't know the word/i,
  /I beg your pardon\?/i,
  /There are none at all available!/i,
  /You must supply a noun/i,
  /You must name something more substantial/i,
  /That's not a verb I know/i,
];

const DISAMBIG = /(?:Which|Who) do you mean, (.+)\?\s*$/i;

export function isParserError(output) {
  const t = output.trim();
  return t.length < 240 && PARSER_ERRORS.some((r) => r.test(t));
}

export function disambiguationOptions(output) {
  const m = output.trim().match(DISAMBIG);
  if (!m) return null;
  return m[1].split(/,\s*(?:or\s+)?|\s+or\s+/i)
    .map((s) => s.replace(/^(the|a|an|some)\s+/i, '').trim().toLowerCase())
    .filter(Boolean);
}

/** Does the input already look like something an IF parser would accept? */
export function looksLikeCommand(text, dict) {
  const words = text.toLowerCase().replace(/[.!?]+$/, '').split(/\s+/).filter(Boolean);
  if (!words.length) return true;
  if (words.length > 7) return false;
  const first = words[0].replace(/[^a-z'-]/g, '');
  const known = (w) => dict.words.includes(w) || dict.words.includes(w.slice(0, 9));
  if (dict.verbs.includes(first) || dict.verbs.includes(first.slice(0, 9))) return true;
  if (dict.directions.includes(first) && words.length === 1) return true;
  // "lamp", "yes", "xyzzy": single known words
  if (words.length === 1 && known(first)) return true;
  // "bob, hello" style addressing an NPC
  if (/^\w+,/.test(text.trim())) return true;
  return false;
}

// ---------- GBNF grammar from the game's dictionary ----------

const STOP = new Set(['the', 'a', 'an']);
const lit = (w) => `"${w.replace(/\\/g, '\\\\').replace(/"/g, '\\"')}"`;

// Small words a command can need, even when the game text does not show them.
const GLUE = ['to', 'with', 'at', 'in', 'on', 'into', 'from', 'under', 'about', 'for', 'up', 'down', 'out', 'off',
  'me', 'yes', 'no', 'north', 'south', 'east', 'west'];

/**
 * @param seen optional text (recent game text + the player's words). When given, nouns are
 *   limited to dictionary words that occur in it, so the model cannot name things that are not there.
 */
export function buildGrammar(dict, maxCommands = 3, seen = null) {
  const verbs = [...new Set([...dict.verbs, ...dict.directions])];
  if (verbs.length < 5) return null; // dictionary not found: run unconstrained
  let pool = dict.words;
  if (seen) {
    // Inform keeps only the first 9 letters of a word, so compare on those.
    const known = new Set(dict.words);
    const inText = [...new Set(seen.toLowerCase().match(/[a-z][a-z'-]*/g) || [])];
    pool = [...inText.filter((w) => known.has(w) || known.has(w.slice(0, 9))), ...GLUE.filter((w) => known.has(w))];
  }
  const words = [...new Set([...pool.filter((w) => !STOP.has(w)), 'the', 'all', 'it'])];
  const more = maxCommands > 1 ? ` ("\\n" cmd){0,${maxCommands - 1}}` : '';
  return [
    `root ::= cmd${more}`,
    'cmd ::= verb (" " word){0,6}',
    `verb ::= ${verbs.map(lit).join(' | ')}`,
    `word ::= ${words.map(lit).join(' | ')}`,
  ].join('\n');
}

export function choiceGrammar(options) {
  return `root ::= ${options.map(lit).join(' | ')}`;
}

// ---------- prompts ----------

const SYSTEM = `You help a player of a classic parser text adventure (Inform).
Rewrite what the player wants into commands the game's parser understands.
Rules:
- Reply with 1 to 3 commands, one per line, nothing else.
- Commands are short and lowercase: VERB, VERB NOUN, or VERB NOUN PREPOSITION NOUN.
  Examples: "take lamp", "put coin in slot", "go north", "ask guard about key", "examine desk".
- Only use objects named in the recent game text. Never invent objects.
- To see the whole place, use "look" alone. To see one thing, use "examine" and its name.
- To speak to someone, use the same verb as the examples.
- Split a multi-step request into several commands, in order.`;

const FEWSHOT = [
  {
    role: 'user',
    content: 'Recent game text:\nKitchen\nA cramped kitchen. A rusty key lies on the table. The pantry door is to the east.\n\nPlayer wants: grab the key and head into the pantry',
  },
  { role: 'assistant', content: 'take key\neast' },
  {
    role: 'user',
    content: 'Recent game text:\nGarden\nThe old gardener leans on his spade beside a locked shed.\n\nPlayer wants: what is around here?',
  },
  { role: 'assistant', content: 'look' },
  {
    role: 'user',
    content: 'Recent game text:\nGarden\nThe old gardener leans on his spade beside a locked shed.\n\nPlayer wants: what is that building',
  },
  { role: 'assistant', content: 'examine shed' },
];
// The talk example uses the game's own verb: "talk to" where the game has it, "ask ... about" elsewhere.
const talkShot = (dict) => [
  {
    role: 'user',
    content: 'Recent game text:\nGarden\nThe old gardener leans on his spade beside a locked shed.\n\nPlayer wants: could I have a word with that guy?\nThe parser rejected "have a word with gardener": That\'s not a verb I recognise.',
  },
  { role: 'assistant', content: dict?.verbs.includes('talk') ? 'talk to gardener' : 'ask gardener about shed' },
];

// ---------- the guide ----------

const HOWTO = `How to play: type short commands, then press Enter.
LOOK (or L) describes the place again. EXAMINE thing (or X thing) looks closely at something or someone.
TALK TO person. TAKE thing. INVENTORY (or I) shows what you carry. N, S, E, W walk. WAIT (or Z) lets time pass.
HINT gives a nudge from the story itself. UNDO takes back a move. SAVE and RESTORE keep your place.
Words in CAPITALS in the story are things you can type.`;

const QSTOP = new Set(('the a an is are was were who whom whose what whats where which why how do does did done i im me my mine you your ' +
  'it its this that these those to of in on at and or but with be been can could should would will about tell say says said he she ' +
  'they them his her their there here thing things something someone somebody anything know mean means again guy one ones').split(' '));
const HOWTO_Q = /^(help|how to play|commands?|controls?|instructions?|rules)\??$|\bhow (do|can|to|does) (i |you |this )?(play|work|start|move|walk|talk|speak|save|type|use (this|it))\b|\bwhat can i (type|say|write)\b|\bwhat (are the |do the )?commands?\b/i;
const NEXT_Q = /\b(what (should|do|can|must) i do|what now|what next|what'?s next|stuck|lost|where (should|do|can) i go|how (do|can|should) i|hint|clue|next step|what to do)\b/i;
const WHO_Q = /^\s*(who|what|where|whats|what's|tell me about|describe)\b/i;
const EXAMINE = /^(x|examine|look at|l at|look|read|search|inspect|check|study|watch|listen to|smell|touch|talk to|ask|greet)\b/;

function keywords(text) {
  return [...new Set((text.toLowerCase().match(/[a-z][a-z'-]*/g) || [])
    .map((w) => w.replace(/'s$/, ''))
    .filter((w) => w.length > 2 && !QSTOP.has(w)))];
}

// Did the model only copy the notes back? Compare letters only, from the middle of its answer.
function copied(answer, notes) {
  const flat = (t) => t.toLowerCase().replace(/[^a-z]+/g, '');
  const a = flat(answer);
  if (a.length < 40) return false;
  const mid = a.slice(Math.floor(a.length / 2) - 20, Math.floor(a.length / 2) + 20);
  return flat(notes).includes(mid);
}

export class Assistant {
  /**
   * @param llm  object with async complete(messages, {grammar, maxTokens, temperature}) => string
   * @param dict result of extractDictionary()
   */
  constructor({ llm, dict, metadata = {} }) {
    this.llm = llm;
    this.dict = dict;
    this.metadata = metadata;
    this.grammar = buildGrammar(dict);
    this.transcript = []; // [{cmd, out}]
    this.notes = []; // every paragraph the story has shown, for the guide: [{cmd, out, turn}]
    this.turns = 0;
    this.status = '';
  }

  record(cmd, out) {
    this.transcript.push({ cmd, out });
    if (this.transcript.length > 40) this.transcript.shift();
    if (!out?.trim() || isParserError(out)) return;
    const turn = ++this.turns;
    for (const para of out.split(/\n\s*\n/)) {
      const text = para.replace(/[ \t]+/g, ' ').trim();
      if (text.length < 3 || !/[a-z]/i.test(text)) continue; // scene breaks like "* * *"
      this.notes.push({ cmd: cmd || '', out: text, turn });
    }
    while (this.notes.length > 1500) this.notes.shift();
  }

  /** The notes that best match the question, newest first on a tie. */
  recall(question, n = 3) {
    const words = keywords(question).map((w) => w.replace(/(?<=[a-z]{3})s$/, ''));
    if (!words.length) return [];
    return this.notes.map((e, i) => {
      const cmd = e.cmd.toLowerCase();
      const out = e.out.toLowerCase();
      let score = 0;
      for (const w of words) {
        if (new RegExp(`\\b${w}`).test(cmd)) score += EXAMINE.test(cmd) ? 6 : 3;
        const hits = out.match(new RegExp(`\\b${w}`, 'g'))?.length || 0;
        score += Math.min(hits, 3);
      }
      return { ...e, score, i };
    }).filter((x) => x.score > 0)
      .sort((a, b) => b.score - a.score || b.i - a.i)
      .slice(0, n);
  }

  /**
   * Answer a "?" question. Uses what the story has shown so far; works without a model.
   * Returns {text, via: 'notes' | 'model'}.
   */
  async guide(question) {
    const q = question.trim();
    const hasHint = this.dict?.verbs?.includes('hint');
    if (!q || HOWTO_Q.test(q)) return { via: 'notes', text: HOWTO };
    // "What should I do?", "How do I get out?": the story's own HINT knows best.
    if (hasHint && NEXT_Q.test(q)) return { via: 'hint', text: 'Asking the story for a hint:' };

    const hits = this.recall(q);
    const top = hits[0];
    const clip = (t, n = 600) => (t.length > n ? `${t.slice(0, n).replace(/\s+\S*$/, '')}…` : t);
    const notFound = `The story has not shown you that yet. Try EXAMINE and its name${hasHint ? ', or type HINT' : ''}.`;

    // A thing the player examined: the story's own words are the best answer.
    if (top && EXAMINE.test(top.cmd.toLowerCase()) && top.score >= 6) {
      const said = this.notes.filter((e) => e.turn === top.turn).map((e) => e.out).join('\n\n');
      return { via: 'notes', text: `When you typed ${top.cmd.toUpperCase()}:\n\n${clip(said)}` };
    }
    const fromNotes = () => {
      if (!top) return { via: 'notes', text: notFound };
      const best = hits.filter((h) => h.score >= top.score / 2).slice(0, 2).map((h) => clip(h.out, 400));
      return { via: 'notes', text: best.join('\n\n') };
    };
    // Who or what something is: quote the story rather than let a small model guess.
    if (WHO_Q.test(q) || !this.llm || this.llm.ready === false) return fromNotes();

    const notes = hits.map((h) => clip(h.out, 400)).join('\n\n');
    const raw = (await this.llm.complete([
      { role: 'system', content: 'You answer questions about a story, using only the notes given. Answer in one or two short sentences of your own. If the notes do not answer the question, reply exactly: NOT SHOWN' },
      { role: 'user', content: 'Notes:\nThe lighthouse keeper locks the door behind you. "Nobody leaves until the storm ends," she says.\n\nQuestion: why can\'t I leave?' },
      { role: 'assistant', content: 'The lighthouse keeper locked the door. She says nobody leaves until the storm ends.' },
      { role: 'user', content: 'Notes:\nThe lighthouse keeper locks the door behind you.\n\nQuestion: what is in the cellar?' },
      { role: 'assistant', content: 'NOT SHOWN' },
      { role: 'user', content: `Notes:\n${notes || '(none)'}\n\nQuestion: ${q}` },
    ], { maxTokens: 80, temperature: 0.1 })).trim();
    const bad = !raw || /NOT SHOWN|notes:|question:|player asks|recent game text|release \d|serial number/i.test(raw)
      || raw.length > 400 || copied(raw, notes);
    return bad ? fromNotes() : { via: 'model', text: raw };
  }

  context(maxChars = 1400) {
    let text = '';
    for (let i = this.transcript.length - 1; i >= 0; i--) {
      const t = this.transcript[i];
      const chunk = (t.cmd ? `> ${t.cmd}\n` : '') + t.out + '\n';
      if (text.length + chunk.length > maxChars) {
        if (!text) text = chunk.slice(-maxChars);
        break;
      }
      text = chunk + text;
    }
    return text.trim();
  }

  /** Translate free text into parser commands. */
  async translate(request, failure) {
    const where = this.status ? `\nStatus line: ${this.status}` : '';
    let content = `Recent game text:\n${this.context()}${where}\n\nPlayer wants: ${request}`;
    if (failure) content += `\nThe parser rejected "${failure.cmd}": ${failure.out}`;
    const grammar = this.grammar && buildGrammar(this.dict, 3, `${this.context()} ${request}`);
    const raw = await this.llm.complete(
      [{ role: 'system', content: SYSTEM }, ...FEWSHOT, ...talkShot(this.dict), { role: 'user', content }],
      { grammar, maxTokens: 40, temperature: 0.1 },
    );
    return parseCommands(raw).filter((c) => !failure || c !== failure.cmd.toLowerCase());
  }

  /** Pick one of the options the parser offered ("Which do you mean, ...?"). */
  async disambiguate(request, question, options) {
    const raw = await this.llm.complete([
      { role: 'system', content: 'Answer with exactly one of the listed options, nothing else.' },
      { role: 'user', content: `Recent game text:\n${this.context(800)}\n\nThe player wanted: ${request}\nThe game asks: ${question}\nOptions: ${options.join(' | ')}` },
    ], { grammar: choiceGrammar(options), maxTokens: 12, temperature: 0 });
    const pick = raw.trim().toLowerCase();
    return options.find((o) => o === pick) || options[0];
  }

}

export function parseCommands(raw) {
  return raw.split('\n')
    .map((l) => l.replace(/^\s*(?:[-*>]|\d+[.)])\s*/, '').replace(/["`.]+$/g, '').replace(/^["`]+/, '').trim().toLowerCase())
    .filter((l) => l && l.length < 60 && /^[a-z][a-z0-9 ,'-]*$/.test(l))
    .slice(0, 3);
}

/**
 * Run one player turn through the game with assistance.
 * mode: 'off' | 'rescue' | 'always'
 * send(cmd) => Promise<string> sends a raw command to the game.
 * Returns a list of steps: {cmd, out, source: 'player'|'llm', hidden?}
 */
export async function assistedTurn({ input, mode, assistant, send, onStep = () => {} }) {
  const steps = [];
  const step = (s) => { steps.push(s); onStep(s); assistant?.record(s.cmd, s.out); return s; };
  const raw = input.trim();

  // explicit escapes: leading "?" asks the guide (even with no model), leading ">" forces raw
  if (raw.startsWith('?') && assistant) {
    const { text, via } = await assistant.guide(raw.slice(1));
    steps.push({ cmd: raw, out: text, source: 'guide', via });
    onStep(steps[steps.length - 1]);
    if (via === 'hint') step({ cmd: 'hint', out: await send('hint'), source: 'llm' });
    return steps;
  }
  if (raw.startsWith('>') || mode === 'off' || !assistant) {
    const cmd = raw.replace(/^>\s*/, '');
    step({ cmd, out: await send(cmd), source: 'player' });
    return steps;
  }

  let failure = null;
  // if the game just asked a question ("What is your name?"), let the answer through first
  const last = assistant.transcript[assistant.transcript.length - 1];
  const answering = last && /\?\s*$/.test(last.out) && !isParserError(last.out);
  if (mode === 'rescue' && (answering || looksLikeCommand(raw, assistant.dict))) {
    const out = await send(raw);
    if (!isParserError(out)) {
      step({ cmd: raw, out, source: 'player' });
      return steps;
    }
    failure = { cmd: raw, out };
    step({ cmd: raw, out, source: 'player', rejected: true });
  }

  // up to two translation attempts
  for (let attempt = 0; attempt < 2; attempt++) {
    const cmds = await assistant.translate(raw, failure);
    if (!cmds.length) break;
    let rejected = false;
    for (const cmd of cmds) {
      let out = await send(cmd);
      const options = disambiguationOptions(out);
      if (options && options.length > 1) {
        step({ cmd, out, source: 'llm' });
        const pick = await assistant.disambiguate(raw, out, options);
        out = await send(pick);
        step({ cmd: pick, out, source: 'llm' });
        continue;
      }
      if (isParserError(out)) {
        step({ cmd, out, source: 'llm', rejected: true });
        failure = { cmd, out };
        rejected = true;
        break;
      }
      step({ cmd, out, source: 'llm' });
    }
    if (!rejected) return steps;
  }
  return steps;
}
