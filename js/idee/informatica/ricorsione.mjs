// Un programma che dispone del proprio testo.
import {h} from '../../interfaccia/dom.mjs';
import {pannello} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Un programma che scriva il proprio testo sembra a prima vista impossibile, poiché, se contenesse una copia di sé da stampare, quella copia dovrebbe contenerne a sua volta un’altra, e così di seguito senza fine, essendo un testo sempre più lungo di una sua parte. Programmi di questo genere esistono tuttavia in ogni linguaggio di programmazione di uso generale, dove prendono il nome di quine, in onore del logico Willard Quine, e il principio che li rende possibili fu enunciato da Stephen Kleene nel 1938.',
  {titolo: 'Dalla copia alla descrizione'},
  'La difficoltà si supera distinguendo fra contenere un testo e descrivere il modo di ottenerlo, distinzione che risulta evidente nella seguente istruzione, rivolta a una persona:',
  {formula: 'Scrivi due volte, la seconda fra virgolette: «Scrivi due volte, la seconda fra virgolette:»'},
  'Chi la esegue scrive dapprima la frase indicata, poi la stessa frase fra virgolette, e ottiene come risultato l’istruzione che ha ricevuto: il testo fra virgolette vi compare una sola volta ed è impiegato in due modi, prima come istruzione e poi come citazione, cosicché la catena infinita di copie non ha inizio.',
  'Nell’esperimento la stessa idea è espressa in un linguaggio ridotto al minimo, nel quale un’unica operazione, indicata con D, riceve un testo e vi sostituisce ogni asterisco con il testo medesimo, racchiuso fra virgolette, mentre su quanto ne risulta agisce un comando, che lo scrive, ne conta i caratteri oppure lo rovescia.',
  {esperimento: true},
  'Il programma che scrive sé stesso si ottiene ponendo fra virgolette il programma medesimo, con un asterisco nel luogo riservato al testo:',
  {formula: 'scrivi D(«scrivi D(*)»)'},
  'L’operazione D riceve scrivi D(*), sostituisce l’asterisco e restituisce scrivi D(«scrivi D(*)»), ossia l’intero programma, che il comando provvede a scrivere, e la sostituzione è la stessa con cui [[godel|Gödel]] aveva costruito, nel 1931, un enunciato che si riferisce a sé stesso senza nominarsi.',
  {titolo: 'Il teorema di ricorsione'},
  'Il testo così ottenuto può essere destinato agli usi più diversi, fra i quali la scrittura è soltanto il più semplice, e il teorema di ricorsione ne precisa la portata. Dato un programma qualsiasi T, che riceve un testo x e un dato w, il teorema afferma che esiste un programma R il quale, su ogni dato w, si comporta come T quando riceve il testo di R e lo stesso w:',
  {formula: 'R(w)  =  T(R, w)'},
  {
    conclusione:
      'Sia e il testo «esegui T su D(*) e sul dato ricevuto», e sia R il programma D(e), nel quale l’asterisco è sostituito da e fra virgolette. Avviato su un dato w, R esegue l’istruzione che contiene e calcola per prima cosa D(e); ma D(e) è R, per definizione, e il programma dispone in questo modo del proprio testo, sul quale, insieme con w, esegue T. La costruzione richiede soltanto che la sostituzione sia calcolabile e che un programma ne possa eseguire un altro, condizioni soddisfatte da ogni linguaggio di uso generale.',
  },
  'Ne consegue che in un programma è sempre lecita l’istruzione «procurati il tuo testo»: essa non accresce le capacità del linguaggio, poiché il teorema indica come sostituirla con istruzioni ordinarie.',
  {titolo: 'La fermata in poche istruzioni'},
  'L’istruzione abbrevia molte dimostrazioni, a cominciare da quella relativa al [[fermata|problema della fermata]], per la quale è sufficiente supporre che esista un programma F capace di stabilire se un altro si arresta su un determinato dato, e scrivere il programma R:',
  {
    codice: [
      'procurati il tuo testo',
      'chiedi a F se si arresta sul dato',
      'se risponde sì, prosegui senza fine',
      'se risponde no, arrestati',
    ].join('\n'),
  },
  {
    conclusione:
      'Se F risponde affermativamente R prosegue senza fine, se risponde negativamente R si arresta, e poiché in entrambi i casi la risposta è errata un programma come F è impossibile.',
  },
  {titolo: 'L’elenco dei programmi più brevi'},
  'Un secondo impiego conduce a un risultato meno noto, che riguarda i programmi minimi, tali cioè che nessuno più breve si comporti nello stesso modo. Essi sono infiniti, poiché sono infiniti i comportamenti possibili e a ciascuno ne corrisponde almeno uno, e ci si può domandare se una macchina sia in grado di elencarli tutti, anche senza rispettare un ordine e senza limiti di tempo.',
  {
    conclusione:
      'Si supponga che un programma E li elenchi, e si scriva un programma R che si procura il proprio testo, esegue E fino a quando nell’elenco compare un programma P più lungo di R, ed esegue quindi P sul dato ricevuto. Un simile P compare certamente, poiché i programmi non più lunghi di R sono in numero finito, mentre quelli minimi sono infiniti; R si comporta dunque come P ed è più breve, cosicché P non è minimo, contro l’ipotesi.',
  },
  'Il risultato si affianca a quello sulla [[kolmogorov|complessità di Kolmogorov]]: nessuna macchina può calcolare quanto sia lungo il programma più breve che scrive un messaggio, e nessuna può elencare i programmi che possiedono questa proprietà.',
  {titolo: 'Una descrizione, due impieghi'},
  'Negli anni Quaranta John von Neumann si domandò se una macchina potesse costruirne un’altra uguale a sé, e superò la medesima difficoltà prevedendo una descrizione della macchina impiegata due volte: dapprima è interpretata, e guida la costruzione; in seguito è copiata senza essere interpretata, e consegnata alla macchina nuova. Il DNA, la cui struttura fu scoperta soltanto nel 1953, svolge entrambe le funzioni, in quanto è tradotto in proteine ed è replicato; il parallelo, sostenuto fra gli altri da Sydney Brenner, è stato anche criticato, poiché trascura quanto nella cellula accompagna la sequenza e ne regola l’impiego.',
  'Lo stesso principio interessa la sicurezza informatica, come mostrò Ken Thompson in un discorso pubblicato nel 1984, nel quale descrisse un compilatore alterato che introduce un accesso nascosto in un altro programma e che, quando compila sé stesso, reintroduce la propria alterazione, cosicché il testo del compilatore può essere riportato alla forma corretta mentre la modifica sopravvive nella versione eseguibile. Thompson ne concluse che la lettura di un testo non garantisce il comportamento del programma, se non si ha fiducia in tutto ciò che ha contribuito a produrlo.',
]);

