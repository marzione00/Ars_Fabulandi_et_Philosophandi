// The abbreviations of the sources, explained where they stand.
import {h} from '../interfaccia/dom.mjs';
import {SIGLE} from '../contenuti/lezioni.mjs';

const TROVA_SIGLE = new RegExp(
  `(?<![\\p{L}])(${Object.keys(SIGLE)
    .sort((a, b) => b.length - a.length)
    .join('|')})(?![\\p{L}])`,
  'u',
);
/** The parts of a text in which every abbreviation carries its meaning. */
export const sigle = testo => testo.split(TROVA_SIGLE).map((x, i) => (i % 2 ? h('abbr', {title: SIGLE[x]}, x) : x));
