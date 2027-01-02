// The story behind the name of an asana: a part of its card, and the list of the lesson.
import {h} from '../interfaccia/dom.mjs';
import {tesseraScheda} from '../interfaccia/figure.mjs';
import {elencoFonti} from '../interfaccia/parti.mjs';
import {conTavole} from '../interfaccia/tavole.mjs';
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

/** The tale with its plates, then those who appear in it. */
export const nomiDelRacconto = m =>
  h(
    'dl',
    {class: 'facts', 'aria-label': tr`Nomi del racconto`},
    m.personaggi.flatMap(([nome, chi]) => [h('dt', {}, nome), h('dd', {}, chi)]),
  );
export const narrazione = m => [...conTavole(m.racconto, m.tavole), nomiDelRacconto(m)];
/** For an animal or a thing: that the tale accompanies the name and does not explain it. */
const avvertenza = m =>
  m.cosa
    ? [
        h(
          'p',
          {class: 'note'},
          COSE[m.cosa],
          ' ',
          tr`Il racconto ne illustra la fortuna letteraria, e i trattati antichi consultati tacciono su un suo rapporto con la posizione.`,
        ),
      ]
    : [];

export function sezioneMito(k) {
  const m = mito(k);
  if (!m) return [];
  return [
    h('h2', {id: 'mito', tabindex: '-1'}, titoloParte(m)),
    h('h3', {}, m.titolo),
    ...avvertenza(m),
    ...narrazione(m),
    ...(m.versioni ? [h('h3', {}, tr`Le versioni`), h('p', {}, m.versioni)] : []),
    h('h3', {}, tr`Storia del nome`),
    h('p', {}, m.nome),
    h('h3', {}, tr`Testi e riferimenti`),
    elencoFonti(m.fonti),
    h('p', {}, h('a', {href: `#mito-${m.id}`}, tr`Il racconto nel suo ciclo, con i personaggi e gli episodi vicini`)),
  ];
}

/** On the page of a tale: the name in the lexicon and the entries that bear it. */
export const storiaDelNome = m => [
  h('h2', {}, tr`Storia del nome`),
  ...avvertenza(m),
  h('p', {}, m.nome),
  h('ul', {class: 'gallery'}, m.figure.map(tesseraScheda)),
];

/** The stories of the lexicon, work by work, each with the link to its page. */
export const elencoMiti = () =>
  h(
    'div',
    {},
    Object.entries(OPERE).flatMap(([k, opera]) => [
      h('h3', {}, opera),
      h(
        'div',
        {class: 'dialogue-list'},
        MITI.filter(m => m.opera === k).map(m =>
          h(
            'a',
            {href: `#mito-${m.id}`},
            h('small', {}, m.personaggi.map(([nome]) => nome).join(', ')),
            h('strong', {}, m.titolo),
          ),
        ),
      ),
    ]),
    h('p', {}, h('a', {href: '#miti'}, tr`Tutti i racconti, ordinati per cicli`)),
  );
