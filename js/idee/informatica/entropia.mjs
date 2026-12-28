// The entropy of a sequence: how few questions are enough, on average, to find an asana.
import {h, el} from '../../interfaccia/dom.mjs';
import {inBit, inCifre} from '../../nucleo/testo.mjs';
import {asana} from '../../nucleo/repertorio.mjs';
import {comeSequenza, respiri, RITMO} from '../../nucleo/tempi.mjs';
import {BLOCCHI, blocco} from '../../contenuti/blocchi.mjs';
import {distesa, entropiaDi} from '../../letture/calcolo.mjs';
import {cursore, figurina, pannello, scritta} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Si immagini di dover indovinare in quale posizione si trovi, in un istante scelto a caso, chi esegue Sūrya Namaskāra A, potendo rivolgere soltanto domande alle quali si risponda sì o no. Le figure sono sette, e tre domande sono sempre sufficienti, purché ciascuna divida in due gruppi quelle ancora possibili; Adho Mukha Śvānāsana, tuttavia, è mantenuta per cinque respiri e occupa da sola quasi metà del tempo, cosicché conviene domandare anzitutto se si tratti di quella, e in quasi metà dei casi la ricerca termina subito.',
  'Si pone allora il problema di stabilire fino a che punto il numero medio delle domande possa essere ridotto. Claude Shannon ne determinò il limite nel 1948, nell’articolo da cui ebbe inizio la teoria dell’informazione, e mostrò che esso dipende soltanto dalle frequenze delle figure, attraverso una grandezza alla quale diede il nome di entropia.',
  {titolo: 'Dalle domande alle parole'},
  'Se si scrive 1 per ogni sì e 0 per ogni no, una strategia assegna a ciascuna figura la successione delle risposte che conducono a essa, ossia una parola di zeri e uni la cui lunghezza è il numero delle domande. Poiché la ricerca termina appena la figura è individuata, nessuna parola è l’inizio di un’altra, e un messaggio composto di parole scritte l’una di seguito all’altra si legge senza bisogno di separatori: cercare la strategia migliore equivale dunque a cercare il codice più breve con cui trasmettere la sequenza.',
  'Si indichi con p la frequenza di una figura, ossia la frazione del tempo che le spetta. Una figura che occupi metà del tempo merita una sola domanda, una che ne occupi un quarto ne merita due, una che ne occupi un ottavo tre: il numero è in ogni caso log₂(1/p), l’esponente da attribuire a 2 per ottenere 1/p, e l’entropia ne è la media, nella quale ciascuna figura conta in proporzione alla propria frequenza.',
  {formula: 'H  =  somma di p · log₂(1/p)'},
  {esperimento: true},
  {titolo: 'Il prezzo delle parole brevi'},
  'Ogni parola breve ha un prezzo, poiché la parola 1, una volta assegnata, esclude tutte quelle che cominciano per 1. Per misurarlo si supponga di rispondere a ciascuna domanda lanciando una moneta: la probabilità di pervenire a una determinata parola di n cifre è 1/2ⁿ, e poiché ogni successione di lanci conduce al più a una parola, la somma di queste probabilità, estesa a tutte le figure, è al massimo 1.',
  {formula: 'somma di 1/2ⁿ  ≤  1'},
  'La relazione prende il nome da Leon Kraft, che la pubblicò nel 1949, ed esprime l’intero vincolo al quale le lunghezze sono soggette, poiché, come si vedrà, ogni elenco di lunghezze che la rispetti è realizzabile. Nel 1956 Brockway McMillan mostrò che essa vale per qualunque codice decifrabile senza ambiguità, anche quando una parola sia l’inizio di un’altra.',
  {titolo: 'La dimostrazione'},
  'Si indichi con L la lunghezza media delle parole, ossia la somma di p · n. Poiché n è il logaritmo in base 2 di 2ⁿ, la differenza fra l’entropia e la lunghezza media si riduce a una sola somma:',
  {formula: 'H − L  =  somma di p · log₂( 1/(p · 2ⁿ) )'},
  'Del logaritmo naturale occorre una sola proprietà, ossia che ln x è al massimo x − 1: la curva del logaritmo tocca infatti la retta x − 1 nel punto di ascissa 1 e ne rimane altrove al di sotto. Il logaritmo in base 2 si ottiene da quello naturale dividendolo per ln 2.',
  {
    conclusione:
      'Si applichi la proprietà a ciascun addendo, prendendo per x il numero 1/(p · 2ⁿ): il fattore p si semplifica, e risulta che H − L è al massimo la differenza fra la somma di 1/2ⁿ e la somma delle frequenze, divisa per ln 2. La prima somma è al massimo 1, per il vincolo sulle lunghezze, e la seconda è uguale a 1, cosicché la differenza è negativa o nulla: qualunque strategia richiede in media almeno H domande, e qualunque codice almeno H bit per figura. I due valori coincidono soltanto quando ogni frequenza è uguale a 1/2ⁿ, ossia quando ciascuna domanda divide in due parti uguali il tempo che rimane da esaminare.',
  },
  {titolo: 'Quanto ci si può avvicinare'},
  'Si assegni a ogni figura una parola di lunghezza pari a log₂(1/p), arrotondato all’intero superiore: ogni 1/2ⁿ risulta al massimo uguale a p, e il vincolo è rispettato. Che parole di tali lunghezze esistano si verifica disponendo l’uno dopo l’altro, dal maggiore al minore, segmenti di lunghezza 1/2ⁿ a partire dallo zero, e scegliendo per ciascuno le prime n cifre binarie del punto in cui comincia. Poiché i segmenti precedenti sono lunghi almeno altrettanto, il punto è un multiplo esatto di 1/2ⁿ, e i numeri che cominciano con le stesse n cifre sono tutti e soli quelli del segmento: nessun’altra parola può dunque cominciare allo stesso modo, essendo i segmenti disgiunti.',
  {
    conclusione:
      'L’arrotondamento costa meno di un bit per figura, e la lunghezza media rimane perciò inferiore a H + 1. Se inoltre le figure sono estratte indipendentemente l’una dall’altra, è possibile assegnare le parole a gruppi di k figure, la cui entropia è k · H: lo stesso bit in eccesso si ripartisce allora su k figure, e la spesa media, inferiore a H + 1/k, si avvicina al limite quanto si desidera.',
  },
  {titolo: 'Il codice migliore'},
  'Fra i codici che assegnano una parola a ogni singola figura il migliore si deve a David Huffman, che lo trovò nel 1951, quando era studente al Massachusetts Institute of Technology e il suo professore, Robert Fano, aveva proposto la questione come argomento di una relazione, senza avvertire che era ancora irrisolta. Il procedimento, rappresentato nell’esperimento, comincia dalle figure più rare, destinate alle parole più lunghe: si riuniscono le due di frequenza minima, la coppia è considerata una figura sola, di frequenza uguale alla somma, e l’operazione si ripete fino a ottenere un solo gruppo.',
  {
    conclusione:
      'In un codice di lunghezza media minima la parola più lunga ha una compagna che ne differisce soltanto nell’ultima cifra, poiché altrimenti quella cifra sarebbe superflua, e alle due si possono sempre assegnare le figure più rare, dal momento che lo scambio attribuisce parole più brevi a figure più frequenti e lascia la media uguale o la riduce. Riunire le due figure abbrevia la media di una quantità fissa, pari alla somma delle loro frequenze, e riconduce il problema a uno identico con una figura in meno: il procedimento, ripetuto, produce pertanto un codice ottimale.',
  },
  {titolo: 'Che cosa misura l’entropia'},
  'Il termine informazione ha in questo contesto un’accezione ristretta, e Shannon precisò che il significato dei messaggi è irrilevante per chi deve trasmetterli: una successione di figure estratte a sorte ha un’entropia elevata, la ripetizione di una sola figura ne ha una nulla, qualunque sia il loro valore per chi pratica.',
  'Il calcolo presuppone inoltre che di ogni figura si conosca la sola frequenza, come avviene nelle letture del sito, mentre in una sequenza conta anche l’ordine, e la posizione attuale restringe le possibilità per la successiva, che in Sūrya Namaskāra A sono al massimo due: se si domanda, passo per passo, quale figura segua quella presente, l’entropia scende da 2,73 a 0,72 bit, e diminuisce ancora quando si tenga conto di tratti più lunghi. Descrivere una sequenza determinata, con tutte le sue regolarità, è invece l’oggetto della [[kolmogorov|complessità di Kolmogorov]]: l’entropia riguarda una sorgente di messaggi, nota attraverso le frequenze, la complessità un messaggio singolo.',
  'Una somma della stessa forma era comparsa nel 1872 nel [[acca|teorema H]] di Boltzmann, con le frazioni delle molecole in luogo delle frequenze, e Shannon ne richiamò espressamente il legame. Anche la probabilità [[omega|Omega]] è una somma di termini 1/2ⁿ, estesa ai programmi che si arrestano, e la disuguaglianza di Kraft garantisce che sia al massimo 1.',
]);

