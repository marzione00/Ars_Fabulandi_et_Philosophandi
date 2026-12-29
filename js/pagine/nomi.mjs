// The ancient names beside the forms of today, and the graph that joins them.
import {el, h} from '../interfaccia/dom.mjs';

import {FORME_PERDUTE, componenti, omonimi, sinonimi} from '../contenuti/nomi.mjs';
import {asana} from '../nucleo/repertorio.mjs';
import {tr} from '../nucleo/lingua.mjs';
import {sigle} from './sigle.mjs';

const fonte = x =>
  h('span', {class: 'source'}, sigle(x.fonte), x.affine ? h('span', {class: 'grade'}, tr`forma affine`) : null);

const elencoSinonimi = () =>
  h(
    'ul',
    {class: 'gallery names'},
    sinonimi().map(x =>
      h(
        'li',
        {},
        h('a', {href: `#asana-${x.forma}`}, h('strong', {}, x.antico), h('q', {}, x.senso)),
        h('span', {}, tr`oggi ${asana(x.forma).n}`),
        fonte(x),
      ),
    ),
  );

/* One row for every name: its ancient forms, an arrow, the form of today. */
const casella = (k, sopra, ...sotto) =>
  h(
    'div',
    {class: 'form'},
    h('span', {class: 'k'}, sopra),
    h('a', {href: `#asana-${k}`, 'aria-label': asana(k).n}, asana(k).n),
    ...sotto,
  );
const elencoOmonimi = () =>
  h(
    'ul',
    {class: 'shifts'},
    omonimi().map(([k, antiche]) =>
      h(
        'li',
        {},
        h('h3', {}, asana(k).n),
        h(
          'div',
          {class: 'forms'},
          antiche.map(x => casella(x.forma, tr`forma antica`, fonte(x))),
          h('span', {class: 'arrow', 'aria-hidden': 'true'}, '→'),
          casella(k, tr`forma odierna`),
        ),
      ),
    ),
  );

const elencoPerdute = () =>
  h(
    'dl',
    {class: 'facts lost'},
    FORME_PERDUTE.flatMap(({k, fonte: f}) => [
      h('dt', {}, h('a', {href: `#asana-${k}`}, asana(k).n)),
      h('dd', {}, h('span', {class: 'source'}, sigle(f))),
    ]),
  );

/* The largest component: the names on the left, the forms on the right. */
const NOMI = [
  'Vetālāsana',
  'Baddha Padmāsana',
  'Vajrāsana',
  'Guptāsana',
  'Siddhāsana',
  'Muktāsana',
  'Padmāsana',
  'Vīrāsana',
];
const FORME = ['baddha-padmasana', 'vajrasana', 'siddhasana', 'muktasana', 'padmasana', 'virasana', 'ardha-padmasana'];
const ordina = (v, ordine) => {
  const posto = x => (ordine.includes(x) ? ordine.indexOf(x) : ordine.length);
  return [...v].sort((a, b) => posto(a) - posto(b));
};
function grafo() {
  const [c] = componenti();
  const nomi = ordina(c.nomi, NOMI);
  const forme = ordina(c.forme, FORME);
  const ALTO = 236;
  const [X1, X2] = [103, 166];
  const passo = v => i => 10 + ((ALTO - 20) * (i + 0.5)) / v.length;
  const [yNome, yForma] = [passo(nomi), passo(forme)];
  const linea = ({nome, forma, antica}) =>
    el('line', {
      x1: X1,
      y1: yNome(nomi.indexOf(nome)),
      x2: X2,
      y2: yForma(forme.indexOf(forma)),
      stroke: antica ? 'var(--cyan)' : 'var(--accent)',
      'stroke-width': antica ? 1 : 1.6,
      'stroke-dasharray': antica ? '4 2.6' : undefined,
    });
  const punto = (cx, cy) => el('circle', {cx, cy, r: 2.2, fill: 'var(--bright)'});
  const svg = el(
    'svg',
    {
      viewBox: `0 0 280 ${ALTO}`,
      role: 'img',
      'aria-label': tr`Grafo di ${nomi.length} nomi e ${forme.length} forme: ogni nome è unito alle forme che ha designato`,
    },
    ...c.coppie.map(linea),
    ...nomi.flatMap((n, i) => [
      punto(X1, yNome(i)),
      el(
        'text',
        {
          x: X1 - 6,
          y: yNome(i) + 3,
          'text-anchor': 'end',
          'font-size': 9,
          'font-family': 'Ars Sans',
          fill: 'var(--bright)',
        },
        n,
      ),
    ]),
    ...forme.flatMap((k, i) => [
      punto(X2, yForma(i)),
      el(
        'text',
        {x: X2 + 6, y: yForma(i) + 3, 'font-size': 9, 'font-family': 'Ars Sans', fill: 'var(--bright)'},
        asana(k).n,
      ),
    ]),
  );
  const chiave = (antica, testo) =>
    h(
      'span',
      {},
      el(
        'svg',
        {viewBox: '0 0 22 10', 'aria-hidden': 'true'},
        el('line', {
          x1: 0,
          x2: 22,
          y1: 5,
          y2: 5,
          stroke: antica ? 'var(--cyan)' : 'var(--accent)',
          'stroke-width': antica ? 1.6 : 2.4,
          'stroke-dasharray': antica ? '5 3' : undefined,
        }),
      ),
      testo,
    );
  return h(
    'figure',
    {class: 'chronology graph'},
    svg,
    h('figcaption', {}, chiave(true, tr`uso antico`), chiave(false, tr`uso odierno`)),
  );
}

const PARTI = {sinonimi: elencoSinonimi, omonimi: elencoOmonimi, perdute: elencoPerdute, grafo};
export const parteNomi = x => PARTI[x]();
