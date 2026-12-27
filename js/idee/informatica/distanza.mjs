// Il minor numero di modifiche fra due sequenze.
import {h, el} from '../../interfaccia/dom.mjs';
import {arrotonda} from '../../nucleo/testo.mjs';
import {BLOCCHI, blocco} from '../../contenuti/blocchi.mjs';
import {MECC, una} from '../../letture/calcolo.mjs';
import {figurina, pannello, scritta} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Due copisti trascrivono lo stesso manoscritto, e le copie differiscono per una parola omessa, una aggiunta, una scambiata con un’altra. Per stabilire quanto siano lontane è insufficiente confrontarle parola per parola nella stessa posizione, poiché una sola omissione all’inizio sposta tutte le parole seguenti e le fa apparire diverse, sebbene il testo sia rimasto quasi identico. La stessa difficoltà si presenta a chi confronta due filamenti di DNA, due versioni di un programma o due sequenze di āsana.',
  'Nel 1965 Vladimir Levenshtein, che studiava la correzione degli errori di trasmissione, propose una misura che supera la difficoltà e che si fonda su tre modifiche elementari, ossia l’inserimento di un elemento, la cancellazione di un elemento e la sostituzione di uno con un altro: la distanza fra due sequenze è il minor numero di modifiche che trasforma la prima nella seconda.',
  {esperimento: true},
  {titolo: 'Perché si tratta di una distanza'},
  'Il termine distanza è riservato in matematica alle grandezze che soddisfano tre proprietà, le stesse alle quali obbediscono le distanze fra i luoghi: essa è nulla soltanto fra un punto e sé stesso, è uguale nei due versi e non può essere ridotta passando per una tappa intermedia.',
  {
    conclusione:
      'La prima proprietà è immediata, poiché zero modifiche lasciano la sequenza immutata. La seconda deriva dal fatto che ogni modifica può essere annullata da una dello stesso costo, dal momento che un inserimento si annulla con una cancellazione, e viceversa, e una sostituzione con la sostituzione opposta: percorrendo all’indietro il procedimento che conduce da A a B se ne ottiene uno di uguale lunghezza che conduce da B ad A. Per la terza si eseguano di seguito le modifiche che trasformano A in B e quelle che trasformano B in C: il risultato è una trasformazione di A in C, e la più breve non può essere più lunga di questa.',
  },
  {titolo: 'Dalle modifiche all’allineamento'},
  'Le trasformazioni possibili sono infinite, poiché nulla impedisce di inserire un elemento e di cancellarlo subito dopo, e occorre pertanto ricondurle a un numero finito di casi. Si scrivano le due sequenze l’una sotto l’altra, lasciando spazi vuoti dove è necessario, in modo che ogni colonna contenga un elemento di ciascuna oppure un elemento e uno spazio. Una colonna con due elementi uguali è priva di costo; una con due elementi diversi rappresenta una sostituzione, una con lo spazio in alto un inserimento, una con lo spazio in basso una cancellazione.',
  {
    conclusione:
      'Ogni allineamento con k colonne discordanti descrive una trasformazione in k modifiche. Reciprocamente, data una trasformazione qualsiasi, si segua la sorte di ciascun elemento della prima sequenza: esso scompare, oppure giunge fino al termine, eventualmente mutato, e in questo caso occupa un posto preciso nella seconda. Poiché nessuna modifica scambia l’ordine degli elementi, quelli superstiti compaiono nello stesso ordine in entrambe le sequenze e possono essere incolonnati, mentre gli altri si collocano di fronte a uno spazio. Ogni colonna discordante ha richiesto almeno una modifica, e colonne diverse riguardano elementi diversi, cosicché le colonne discordanti sono al più tante quante le modifiche. La distanza è dunque il minor numero di colonne discordanti fra tutti gli allineamenti.',
  },
  {titolo: 'L’ultima colonna'},
  'Gli allineamenti sono in numero finito e tuttavia enorme: fra Sūrya Namaskāra A, di undici posizioni, e Sūrya Namaskāra B, di diciannove, ne esistono più di dieci miliardi. L’esame completo risulta superfluo grazie a un’osservazione sull’ultima colonna. Si indichi con D(i, j) la distanza fra i primi i elementi della prima sequenza e i primi j della seconda.',
  {
    conclusione:
      'L’ultima colonna di un allineamento può assumere soltanto tre forme: contiene i due elementi finali, contiene quello della prima sequenza e uno spazio, oppure uno spazio e quello della seconda. Eliminandola rimane un allineamento di sequenze più brevi, che deve essere a sua volta ottimale, poiché altrimenti la sua sostituzione con uno migliore abbrevierebbe anche l’intero. Ne consegue che D(i, j) è il minore fra tre valori: D(i − 1, j − 1), aumentato di uno se i due elementi finali sono diversi; D(i − 1, j) + 1; D(i, j − 1) + 1. Quando una delle due sequenze è vuota, la distanza coincide con la lunghezza dell’altra, e da questi valori iniziali si ricavano tutti i rimanenti.',
  },
  {
    codice: [
      'D[i, 0] ← i per ogni i;  D[0, j] ← j per ogni j',
      'per ogni i da 1 a m:',
      '    per ogni j da 1 a n:',
      '        c ← 0 se A[i] = B[j], altrimenti 1',
      '        D[i, j] ← min( D[i−1, j−1] + c,',
      '                       D[i−1, j]   + 1,',
      '                       D[i, j−1]   + 1 )',
    ].join('\n'),
  },
  'La tabella relativa ai due saluti ha 12 righe e 20 colonne, e 240 caselle sostituiscono i dieci miliardi di allineamenti. Percorrendola a ritroso, dall’ultima casella alla prima, e scegliendo ogni volta il valore da cui quello attuale proviene, si ricostruisce anche un allineamento ottimale, che nell’esperimento è rappresentato dalla linea che attraversa la tabella. Il metodo appartiene alla programmazione dinamica, come quello impiegato per il [[piega|ripiegamento dell’RNA]], e fu riscoperto più volte: fra il 1968 e il 1975 vi pervennero indipendentemente studiosi del riconoscimento vocale, della biologia molecolare e dell’informatica, fra i quali Needleman e Wunsch, che nel 1970 lo applicarono alle proteine.',
  {titolo: 'Si può procedere più rapidamente?'},
  'Il numero delle caselle è il prodotto delle due lunghezze, e per sequenze di un milione di elementi, comuni in biologia, corrisponde a mille miliardi. Per quarant’anni si è cercato un metodo sensibilmente più rapido, e nel 2015 Arturs Backurs e Piotr Indyk hanno spiegato l’insuccesso: un simile metodo consentirebbe di risolvere un problema fondamentale della logica, quello della soddisfacibilità, in un tempo che si ritiene irraggiungibile. La conclusione è condizionata, poiché l’ipotesi su cui si fonda, più forte di quella che separa [[commesso|P da NP]], non è stata dimostrata.',
]);

