import {h} from '../interfaccia/dom.mjs';
import {elencoFonti, voltaPagina} from '../interfaccia/parti.mjs';
import {DIALOGHI} from '../contenuti/dialoghi.mjs';
import {SAGGI} from '../contenuti/filosofia.mjs';
import {tr} from '../nucleo/lingua.mjs';

const titolo = tr`Dialoghi tra pensiero indiano e scienze moderne`;
const indice = () => h('p', {class: 'k'}, h('a', {href: '#dialoghi'}, tr`Tutti i dialoghi`));
const link = s => `#dialogo-${s.id}`;

export const elencoDialoghi = () =>
  h(
    'div',
    {class: 'dialogue-list'},
    DIALOGHI.map(s => h('a', {href: link(s)}, h('small', {}, s.passo), h('strong', {}, s.titolo))),
  );
export const indiceDialoghi = () => [h('h1', {}, titolo), elencoDialoghi()];
function metrica() {
  const righe = [
    [1, 2, 1],
    [2, 4, 2],
    [3, 8, 3],
    [4, 16, 5],
    [5, 32, 8],
  ];
  return h(
    'table',
    {class: 'counts'},
    h('caption', {}, tr`Due modi di contare gli schemi metrici`),
    h(
      'thead',
      {},
      h(
        'tr',
        {},
        ['n', tr`Con n sillabe`, tr`Con n unità di durata`].map(t => h('th', {scope: 'col'}, t)),
      ),
    ),
    h(
      'tbody',
      {},
      righe.map(([n, s, d]) => h('tr', {}, h('th', {scope: 'row'}, n), h('td', {}, s), h('td', {}, d))),
    ),
  );
}
const saggio = id => [`#filosofia-${id}`, SAGGI.find(x => x.id === id).titolo];
const correlati = {
  nomi: ['#lezione-nomi-antichi', tr`Il grafo dei nomi nel lessico`],
  siva: ['#asana-natarajasana', tr`Il racconto della danza di Śiva`],
  panini: ['#lezione-nomi', tr`Traslitterazione e lessico`],
  metrica: ['#lezione-nomi', tr`Traslitterazione e lessico`],
  guna: saggio('spettatore'),
  memoria: saggio('io'),
  maya: saggio('madreperla'),
  condizioni: saggio('argilla'),
  yuga: saggio('gomitolo'),
};
export function dialogo(s) {
  const i = DIALOGHI.indexOf(s);
  const vicino = x => x && {href: link(x), testo: x.titolo};
  const pali = s.id === 'condizioni';
  const extra = correlati[s.id];
  return [
    indice(),
    h('h1', {}, s.titolo),
    h(
      'div',
      {class: 'passage'},
      h('p', {class: 'k'}, pali ? tr`Fonte in pāli` : tr`Fonte in sanscrito`),
      h('blockquote', {lang: pali ? 'pi-Latn' : 'sa-Latn'}, s.originale),
      h('p', {}, s.traduzione),
      h('cite', {}, h('a', {href: s.fonti[0][1]}, s.passo)),
    ),
    h('h2', {}, tr`Contesto del passo`),
    h('p', {}, s.contesto),
    h('h2', {}, tr`Il confronto`),
    h('p', {}, s.scienza),
    ...(s.esempio ? [h('p', {}, s.esempio)] : []),
    ...(s.id === 'metrica' ? [metrica()] : []),
    h('h2', {}, tr`Testi e riferimenti`),
    elencoFonti(s.fonti),
    ...(extra
      ? [h('nav', {class: 'related', 'aria-label': tr`Letture collegate`}, h('a', {href: extra[0]}, extra[1]))]
      : []),
    voltaPagina(tr`Altri dialoghi`, vicino(DIALOGHI[i - 1]), vicino(DIALOGHI[i + 1])),
  ];
}
