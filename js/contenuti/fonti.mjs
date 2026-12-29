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
        'Il sūtra II.46 tratta il termine āsana. I nomi delle singole voci si trovano nel commento.',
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
        'Trattato jaina di Hemacandra. Il capitolo quarto e il suo commento conservano numerosi nomi di āsana.',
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
    titolo: 'Miti e racconti',
    presentazione:
      'Le opere dalle quali provengono i racconti, nelle traduzioni e nei testi sanscriti consultati, e gli studi che ne confrontano le versioni.',
    opere: [
      [
        'Ṛgveda',
        'intorno al 1200 a.C.',
        'La più antica raccolta di inni, letta nella traduzione di S. W. Jamison e J. P. Brereton, del 2014, e in quella di R. T. H. Griffith.',
        'https://sacred-texts.com/hin/rigveda/index.htm',
      ],
      [
        'Mahābhārata',
        'fra il IV secolo a.C. e il IV d.C.',
        'Il poema dal quale provengono Garuḍa, Ananta, Skanda, Gālava e Aṣṭāvakra, letto nella traduzione integrale di K. M. Ganguli e, per l’edizione critica, in quella di B. Debroy, del 2010–2014.',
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
      [
        'Somadeva, Kathāsaritsāgara',
        'XI secolo',
        'L’Oceano dei fiumi dei racconti, composto in versi nel Kashmir. La traduzione consultata è quella di C. H. Tawney, 1880–1884.',
        'https://www.gutenberg.org/ebooks/40588',
      ],
      [
        'W. Doniger O’Flaherty, Hindu Myths',
        '1975',
        'Settantacinque miti tradotti dal sanscrito, dal Ṛgveda ai Purāṇa, con le loro varianti.',
        null,
      ],
      [
        'W. Doniger, Śiva, l’asceta erotico',
        '1973, edizione italiana 1997',
        'Studio comparato delle versioni del ciclo di Śiva, con l’indicazione dei passi sanscriti.',
        null,
      ],
      [
        'R. Calasso, L’ardore',
        '2010',
        'Lettura dei Veda e dei Brāhmaṇa. Vi sono narrati i miti del Progenitore e del sacrificio.',
        null,
      ],
      ['R. Calasso, Ka', '1996', 'La mitologia indiana narrata per intero, da Garuḍa al Buddha.', null],
      [
        'G. Flood (a cura di), The Blackwell Companion to Hinduism',
        '2003',
        'Studi sulle tradizioni, sui testi e sui culti regionali, dai quali provengono i miti di Matsyendra e dei teyyam.',
        null,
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
]);