export const nesso = traduci([
  'Fra Sūrya Namaskāra A e Sūrya Namaskāra B la distanza è 10: due sostituzioni, nelle quali Utkaṭāsana prende il posto di Ūrdhva Hastāsana, e otto inserimenti, corrispondenti ai due passaggi per Vīrabhadrāsana I. Fra il saluto al sole di Bihar e Candra Namaskāra è soltanto 4, quante sono le volte in cui viene inserita Āñjaneyāsana, e il conteggio ritrova così la derivazione del secondo dal primo. La prima serie completa e il nucleo di quella intermedia, infine, non hanno alcuna posizione in comune, e la loro distanza, 90, è la massima possibile.',
  'La misura considera i nomi e ignora le figure. Fra Sūrya Namaskāra A e il saluto di Bihar risulta di 23, e tredici modifiche sono imposte dalla diversa lunghezza; le altre dieci sono sostituzioni, fra le quali compaiono scambi fra posizioni quasi identiche, come Uttānāsana e Pādahastāsana. Se il costo di una sostituzione è reso proporzionale alla differenza fra le figure, le dieci sostituzioni dell’allineamento ottimale valgono complessivamente 1,9, e le proprietà dimostrate si conservano, poiché anche questo costo è uguale nei due versi e non diminuisce passando per una figura intermedia. La scelta del costo precede dunque il calcolo e ne determina il significato, e la distanza rimane in ogni caso muta sul respiro, sulla durata e sullo sforzo.',
]);

