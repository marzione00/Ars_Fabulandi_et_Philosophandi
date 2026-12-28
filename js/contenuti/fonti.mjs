// Texts and sources. Each work: [title, date or kind, what it is used for, address or null].
import {traduci} from '../nucleo/lingua.mjs';

export const FONTI = traduci([
  {
    titolo: 'Testi premoderni',
    presentazione:
      'Le opere in cui le āsana sono nominate o descritte, in sanscrito salvo diversa indicazione, con il rinvio, quando esiste, a un’edizione o a una traduzione consultabile.',
    opere: [
      [
        'Yogasūtra di Patañjali',
        'primi secoli d.C.',
        'Definisce l’āsana come posizione stabile e comoda (II, 46), senza nominarne alcuna; il commento che accompagna i sūtra elenca dodici sedute.',
        null,
      ],
      [
        'Niśvāsatattvasaṃhitā',
        'V o VI secolo',
        'Fra i più antichi tantra conservati, nomina otto sedute per la meditazione, una delle quali è detta mezza luna.',
        null,
      ],
      [
        'Vimānārcanākalpa',
        'X secolo',
        'La più antica attestazione finora individuata di una posizione diversa dalla seduta, Mayūrāsana.',
        null,
      ],
      [
        'Yogaśāstra di Hemacandra',
        'XI o XII secolo',
        'Il trattato jaina che descrive l’accosciata, il mezzo loto e una verticale sulla testa.',
        null,
      ],
      ['Vasiṣṭhasaṃhitā', 'XIII secolo', 'Dieci āsana, fra cui il pavone e il gallo.', null],
      [
        'Gorakṣaśataka',
        'XIII secolo',
        'La più antica fonte registrata per Siddhāsana, e una delle prime che insegnano i tre bandha.',
        null,
      ],
      ['Vivekamārtaṇḍa', 'XIII secolo', 'Fra le più antiche attestazioni di Viparīta Karaṇī.', null],
      [
        'Śivasaṃhitā',
        'XIV secolo',
        'Quattro āsana e dieci mudrā. Edizione critica e traduzione inglese di J. Mallinson, YogaVidya, 2007.',
        null,
      ],
      [
        'Haṭhapradīpikā',
        'XV secolo',
        'Quindici āsana nel primo capitolo, i bandha nel terzo. L’edizione critica in rete delle università di Oxford e Marburgo si fonda su oltre duecento manoscritti e comprende la traduzione inglese.',
        'https://yoga.ames.ox.ac.uk/hp/',
      ],
      [
        'Ḥawż al-ḥayāt',
        'XV secolo',
        'Versione araba di un’opera indiana perduta, l’Amṛtakuṇḍa, dalla quale deriva il Baḥr al-ḥayāt.',
        null,
      ],
      [
        'Baḥr al-ḥayāt',
        'XVI secolo',
        'Trattato persiano di Muḥammad Ghawth, maestro sufi, composto intorno al 1550, che dedica alle posizioni il quarto capitolo. Traduzione inglese di C. W. Ernst, Smithsonian Institution.',
        'https://asia.si.edu/?p=8389',
      ],
      ['Haṭharatnāvalī', 'XVII secolo', 'Elenco di ottantaquattro āsana.', null],
      [
        'Gheraṇḍasaṃhitā',
        'XVIII secolo',
        'Trentadue āsana. Traduzione di S. C. Vasu, 1895, nella Biblioteca universitaria di Heidelberg.',
        'https://digi.ub.uni-heidelberg.de/diglit/vasu1895',
      ],
      [
        'Haṭhābhyāsapaddhati',
        'XVIII secolo',
        'Centododici āsana, molte assenti dagli altri trattati. Edizione e traduzione di Mallinson, Birch e Singleton, EFEO e IFP, 2025.',
        'https://publications.efeo.fr/en/livres/1031_a-manual-on-the-practice-of-hat-hayoga',
      ],
      [
        'Śrītattvanidhi',
        'XIX secolo',
        'Raccolta illustrata compilata alla corte di Mysore, anello di congiunzione fra il repertorio antico e quello moderno.',
        null,
      ],
    ],
  },
  {
    titolo: 'Epica e Purāṇa',
    presentazione:
      'Le opere dalle quali sono tratti i racconti legati ai nomi delle posizioni, nelle traduzioni di pubblico dominio e nei testi sanscriti consultati.',
    opere: [
      [
        'Mahābhārata',
        'fra il IV secolo a.C. e il IV d.C.',
        'Il poema dal quale provengono Garuḍa, Ananta, Skanda, Gālava e Aṣṭāvakra, letto nella traduzione integrale di K. M. Ganguli.',
        'https://www.gutenberg.org/ebooks/15474',
      ],
      [
        'Rāmāyaṇa',
        'in più fasi, fino al III secolo d.C.',
        'Il poema di Hanumān e di Viśvāmitra, letto nelle traduzioni di R. T. H. Griffith e di M. N. Dutt.',
        'https://www.gutenberg.org/ebooks/24869',
      ],
      [
        'Viṣṇupurāṇa, Bhāgavatapurāṇa, Kūrmapurāṇa, Agnipurāṇa',
        'in gran parte primo millennio d.C.',
        'Le raccolte che narrano di Durvāsas, Vasiṣṭha, Virañci, Bhairava e Marīci, lette nei testi sanscriti dell’archivio GRETIL.',
        'https://gretil.sub.uni-goettingen.de/gretil.html',
      ],
    ],
  },
  {
    titolo: 'Studi',
    presentazione: 'Ricerche accademiche sulla storia dello yoga fisico.',
    opere: [
      [
        'The Haṭha Yoga Project',
        '2015–2020',
        'Progetto del Consiglio europeo della ricerca: edizioni critiche e traduzioni di dieci testi sanscriti, film, archivio fotografico.',
        'https://yoga.ames.ox.ac.uk/hyp/',
      ],
      [
        'J. Birch, The Amaraugha and Amaraughaprabodha of Gorakṣanātha',
        '2024',
        'La formazione di haṭhayoga e rājayoga e le fonti della Haṭhapradīpikā.',
        'https://eprints.soas.ac.uk/41298',
      ],
      [
        'J. Mallinson, M. Singleton, Roots of Yoga',
        '2017',
        'Antologia di testi tradotti e commentati, ordinata per temi. Il terzo capitolo, dedicato all’āsana, è la fonte principale delle attestazioni e delle datazioni riportate nelle schede.',
        'https://www.penguin.co.uk/books/254332/roots-of-yoga-by-james-mallinson-mark-singleton/9780241253045',
      ],
      [
        'M. Singleton, Yoga Body',
        '2010',
        'L’origine novecentesca della maggior parte delle posizioni in piedi.',
        'https://global.oup.com/academic/product/yoga-body-9780195395341',
      ],
    ],
  },
  {
    titolo: 'Manuali e scuole',
    presentazione:
      'Testi di maestri moderni e siti di insegnamento, che documentano una tradizione dal suo interno e che per la ricostruzione storica devono essere confrontati con gli studi.',
    opere: [
      [
        'T. Krishnamacharya, Yoga Makaranda',
        'anni Trenta',
        'Il manuale della scuola di Mysore da cui discendono Ashtanga e Iyengar.',
        'https://terebess.hu/english/Yoga-Makaranda.pdf',
      ],
      [
        'T. Krishnamacharya, Yogāsanagaḷu',
        '1941',
        'Il secondo manuale, con una tavola delle āsana in tre gruppi di difficoltà crescente.',
        'https://grimmly1997.blogspot.com/p/yogasanagalu-translation-project.html',
      ],
      ['Theos Bernard, Hatha Yoga', '1944', 'Il resoconto illustrato di un praticante occidentale.', null],
      [
        'B. K. S. Iyengar, Light on Yoga',
        '1966',
        'Il repertorio illustrato che ha stabilito nomi e forme per il pubblico internazionale.',
        null,
      ],
      [
        'B. K. S. Iyengar, Light on the Yoga Sūtras of Patañjali',
        '1993',
        'Commento agli Yogasūtra, che estende la definizione dell’āsana all’intero repertorio.',
        null,
      ],
      [
        'AshtangaYoga.info',
        'sito',
        'Conteggio dei vinyāsa della prima e della seconda serie, usato per le sezioni «Ingresso e uscita».',
        'https://www.ashtangayoga.info/practice/traditional-practice-series',
      ],
      [
        'Common Yoga Protocol',
        'ministero indiano AYUSH',
        'Protocollo ufficiale della Giornata internazionale dello yoga, curato dal Morarji Desai National Institute of Yoga.',
        'https://www.mea.gov.in/images/pdf/common-yoga-protocol-english.pdf',
      ],
      [
        'Scuola di Bihar, Sūrya e Candra Namaskāra',
        'manuali della scuola',
        'La forma in dodici passi, qui secondo la descrizione di uno studio in PubMed Central.',
        'https://pmc.ncbi.nlm.nih.gov/articles/PMC8814407/',
      ],
    ],
  },
  {
    titolo: 'Elenchi di riferimento',
    presentazione: 'Compilazioni utili per un primo orientamento, da verificare sulle opere citate.',
    opere: [
      [
        'Voce «List of asanas», Wikipedia',
        'elenco',
        'Primo repertorio delle attestazioni riportate nelle schede, in seguito corrette e integrate sulla base di Roots of Yoga, della Gheraṇḍasaṃhitā e della Haṭhapradīpikā.',
        'https://en.wikipedia.org/wiki/List_of_asanas',
      ],
      [
        'Elenchi delle serie, «Ashtanga Vinyasa Krama Yoga at Home»',
        'diario di pratica',
        'Ordine delle āsana nella serie intermedia.',
        'https://grimmly1997.blogspot.com/2012/12/lists-lists-and-more-lists-plus-tan.html',
      ],
    ],
  },
  {
    titolo: 'Letture',
    presentazione:
      'Le opere da cui sono tratti i dati e i metodi delle quattro letture, il cui accostamento con le āsana è una scelta di questo sito.',
    opere: [
      [
        'D. A. Winter, Biomechanics and Motor Control of Human Movement',
        '2009',
        'Le masse e i baricentri dei segmenti corporei, il pendolo inverso, il lavoro e l’energia nel movimento.',
        'https://onlinelibrary.wiley.com/book/10.1002/9780470549148',
      ],
      [
        'M. L. Latash, V. M. Zatsiorsky, Biomechanics and Motor Control',
        '2016',
        'Il significato di termini quali rigidezza, lavoro, tono e postura, con i limiti dei modelli meccanici del corpo.',
        'https://shop.elsevier.com/books/biomechanics-and-motor-control/latash/978-0-12-800384-8',
      ],
      [
        'Regole per le anse a forcina',
        'banca dati',
        'Il numero minimo di tre basi per l’ansa. Nearest Neighbor Database, Università di Rochester.',
        'https://rna.urmc.rochester.edu/NNDB/rna_1999/rna_1999_hairpin_loops.html',
      ],
      [
        'Durbin e altri, Biological Sequence Analysis',
        'manuale',
        'L’algoritmo di Nussinov, nel capitolo sull’RNA.',
        'https://www.cl.cam.ac.uk/teaching/2324/Bioinfo/papers/RNApredictionDurbin.pdf',
      ],
      [
        'P. Selinger, R. Zach, derivazioni in stile Fitch',
        'documentazione',
        'La forma a righe numerate, con ipotesi e giustificazioni.',
        'https://ctan.csail.mit.edu/macros/latex/contrib/fitch/fitchdoc.pdf',
      ],
    ],
  },
  {
    titolo: 'Sicurezza',
    presentazione: 'Le ricerche su cui si fondano le indicazioni di prudenza riportate nelle schede.',
    opere: [
      [
        'Cramer, Krucoff, Dobos, «Adverse Events Associated with Yoga»',
        '2013',
        'Rassegna di settantasei casi clinici.',
        'https://pmc.ncbi.nlm.nih.gov/articles/PMC3797727/',
      ],
      [
        'Cramer e altri, «The Safety of Yoga»',
        '2015',
        'Rassegna di studi controllati.',
        'https://doi.org/10.1093/aje/kwv071',
      ],
      [
        'Indagine fra praticanti, BMC Complementary and Alternative Medicine',
        '2019',
        'Effetti avversi riferiti da chi pratica.',
        'https://doi.org/10.1186/s12906-019-2612-7',
      ],
    ],
  },
]);
