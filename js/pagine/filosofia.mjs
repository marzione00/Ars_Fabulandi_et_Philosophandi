// The essays on the Indian philosophies. The index is part of the site; the text of an essay is loaded when it is opened.
import {h} from '../interfaccia/dom.mjs';
import {elencoFonti, schede, voltaPagina} from '../interfaccia/parti.mjs';
import {SAGGI} from '../contenuti/filosofia.mjs';
import {DIALOGHI} from '../contenuti/dialoghi.mjs';
import {LEZIONI} from '../contenuti/lezioni.mjs';
import {RACCONTI} from '../contenuti/racconti/indice.mjs';
import {caricaParole, tr} from '../nucleo/lingua.mjs';
import {parte} from './lezioni.mjs';

const TESTI = {
  essere: () => import('../filosofia/essere.mjs'),
  spettatore: () => import('../filosofia/spettatore.mjs'),
  argilla: () => import('../filosofia/argilla.mjs'),
  io: () => import('../filosofia/io.mjs'),
  atomi: () => import('../filosofia/atomi.mjs'),
  fumo: () => import('../filosofia/fumo.mjs'),
  madreperla: () => import('../filosofia/madreperla.mjs'),
  parola: () => import('../filosofia/parola.mjs'),
  artefice: () => import('../filosofia/artefice.mjs'),
  gomitolo: () => import('../filosofia/gomitolo.mjs'),
  elefante: () => import('../filosofia/elefante.mjs'),
  sapore: () => import('../filosofia/sapore.mjs'),
};
const link = s => `#filosofia-${s.id}`;
export const schedaSaggio = s => [link(s), s.titolo, s.sommario];

/** The card of a page named by its address: an essay, a dialogue, a lesson or a tale. */
function schedaDi(indirizzo) {
  const [genere, id] = [indirizzo.slice(0, indirizzo.indexOf('-')), indirizzo.slice(indirizzo.indexOf('-') + 1)];
  const x = {filosofia: SAGGI, dialogo: DIALOGHI, lezione: LEZIONI, mito: RACCONTI}[genere].find(v => v.id === id);
  return [`#${indirizzo}`, x.titolo, x.sommario ?? x.passo];
}

export async function paginaSaggio(s) {
  await caricaParole(`filosofia/${s.id}`);
  const {testo, fonti, vedi} = (await TESTI[s.id]()).SAGGIO;
  const i = SAGGI.indexOf(s);
  const vicino = x => x && {href: link(x), testo: x.titolo};
  return [
    h('p', {class: 'k'}, h('a', {href: '#india'}, tr`India`), ' / ', tr`Filosofia`),
    h('h1', {}, s.titolo),
    h('p', {class: 'lead'}, s.sommario),
    ...testo.map(parte),
    h('h2', {}, tr`Testi e riferimenti`),
    elencoFonti(fonti),
    h('h2', {}, tr`Letture collegate`),
    schede(vedi.map(schedaDi)),
    voltaPagina(tr`Altri saggi`, vicino(SAGGI[i - 1]), vicino(SAGGI[i + 1])),
  ];
}