export const fonti = traduci([
  [
    'J. Kärkkäinen, String Processing Algorithms, lezione sulla distanza di modifica, Università di Helsinki',
    'https://www.cs.helsinki.fi/u/tpkarkka/teach/15-16/SPA/lecture06.pdf',
  ],
  [
    'D. Mount, Longest Common Subsequence and Edit Distance, Università del Maryland',
    'https://www.cs.umd.edu/class/fall2025/cmsc451-0101/Lects/lect09-dp-lcs-edit.pdf',
  ],
  [
    'A. Backurs, P. Indyk, Edit Distance Cannot Be Computed in Strongly Subquadratic Time (unless SETH is false)',
    'https://arxiv.org/abs/1412.0348',
  ],
  ['Voce «Levenshtein distance», Wikipedia', 'https://en.wikipedia.org/wiki/Levenshtein_distance'],
  ['Voce «Wagner–Fischer algorithm», Wikipedia', 'https://en.wikipedia.org/wiki/Wagner%E2%80%93Fischer_algorithm'],
]);

/* ---------- the table and one of the best alignments ---------- */
const uguali = (a, b) => (a === b ? 0 : 1);
/** The difference of two figures, from 0.1 to 1: 30 hundredths of the stature in height or 90 degrees in the back count 1. */
export function figure(a, b) {
  if (a === b) return 0;
  const [x, y] = [MECC[a], MECC[b]];
  return Math.min(1, Math.max(0.1, Math.hypot((x[0] - y[0]) / 30, (x[1] - y[1]) / 90, (x[2] - y[2]) / 90)));
}
/** D: the distances of the beginnings; colonne: pairs of places in a and b, -1 where there is a space. */
export function allinea(a, b, costo = uguali) {
  const D = Array.from({length: a.length + 1}, (_, i) => [i]);
  for (let j = 1; j <= b.length; j++) D[0][j] = j;
  for (let i = 1; i <= a.length; i++) {
    for (let j = 1; j <= b.length; j++) {
      D[i][j] = Math.min(D[i - 1][j - 1] + costo(a[i - 1], b[j - 1]), D[i - 1][j] + 1, D[i][j - 1] + 1);
    }
  }
  const colonne = [];
  for (let i = a.length, j = b.length; i || j;) {
    if (i && j && Math.abs(D[i][j] - D[i - 1][j - 1] - costo(a[i - 1], b[j - 1])) < 1e-9) colonne.push([--i, --j]);
    else if (i && Math.abs(D[i][j] - D[i - 1][j] - 1) < 1e-9) colonne.push([--i, -1]);
    else colonne.push([-1, --j]);
  }
  return {D, distanza: D[a.length][b.length], colonne: colonne.reverse()};
}
export const posizioni = id => una({sezioni: blocco(id).sezioni}).map(e => e.a.k);

