// When each asana is first attested, read from the attestations of the cards. Techniques of the breath and salutations are left out.
import {REP, SCHEDE} from '../nucleo/repertorio.mjs';
import {traduci} from '../nucleo/lingua.mjs';

// The periods, from the oldest. sigle: the abbreviations of the sources that belong to them, as in SIGLE; parole: the words
// that the attestation uses in the place of a source. Of two periods named in the same attestation the first in this list counts.
export const EPOCHE = traduci([
  {id: 'iv', quando: 'IV–V secolo', opere: 'Pātañjalayogaśāstra', sigle: ['PYŚ']},
  {id: 'vi', quando: 'V–VI secolo', opere: 'Niśvāsatattvasaṃhitā', sigle: ['NTS']},
  {id: 'x', quando: 'X secolo', opere: 'Vimānārcanākalpa', sigle: ['V']},
  {id: 'xii', quando: 'XI–XII secolo', opere: 'Yogaśāstra di Hemacandra, con il commento', sigle: ['YŚ']},
  {
    id: 'xiii',
    quando: 'XIII secolo',
    opere: 'Vasiṣṭhasaṃhitā, Gorakṣaśataka, Vivekamārtaṇḍa',
    sigle: ['VS', 'GŚ', 'VM'],
  },
  {id: 'xiv', quando: 'XIV secolo', opere: 'Śivasaṃhitā', sigle: ['ŚS']},
  {id: 'xv', quando: 'XV secolo', opere: 'Haṭhapradīpikā, Ḥawż al-ḥayāt', sigle: ['HYP', 'ḤH']},
  {id: 'xvi', quando: 'XVI secolo', opere: 'Baḥr al-ḥayāt', sigle: ['BH']},
  {id: 'xvii', quando: 'XVII secolo', opere: 'Haṭharatnāvalī', sigle: ['HR']},
  {id: 'xviii', quando: 'XVIII secolo', opere: 'Gheraṇḍasaṃhitā, Haṭhābhyāsapaddhati', sigle: ['GhS', 'HAP']},
  {id: 'xix', quando: 'XIX secolo', opere: 'Śrītattvanidhi', sigle: ['ŚT']},
  {
    id: 'mysore',
    quando: 'dagli anni Trenta',
    opere: 'scuola di T. Krishnamacharya, a Mysore',
    sigle: ['TK'],
    moderna: true,
  },
  {
    id: 'iyengar',
    quando: '1966',
    opere: 'Light on Yoga di B. K. S. Iyengar',
    sigle: ['LoY'],
    moderna: true,
  },
  {
    id: 'xx',
    quando: 'XX e XXI secolo',
    opere: 'posizioni recenti, prive di una data più precisa',
    sigle: [],
    parole: /XXI? secolo/,
    moderna: true,
  },
  {
    id: 'discussa',
    quando: 'data discussa',
    opere: 'Darśana Upaniṣad, Ahirbudhnya Saṃhitā',
    sigle: ['DU', 'AS'],
    fuori: true,
  },
  {id: 'assente', quando: 'nessuna fonte', opere: 'assenti dagli elenchi consultati', sigle: [], fuori: true},
]);
const DIVERSA = /altra forma|forma affine|solo nome|altro nome|^nome del/;
const parola = s => new RegExp(`(?<![\\p{L}])${s}(?![\\p{L}])`, 'u');

/** The period of an attestation and whether the source gives another shape, or the name alone. */
export function collocazione(attestazione = '') {
  const parti = attestazione.split(';').map(x => x.trim());
  for (const e of EPOCHE) {
    const parte = parti.find(x => e.sigle.some(s => parola(s).test(x)) || e.parole?.test(x));
    if (parte) return {epoca: e.id, diversa: DIVERSA.test(parte)};
  }
  return {epoca: 'assente', diversa: false};
}

/** The groups of the drawing, by family: standing, seated, all the others. */
export const GRUPPO = f => (f < 2 ? 0 : f === 2 ? 1 : 2);
export const GRUPPI_CRONOLOGIA = traduci(['In piedi e in equilibrio', 'Sedute e loto', 'Tutte le altre']);
/** Every period in which some asana is first attested: [{...epoca, asana: [{k, gruppo, diversa}]}]. */
export function cronologia() {
  const v = new Map(EPOCHE.map(e => [e.id, {...e, asana: []}]));
  for (const a of REP) {
    if (a.f > 10) continue;
    const {epoca, diversa} = collocazione(SCHEDE[a.k].fonti);
    v.get(epoca).asana.push({k: a.k, gruppo: GRUPPO(a.f), diversa});
  }
  return [...v.values()].filter(e => e.asana.length);
}
