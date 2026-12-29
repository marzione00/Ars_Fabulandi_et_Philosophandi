// The characters who return in more than one tale, by the key that the index uses. Those of a single tale are named
// beside it and are found by the search.
import {traduci} from '../../nucleo/lingua.mjs';

/** Name and who the character is, whatever the tale. */
export const PERSONAGGI = traduci({
  siva: {
    nome: 'Śiva',
    chi: 'Dio dell’ascesi e della distruzione, che i Veda chiamano Rudra; sposo di Satī e di Pārvatī.',
  },
  parvati: {
    nome: 'Pārvatī',
    chi: 'Figlia del monte Himālaya e sposa di Śiva, detta anche Umā e Gaurī; in lei è rinata Satī.',
  },
  sati: {nome: 'Satī', chi: 'Figlia di Dakṣa e prima sposa di Śiva.'},
  brahma: {
    nome: 'Brahmā',
    chi: 'Dio creatore, al quale asceti e asura strappano i doni che mettono in pericolo il mondo.',
  },
  visnu: {
    nome: 'Viṣṇu',
    chi: 'Dio che conserva l’ordine del mondo e discende sulla terra per ristabilirlo; è detto anche Nārāyaṇa.',
  },
  indra: {
    nome: 'Indra',
    chi: 'Re degli dèi, armato della folgore, timoroso di quanti accrescono con l’ascesi la propria potenza.',
  },
  kama: {nome: 'Kāma', chi: 'Dio del desiderio, armato di un arco e di cinque frecce di fiori.'},
  rati: {nome: 'Rati', chi: 'La Voluttà, sposa di Kāma.'},
  daksa: {nome: 'Dakṣa', chi: 'Signore delle creature, padre di Satī e delle ventisette spose della luna.'},
  durvasas: {nome: 'Durvāsas', chi: 'Veggente irascibile, considerato una parte di Śiva.'},
  kasyapa: {nome: 'Kaśyapa', chi: 'Veggente, progenitore degli dèi, degli asura e di gran parte dei viventi.'},
  garuda: {nome: 'Garuḍa', chi: 'Re degli uccelli, cavalcatura di Viṣṇu.'},
  ananta: {
    nome: 'Ananta',
    chi: 'Il serpente infinito, detto anche Śeṣa e Ādiśeṣa, che sorregge la terra e sul quale riposa Viṣṇu.',
  },
  vasistha: {nome: 'Vasiṣṭha', chi: 'Uno dei sette veggenti, custode della vacca dei desideri.'},
  visvamitra: {nome: 'Viśvāmitra', chi: 'Re divenuto veggente per forza di ascesi.'},
  rama: {nome: 'Rāma', chi: 'Principe di Ayodhyā, protagonista del Rāmāyaṇa.'},
  sita: {nome: 'Sītā', chi: 'Sposa di Rāma, prigioniera a Laṅkā.'},
  hanuman: {nome: 'Hanumān', chi: 'Figlio del Vento, consigliere e messaggero delle scimmie.'},
  matsyendra: {nome: 'Matsyendra', chi: 'Primo maestro umano dei nātha, istruito nel ventre di un pesce.'},
  nandin: {nome: 'Nandin', chi: 'Custode della soglia di Śiva.'},
  oceano: {nome: 'Oceano', chi: 'Signore delle acque, che parla agli dèi in aspetto umano.'},
});