/* ---------- the experiment ---------- */
const COSTI = {nomi: uguali, figure};
function disegnaAllineamento(a, b, colonne) {
  const perRiga = colonne.length <= 21 ? 7 : colonne.length <= 36 ? 9 : 13;
  const P = 260 / perRiga;
  const alto = P * 0.74;
  const passo = alto * 2 + 14;
  const righe = Math.ceil(colonne.length / perRiga);
  const svg = el('svg', {
    viewBox: `0 0 260 ${righe * passo}`,
    role: 'img',
    'aria-label': tr`Le due sequenze allineate, l’una sopra l’altra`,
  });
  colonne.forEach(([i, j], n) => {
    const x = (n % perRiga) * P;
    const y = Math.floor(n / perRiga) * passo;
    const diversi = i < 0 || j < 0 || a[i] !== b[j];
    if (diversi) {
      const fondo = {fill: 'var(--campo)', 'fill-opacity': 0.24, rx: 1.5};
      svg.append(el('rect', {x: x + 0.7, y: y + 0.5, width: P - 1.4, height: passo - 3, ...fondo}));
    }
    const segno = i < 0 ? '+' : j < 0 ? '−' : diversi ? '≠' : '=';
    svg.append(
      scritta(x + P / 2, y + alto + 8.6, segno, {'font-size': 9, fill: diversi ? 'var(--bright)' : 'var(--muted)'}),
    );
    if (i >= 0) svg.append(figurina(a[i], x + P / 2, y + 1.5 + alto / 2, alto));
    if (j >= 0) svg.append(figurina(b[j], x + P / 2, y + alto * 1.5 + 10, alto));
  });
  return svg;
}
function disegnaTabella(D, colonne) {
  const [m, n] = [D.length, D[0].length];
  const p = Math.min(240 / n, 150 / m, 9);
  const LIVELLI = 14;
  const max = Math.max(1, D[0][n - 1], D[m - 1][0]);
  const strati = Array.from({length: LIVELLI + 1}, () => '');
  D.forEach((r, i) =>
    r.forEach((v, j) => {
      strati[Math.round((v / max) * LIVELLI)] +=
        `M${(j * p).toFixed(2)} ${(i * p).toFixed(2)}h${p.toFixed(2)}v${p.toFixed(2)}h-${p.toFixed(2)}z`;
    }),
  );
  let [i, j] = [0, 0];
  const via = [[0, 0], ...colonne.map(([a, b]) => [(i += a < 0 ? 0 : 1), (j += b < 0 ? 0 : 1)])];
  const x0 = (260 - n * p) / 2;
  return el(
    'svg',
    {viewBox: `0 0 260 ${(m * p + 4).toFixed(1)}`, role: 'img', 'aria-label': tr`Tabella di ${m} per ${n} caselle`},
    el(
      'g',
      {transform: `translate(${x0.toFixed(1)} 2)`},
      ...strati.map((d, l) => el('path', {d, fill: 'var(--campo)', 'fill-opacity': 0.06 + (0.6 * l) / LIVELLI})),
      el('path', {
        d: via
          .map(([r, c], q) => `${q ? 'L' : 'M'}${((c + 0.5) * p).toFixed(2)} ${((r + 0.5) * p).toFixed(2)}`)
          .join(''),
        fill: 'none',
        stroke: 'var(--bright)',
        'stroke-width': 1.1,
        'stroke-linejoin': 'round',
      }),
    ),
  );
}
export function esperimento() {
  const scelte = ['surya-a', 'surya-b'];
  let modo = 'nomi';
  const quadro = h('div', {class: 'alignment'});
  const nota = h('p', {class: 'reading-line', role: 'status'});
  const chips = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Costo di una sostituzione`});
  const mostra = () => {
    const [a, b] = scelte.map(posizioni);
    const {D, distanza, colonne} = allinea(a, b, COSTI[modo]);
    const inserite = colonne.filter(c => c[0] < 0).length;
    const tolte = colonne.filter(c => c[1] < 0).length;
    const conservate = colonne.filter(([i, j]) => i >= 0 && j >= 0 && a[i] === b[j]).length;
    const sostituite = colonne.length - inserite - tolte - conservate;
    quadro.replaceChildren(disegnaAllineamento(a, b, colonne), disegnaTabella(D, colonne));
    nota.textContent = tr`Distanza ${arrotonda(distanza, 1)}, su un massimo possibile di ${Math.max(a.length, b.length)}; la sola differenza di lunghezza ne richiede almeno ${Math.abs(a.length - b.length)}. Sostituzioni: ${sostituite}. Inserimenti: ${inserite}. Cancellazioni: ${tolte}. Posizioni conservate: ${conservate}.`;
    chips.replaceChildren(
      ...[
        ['nomi', tr`Costo uguale per tutte`],
        ['figure', tr`Costo secondo la figura`],
      ].map(([k, t]) => {
        const scegli = () => {
          modo = k;
          mostra();
        };
        return h('button', {type: 'button', 'aria-pressed': k === modo, onclick: scegli}, t);
      }),
    );
  };
  const menu = (nome, n) => {
    const s = h(
      'select',
      {
        onchange: () => {
          scelte[n] = s.value;
          mostra();
        },
      },
      BLOCCHI.map(b => h('option', {value: b.id, selected: b.id === scelte[n]}, b.titolo)),
    );
    return h('label', {class: 'pick'}, nome, s);
  };
  const menuA = menu(tr`Prima sequenza`, 0);
  const menuB = menu(tr`Seconda sequenza`, 1);
  mostra();
  return pannello(
    quadro,
    [menuA, menuB, chips],
    [
      nota,
      h(
        'p',
        {class: 'note'},
        tr`In alto la prima sequenza, in basso la seconda: le colonne colorate sono quelle discordanti, con + per un inserimento, − per una cancellazione e ≠ per una sostituzione. Sotto, la tabella delle distanze, tanto più intensa quanto maggiore è il valore, e il cammino dell’allineamento. Le ripetizioni e i lati sono contati una sola volta. Il costo secondo la figura dipende dall’altezza del baricentro e dall’assetto della schiena, e varia fra 0,1 e 1.`,
      ),
    ],
  );
}
