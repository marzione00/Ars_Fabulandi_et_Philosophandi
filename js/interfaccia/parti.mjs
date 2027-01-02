// Pieces that several pages share.
import {h} from './dom.mjs';
/** The links to the page before and the page after: each is {href, testo} or nothing. */
export const voltaPagina = (etichetta, prima, dopo) =>
  h(
    'nav',
    {class: 'turn', 'aria-label': etichetta},
    prima ? h('a', {href: prima.href}, `← ${prima.testo}`) : h('span'),
    dopo ? h('a', {href: dopo.href}, `${dopo.testo} →`) : h('span'),
  );

/** Links as cards: each is [href, title, text]. */
export const schede = voci =>
  h(
    'div',
    {class: 'readings'},
    voci.map(([href, titolo, testo]) => h('a', {href}, h('strong', {}, titolo), h('span', {}, testo))),
  );

export const elencoFonti = fonti =>
  h(
    'ul',
    {class: 'sources'},
    fonti.map(([testo, indirizzo]) =>
      h('li', {}, indirizzo ? h('a', {href: indirizzo, rel: 'noopener'}, testo) : testo),
    ),
  );
