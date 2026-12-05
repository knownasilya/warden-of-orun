// Plays the whole story through the player's engine and checks that it ends well.
// It also tries alternative words for things ("probes"). A probe must not give a
// parser error or a "Which do you mean" question.
// It also starts new games to try other ways to say each plot step ("verb probes").
// Run: node scripts/walkthrough.mjs            (plot and probes)
//      node scripts/walkthrough.mjs --show     (the same, and prints the transcript)
//      node scripts/walkthrough.mjs --bond     (takes the other ending)
//      node scripts/walkthrough.mjs --plot     (plot only with the first release's words, prints the transcript)
import { readFileSync } from 'node:fs';
import { IFSession } from '../player/src/engine.js';
import { isParserError, disambiguationOptions } from '../player/src/assistant.js';

const story = new URL('../The Warden of Orun.materials/Release/The Warden of Orun.gblorb', import.meta.url);
const loadEngine = async () => (await import('../player/vendor/emglken/glulxe.js')).default;
const plotOnly = process.argv.includes('--plot');
const show = process.argv.includes('--show');
const bond = process.argv.includes('--bond');

// Each stage: probes first (they must fit in the turns the scene allows), then the plot commands.
const stages = [
  { name: 'Field of Grain', probes: ['x men', 'look crop', 'x sky'], plot: ['speak'] },
  { name: 'Hold', probes: ['x ship', 'x shackle', 'listen to humming', 'x light', 'ask captives about ship'], plot: ['pray'] },
  { name: 'Kitchen', probes: ['look around', 'x kitchen', 'look outside', 'x kitchen window', 'x tower six', 'x window', 'x table', 'x coat', 'x chair', 'x man', 'ask father about owen'],
    plot: ['talk to father', 'take slate'] },
  // The market moves on by turns: the suit goes at turn 3, the name question comes at turn 5.
  { name: 'Market', probes: ['x clothes', 'x name tape', 'x scale', 'x lord'], plot: ['say nothing'] },
  { name: 'Star-House', probes: ['x teacher', 'x gears', 'x handle', 'x planets', 'x stars', 'x table', 'x brass', 'x reader', 'ask maradh', 'x charts'],
    plot: ['read tables', 'use engine', 'x master', 'say the maker showed me', 'say i know'] },
  { name: 'Bridge', probes: ['x tablet', 'x stars', 'x controls', 'x brother', 'go to galley', 'x table', 'x bottle', 'talk to cole', 'x bunk', 'go to bridge'],
    plot: ['x slate', 'read file', 'talk to hal', 's', 'talk to rob'] },
  { name: 'Salt Pit', probes: ['x miner', 'x rock', 'x ground', 'x constellations'],
    plot: ['scratch wall with stone', 'pray', 'pray'] },
  { name: 'Court', probes: ['x throne', 'x veil', 'x translator', 'x astronomers', 'x reader', 'x teacher'], plot: ['say i know', 'say the maker showed me'] },
  { name: 'Hall, chapter 5', probes: ['x throne', 'x brothers'], plot: ['kneel'] },
  { name: 'Street', probes: ['x clerks', 'x archive'],
    plot: ['go to archive', 'x records', 'read ledgers', 'go to street', 'go to bond-house', 'x blanket', 'x fire', 'talk to old man',
      'go to lodging', 'x vent', 'x cole', 'x brother', 'talk to rob'] },
  { name: 'Study', probes: ['x view', 'x brass', 'x wall', 'x grate', 'x veil', 'x pipe', 'use grille', 'x mesh'], plot: ['read petitions', 'listen to grille', 'pray'] },
  { name: 'Lodging, chapter 7', probes: ['x family', 'x brother', 'x rob', 'x wall', 'x grille'], plot: ['no', 'yes'] },
  { name: 'Hall, chapter 8', probes: ['x men', 'x coat', 'x veil', 'x translator', 'x soldiers', 'x mesh'], plot: ['clear the hall'] },
  { name: 'Hall, chapter 9', probes: ['x family'], plot: ['raise eyes'] },
  { name: 'Hall, chapter 10', probes: ['x family', 'x kit'], plot: ['forgive', 'x man', 'x coat', 'x attendant', 'stand'] },
];
// The plot with plain words. --plot prints its transcript, to compare two builds.
const oldPlot = ['speak', 'pray', 'talk to father', 'talk to father', 'take slate',
  'x suit', 'x sky', 'x buyers', 'x tunic', 'say nothing', 'read tables', 'turn crank',
  'say the maker showed me', 'say i know', 'x slate', 'x report', 'talk to hal', 's', 'talk to rob', 'reckon', 'pray', 'pray',
  'say i know', 'say the maker showed me', 'kneel', 'e', 'read ledgers', 'w', 'w', 'talk to man', 's', 'talk to rob',
  'read petitions', 'listen', 'pray', 'no', 'yes', 'dismiss interpreter and guards', 'look up', 'forgive', 'stand'];