export const nesso = traduci([
  'Anche il testo di un trattato come la Haṭhapradīpikā ha due impieghi, poiché chi pratica lo interpreta e il copista lo trascrive senza eseguirlo: alla trascrizione si deve la sua trasmissione dal XV secolo, all’interpretazione il suo significato.',
  'L’analogia si arresta a questo punto, poiché l’elenco delle posizioni è privo di istruzioni per la propria copiatura, affidata a una persona, mentre nei programmi del teorema la descrizione e il meccanismo che la riproduce appartengono allo stesso testo.',
]);

export const fonti = traduci([
  [
    'S. A. Fenner, Notes on Self-Reference in Computation, Università della Carolina del Sud, 2024',
    'https://www.cse.sc.edu/~fenner/csce551/self-reference.pdf',
  ],
  [
    'M. Sipser, Introduction to the Theory of Computation, terza edizione, 2013, paragrafo 6.1',
    'https://math.mit.edu/~sipser/book.html',
  ],
  ['Voce «Quine (computing)», Wikipedia', 'https://en.wikipedia.org/wiki/Quine_(computing)'],
  ['S. Brenner, Life’s code script, Nature, 2012', 'https://www.nature.com/articles/482461a'],
  [
    'G. Witzany, F. Baluška, Life’s code script does not code itself, EMBO Reports, 2012',
    'https://pmc.ncbi.nlm.nih.gov/articles/PMC3512409/',
  ],
  [
    'K. Thompson, Reflections on Trusting Trust, Communications of the ACM, 1984',
    'https://courses.csail.mit.edu/6.857/2013/files/Thompson.pdf',
  ],
]);