export const nesso = traduci([
  'Nell’esecuzione di Sūrya Namaskāra A Adho Mukha Śvānāsana occupa il 48 per cento del tempo e riceve una parola di una sola cifra, mentre Caturaṅga Daṇḍāsana e Ūrdhva Mukha Śvānāsana, che durano mezzo respiro, ne ricevono una di quattro: in media sono sufficienti 2,33 domande, a fronte delle 3 necessarie con parole uguali e di un limite di 2,30.',
  'Il vantaggio è maggiore nella prima serie completa, la cui esecuzione comprende 174 passi e 66 figure, alcune delle quali ricorrono in ogni vinyāsa: con parole di uguale lunghezza la descrizione richiede 1.218 bit, con il codice di Huffman 875, e il limite stabilito dalle frequenze è 864. Il valore misura la varietà di una sequenza, ed è privo di implicazioni sulla sua qualità o sui suoi effetti.',
]);

export const fonti = traduci([
  [
    'C. E. Shannon, A Mathematical Theory of Communication, The Bell System Technical Journal, 1948',
    'https://people.csail.mit.edu/dmoshkov/courses/codes/shannon1948.pdf',
  ],
  [
    'M. Goemans, Shannon’s noiseless coding theorem, Massachusetts Institute of Technology, 2013',
    'https://www.ocw.mit.edu/courses/18-310-principles-of-discrete-applied-mathematics-fall-2013/ea04b09506ccccdb3575a4c9cc50dabe_MIT18_310F13_Ch18.pdf',
  ],
  [
    'D. Tse, Source Coding Theorem and Huffman Coding, Stanford University, 2026',
    'https://web.stanford.edu/class/engr76/lectures/lecture3_notes.pdf',
  ],
  [
    'I. Pivkina, Discovery of Huffman Codes, Mathematical Association of America, 2015',
    'https://old.maa.org/press/periodicals/convergence/discovery-of-huffman-codes',
  ],
  ['Voce «Kraft–McMillan inequality», Wikipedia', 'https://en.wikipedia.org/wiki/Kraft%E2%80%93McMillan_inequality'],
  [
    'M. Li, P. Vitányi, An Introduction to Kolmogorov Complexity and Its Applications, quarta edizione, 2019, paragrafi 1.11 e 8.1',
    'https://link.springer.com/book/9783030112981',
  ],
]);

