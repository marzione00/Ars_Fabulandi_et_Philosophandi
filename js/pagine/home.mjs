import {h, el} from '../interfaccia/dom.mjs';
import {LEZIONI} from '../contenuti/lezioni.mjs';
import {REP} from '../nucleo/repertorio.mjs';
import {MITI} from '../contenuti/miti.mjs';
import {RISCONTRI} from '../contenuti/forze.mjs';
import {tr} from '../nucleo/lingua.mjs';

function rosone() {
  const giro = (n, rx, ry, r) =>
    Array.from({length: n}, (_, i) => el('ellipse', {cx: 0, cy: -r, rx, ry, transform: `rotate(${(360 * i) / n})`}));
  return el(
    'svg',
    {
      class: 'rosette',
      viewBox: '-125 -125 250 250',
      fill: 'none',
      stroke: 'currentColor',
      'stroke-width': 0.7,
      'aria-hidden': 'true',
    },
    ...[22, 57, 88, 108, 112, 118].map(r => el('circle', {r})),
    ...giro(24, 16, 43, 65),
    ...giro(12, 14, 34, 32),
    ...giro(8, 6, 11, 11),
    el('circle', {r: 4, fill: 'var(--gold)'}),
  );
}
export function home() {
  const collegamento = (href, n, testo) => h('a', {href}, h('strong', {}, String(n)), testo);
  return [
    h(
      'div',
      {class: 'intro'},
      h(
        'div',
        {},
        h('p', {class: 'k'}, tr`Storia e filosofia dello yoga`),
        h('h1', {}, 'Vinyāsa Vidyā'),
        h(
          'p',
          {class: 'lead'},
          tr`Che cosa lega il nome di un uccello alla nascita della poesia? Dalle parole sanscrite ai racconti dell’India, un archivio da esplorare attraverso i testi.`,
        ),
      ),
      rosone(),
    ),
    h(
      'nav',
      {class: 'numbers'},
      collegamento('#repertorio', REP.length, tr`Voci del lessico`),
      collegamento('#lezione-mitologia', MITI.length, tr`Racconti`),
      collegamento('#forze', Object.keys(RISCONTRI).length, tr`Modelli teorici`),
    ),
    h(
      'a',
      {class: 'feature-link', href: '#dialoghi'},
      h('small', {}, tr`Nove saggi e sei note critiche`),
      h('strong', {}, tr`Dialoghi tra pensiero indiano e scienze moderne`, ' →'),
      h(
        'span',
        {},
        tr`Dalla metrica di Piṅgala alle cosmologie cicliche. Testi originali, traduzioni e limiti delle analogie.`,
      ),
    ),
    h('h2', {}, tr`Letture`),
    h(
      'div',
      {class: 'readings'},
      LEZIONI.map((l, i) =>
        h(
          'a',
          {href: `#lezione-${l.id}`},
          h('small', {}, `${String(i + 1).padStart(2, '0')}  /`),
          h('strong', {}, l.titolo),
          h('span', {}, l.sommario),
        ),
      ),
    ),
  ];
}
