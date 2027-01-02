// The traditions: the rows of the entry page and the page of each.
import {el, h} from '../interfaccia/dom.mjs';
import {schede} from '../interfaccia/parti.mjs';
import {PARTI} from '../contenuti/tradizioni.mjs';
import {CICLI} from '../contenuti/racconti/cicli.mjs';
import {RACCONTI} from '../contenuti/racconti/indice.mjs';
import {LEZIONI} from '../contenuti/lezioni.mjs';
import {SAGGI} from '../contenuti/filosofia.mjs';
import {REP} from '../nucleo/repertorio.mjs';
import {tr} from '../nucleo/lingua.mjs';
import {elenco, quanti} from './racconti.mjs';
import {CAPITOLI} from '../contenuti/mappa.mjs';
import {elencoDialoghi} from './dialoghi.mjs';
import {schedaSaggio} from './filosofia.mjs';

const cicliDi = t => CICLI.filter(c => c.tradizione === t);
/** The symbols are beside the mark in the head of the page, for every language and version. */
const simbolo = id => {
  const marchio = /** @type {HTMLImageElement} */ (document.querySelector('.brand img'));
  return h(
    'span',
    {class: 'stand'},
    el(
      'svg',
      {class: 'symbol', width: 70, height: 70, 'aria-hidden': 'true'},
      el('use', {href: `${new URL('simboli.svg', marchio.src).href}#${id}`}),
    ),
  );
};

/** The first words of a tradition, what they mean and where they are. */
const parole = t =>
  h('figure', {}, h('pre', {}, `${t.inizio.join('\n')}\n\n`, h('strong', {}, t.senso), `\n${t.luogo}`));
const riga = t =>
  h(
    'li',
    {class: t.aperta ? null : 'soon'},
    simbolo(t.id),
    h(
      'div',
      {},
      h('h3', {}, t.aperta ? h('a', {href: `#${t.id}`}, t.nome) : t.nome),
      h('p', {class: 'use'}, t.uso),
      h('p', {}, t.testo),
    ),
    t.aperta ? parole(t) : h('span', {class: 'state'}, tr`in preparazione`),
  );
export const scelta = () => [
  ...PARTI.flatMap(p => [h('h2', {class: 'part'}, p.nome), h('ol', {class: 'choices'}, p.tradizioni.map(riga))]),
  h(
    'p',
    {class: 'note samples'},
    tr`I riquadri riportano le parole con le quali ciascuna tradizione fa cominciare il mondo. Accanto ai Confronti si trova la domanda di Protagora, che spiega il nome del sito.`,
  ),
];

const lezione = id => {
  const l = LEZIONI.find(x => x.id === id);
  return [`#lezione-${id}`, l.titolo, l.sommario];
};
const sezioni = {
  confronti: () => [elencoDialoghi()],
  india: () => [
    h('h2', {}, tr`Mappa dei miti`),
    schede([
      [
        '#mappa',
        tr`Tutti i miti e le storie`,
        tr`${CAPITOLI.reduce((n, c) => n + c.numero, 0)} voci spiegate una per una, con i luoghi nel Mahābhārata, nel Ṛgveda, nell’Oceano dei fiumi dei racconti e negli studi.`,
      ],
    ]),
    h('h2', {}, tr`Racconti`),
    schede(
      cicliDi('india').map(c => [
        `#miti-${c.id}`,
        c.nome,
        `${quanti(RACCONTI.filter(r => r.ciclo === c.id).length)}. ${c.sommario}`,
      ]),
    ),
    h('h2', {}, tr`Filosofia`),
    schede([...SAGGI.slice(0, 2).map(schedaSaggio), lezione('filosofia'), ...SAGGI.slice(2).map(schedaSaggio)]),
    h('h2', {}, tr`Filologia e dialoghi`),
    schede([
      lezione('mitologia'),
      lezione('nomi'),
      [
        '#dialoghi',
        tr`Dialoghi con le scienze`,
        tr`Nove passi sanscriti e pāli accanto a nove problemi delle scienze moderne.`,
      ],
    ]),
    h('h2', {}, tr`Lo yoga`),
    schede([
      lezione('storia'),
      ['#repertorio', tr`Lessico`, tr`${REP.length} nomi sanscriti, con il significato e le prime attestazioni.`],
      lezione('cronologia'),
      lezione('nomi-antichi'),
      ['#forze', tr`Biomeccanica teorica`, tr`Trenta modelli statici, confrontati con le misure pubblicate.`],
    ]),
  ],
};
/** Few tales are listed one by one, cycle by cycle. */
const perCicli = id =>
  cicliDi(id).flatMap(c => [
    h('h2', {}, c.nome),
    h('p', {}, c.sommario),
    elenco(RACCONTI.filter(r => r.ciclo === c.id)),
  ]);

export const paginaTradizione = t => [
  h('p', {class: 'k'}, h('a', {href: '#home'}, tr`Indice`)),
  h('h1', {}, t.nome),
  h('p', {class: 'lead'}, t.testo),
  ...(sezioni[t.id]?.() ?? perCicli(t.id)),
];
