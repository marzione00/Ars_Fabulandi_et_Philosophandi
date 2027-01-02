import {h} from '../interfaccia/dom.mjs';
import {elencoFonti} from '../interfaccia/parti.mjs';
import {LEZIONI, SIGLE} from '../contenuti/lezioni.mjs';
import {FONTI} from '../contenuti/fonti.mjs';
import {elencoMiti} from './mito.mjs';
import {barreCronologia, elencoCronologia} from './cronologia.mjs';
import {parteNomi} from './nomi.mjs';
import {tr} from '../nucleo/lingua.mjs';

export function parte(x) {
  if (typeof x === 'string') return h('p', {}, x);
  if (x.titolo) return h('h2', {}, x.titolo);
  if (x.miti) return elencoMiti();
  if (x.nomi) return parteNomi(x.nomi);
  if (x.cronologia) return x.cronologia === 'barre' ? barreCronologia() : elencoCronologia();
  if (x.sigle) {
    return h(
      'dl',
      {class: 'facts'},
      Object.entries(SIGLE).flatMap(([k, v]) => [h('dt', {}, k), h('dd', {}, v)]),
    );
  }
  if (x.elenco) {
    return h(
      'ul',
      {},
      x.elenco.map(t => h('li', {}, t)),
    );
  }
  if (x.tabella) {
    const [testa, ...righe] = x.tabella;
    return h(
      'table',
      {},
      h(
        'thead',
        {},
        h(
          'tr',
          {},
          testa.map(t => h('th', {scope: 'col'}, t)),
        ),
      ),
      h(
        'tbody',
        {},
        righe.map(r =>
          h(
            'tr',
            {},
            r.map(t => h('td', {}, t)),
          ),
        ),
      ),
    );
  }
  throw Error('section');
}
export const saggio = l => [
  h('p', {class: 'k'}, h('a', {href: '#home'}, tr`Indice`)),
  h('h1', {}, l.titolo),
  h('p', {class: 'lead'}, l.sommario),
  ...l.testo.map(parte),
  h('h2', {}, tr`Testi e riferimenti`),
  elencoFonti(l.fonti),
  h(
    'nav',
    {class: 'turn'},
    h('a', {href: '#dialoghi'}, tr`Dialoghi`),
    LEZIONI.filter(x => x !== l).map(x => h('a', {href: `#lezione-${x.id}`}, x.titolo)),
  ),
];
export const bibliografia = () => [
  h('h1', {}, tr`Fonti`),
  h(
    'p',
    {class: 'lead'},
    tr`I rinvii alle fonti storiche documentano l’uso delle parole nelle rispettive epoche. Le letture tematiche riportano la bibliografia specifica.`,
  ),
  ...FONTI.flatMap(g => [
    h('h2', {}, g.titolo),
    h('p', {}, g.presentazione),
    h(
      'dl',
      {class: 'works'},
      g.opere.flatMap(([n, d, t, u]) => [
        h('dt', {}, u ? h('a', {href: u}, n) : n),
        h('dd', {}, h('small', {}, d), h('p', {}, t)),
      ]),
    ),
  ]),
  h(
    'nav',
    {class: 'turn'},
    h('a', {href: '#lezione-filosofia'}, tr`Filosofia`),
    h('a', {href: '#dialoghi'}, tr`Dialoghi`),
    h('a', {href: '#forze'}, tr`Bibliografia scientifica`),
  ),
];
