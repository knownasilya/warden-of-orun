// Plays the whole story through the player's engine and checks that it ends well.
// It also tries alternative words for things ("probes"). A probe must not give a
// parser error or a "Which do you mean" question.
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
// The same plot with the words from the first release, to compare the two releases.
const oldPlot = ['speak', 'pray', 'talk to father', 'talk to father', 'take slate', 'read tables', 'turn crank',
  'say the maker showed me', 'say i know', 'x slate', 'x report', 'talk to hal', 's', 'talk to rob', 'reckon', 'pray', 'pray',
  'say i know', 'say the maker showed me', 'kneel', 'e', 'read ledgers', 'w', 'w', 'talk to man', 's', 'talk to rob',
  'read petitions', 'listen', 'pray', 'no', 'yes', 'dismiss interpreter and guards', 'look up', 'forgive', 'stand'];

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

if (problems.length) console.log(`Problems:\n  ${problems.join('\n  ')}`);
const ending = bond ? '*** You have your chains ***' : '*** The End ***';
const ended = all.includes(ending);
console.log(ended ? `The story reached ${ending}` : `The story did NOT reach ${ending}`);
if (!ended && !plotOnly) console.log(all.slice(-1500));
process.exit(ended && !problems.length ? 0 : 1);
