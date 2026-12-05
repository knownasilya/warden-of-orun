// Headless smoke test: boots the released story through the player's engine.
// Run: node scripts/smoke.mjs
import { readFileSync } from 'node:fs';
import { IFSession } from '../player/src/engine.js';
import { extractDictionary } from '../player/src/dictionary.js';
import { Assistant, assistedTurn, isParserError } from '../player/src/assistant.js';

const story = new URL('../The Warden of Orun.materials/Release/The Warden of Orun.gblorb', import.meta.url);
const loadEngine = async () => (await import('../player/vendor/emglken/glulxe.js')).default;

const bytes = new Uint8Array(readFileSync(story));
const dict = extractDictionary(bytes);
console.log(`${dict.words.length} dictionary words, ${dict.verbs.length} verbs`);
if (!dict.words.length || !dict.verbs.length) throw new Error('No dictionary found');

let status = [];
const s = new IFSession({ loadEngine, bytes, onStatus: (l) => (status = l) });
const intro = await s.start();
console.log('[intro]', intro.slice(0, 400));
console.log('[input]', s.input?.type);
for (const c of process.argv.slice(2).length ? process.argv.slice(2) : ['look', 'hint', 'pray', 'frobnicate the sky']) {
  const out = await s.sendLine(c);
  console.log(`> ${c}  [parser error: ${isParserError(out)}]\n${out.slice(0, 300)}`);
}
// The assistant path, with a scripted stand-in for the model.
const prompts = [];
const llm = { async complete(messages, opts) { prompts.push(opts); return 'look'; } };
const a = new Assistant({ llm, dict });
a.record('', intro);
if (!a.grammar?.includes('"pray"')) throw new Error('Grammar does not hold the story verbs');
const steps = await assistedTurn({ input: 'could you tell me what is around here', mode: 'rescue', assistant: a, send: (c) => s.sendLine(c) });
console.log('[assisted]', steps.map((x) => `${x.source}:${x.cmd}`).join(', '));
if (!prompts.length || !prompts[0].grammar) throw new Error('The model was not asked with a grammar');
if (!steps.some((x) => x.source === 'llm' && x.cmd === 'look')) throw new Error('The model command did not run');

// The guide, with no model: it answers from what the story has shown.
const g = new Assistant({ llm: { ready: false }, dict });
g.record('', intro);
g.record('x ship', await s.sendLine('x ship'));
const howto = await g.guide('how do I play');
const sky = await g.guide('what is the ship');
console.log('[guide]', sky.text.split('\n')[0]);
if (!/EXAMINE/.test(howto.text)) throw new Error('The guide did not explain how to play');
if (!/X SHIP/.test(sky.text)) throw new Error('The guide did not recall what the player examined');

console.log('[status]', status.join(' / ').trim());
if (!intro.includes('dreaming')) throw new Error('Intro text not found');
process.exit(0);
