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
  ['repertorio', lessico],
  ['forze', indiceForze],
  ['fonti', bibliografia],
  ['crediti', statica('crediti')],
  ['avvertenze', statica('avvertenze')],
]);
for (const l of LEZIONI) pagine.set(`lezione-${l.id}`, () => saggio(l));
export function destinazione(id) {
  if (pagine.has(id)) return pagine.get(id);
  if (id.startsWith('asana-') && esiste(id.slice(6))) return () => schedaAsana(id.slice(6));
  return null;
}
