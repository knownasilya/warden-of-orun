// Reads the parser's own dictionary out of a story file, so the LLM can be
// constrained to words the game actually understands.
//   Z-code: dictionary address is in the header.
//   Glulx (Inform 6/7): no header pointer, so we locate the sorted table of
//   0x60-tagged entries by scanning memory.
// Verb words are flagged in #dict_par1 (bit 0) by the Inform compiler.

import { storyImage } from './engine.js';

const DIRECTIONS = ['north', 'south', 'east', 'west', 'northeast', 'northwest', 'southeast',
  'southwest', 'up', 'down', 'in', 'out', 'n', 's', 'e', 'w', 'ne', 'nw', 'se', 'sw', 'u', 'd'];

export function extractDictionary(fileBytes) {
  const b = storyImage(fileBytes);
  let entries = [];
  try {
    entries = b[0] === 0x47 ? glulxDict(b) : zcodeDict(b);
  } catch (e) {
    entries = [];
  }
  const clean = (w) => /^[a-z][a-z0-9'-]*$/.test(w);
  const words = [...new Set(entries.map((e) => e.word).filter(clean))].sort();
  const verbs = [...new Set(entries.filter((e) => e.verb).map((e) => e.word).filter(clean))].sort();
  const directions = DIRECTIONS.filter((d) => words.includes(d) || words.length === 0);
  return { words, verbs, directions };
}

// ---------- Z-code ----------

function zcodeDict(b) {
  const version = b[0];
  const u16 = (a) => (b[a] << 8) | b[a + 1];
  const dict = u16(0x08);
  const nsep = b[dict];
  const entryLen = b[dict + 1 + nsep];
  let count = u16(dict + 2 + nsep);
  if (count & 0x8000) count = 0x10000 - count; // negative = unsorted
  const textBytes = version <= 3 ? 4 : 6;
  const A0 = 'abcdefghijklmnopqrstuvwxyz';
  const A1 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  const A2 = ' \n0123456789.,!?_#\'"/\\-:()';
  const out = [];
  let p = dict + 4 + nsep;
  for (let i = 0; i < count; i++, p += entryLen) {
    const zchars = [];
    for (let k = 0; k < textBytes; k += 2) {
      const w = u16(p + k);
      zchars.push((w >> 10) & 31, (w >> 5) & 31, w & 31);
    }
    let word = '';
    let shift = 0;
    for (let k = 0; k < zchars.length; k++) {
      const z = zchars[k];
      if (z === 0) { word += ' '; continue; }
      if (z === 4) { shift = 1; continue; }
      if (z === 5) { shift = 2; continue; }
      if (z < 4) continue; // abbreviations: not used in dictionary words
      if (shift === 2 && z === 6) { // 10-bit ZSCII escape
        const code = ((zchars[k + 1] ?? 0) << 5) | (zchars[k + 2] ?? 0);
        word += String.fromCharCode(code);
        k += 2; shift = 0; continue;
      }
      word += (shift === 0 ? A0 : shift === 1 ? A1 : A2)[z - 6] ?? '';
      shift = 0;
    }
    word = word.replace(/\s+$/, '').toLowerCase();
    const par1 = b[p + textBytes];
    out.push({ word, verb: !!(par1 & 1) });
  }
  return out;
}

// ---------- Glulx ----------

function glulxDict(b) {
  const dv = new DataView(b.buffer, b.byteOffset, b.byteLength);
  const isWordByte = (c) => c === 0 || (c >= 0x20 && c < 0x7f);
  let best = null;
  for (let p = 0; p + 40 < b.length; p++) {
    if (b[p + 4] !== 0x60) continue;
    const count = dv.getUint32(p);
    if (count < 20 || count > 30000) continue;
    // try plausible entry sizes: 1 tag byte + word (DICT_WORD_SIZE) + 3 x 2-byte params
    for (let size = 10; size <= 48; size++) {
      const end = p + 4 + size * count;
      if (end > b.length) break;
      if (b[p + 4 + size] !== 0x60 || b[p + 4 + size * (count - 1)] !== 0x60) continue;
      let ok = true;
      for (let k = 0; k < Math.min(count, 60) && ok; k++) if (b[p + 4 + size * k] !== 0x60) ok = false;
      if (!ok) continue;
      const wordSize = size - 7;
      for (let k = 0; k < Math.min(count, 60) && ok; k++)
        for (let j = 1; j <= wordSize; j++) if (!isWordByte(b[p + 4 + size * k + j])) { ok = false; break; }
      if (ok && (!best || count > best.count)) best = { start: p + 4, count, size, wordSize };
    }
  }
  if (!best) return [];
  const out = [];
  for (let k = 0; k < best.count; k++) {
    const e = best.start + best.size * k;
    let word = '';
    for (let j = 1; j <= best.wordSize; j++) {
      const c = b[e + j];
      if (!c) break;
      word += String.fromCharCode(c);
    }
    const par1 = dv.getUint16(e + 1 + best.wordSize);
    out.push({ word: word.toLowerCase(), verb: !!(par1 & 1) });
  }
  return out;
}
