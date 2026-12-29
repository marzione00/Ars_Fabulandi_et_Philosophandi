import {h} from '../interfaccia/dom.mjs';
import {lingua, tr} from '../nucleo/lingua.mjs';
import {scelta} from './tradizioni.mjs';

/** For those who come to the Italian page with a browser in another language, as in the other Ars sites. */
const invito = () =>
  lingua === 'it' &&
  !navigator.languages?.some(x => x.toLowerCase().startsWith('it')) &&
  h(
    'p',
    {class: 'again', lang: 'en'},
    h('a', {class: 'button', href: 'en/', hreflang: 'en'}, tr`This site is also available in English`),
  );

export const home = () =>
  [
    h(
      'div',
      {class: 'opening'},
      h(
        'div',
        {},
        h('h1', {}, 'Ars ', h('em', {}, tr`Fabulandi et Philosophandi`)),
        h('p', {class: 'ask'}, h('i', {lang: 'la'}, tr`Utrum fabulam an rationem?`)),
      ),
      h(
        'p',
        {class: 'lead'},
        tr`Mitologia e filosofia comparate. A Protagora fu chiesto se la virtù si possa insegnare, ed egli domandò a sua volta se i presenti preferissero un mito o un ragionamento. Qui si trovano l’uno e l’altro: i racconti dell’India e della Grecia, narrati di nuovo a partire dalle fonti, ai quali si aggiungeranno quelli di altri popoli, e le filosofie che ne discussero.`,
      ),
    ),
    invito(),
    ...scelta(),
  ].filter(Boolean);