/* ---------- frequencies, tree and words ---------- */
const MISURE = {istante: a => respiri(a, RITMO), passo: () => 1};
/** The weight of every asana of a ready sequence: the time it takes, or the steps in which it occurs. */
export function pesi(id, modo) {
  const m = new Map();
  for (const a of distesa(comeSequenza(blocco(id).sezioni))) m.set(a.k, (m.get(a.k) ?? 0) + MISURE[modo](a));
  return m;
}
/** Huffman: the two rarest groups are joined until one remains. rami: the answer yes, then the answer no. */
export function albero(frequenze) {
  let gruppi = [...frequenze].map(([k, n], i) => ({k, n, i}));
  for (let giro = 1; gruppi.length > 1; giro++) {
    gruppi.sort((a, b) => a.n - b.n || a.i - b.i);
    const [raro, altro, ...resto] = gruppi;
    // A single asana answers yes, «it is this one»; between two equals, the more frequent.
    const rami = raro.rami && !altro.rami ? [altro, raro] : !raro.rami && altro.rami ? [raro, altro] : [altro, raro];
    gruppi = [...resto, {n: raro.n + altro.n, i: frequenze.size + giro, giro, rami}];
  }
  return gruppi[0];
}
/** The leaves in order, with the word and the group each belongs to after a number of joins. */
export function foglie(nodo, giri = Infinity, parola = '', livello = 0) {
  if (!nodo.rami) return [{k: nodo.k, n: nodo.n, parola, livello}];
  return nodo.rami.flatMap((x, i) => foglie(x, giri, nodo.giro <= giri ? parola + '10'[i] : '', livello + 1));
}
export const media = v => v.reduce((s, x) => s + x.n * x.parola.length, 0) / v.reduce((s, x) => s + x.n, 0);
/** The uncertainty about the next element when the present one is known. */
export function condizionata(v) {
  const dopo = new Map();
  for (let i = 1; i < v.length; i++) {
    const m = dopo.get(v[i - 1]) ?? dopo.set(v[i - 1], new Map()).get(v[i - 1]);
    m.set(v[i], (m.get(v[i]) ?? 0) + 1);
  }
  let h = 0;
  for (const m of dopo.values()) {
    const n = [...m.values()];
    h += (n.reduce((s, x) => s + x, 0) / (v.length - 1)) * entropiaDi(n);
  }
  return h;
}

