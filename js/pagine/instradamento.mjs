import {DIALOGHI} from '../contenuti/dialoghi.mjs';
import {dialogo, indiceDialoghi} from './dialoghi.mjs';
import {LEZIONI} from '../contenuti/lezioni.mjs';
import {SAGGI} from '../contenuti/filosofia.mjs';
import {esiste} from '../nucleo/repertorio.mjs';
import {home} from './home.mjs';
import {lessico} from './repertorio.mjs';
import {saggio, bibliografia} from './lezioni.mjs';
import {paginaSaggio} from './filosofia.mjs';
import {indiceForze} from './forze.mjs';
import {schedaAsana} from './asana.mjs';
import {CICLI} from '../contenuti/racconti/cicli.mjs';
import {PERSONAGGI} from '../contenuti/racconti/personaggi.mjs';
import {RACCONTI} from '../contenuti/racconti/indice.mjs';
import {TRADIZIONI} from '../contenuti/tradizioni.mjs';
import {indiceRacconti, paginaPersonaggio, paginaRacconto} from './racconti.mjs';
import {CAPITOLI} from '../contenuti/mappa.mjs';
import {capitoloMappa, indiceMappa} from './mappa.mjs';
import {paginaTradizione} from './tradizioni.mjs';

const statica = id => () => Array.from(document.getElementById(id).children, x => x.cloneNode(true));
/** @type {Map<string, () => Node[] | Promise<Node[]>>} */
const pagine = new Map([
  ['home', home],
  ['dialoghi', indiceDialoghi],
  ['repertorio', lessico],
  ['miti', () => indiceRacconti()],
  ['mappa', indiceMappa],
  ['forze', indiceForze],
  ['fonti', bibliografia],
  ['crediti', statica('crediti')],
  ['avvertenze', statica('avvertenze')],
]);
for (const t of TRADIZIONI) if (t.aperta) pagine.set(t.id, () => paginaTradizione(t));
for (const l of LEZIONI) pagine.set(`lezione-${l.id}`, () => saggio(l));
for (const s of SAGGI) pagine.set(`filosofia-${s.id}`, () => paginaSaggio(s));
for (const s of DIALOGHI) pagine.set(`dialogo-${s.id}`, () => dialogo(s));
for (const c of CICLI) pagine.set(`miti-${c.id}`, () => indiceRacconti(c.id));
for (const c of CAPITOLI) pagine.set(`mappa-${c.id}`, () => capitoloMappa(c));
for (const r of RACCONTI) {
  for (const id of [r.id, ...(r.accoglie ?? [])]) pagine.set(`mito-${id}`, () => paginaRacconto(r));
}
for (const k of Object.keys(PERSONAGGI)) pagine.set(`personaggio-${k}`, () => paginaPersonaggio(k));
const cicloDi = id =>
  CICLI.find(
    c =>
      (id.startsWith('mito-')
        ? RACCONTI.find(r => [r.id, ...(r.accoglie ?? [])].includes(id.slice(5)))?.ciclo
        : id.slice(5)) === c.id,
  );
/** The entry of the menu to which a page belongs: a tradition, or the page itself. */
export function sezioneDi(id) {
  if (/^mit[io]-/.test(id)) return cicloDi(id)?.tradizione;
  if (/^dialog(hi$|o-)/.test(id)) return 'confronti';
  if (/^(mappa|filosofia-|lezione-|asana-|repertorio$|forze$)/.test(id)) return 'india';
  return id.startsWith('personaggio-') ? 'miti' : id;
}
/** The pages about yoga and the āsanas, which open after the disclaimer (js/interfaccia/soglia.mjs). */
export const riguardaYoga = id => /^(repertorio$|forze$|asana-|dialogo-nomi$|lezione-(?!mitologia$))/.test(id);
/** The function that builds a page: its elements, or a promise of them if its text has yet to be loaded. */
export function destinazione(id) {
  if (pagine.has(id)) return pagine.get(id);
  if (id.startsWith('asana-') && esiste(id.slice(6))) return () => schedaAsana(id.slice(6));
  return null;
}
