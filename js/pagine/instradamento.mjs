import {DIALOGHI} from '../contenuti/dialoghi.mjs';
import {dialogo, indiceDialoghi, limiti} from './dialoghi.mjs';
import {LEZIONI} from '../contenuti/lezioni.mjs';
import {esiste} from '../nucleo/repertorio.mjs';
import {home} from './home.mjs';
import {lessico} from './repertorio.mjs';
import {saggio, bibliografia} from './lezioni.mjs';
import {indiceForze} from './forze.mjs';
import {schedaAsana} from './asana.mjs';

const statica = id => () => Array.from(document.getElementById(id).children, x => x.cloneNode(true));
const pagine = new Map([
  ['home', home],
  ['dialoghi', indiceDialoghi],
  ['dialoghi-limiti', limiti],
  ['repertorio', lessico],
  ['forze', indiceForze],
  ['fonti', bibliografia],
  ['crediti', statica('crediti')],
  ['avvertenze', statica('avvertenze')],
]);
for (const l of LEZIONI) pagine.set(`lezione-${l.id}`, () => saggio(l));
for (const s of DIALOGHI) pagine.set(`dialogo-${s.id}`, () => dialogo(s));
export function destinazione(id) {
  if (pagine.has(id)) return pagine.get(id);
  if (id.startsWith('asana-') && esiste(id.slice(6))) return () => schedaAsana(id.slice(6));
  return null;
}
