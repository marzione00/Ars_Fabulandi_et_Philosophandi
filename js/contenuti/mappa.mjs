// The map of the Indian myths: every story found in the books consulted, told in short and with its places. A chapter
// holds what the lists show; its entries are in js/mappa/<chapter>.mjs and are loaded when they are needed.
// An entry has a title and a text of its own, or the tale of the site that tells it at length, or both:
//   titolo, testo   the story and what it means              esteso   the id of a tale, #mito-<id>
//   sigle           the places: «M 3.186–188; ṚV 10.129»      libro    in the Ocean, a key of LIBRI
import {traduci} from '../nucleo/lingua.mjs';
import {CICLI} from './racconti/cicli.mjs';

/** The works, by the abbreviation used in the places. */
export const OPERE_MAPPA = traduci({
  M: 'Mahābhārata',
  ṚV: 'Ṛgveda',
  HM: 'Hindu Myths',
  Ś: 'Śiva, l’asceta erotico',
  A: 'L’ardore',
  KA: 'Ka',
  OS: 'Oceano dei fiumi dei racconti',
  C: 'Blackwell Companion to Hinduism',
});

/** The books of the Ocean of the Streams of Story, with the sense of their names. */
export const LIBRI = traduci({
  I: 'Kathāpīṭha, il seggio del racconto',
  II: 'Kathāmukha, l’inizio del racconto',
  III: 'Lāvānaka, il villaggio dell’incendio',
  IV: 'Naravāhanadattajanana, la nascita di Naravāhanadatta',
  V: 'Caturdārikā, le quattro fanciulle',
  VI: 'Madanamañcukā',
  VII: 'Ratnaprabhā',
  VIII: 'Sūryaprabha',
  IX: 'Alaṅkāravatī',
  X: 'Śaktiyaśas',
  XI: 'Velā',
  XII: 'Śaśāṅkavatī',
  XIII: 'Madirāvatī',
  XIV: 'Pañca, i cinque',
  XV: 'Mahābhiṣeka, la grande consacrazione',
  XVI: 'Suratamañjarī',
  XVII: 'Padmāvatī',
  XVIII: 'Viṣamaśīla',
});

const PROPRI = traduci([
  {
    id: 'bharata',
    nome: 'L’epopea dei Bharata',
    sommario: 'La guerra fra i cugini, dalle nascite divine dei cinque fratelli alla salita verso il cielo.',
  },
  {
    id: 'dharma',
    nome: 'Dharma, legge e origini delle cose',
    sommario:
      'Le parabole con le quali il Mahābhārata spiega la regalità, il castigo, il dono, la morte e la liberazione.',
  },
  {
    id: 'buddha',
    nome: 'Il Buddha e Ānanda',
    sommario:
      'La vita del principe degli Śākya, dal sogno dell’elefante bianco al concilio che interrogò il suo servitore.',
  },
  {
    id: 'oceano',
    nome: 'Oceano dei fiumi dei racconti',
    sommario: 'Le trecentocinquantadue storie dell’opera di Somadeva, libro per libro.',
  },
]);
/** The chapters in the order of reading, with the number of their entries. */
export const CAPITOLI = Object.entries({
  origini: 44,
  indra: 54,
  fuoco: 27,
  astri: 29,
  siva: 53,
  skanda: 11,
  visnu: 39,
  dea: 10,
  veggenti: 95,
  re: 38,
  animali: 39,
  bharata: 86,
  dharma: 65,
  buddha: 24,
  rama: 12,
  oceano: 352,
}).map(([id, numero]) => ({...[...CICLI, ...PROPRI].find(c => c.id === id), id, numero}));

/** The abbreviations of the works in which a story is found. */
export const opereDi = voce => (voce.sigle ?? '').split('; ').flatMap(x => x.split(' ')[0] || []);
/** The places written out: «Mahābhārata 3.186–188; Ṛgveda 10.129». */
export const luoghiDi = voce =>
  (voce.sigle ?? '')
    .split('; ')
    .filter(Boolean)
    .map(x => OPERE_MAPPA[x.split(' ')[0]] + x.slice(x.indexOf(' ')))
    .join('; ');