// Verb probes: each one starts a new game, plays the first `after` plot commands,
// then tries one other way to say the next step. Its reply must match `expect`.
const verbProbes = [
  // [plot step to replace, which time that step comes (1 = first), other words, expected reply]
  ['speak', 1, 'say hello', /sun goes dark/], ['speak', 1, 'call out', /sun goes dark/], ['speak', 1, 'what now', /SPEAK/],
  ['pray', 1, 'say a prayer', /being chosen/], ['pray', 1, 'give thanks', /being chosen/],
  ['talk to father', 1, 'address father', /tower six/], ['talk to father', 1, 'check window', /Tower six/],
  ['take slate', 1, 'grab slate', /lighter than you expected/], ['take slate', 1, 'accept slate', /lighter than you expected/],
  ['x suit', 1, 'x name', /last place in the world/], ['x sky', 1, 'look at stars', /not know a single one/],
  ['x buyers', 1, 'x weights', /brass weights/],
  ['x suit', 1, 'x old man', /film of white/], ['x buyers', 1, 'talk to old man', /That one/],
  ['x buyers', 1, 'say stars', /That one/], ['x buyers', 1, 'hint', /OLD MAN/],
  ['x sky', 1, 'x stick', /film of white/], ['x suit', 1, 'hint', /WAIT/], ['say nothing', 1, 'hint', /SAY NOTHING/],
  ['say nothing', 1, 'keep quiet', /Ashet/], ['say nothing', 1, 'wait', /Ashet/],
  ['say nothing', 1, 'say my name', /You close your mouth/], ['say nothing', 1, 'talk to clerk', /You close your mouth/],
  ['read tables', 1, 'study tables', /eastern stars/],
  ['turn crank', 1, 'spin crank', /means a storm/], ['turn crank', 1, 'operate engine', /means a storm/],
  ['say the maker showed me', 1, 'say the maker told me', /swallow them/],
  ['say the maker showed me', 1, 'boast', /storm comes on the third night/],
  ['say the maker showed me', 1, 'trust me', /storm comes on the third night/],
  ['reckon', 1, 'chart the stars', /scratch tonight's stations/], ['reckon', 1, 'keep the count', /scratch tonight's stations/],
  ['pray', 3, 'give thanks', /leave yourself out/],
  ['say i know', 2, 'thank the maker', /stores of Orun/], ['say i know', 2, 'boast', /close your mouth/],
  ['kneel', 1, 'get on my knees', /kneel beside Cole/], ['kneel', 1, 'lower my eyes', /kneel beside Cole/],
  ['listen', 1, 'eavesdrop', /ear to the brass/], ['listen', 1, 'listen at grille', /ear to the brass/],
  ['listen', 1, 'put ear to vent', /ear to the brass/], ['pray', 4, 'say a prayer', /pride wants/],
  ['no', 1, 'stay', /I will stay/], ['no', 1, 'i will do it', /I will stay/], ['no', 1, 'accept', /I will stay/],
  ['no', 1, 'decline', /will not feed anyone/],
  ['dismiss interpreter and guards', 1, 'everyone out', /doors close behind them/],
  ['dismiss interpreter and guards', 1, 'leave us', /doors close behind them/],
  ['dismiss interpreter and guards', 1, 'tell them to leave', /doors close behind them/],
  ['dismiss interpreter and guards', 1, 'wave interpreter away', /bows and goes/],
  ['dismiss interpreter and guards', 1, 'send guards off', /doors close behind them/],
  ['look up', 1, 'meet his eyes', /pieces fit/], ['look up', 1, 'look up at warden', /pieces fit/],
  ['forgive', 1, 'pardon them', /It costs you/], ['forgive', 1, 'show mercy', /It costs you/],
  ['forgive', 1, 'let them go', /It costs you/], ['forgive', 1, 'spare cole', /It costs you/],
  ['forgive', 1, 'take revenge', /first word of the order/], ['forgive', 1, 'enslave them', /first word of the order/],
  ['stand', 1, 'hug father', /break every rule/], ['stand', 1, 'get up', /break every rule/],
  ['stand', 1, 'help father up', /break every rule/],
];
// Index of the n-th time a step comes in the plot.
function stepIndex(step, nth) {
  let seen = 0;
  for (let i = 0; i < oldPlot.length; i++) if (oldPlot[i] === step && ++seen === nth) return i;
  throw new Error(`No step "${step}" (${nth}) in the plot`);
}

const bytes = new Uint8Array(readFileSync(story));
const s = new IFSession({ loadEngine, bytes });
let all = await s.start();
const problems = [];

async function run(cmd, label) {
  const out = await s.sendLine(cmd);
  all += `\n> ${cmd}\n${out}`;
  if (plotOnly || show) console.log(`> ${cmd}\n${out}\n`);
  if (isParserError(out) || disambiguationOptions(out)) problems.push(`${label}: "${cmd}" -> ${out.trim().split('\n')[0]}`);
  return out;
}

if (plotOnly) {
  for (const c of oldPlot) await run(c, 'plot');
} else {
  if (bond) stages[stages.length - 1].plot = ['bond', 'bond'];
  for (const st of stages) {
    for (const c of st.probes) await run(c, st.name);
    // "talk to father" is needed twice in the kitchen
    for (const c of st.plot) { await run(c, st.name); if (c === 'talk to father') await run(c, st.name); }
  }
}

if (!plotOnly && !show) {
  for (const [step, nth, cmd, expect] of verbProbes) {
    const g = new IFSession({ loadEngine, bytes });
    await g.start();
    for (const c of oldPlot.slice(0, stepIndex(step, nth))) await g.sendLine(c);
    const out = await g.sendLine(cmd);
    if (!expect.test(out)) problems.push(`instead of "${step}": "${cmd}" -> ${out.trim().split('\n')[0].slice(0, 90)}`);
  }
  console.log(`${verbProbes.length} verb probes tried.`);
}

if (problems.length) console.log(`Problems:\n  ${problems.join('\n  ')}`);
const ending = bond ? '*** You have your chains ***' : '*** The End ***';
const ended = all.includes(ending);
console.log(ended ? `The story reached ${ending}` : `The story did NOT reach ${ending}`);
if (!ended && !plotOnly) console.log(all.slice(-1500));
process.exit(ended && !problems.length ? 0 : 1);
