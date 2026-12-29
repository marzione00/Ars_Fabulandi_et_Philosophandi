// The traditions, by part of the entry page. Each has a symbol, drawn by tools/simboli.py, and the words with which its
// own texts begin the world: these are shown beside it. A tradition without tales is announced, and has no page.
import {traduci} from '../nucleo/lingua.mjs';

export const PARTI = traduci([
  {
    nome: 'Percorsi',
    tradizioni: [
      {
        id: 'confronti',
        nome: 'Confronti',
        uso: 'Lo stesso problema, a grande distanza.',
        testo:
          'Due testi lontani si somigliano per un’eredità comune, per un viaggio lungo le strade dei mercanti e dei monaci, oppure perché una domanda si ripresenta uguale. I primi nove saggi accostano un passo sanscrito o pāli a un problema delle scienze moderne.',
        inizio: ['πότερον ὑμῖν μῦθον λέγων ἐπιδείξω ἢ λόγῳ διεξελθών;'],
        senso: 'Devo esporvelo raccontando un mito, o percorrendolo con un ragionamento?',
        luogo: 'Platone, Protagora, 320c',
        aperta: true,
      },
    ],
  },
  {
    nome: 'Asia',
    tradizioni: [
      {
        id: 'india',
        nome: 'India',
        uso: 'Racconti, scuole filosofiche, yoga.',
        testo:
          'I Veda si interrogano sul nome di un dio, e i Purāṇa rispondono con un intero popolo di figure. Fra gli uni e gli altri si trovano i Brāhmaṇa, le Upaniṣad, i due poemi e le scuole filosofiche, una delle quali è lo yoga.',
        inizio: ['nāsad āsīn no sad āsīt tadānīṃ', 'nāsīd rajo no vyomā paro yat'],
        senso: 'Non vi era il non essere, allora, né l’essere; non vi era l’aria, né il cielo al di là.',
        luogo: 'Ṛgveda, X, 129, 1',
        aperta: true,
      },
      {
        id: 'oriente',
        nome: 'Vicino Oriente antico',
        uso: 'Babilonia, Sumer, gli Ittiti.',
        testo:
          'Le acque dolci e le acque amare si mescolavano, e nulla aveva ancora un nome. Da un mostro diviso in due vennero il cielo e la terra.',
      },
      {
        id: 'cina',
        nome: 'Cina',
        uso: 'Hundun, Pangu, Nüwa, Zhuangzi.',
        testo:
          'Il sovrano del centro era privo di volto, e riceveva gli ospiti con grande cortesia. Per gratitudine essi vollero praticargli le aperture che gli mancavano.',
      },
      {
        id: 'giappone',
        nome: 'Giappone',
        uso: 'Le cronache dell’età degli dèi.',
        testo: 'La terra galleggiava come una medusa, e due dèi, dal ponte del cielo, calarono una lancia.',
      },
    ],
  },
  {
    nome: 'Europa',
    tradizioni: [
      {
        id: 'grecia',
        nome: 'Grecia e Roma',
        uso: 'Esiodo, Ovidio, i miti di Platone.',
        testo:
          'In greco mŷthos e lógos furono a lungo la stessa cosa, un discorso. Platone li distinse, e continuò a servirsi di entrambi: nei suoi dialoghi il ragionamento giunge fino a un certo punto, e lì qualcuno comincia a raccontare.',
        inizio: ['ἤτοι μὲν πρώτιστα Χάος γένετ’, αὐτὰρ ἔπειτα', 'Γαῖ’ εὐρύστερνος'],
        senso: 'Per primo venne il Caos, e dopo di lui la Terra dal largo petto.',
        luogo: 'Esiodo, Teogonia, 116–117',
        aperta: true,
      },
      {
        id: 'nord',
        nome: 'Nord',
        uso: 'Le due Edda.',
        testo:
          'Vi era un vuoto, fra il gelo e il fuoco. Dove la brina incontrò il caldo cominciò a gocciolare, e le gocce presero la figura di un gigante.',
      },
    ],
  },
]);
export const TRADIZIONI = PARTI.flatMap(p => p.tradizioni);