/* ---------- the experiment ---------- */
const PASSO = 18; // height of a row
const X = {radice: 5, foglie: 112, figura: 125, parola: 170, barra: 176, quota: 255};
const percento = x => `${inCifre(100 * x, 1)}%`;
const tratto = (d, a = {}) => el('path', {d, fill: 'none', stroke: 'var(--campo)', 'stroke-width': 0.9, ...a});

function disegnaRami(nodo, righe, giri) {
  const passo = (X.foglie - X.radice) / Math.max(...righe.map(r => r.livello));
  const riga = new Map(righe.map((r, i) => [r.k, (i + 0.5) * PASSO]));
  const pezzi = [];
  const visita = (x, livello) => {
    if (!x.rami) return riga.get(x.k);
    const y = x.rami.map(r => visita(r, livello + 1));
    const qui = X.radice + livello * passo;
    if (x.giro <= giri) {
      const stile = x.giro === giri ? {stroke: 'var(--bright)', 'stroke-width': 1.6} : {};
      pezzi.push(tratto(`M${qui} ${y[0]}V${y[1]}`, stile));
      x.rami.forEach((r, i) => {
        pezzi.push(
          tratto(`M${qui} ${y[i]}H${r.rami ? qui + passo : X.foglie}`, stile),
          scritta(qui + 5, y[i] - 1.6, '10'[i], {fill: 'var(--ink)', 'font-size': 6}),
        );
      });
    }
    return (y[0] + y[1]) / 2;
  };
  visita(nodo, 0);
  return pezzi;
}
function disegnaRiga(r, i, {totale, massimo, completo}) {
  const y = (i + 0.5) * PASSO;
  const largo = X.quota - 36 - X.barra;
  const figura = figurina(r.k, X.figura, y, PASSO + 2);
  figura.append(el('title', {}, asana(r.k).n));
  return [
    figura,
    scritta(X.parola, y + 2.6, r.parola, {
      'text-anchor': 'end',
      'font-size': 7,
      fill: completo ? 'var(--bright)' : 'var(--soft)',
    }),
    el('rect', {
      x: X.barra,
      y: y - 2.5,
      width: ((r.n / massimo) * largo).toFixed(2),
      height: 5,
      fill: 'var(--gold)',
      'fill-opacity': 0.75,
    }),
    scritta(X.quota, y + 2.2, percento(r.n / totale), {'text-anchor': 'end', 'font-size': 6}),
  ];
}
// Two bars and, across both, the line that neither can cross.
function disegnaConfronto(y, {fisso, lunga, H, completo}) {
  const unita = 250 / fisso;
  const barra = (dy, x, nome, a) => [
    scritta(5, y + dy, nome, {'text-anchor': 'start', 'font-size': 6}),
    el('rect', {x: 5, y: y + dy + 3, width: (x * unita).toFixed(2), height: 6, ...a}),
  ];
  const limite = 5 + H * unita;
  return [
    ...barra(0, fisso, tr`parole di uguale lunghezza: ${inBit(fisso)}`, {fill: 'var(--line-2)'}),
    ...barra(
      22,
      completo ? lunga : 0,
      completo ? tr`codice ottenuto: ${inCifre(lunga, 2)} bit` : tr`codice in costruzione`,
      {
        fill: 'var(--campo)',
      },
    ),
    tratto(`M${limite.toFixed(2)} ${y + 2}V${y + 36}`, {stroke: 'var(--bright)', 'stroke-width': 1.2}),
    scritta(limite.toFixed(2), y + 45, tr`entropia: ${inCifre(H, 2)} bit`, {
      'text-anchor': 'end',
      'font-size': 6,
      fill: 'var(--bright)',
    }),
  ];
}