/* ---------- a language with one operation ---------- */
const [APRE, CHIUDE] = [...tr`«»`]; // the quotation marks of the page's language
/** Puts the text itself, in quotation marks, in the place of every asterisk. */
export const D = x => x.replaceAll('*', () => `${APRE}${x}${CHIUDE}`);
export const COMANDI = {
  scrivi: x => x,
  conta: x => String([...x].length),
  rovescia: x => [...x].reverse().join(''),
};
export const programma = (comando, x) => `${comando} D(${APRE}${x}${CHIUDE})`;
/** Runs a program from its text alone: {testo, risultato}, or null if it is not a program of this language. */
export function esegui(p, comandi = COMANDI) {
  const [, comando, x] = new RegExp(`^(\\S+) D\\(${APRE}(.*)${CHIUDE}\\)$`, 'su').exec(p) ?? [];
  if (!Object.hasOwn(comandi, comando ?? '')) return null;
  const testo = D(x);
  return {testo, risultato: comandi[comando](testo)};
}

export function esperimento() {
  // The names of the commands follow the language of the page.
  const NOMI = {scrivi: tr`scrivi`, conta: tr`conta`, rovescia: tr`rovescia`};
  const comandi = Object.fromEntries(Object.entries(NOMI).map(([k, n]) => [n, COMANDI[k]]));
  let quale = 'scrivi';
  const riga = nome => {
    const valore = h('dd', {});
    return {valore, voci: [h('dt', {}, nome), valore]};
  };
  const righe = [tr`Programma`, tr`Testo ottenuto da D`, tr`Risultato`].map(riga);
  const nota = h('p', {class: 'reading-line', role: 'status'});
  const scelta = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Comando`});
  const campo = h('input', {
    type: 'text',
    value: tr`buongiorno`,
    maxlength: 60,
    spellcheck: false,
    autocapitalize: 'none',
    autocomplete: 'off',
    oninput: () => {
      campo.value = campo.value.replace(/[«»“”]/g, '');
      mostra();
    },
  });
  const metti = x => {
    campo.value = x;
    mostra();
  };
  const prove = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Testi da provare`});
  const bottone = (t, premuto, onclick) => h('button', {type: 'button', 'aria-pressed': premuto, onclick}, t);
  function mostra() {
    const nome = NOMI[quale];
    const p = programma(nome, campo.value);
    const {testo: ottenuto, risultato} = esegui(p, comandi);
    [p, ottenuto, risultato].forEach((t, i) => (righe[i].valore.textContent = t));
    const suo = ottenuto === p;
    righe[1].valore.classList.toggle('same', suo);
    righe[0].valore.classList.toggle('same', suo);
    nota.textContent = suo
      ? quale === 'scrivi'
        ? tr`I due testi coincidono: il programma scrive sé stesso.`
        : tr`I due testi coincidono: il programma dispone del proprio testo e vi applica il comando.`
      : campo.value.includes('*')
        ? tr`L’asterisco è stato sostituito, ma il testo ottenuto differisce dal programma.`
        : tr`In assenza di asterischi D restituisce il testo immutato. Si tratta di trovare il testo per il quale quello ottenuto coincide con il programma.`;
    scelta.replaceChildren(
      ...Object.keys(NOMI).map(k =>
        bottone(NOMI[k], k === quale, () => {
          const risolto = campo.value === `${NOMI[quale]} D(*)`;
          quale = k;
          if (risolto) campo.value = `${NOMI[k]} D(*)`;
          mostra();
        }),
      ),
    );
    prove.replaceChildren(
      ...[tr`buongiorno`, `${nome} *`, `${nome} D(*)`].map(x => bottone(x, x === campo.value, () => metti(x))),
    );
  }
  mostra();
  return pannello(
    h(
      'dl',
      {class: 'self'},
      righe.flatMap(r => r.voci),
    ),
    [scelta, h('label', {class: 'slide text plain'}, h('span', {}, tr`Testo fra virgolette`), campo), prove],
    [
      nota,
      h(
        'p',
        {class: 'note'},
        tr`Il programma è eseguito a partire dal solo testo che compare nella prima riga. Dispone del proprio testo anche con gli altri comandi, purché quello fra virgolette contenga il nome del comando prescelto.`,
      ),
    ],
  );
}
