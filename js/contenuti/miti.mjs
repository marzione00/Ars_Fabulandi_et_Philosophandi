// The stories from which some asanas take their names, told again from the sources.
// figure: the asanas whose cards carry the story; racconto: paragraphs; personaggi: [name, who it is]; versioni: how the
// sources differ, if it matters; nome: what is known of the name beside the posture; fonti: [text, address].
import {traduci} from '../nucleo/lingua.mjs';

const GANGULI = 'https://sacred-texts.com/hin';
const GRIFFITH = 'https://sacred-texts.com/hin/rama';

export const MITI = traduci([
  {
    figure: ['virabhadrasana-i', 'virabhadrasana-ii', 'virabhadrasana-iii'],
    titolo: 'Vīrabhadra e il sacrificio di Dakṣa',
    racconto: [
      'Nel dodicesimo libro del Mahābhārata il patriarca Dakṣa appresta sull’Himālaya un sacrificio del cavallo al quale partecipano gli dèi, con l’eccezione di Śiva, benché il saggio Dadhīci ammonisca che un rito privo di quella divinità è destinato alla rovina. Poiché Umā, sua sposa, si duole della parte che gli è negata, Śiva genera dalla propria bocca un essere armato e cinto di fiamme, Vīrabhadra, nel quale prende corpo la sua collera.',
      'Accompagnato dalla dea in forma terribile e dalle schiere nate dai pori della sua pelle, il guerriero abbatte i pali sacrificali, disperde le offerte, mette in fuga gli dèi e recide il capo del Sacrificio, rappresentato come persona. Dakṣa rende infine omaggio a Śiva, che sorge dal fuoco dell’altare e gli concede che quanto era stato preparato per il rito conservi il proprio valore, cosicché la vicenda si conclude con il riconoscimento del dio escluso.',
    ],
    personaggi: [
      ['Dakṣa', 'patriarca, celebrante del sacrificio'],
      ['Umā', 'sposa di Śiva'],
      ['Dadhīci', 'saggio che preannuncia la rovina'],
      ['Satī', 'nei Purāṇa, figlia di Dakṣa e prima sposa di Śiva'],
    ],
    versioni:
      'Il racconto è stato trasmesso in forme assai diverse. L’edizione critica del Mahābhārata colloca in appendice, come aggiunta tarda, il passo qui riassunto, che ricorre con poche differenze nel Vāyupurāṇa, e conserva nel testo quella in cui è Śiva stesso a distruggere il rito. Nel Bhāgavatapurāṇa, vicino alla narrazione oggi più diffusa, il guerriero sorge dopo la morte di Satī da una ciocca di capelli scagliata al suolo, recide il capo di Dakṣa e lo getta nel fuoco, e al corpo è poi unita la testa di un capro.',
    nome: 'Vīrabhadrāsana manca nei trattati di haṭhayoga e compare nel Novecento, con la scuola di Krishnamacharya. Una spiegazione corrente associa le tre forme a tre momenti, ossia il guerriero che emerge dal suolo, che scorge Dakṣa e che lo decapita: il primo e il terzo sono estranei al passo del Mahābhārata e provengono dalla versione dei Purāṇa, mentre l’associazione con le posizioni è moderna al pari delle posizioni stesse.',
    fonti: [
      ['Mahābhārata, XII, sezione 284, traduzione di K. M. Ganguli, 1883–1896', `${GANGULI}/m12/m12b111.htm`],
      ['Mahābhārata, XII, sezione 283, la versione priva di Vīrabhadra', `${GANGULI}/m12/m12b110.htm`],
      ['Il sacrificio di Dakṣa nel Vāyupurāṇa, traduzione di H. H. Wilson, 1840', `${GANGULI}/vp/vp043.htm`],
      [
        'Bhāgavatapurāṇa, IV, 5, traduzione di G. V. Tagare',
        'https://www.wisdomlib.org/hinduism/book/the-bhagavata-purana/d/doc1127089.html',
      ],
      [
        'Bhāgavatapurāṇa, IV, 7, traduzione di G. V. Tagare',
        'https://www.wisdomlib.org/hinduism/book/the-bhagavata-purana/d/doc1127091.html',
      ],
      [
        'Voce «Shiva Sahasranama», Wikipedia, per la collocazione del passo nell’edizione critica',
        'https://en.wikipedia.org/wiki/Shiva_Sahasranama',
      ],
      ['Voce «Virabhadrasana», Wikipedia', 'https://en.wikipedia.org/wiki/Virabhadrasana'],
    ],
  },
  {
    figure: ['garudasana'],
    titolo: 'Garuḍa e il riscatto della madre',
    racconto: [
      'Nel primo libro del Mahābhārata le due spose del veggente Kaśyapa, Kadrū e Vinatā, scommettono sul colore della coda di un cavallo divino, con il patto che la perdente divenga schiava dell’altra. Kadrū, che l’ha dichiarata nera, ordina ai serpenti suoi figli di mutarsi in crini scuri e di ricoprirla, e con l’inganno prevale. Da un uovo di Vinatā nasce intanto Garuḍa, di tale splendore che gli dèi temono il divampare di un incendio; costretto a obbedire ai serpenti, egli domanda quale sia il prezzo della libertà, e gli è richiesta l’amṛta, la bevanda dell’immortalità.',
      'Superati i guardiani, Garuḍa si impadronisce dell’amṛta e la porta con sé senza berne. Viṣṇu, che apprezza la rinuncia, gli accorda l’immortalità e un posto al di sopra del proprio, e ottiene in cambio che l’uccello divenga la sua cavalcatura e sieda sullo stendardo del suo carro. Con Indra è poi convenuto un espediente: l’amṛta è deposta sull’erba kuśa, Vinatā è dichiarata libera e, mentre i serpenti compiono le abluzioni, il dio riprende la bevanda; essi leccano allora gli steli sui quali era posata, e la loro lingua ne rimane divisa in due.',
    ],
    personaggi: [
      ['Kadrū', 'madre dei serpenti'],
      ['Vinatā', 'madre di Garuḍa'],
      ['Kaśyapa', 'veggente, sposo di entrambe'],
      ['Indra', 're degli dèi, al quale l’amṛta è restituita'],
    ],
    nome: 'Il nome è più antico della forma attuale. Nel commento allo Yogaśāstra, fra l’XI e il XII secolo, Hemacandra menziona il modo di sedere del garuḍa fra quelli che si apprendono osservando gli animali, senza descriverlo; la Gheraṇḍasaṃhitā, nel XVIII, chiama Garuḍāsana una posizione seduta, con gambe e cosce premute al suolo e le mani sulle ginocchia; lo Śrītattvanidhi, nel XIX, un equilibrio su una gamba prossimo a Vṛkṣāsana. L’intreccio di braccia e gambe oggi associato al nome è documentato nel Novecento, fra l’altro in Light on Yoga.',
    fonti: [
      ['Mahābhārata, I, sezione 20, la scommessa, traduzione di K. M. Ganguli', `${GANGULI}/m01/m01021.htm`],
      ['Mahābhārata, I, sezione 23, la nascita', `${GANGULI}/m01/m01024.htm`],
      ['Mahābhārata, I, sezione 27, il prezzo della libertà', `${GANGULI}/m01/m01028.htm`],
      ['Mahābhārata, I, sezione 33, il patto con Viṣṇu', `${GANGULI}/m01/m01034.htm`],
      ['Mahābhārata, I, sezione 34, il riscatto', 'https://www.sacred-texts.com/hin/m01/m01035.htm'],
      [
        'J. Mallinson, M. Singleton, Roots of Yoga, 2017, passo 3.5, per il commento di Hemacandra',
        'https://www.penguin.co.uk/books/254332/roots-of-yoga-by-james-mallinson-mark-singleton/9780241253045',
      ],
      ['Voce «Garudasana», Wikipedia', 'https://en.wikipedia.org/wiki/Garudasana'],
    ],
  },
  {
    figure: ['hanumanasana'],
    titolo: 'Il balzo di Hanumān',
    racconto: [
      'Il quinto libro del Rāmāyaṇa si apre con l’impresa alla quale la posizione deve il nome. Sītā, sposa di Rāma, è prigioniera a Laṅkā, e Hanumān, figlio del Vento, si dispone a varcare l’oceano per ritrovarla. Dal monte Mahendra, dopo avere reso omaggio al Sole, a Indra, al Vento e a Brahmā, egli annuncia ai compagni che raggiungerà la città di Rāvaṇa e che, qualora Sītā ne sia assente, estenderà la ricerca fino al cielo.',
      'Tre incontri mettono alla prova il volo. Al monte Maināka, emerso dalle acque per offrirgli riposo, l’eroe concede il solo tocco della mano, dichiarando di non potersi trattenere; a Surasā, che gli impone di passare per la sua bocca, risponde accrescendo la propria statura e riducendola poi d’improvviso, così da entrarvi e uscirne illeso; Siṃhikā, che lo arresta afferrandone l’ombra, è vinta dall’interno. Raggiunta l’altra riva, egli scorge Laṅkā, splendente sulla montagna come una corona.',
    ],
    personaggi: [
      ['Sītā', 'sposa di Rāma, rapita da Rāvaṇa'],
      ['Rāvaṇa', 'signore di Laṅkā'],
      ['Maināka', 'monte sommerso nell’oceano'],
      ['Surasā', 'madre dei serpenti'],
      ['Siṃhikā', 'demone che afferra le ombre'],
    ],
    nome: 'Il poema descrive con precisione il corpo che si prepara al salto: Hanumān preme le braccia contro il monte, contrae la vita, ritrae i piedi, abbassa il collo e le spalle e trattiene il respiro. È la figura di un corpo raccolto, opposta alla spaccata, nella quale le gambe divaricate evocano la distanza fra le due rive. Hanumānāsana manca nei trattati medievali ed è attestata nel Novecento, a partire dalla scuola di Krishnamacharya, cosicché l’immagine appartiene agli interpreti moderni della posizione.',
    fonti: [
      ['Rāmāyaṇa, V, canto 1, traduzione di R. T. H. Griffith, 1870–1874', `${GRIFFITH}/ry344.htm`],
      [
        'Rāmāyaṇa, V, 1, 35–38, testo sanscrito con versione inglese, per la postura che precede il salto',
        'https://sanskritdocuments.org/sites/valmikiramayan/sundara/sarga1/sundarasans1.htm',
      ],
      ['Voce «Hanumanasana», Wikipedia', 'https://en.wikipedia.org/wiki/Hanumanasana'],
    ],
  },
  {
    figure: ['visvamitrasana'],
    titolo: 'Viśvāmitra, da re a veggente',
    racconto: [
      'Nel primo libro del Rāmāyaṇa il re Viśvāmitra, ospite del veggente Vasiṣṭha, desidera la vacca che esaudisce ogni richiesta e, di fronte al rifiuto, tenta di sottrarla con la forza. Gli eserciti generati dall’animale annientano il suo, e le armi divine ottenute da Śiva mediante l’ascesi sono assorbite a una a una dal bastone di Vasiṣṭha. Il re ne conclude che la forza dei guerrieri è inferiore a quella dei brahmani, e si propone di conquistare tale condizione con la sola disciplina.',
      'Il percorso dura migliaia di anni ed è segnato da ricadute: la ninfa Menakā lo distoglie per dieci anni dall’ascesi, e la collera contro Rambhā, che Indra gli ha inviato e che egli muta in pietra, consuma il merito accumulato. Viśvāmitra si impone allora il silenzio e il dominio del respiro; quando, dopo mille anni, Indra travestito da brahmano gli chiede il pasto appena preparato, glielo cede senza una parola. Brahmā gli riconosce infine il rango desiderato, e Vasiṣṭha, l’antico avversario, lo conferma e lo accoglie come amico.',
    ],
    personaggi: [
      ['Vasiṣṭha', 'veggente, custode della vacca'],
      ['Menakā e Rambhā', 'ninfe celesti'],
      ['Indra', 're degli dèi, che mette alla prova l’asceta'],
      ['Brahmā', 'dio creatore'],
    ],
    nome: 'Viśvāmitrāsana è descritta in Light on Yoga, nel 1966, e gli elenchi consultati tacciono sull’epoca precedente. In opere meno recenti della scuola Ashtanga i nomi di Viśvāmitrāsana e di Vasiṣṭhāsana risultano spesso scambiati, circostanza che rivela il carattere convenzionale del legame fra la forma e il personaggio: le due posizioni hanno in comune l’appoggio su una mano, e l’attribuzione dell’una o dell’altra ai due antichi rivali è dipesa dall’uso delle scuole.',
    fonti: [
      ['Rāmāyaṇa, I, canto 53, la richiesta, traduzione di R. T. H. Griffith, 1870–1874', `${GRIFFITH}/ry053.htm`],
      ['Rāmāyaṇa, I, canto 55, la battaglia', `${GRIFFITH}/ry055.htm`],
      ['Rāmāyaṇa, I, canto 56, il voto', `${GRIFFITH}/ry056.htm`],
      ['Rāmāyaṇa, I, canto 63, Menakā', `${GRIFFITH}/ry063.htm`],
      ['Rāmāyaṇa, I, canto 64, Rambhā', `${GRIFFITH}/ry064.htm`],
      ['Rāmāyaṇa, I, canto 65, il riconoscimento', `${GRIFFITH}/ry065.htm`],
      [
        'R. Steiner, «Viśvāmitrāsana», AshtangaYoga.info, per lo scambio dei nomi',
        'https://ayi.info/ashtanga-yoga/3-serie-sthira-bhaga/vishvamitrasana-ronald-1',
      ],
    ],
  },
  {
    figure: ['astavakrasana'],
    titolo: 'Aṣṭāvakra e la disputa sui numeri',
    racconto: [
      'Il terzo libro del Mahābhārata narra di un bambino che, ancora nel grembo materno, corregge il padre Kahoḍa intento a recitare le scritture; questi, offeso davanti ai discepoli, lo condanna a nascere storto in otto parti del corpo, e da ciò deriva il nome, composto di aṣṭa, «otto», e vakra, «curvo». Recatosi alla corte del re Janaka in cerca di ricchezze, Kahoḍa è vinto in una disputa dal dotto Vandin e sommerso nelle acque, sorte comune a tutti gli sconfitti.',
      'A dodici anni Aṣṭāvakra apprende la verità e raggiunge la corte per sfidare il vincitore del padre. La disputa segue la successione dei numeri interi: Vandin enumera ciò che nel mondo è uno, il ragazzo ciò che è due, e così di seguito, al primo i dispari e al secondo i pari, finché Vandin si arresta a metà della strofa sul tredici e l’avversario la completa. I sapienti sommersi, inviati in realtà a un sacrificio del dio Varuṇa, fanno ritorno, e con essi Kahoḍa, il quale invita il figlio a immergersi in un fiume: le acque ne raddrizzano le membra e prendono da quel giorno il nome di Samaṅgā.',
    ],
    personaggi: [
      ['Kahoḍa', 'padre di Aṣṭāvakra'],
      ['Vandin', 'dotto della corte, figlio di Varuṇa'],
      ['Janaka', 're che presiede la disputa'],
      ['Varuṇa', 'dio delle acque'],
    ],
    nome: 'La forma risulta documentata prima del nome: un equilibrio corrispondente figura nella Vyāyāma Dīpikā, manuale di ginnastica del 1896, e secondo Norman Sjoman sarebbe passato da opere di tale genere alla scuola di Mysore, mentre il nome è attestato in Light on Yoga, nel 1966. Il richiamo al sapiente si fonda sulle membra piegate, tratto dal quale il racconto si allontana nella conclusione, quando le membra di Aṣṭāvakra sono infine raddrizzate.',
    fonti: [
      ['Mahābhārata, III, sezione 132, la maledizione, traduzione di K. M. Ganguli', `${GANGULI}/m03/m03132.htm`],
      ['Mahābhārata, III, sezione 134, la disputa', `${GANGULI}/m03/m03134.htm`],
      ['Voce «Astavakrasana», Wikipedia, con rinvio a N. E. Sjoman', 'https://en.wikipedia.org/wiki/Astavakrasana'],
    ],
  },
]);

/** The story of an asana, or nothing. */
export const mito = k => MITI.find(m => m.figure.includes(k));
