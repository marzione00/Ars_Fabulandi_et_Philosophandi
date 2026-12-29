// The story behind the name of an asana: a part of its card, and the list of the lesson.
import {h} from '../interfaccia/dom.mjs';
import {tesseraScheda} from '../interfaccia/figure.mjs';
import {elencoFonti} from '../interfaccia/parti.mjs';
import {MITI, OPERE, mito} from '../contenuti/miti.mjs';
import {tr} from '../nucleo/lingua.mjs';

/** What the name denotes, when it is no character. */
const COSE = {
  animale: tr`Il nome indica un animale.`,
  oggetto: tr`Il nome indica un oggetto.`,
  luna: tr`Il nome indica la luna.`,
};

/** An animal or a thing has a story beside its name; a character has a myth behind it. */
const titoloParte = m => (m.cosa ? tr`Il racconto e il nome` : tr`Il mito e il nome`);

/** The button that leads from the head of the card to the story, or nothing. */
export function allaSezione(k) {
  const m = mito(k);
  if (!m) return null;
  const vai = () => {
    const titolo = document.getElementById('mito');
    titolo.scrollIntoView({block: 'start'});
    titolo.focus({preventScroll: true});
  };
  return h('button', {type: 'button', onclick: vai}, titoloParte(m));
}

export function sezioneMito(k) {
  const m = mito(k);
  if (!m) return [];
  return [h('h2', {id: 'mito', tabindex: '-1'}, titoloParte(m)), h('h3', {}, m.titolo), ...racconto(m)];
}
function racconto(m) {
  const paragrafi = testi => testi.map(x => h('p', {}, x));
  return [
    ...(m.cosa
      ? [
          h(
            'p',
            {class: 'note'},
            COSE[m.cosa],
            ' ',
            tr`Il racconto ne illustra la fortuna letteraria, e i trattati antichi consultati tacciono su un suo rapporto con la posizione.`,
          ),
        ]
      : []),
    h(
      'div',
      {class: 'myth'},
      h('div', {class: 'tale'}, paragrafi(m.racconto)),
      h(
        'dl',
        {class: 'facts', 'aria-label': tr`Nomi del racconto`},
        m.personaggi.flatMap(([nome, chi]) => [h('dt', {}, nome), h('dd', {}, chi)]),
      ),
    ),
    ...(m.versioni ? [h('h3', {}, tr`Le versioni`), h('p', {class: 'tale'}, m.versioni)] : []),
    h('h3', {}, tr`Storia del nome`),
    h('p', {class: 'tale'}, m.nome),
    h('h3', {}, tr`Testi e riferimenti`),
    h(
      'p',
      {class: 'note'},
      tr`Le traduzioni e le edizioni documentano i testi. Le sintesi enciclopediche orientano la lettura. Un rinvio moderno attesta l’uso di un nome, senza provare un legame con il mito.`,
    ),
    elencoFonti(m.fonti),
  ];
}

const quante = n => (n === 1 ? tr`1 voce` : tr`${n} voci`);

/** All the stories, work by work, each with the asanas that bear its name. */
export const elencoMiti = () =>
  h(
    'div',
    {class: 'periods'},
    Object.entries(OPERE).flatMap(([k, opera]) => [
      h('h3', {}, opera),
      ...MITI.filter(m => m.opera === k).map(m =>
        h(
          'details',
          {},
          h(
            'summary',
            {},
            h('strong', {}, m.titolo),
            h('span', {}, quante(m.figure.length)),
            h('small', {}, m.personaggi.map(([nome]) => nome).join(', ')),
            m.cosa && h('small', {}, COSE[m.cosa]),
          ),
          ...racconto(m),
          h('h3', {}, tr`Voci del lessico`),
          h('ul', {class: 'gallery'}, m.figure.map(tesseraScheda)),
        ),
      ),
    ]),
  );
