// The index of the tales, in the order in which each cycle is to be read. An entry holds what the lists show; the text
// is in racconti/<cycle>.mjs and is loaded when its page is opened. The tales that explain the name of an asana are
// already in contenuti/miti.mjs, from which title, text and asanas are taken: here they have no title.
//   id          the address of the page, #mito-<id>            ciclo   a key of CICLI
//   raccolte    keys of RACCOLTE                               presenti  keys of PERSONAGGI
//   sommario    one sentence                                   vedi    other tales, by id
//   altri       names of the other characters, for the search
// The text of a tale:
//   racconto    two to four paragraphs                         personaggi  [name, who it is], as in the tale
//   versioni    paragraphs on how the sources differ           luoghi      passo(…) of opere.mjs, or [text, address]
import {OPERE, MITI} from '../miti.mjs';
import {traduci, tr} from '../../nucleo/lingua.mjs';
import {CICLI} from './cicli.mjs';

/** The works by which the tales are searched. */
export const RACCOLTE = {...OPERE, kss: tr`Oceano dei fiumi dei racconti`};

const VOCI = traduci([
  {
    id: 'brahma-loto',
    ciclo: 'origini',
    raccolte: ['pur'],
    presenti: ['brahma', 'visnu'],
    sommario:
      'Nato in un fiore, il creatore ne discende lo stelo in cerca della radice, e la trova soltanto nel raccoglimento.',
    vedi: ['linga-fuoco', 'siva-acque'],
  },
  {
    id: 'diluvio',
    ciclo: 'origini',
    raccolte: ['mbh', 'pur'],
    presenti: ['brahma', 'visnu'],
    sommario:
      'Manu alleva un pesce che supera ogni rifugio, e che al termine dell’età ne trascina la nave verso l’Himālaya.',
    vedi: ['tre-passi', 'tartaruga'],
  },
  {
    id: 'folgore',
    ciclo: 'indra',
    raccolte: ['mbh', 'ved'],
    presenti: ['indra', 'brahma'],
    sommario: 'Un veggente dona le proprie ossa perché l’artefice celeste ne ricavi l’arma destinata a vincere Vṛtra.',
    vedi: ['skanda', 'bharadvaja'],
  },
  {
    id: 'tartaruga',
    ciclo: 'fuoco',
    raccolte: ['mbh', 'pur'],
    presenti: ['ananta', 'visnu', 'siva'],
    sommario:
      'Dèi e asura rimescolano l’oceano con un monte, che ruota sul dorso di una tartaruga, per ottenerne l’amṛta.',
    vedi: ['durvasas', 'cavalla-fuoco', 'garuda'],
  },
  {
    id: 'luna',
    ciclo: 'astri',
    raccolte: ['mbh'],
    presenti: ['daksa'],
    sommario:
      'Il dio della luna predilige una sola delle ventisette spose, e la maledizione del padre di lei lo consuma.',
    vedi: ['morte-sati'],
  },
  {
    id: 'rudra-arco',
    ciclo: 'siva',
    raccolte: ['ved'],
    presenti: ['siva'],
    altri: ['Rudra', 'Marut', 'Gṛtsamada', 'Paśupati'],
    titolo: 'Rudra dall’arco e dai rimedi',
    sommario:
      'L’arciere vedico che scaglia la malattia è anche il migliore dei medici, e il poeta ne teme l’arco e ne cerca la mano.',
    vedi: ['virabhadra', 'siva-acque'],
  },
  {
    id: 'siva-acque',
    ciclo: 'siva',
    raccolte: ['mbh', 'pur'],
    presenti: ['siva', 'brahma', 'daksa', 'visnu'],
    altri: ['Rudra', 'Kṛṣṇa', 'Gaurī'],
    titolo: 'Śiva si immerge nelle acque',
    sommario:
      'Incaricato di generare i viventi, il dio ne prevede i difetti e si ritira sul fondo; al ritorno trova il mondo già popolato.',
    vedi: ['brahma-loto', 'linga-fuoco', 'virabhadra'],
  },
  {
    id: 'sthanu',
    ciclo: 'siva',
    raccolte: ['pur', 'mbh'],
    presenti: ['siva', 'brahma', 'sati'],
    altri: ['Rudra', 'Morte'],
    titolo: 'Sthāṇu, il pilastro che rifiuta di creare',
    sommario:
      'Śiva genera esseri immortali simili a sé; quando gli si chiedono creature destinate a morire, diviene immobile come un pilastro.',
    vedi: ['siva-acque', 'maledizione-kama'],
  },
  {
    id: 'linga-fuoco',
    ciclo: 'siva',
    raccolte: ['kss', 'pur'],
    presenti: ['siva', 'brahma', 'visnu', 'parvati'],
    altri: ['Nārāyaṇa'],
    titolo: 'Il liṅga di fuoco',
    sommario:
      'Brahmā e Viṣṇu incontrano una colonna di fiamma, ne cercano le estremità e scoprono che è priva di termine.',
    vedi: ['bhairava', 'brahma-loto', 'siva-acque'],
  },
  {
    id: 'bhairava',
    ciclo: 'siva',
    raccolte: ['pur'],
    presenti: ['siva', 'brahma', 'visnu'],
    sommario:
      'Recisa la quinta testa del creatore, il dio percorre i mondi come mendicante finché depone il cranio a Vārāṇasī.',
    vedi: ['linga-fuoco', 'danza-siva'],
  },
  {
    id: 'maledizione-kama',
    ciclo: 'siva',
    raccolte: ['pur'],
    presenti: ['kama', 'brahma', 'siva', 'daksa', 'rati'],
    altri: ['Sandhyā', 'Dharma', 'Sāvitrī'],
    titolo: 'Brahmā maledice Śiva e Kāma',
    sommario:
      'Il Desiderio, appena nato, mette alla prova le frecce sul proprio creatore, che ne riceve vergogna e medita una rivalsa.',
    vedi: ['kama-incenerito', 'kama-in-vita'],
  },
  {
    id: 'morte-sati',
    ciclo: 'siva',
    raccolte: ['kss', 'pur', 'mbh'],
    presenti: ['sati', 'daksa', 'siva', 'durvasas', 'parvati'],
    titolo: 'La morte di Satī',
    sommario: 'Esclusa con lo sposo dal sacrificio, la figlia di Dakṣa abbandona il corpo che ha ricevuto dal padre.',
    vedi: ['virabhadra', 'nozze-parvati', 'luna'],
  },
  {
    id: 'virabhadra',
    ciclo: 'siva',
    raccolte: ['mbh', 'pur'],
    presenti: ['siva', 'daksa', 'parvati', 'sati'],
    sommario: 'Dalla collera del dio escluso nasce un guerriero cinto di fiamme, che distrugge il sacrificio di Dakṣa.',
    vedi: ['morte-sati', 'rudra-arco'],
  },
  {
    id: 'corpo-sati',
    ciclo: 'siva',
    raccolte: ['pur'],
    presenti: ['siva', 'sati', 'visnu', 'daksa'],
    titolo: 'Il corpo di Satī smembrato',
    sommario:
      'Śiva erra per il mondo con la sposa sulla spalla, e dove cadono le membra di lei sorgono i luoghi sacri della Dea.',
    vedi: ['morte-sati', 'nozze-parvati'],
  },
  {
    id: 'kama-incenerito',
    ciclo: 'siva',
    raccolte: ['pur', 'kss'],
    presenti: ['kama', 'siva', 'indra', 'rati', 'nandin', 'parvati', 'brahma', 'visnu'],
    altri: ['Tāraka', 'Vasanta', 'Primavera'],
    titolo: 'Kāma incenerito',
    sommario:
      'Gli dèi mandano il Desiderio a turbare l’asceta dal quale deve nascere il loro salvatore, e la fiamma di un occhio lo consuma.',
    vedi: ['maledizione-kama', 'cavalla-fuoco', 'skanda'],
  },
  {
    id: 'cavalla-fuoco',
    ciclo: 'siva',
    raccolte: ['pur', 'mbh'],
    presenti: ['brahma', 'oceano', 'siva'],
    altri: ['Aurva'],
    titolo: 'La cavalla di fuoco sul fondo del mare',
    sommario:
      'La fiamma che ha arso Kāma minaccia i mondi; Brahmā la racchiude in una cavalla e l’affida all’Oceano, che la nutre di acque.',
    vedi: ['kama-incenerito', 'tartaruga'],
  },
  {
    id: 'nozze-parvati',
    ciclo: 'siva',
    raccolte: ['pur', 'kss'],
    presenti: ['parvati', 'siva', 'sati'],
    altri: ['Himālaya', 'Menā', 'Nārada', 'Sette Veggenti'],
    titolo: 'L’ascesi di Pārvatī e le nozze',
    sommario:
      'La figlia della montagna conquista l’asceta percorrendo la sua stessa via, e la madre di lei sviene alla vista dello sposo.',
    vedi: ['morte-sati', 'kama-in-vita', 'parvati-oro'],
  },
  {
    id: 'kama-in-vita',
    ciclo: 'siva',
    raccolte: ['pur', 'kss'],
    presenti: ['kama', 'rati', 'parvati', 'siva', 'brahma'],
    altri: ['Anaṅga', 'Kandarpa'],
    titolo: 'Kāma richiamato in vita',
    sommario:
      'Pārvatī e Rati intercedono per il Desiderio, che ritorna privo di corpo o risorge dalle ceneri con una cicatrice.',
    vedi: ['maledizione-kama', 'nozze-parvati'],
  },
  {
    id: 'parvati-oro',
    ciclo: 'siva',
    raccolte: ['pur'],
    presenti: ['parvati', 'siva', 'nandin', 'brahma'],
    altri: ['Āḍi', 'Vīraka', 'Kauśikī', 'Andhaka', 'Śumbha', 'Niśumbha'],
    titolo: 'Pārvatī d’oro e il demone Āḍi',
    sommario:
      'Offesa da uno scherzo, la dea parte per mutare il colore della pelle, e un demone ne assume le sembianze accanto allo sposo.',
    vedi: ['nozze-parvati', 'skanda'],
  },
  {
    id: 'danza-siva',
    ciclo: 'siva',
    raccolte: ['pur'],
    presenti: ['siva', 'visnu', 'ananta'],
    sommario:
      'I veggenti suscitano contro il dio una tigre, un serpente e un nano, che egli converte in ornamenti e in appoggio della danza.',
    vedi: ['bhairava', 'ananta'],
  },
  {
    id: 'skanda',
    ciclo: 'skanda',
    raccolte: ['mbh'],
    presenti: ['indra', 'siva', 'parvati'],
    sommario:
      'Nato dal fuoco con sei teste, il fanciullo sconfigge il re degli dèi, ne rifiuta il trono e accetta il comando delle armate.',
    vedi: ['kama-incenerito', 'folgore'],
  },
  {
    id: 'tre-passi',
    ciclo: 'visnu',
    raccolte: ['ved', 'ram'],
    presenti: ['visnu', 'indra', 'kasyapa'],
    sommario:
      'Un nano chiede la terra che potrà coprire con tre passi, e nel compierli occupa la terra, l’atmosfera e il cielo.',
    vedi: ['diluvio', 'kasyapa'],
  },
  {
    id: 'kasyapa',
    ciclo: 'visnu',
    raccolte: ['mbh'],
    presenti: ['kasyapa'],
    sommario:
      'Ricevuta in dono la terra intera, il veggente la trattiene sulla propria coscia mentre sprofonda e le restituisce i re.',
    vedi: ['tre-passi', 'marici'],
  },
  {
    id: 'vasistha',
    ciclo: 'veggenti',
    raccolte: ['pur'],
    presenti: ['vasistha', 'indra'],
    sommario:
      'Un re e un veggente si condannano a vicenda a perdere il corpo; l’uno rinasce, l’altro sceglie di abitare negli occhi dei viventi.',
    vedi: ['visvamitra', 'durvasas'],
  },
  {
    id: 'visvamitra',
    ciclo: 'veggenti',
    raccolte: ['ram'],
    presenti: ['visvamitra', 'vasistha', 'indra', 'brahma', 'siva'],
    sommario:
      'Vinto dal bastone di un brahmano, un re intraprende un’ascesi di millenni, segnata da due ricadute, per eguagliarlo.',
    vedi: ['vasistha', 'galava'],
  },
  {
    id: 'durvasas',
    ciclo: 'veggenti',
    raccolte: ['pur'],
    presenti: ['durvasas', 'indra', 'visnu', 'siva'],
    sommario: 'Una ghirlanda gettata a terra da un elefante costa a Indra la prosperità dei tre mondi.',
    vedi: ['morte-sati', 'tartaruga'],
  },
  {
    id: 'marici',
    ciclo: 'veggenti',
    raccolte: ['mbh', 'pur'],
    presenti: ['brahma', 'kasyapa'],
    sommario:
      'Condannata a divenire pietra per avere onorato Brahmā, la sposa del veggente diviene la roccia sacra di Gayā.',
    vedi: ['kasyapa'],
  },
  {
    id: 'bharadvaja',
    ciclo: 'veggenti',
    raccolte: ['ved'],
    presenti: ['indra'],
    sommario:
      'Dopo tre vite di studio Indra mostra al veggente tre montagne, e gli rivela che ne ha appreso tre pugni di terra.',
    vedi: ['astavakra', 'folgore'],
  },
  {
    id: 'astavakra',
    ciclo: 'veggenti',
    raccolte: ['mbh'],
    presenti: [],
    sommario:
      'Un ragazzo dal corpo storto vince a corte una disputa che procede contando, e riscatta il padre dalle acque.',
    vedi: ['bharadvaja'],
  },
  {
    id: 'kaundinya',
    ciclo: 'veggenti',
    raccolte: ['pur'],
    presenti: ['visnu'],
    sommario:
      'Gettato nel fuoco il filo consacrato, un brahmano caduto in miseria domanda a ogni creatura dove si trovi l’Infinito.',
    vedi: ['ananta'],
  },
  {
    id: 'kraunca',
    ciclo: 'veggenti',
    raccolte: ['ram'],
    presenti: ['brahma', 'rama'],
    sommario:
      'Il lamento di un uccello per il compagno ucciso strappa al veggente Vālmīki una maledizione, che risulta essere un verso.',
    vedi: ['ponte'],
  },
  {
    id: 'matsyendra',
    ciclo: 'veggenti',
    raccolte: ['nath'],
    presenti: ['matsyendra', 'siva', 'parvati'],
    sommario:
      'Un fanciullo inghiottito da un pesce ascolta sul fondo dell’oceano la dottrina che Śiva espone in segreto a Pārvatī.',
    vedi: ['goraksa'],
  },
  {
    id: 'goraksa',
    ciclo: 'veggenti',
    raccolte: ['nath'],
    presenti: ['matsyendra'],
    sommario:
      'Nato dalla cenere, il discepolo si traveste da danzatrice e ridesta con il canto il maestro che ha dimenticato la dottrina.',
    vedi: ['matsyendra'],
  },
  {
    id: 'galava',
    ciclo: 're',
    raccolte: ['mbh'],
    presenti: ['visvamitra', 'garuda'],
    sommario:
      'Un discepolo insiste per ricompensare il maestro, e gli sono richiesti ottocento cavalli bianchi con un solo orecchio nero.',
    vedi: ['visvamitra', 'garuda'],
  },
  {
    id: 'garuda',
    ciclo: 'animali',
    raccolte: ['mbh'],
    presenti: ['garuda', 'kasyapa', 'visnu', 'indra'],
    sommario:
      'Per liberare la madre dalla schiavitù, il re degli uccelli sottrae agli dèi l’amṛta e la consegna ai serpenti.',
    vedi: ['ananta', 'tartaruga', 'tittibha'],
  },
  {
    id: 'ananta',
    ciclo: 'animali',
    raccolte: ['mbh', 'pur'],
    presenti: ['ananta', 'brahma', 'visnu', 'garuda'],
    sommario: 'Il maggiore dei serpenti abbandona i fratelli, chiede in dono la virtù e riceve in custodia la terra.',
    vedi: ['garuda', 'danza-siva', 'tartaruga'],
  },
  {
    id: 'tittibha',
    ciclo: 'animali',
    raccolte: ['fav'],
    presenti: ['garuda', 'visnu', 'oceano'],
    sommario:
      'Un piccolo uccello di riva sfida il mare che gli ha sottratto le uova, e gli dèi lo costringono a restituirle.',
    vedi: ['garuda', 'due-teste'],
  },
  {
    id: 'due-teste',
    ciclo: 'animali',
    raccolte: ['fav'],
    presenti: [],
    sommario:
      'Offesa per un frutto negato, una delle due teste ne inghiotte uno avvelenato, e condanna il ventre comune.',
    vedi: ['tittibha'],
  },
  {
    id: 'cakora',
    ciclo: 'animali',
    raccolte: ['fav', 'kss'],
    presenti: [],
    sommario:
      'Una pernice che si nutre di raggi di luna diviene l’immagine dello sguardo che non si sazia del volto amato.',
    vedi: ['luna'],
  },
  {
    id: 'anjana',
    ciclo: 'rama',
    raccolte: ['ram'],
    presenti: ['hanuman', 'indra'],
    sommario: 'Il figlio del Vento scambia il sole nascente per un frutto, e la folgore che lo abbatte gli dà il nome.',
    vedi: ['hanuman'],
  },
  {
    id: 'hanuman',
    ciclo: 'rama',
    raccolte: ['ram'],
    presenti: ['hanuman', 'rama', 'sita'],
    sommario:
      'Un solo balzo sopra l’oceano, interrotto da tre incontri, conduce il messaggero di Rāma alla città di Rāvaṇa.',
    vedi: ['anjana', 'ponte'],
  },
  {
    id: 'ponte',
    ciclo: 'rama',
    raccolte: ['ram'],
    presenti: ['rama', 'oceano', 'sita'],
    sommario:
      'Minacciato dall’arco di Rāma, il dio del mare indica chi saprà costruire una via fino all’isola, e promette di sorreggerla.',
    vedi: ['hanuman', 'tittibha'],
  },
]);

const ordine = Object.fromEntries(CICLI.map((c, i) => [c.id, i]));
/** The tales, cycle by cycle. figure: the asanas that bear the name, if any; della: the story kept with their cards. */
export const RACCONTI = VOCI.map(v => {
  const della = v.titolo ? undefined : MITI.find(m => m.id === v.id);
  return {...v, titolo: v.titolo ?? della.titolo, figure: della?.figure ?? [], della};
}).sort((a, b) => ordine[a.ciclo] - ordine[b.ciclo]);

export const racconto = id => RACCONTI.find(r => r.id === id);
