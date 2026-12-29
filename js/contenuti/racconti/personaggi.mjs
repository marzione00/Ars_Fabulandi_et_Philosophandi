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
  andhaka: {nome: 'Andhaka', chi: 'Il Cieco, asura nato quando gli occhi di Śiva erano chiusi.'},
  jalandhara: {nome: 'Jalandhara', chi: 'Asura nato dal fuoco di Śiva caduto nell’oceano.'},
  mohini: {nome: 'Mohinī', chi: 'L’Incantatrice, forma femminile assunta da Viṣṇu per ingannare gli asura.'},
  narada: {nome: 'Nārada', chi: 'Veggente che passa da un mondo all’altro e vi porta notizie, domande e desideri.'},
  krsna: {nome: 'Kṛṣṇa', chi: 'Discesa di Viṣṇu, auriga di Arjuna nella guerra del Mahābhārata.'},
  arjuna: {nome: 'Arjuna', chi: 'Guerriero dei Pāṇḍava, che in una vita anteriore fu l’asceta Nara.'},
  asvatthaman: {
    nome: 'Aśvatthāman',
    chi: 'Figlio di Droṇa, il maestro d’armi, che compie la strage notturna del Mahābhārata.',
  },
  bhisma: {nome: 'Bhīṣma', chi: 'Figlio della Gaṅgā, che rinunciò al regno e alla discendenza per amore del padre.'},
  buddha: {nome: 'Buddha', chi: 'Siddhārtha Gautama, principe degli Śākya, che divenne il Risvegliato.'},
  vyasa: {nome: 'Vyāsa', chi: 'Veggente, autore e personaggio del Mahābhārata.'},
  ganga: {nome: 'Gaṅgā', chi: 'Fiume del cielo e della terra, che scorre fra i capelli di Śiva.'},
  himalaya: {nome: 'Himālaya', chi: 'Re dei monti, padre di Pārvatī.'},
  mena: {nome: 'Menā', chi: 'Sposa dell’Himālaya e madre di Pārvatī, che avrebbe voluto un altro genero.'},
  skanda: {nome: 'Skanda', chi: 'Il fanciullo con sei teste, comandante degli dèi, detto anche Kārttikeya e Kumāra.'},
  ganesa: {
    nome: 'Gaṇeśa',
    chi: 'Dio con la testa di elefante, signore degli ostacoli e degli inizi, figlio di Pārvatī.',
  },
  agni: {nome: 'Agni', chi: 'Dio del fuoco, che porta agli dèi le offerte del sacrificio.'},
  marut: {nome: 'Marut', chi: 'Schiere della tempesta, figli di Rudra e di Pṛśni.'},
  taraka: {nome: 'Tāraka', chi: 'Asura che solo un figlio di Śiva poteva uccidere.'},
  dea: {
    nome: 'Durgā',
    chi: 'La Dea guerriera, nata dall’ardore di tutti gli dèi; in altri racconti è una forma di Pārvatī.',
  },
  mahisa: {nome: 'Mahiṣa', chi: 'Asura dalla forma di bufalo, che scacciò gli dèi dal cielo.'},
  prajapati: {
    nome: 'Prajāpati',
    chi: 'Il Progenitore dei Brāhmaṇa, che genera le creature e in esse si disperde; in seguito il suo posto spetta a Brahmā.',
  },
  aurora: {nome: 'Aurora', chi: 'Uṣas, che si mostra ogni mattina a oriente; sorella della Notte.'},
  aditi: {nome: 'Aditi', chi: 'L’Illimitata, l’Innocenza, madre degli dèi.'},
  brhaspati: {nome: 'Bṛhaspati', chi: 'Sacerdote degli dèi, signore delle formule.'},
  sandhya: {nome: 'Sandhyā', chi: 'Il Crepuscolo, figlia di Brahmā.'},
  arundhati: {nome: 'Arundhatī', chi: 'Sposa di Vasiṣṭha, la più fedele fra le mogli dei Sette Veggenti.'},
  morte: {nome: 'Morte', chi: 'La fanciulla che Brahmā incaricò di porre un termine alle vite.'},
  zeus: {nome: 'Zeus', chi: 'Re degli dèi greci, figlio di Crono e di Rea. I Romani lo chiamano Giove.'},
  prometeo: {nome: 'Prometeo', chi: 'Titano che rubò il fuoco per gli uomini, padre di Deucalione.'},
});
