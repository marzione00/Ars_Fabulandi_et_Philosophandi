// The repertoire: names, families and cards of the asanas, from the files that tools/ generates.
import {leggiJson} from './config.mjs';
import {piega} from './testo.mjs';
import {caricaParole, tr} from './lingua.mjs';

/** @type {import('../tipi').Asana[]} */
export let REP;
/** @type {Record<string, import('../tipi').Scheda>} */
export let SCHEDE;

/** @type {Map<string, import('../tipi').Asana>} */
const indice = new Map();
export const asana = k => indice.get(k);
export const esiste = k => indice.has(k);

// True if every word is found in the name, the gloss or the key.
export const trova = (a, cercate) => {
  const dove = piega([a.n, SCHEDE[a.k].s, a.k.replace(/-/g, ' ')].join(' '));
  return cercate.every(x => dove.includes(x));
};

export function installa({repertorio, schede}) {
  REP = repertorio.asana;
  SCHEDE = schede;
  // The names and the cards in the language of the page.
  for (const a of REP) {
    const s = SCHEDE[a.k];
    s.s = tr(s.s);
    s.fonti = s.o; // as it is written in the cards, for contenuti/cronologia.mjs
    if (s.o) s.o = tr(s.o);
  }
  REP.sort((a, b) => piega(a.n).localeCompare(piega(b.n), 'en'));
  indice.clear();
  REP.forEach(a => indice.set(a.k, a));
}

export async function caricaRepertorio() {
  const [repertorio, schede] = await Promise.all(['repertorio.json', 'schede.json'].map(leggiJson));
  await caricaParole('repertorio');
  installa({repertorio, schede});
}