const MASSIMO = 16; // more leaves than these cannot be read on a telephone
export function esperimento() {
  let quale = 'surya-a';
  let modo = 'istante';
  const svg = el('svg', {
    class: 'few',
    role: 'img',
    'aria-label': tr`Albero delle domande, con la parola di ogni figura`,
  });
  const nota = h('p', {class: 'reading-line', role: 'status'});
  const chips = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Che cosa si sceglie a caso`});
  let unioni = {host: h('span', {})};

  function mostra(giri) {
    const f = pesi(quale, modo);
    const radice = albero(f);
    const righe = foglie(radice, giri);
    const totale = radice.n;
    const completo = giri === f.size - 1;
    const fisso = Math.ceil(Math.log2(f.size));
    const H = entropiaDi([...f.values()]);
    const lunga = media(righe);
    const alto = righe.length * PASSO;
    svg.setAttribute('viewBox', `0 0 260 ${alto + 62}`);
    svg.replaceChildren(
      ...disegnaRami(radice, righe, giri),
      ...righe.flatMap((r, i) => disegnaRiga(r, i, {totale, massimo: Math.max(...f.values()), completo})),
      ...disegnaConfronto(alto + 12, {fisso, lunga, H, completo}),
    );
    const ultima = (function cerca(x) {
      return !x.rami ? null : x.giro === giri ? x : (cerca(x.rami[0]) ?? cerca(x.rami[1]));
    })(radice);
    const [q0, q1] = (ultima?.rami ?? []).map(x => percento(x.n / totale));
    nota.textContent = completo
      ? tr`Con parole di uguale lunghezza occorrono ${fisso} domande; con il codice ottenuto ne bastano in media ${inCifre(lunga, 2)}, e il limite che nessun codice può oltrepassare è ${inCifre(H, 2)}.`
      : giri
        ? tr`Unione ${giri} di ${f.size - 1}: i due gruppi più rari, di frequenza ${q0} e ${q1}, ne formano uno solo, di frequenza ${percento(ultima.n / totale)}.`
        : tr`Nessuna unione è ancora compiuta: ogni figura forma un gruppo a sé, e le due più rare saranno riunite per prime.`;
  }
  function ricomincia() {
    const tutte = pesi(quale, modo).size - 1;
    const nuovo = cursore(tr`Unioni`, {
      min: 0,
      max: tutte,
      v: tutte,
      mostra: x => tr`${x} di ${tutte}`,
      cambia: mostra,
    });
    unioni.host.replaceWith(nuovo.host);
    unioni = nuovo;
    chips.replaceChildren(
      ...[
        ['istante', tr`Un istante a caso`],
        ['passo', tr`Un passo a caso`],
      ].map(([k, t]) => {
        const scegli = () => {
          modo = k;
          ricomincia();
        };
        return h('button', {type: 'button', 'aria-pressed': k === modo, onclick: scegli}, t);
      }),
    );
    mostra(tutte);
  }
  const menu = h(
    'select',
    {
      onchange: () => {
        quale = menu.value;
        ricomincia();
      },
    },
    BLOCCHI.filter(b => pesi(b.id, 'passo').size <= MASSIMO).map(b =>
      h('option', {value: b.id, selected: b.id === quale}, b.titolo),
    ),
  );
  const figura = pannello(
    h('div', {class: 'alignment'}, svg),
    [h('label', {class: 'pick'}, tr`Sequenza`, menu), chips, unioni.host],
    [
      nota,
      h(
        'p',
        {class: 'note'},
        tr`Da sinistra a destra, ogni biforcazione è una domanda: 1 indica la risposta affermativa, 0 quella negativa. A destra compaiono la figura, la parola che ne risulta e la frequenza, calcolata sul tempo o sui passi, comprese le ripetizioni. La linea verticale in basso segna l’entropia. Riportando a zero il cursore si assiste alla costruzione dell’albero, che procede dalle figure più rare.`,
      ),
    ],
  );
  ricomincia();
  return figura;
}
