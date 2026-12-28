// The balance of a body that corrects itself late: the greatest delay that a feedback can bear.
import {h, el, quieto} from '../../interfaccia/dom.mjs';
import {inCifre} from '../../nucleo/testo.mjs';
import {asana, GLIFI} from '../../nucleo/repertorio.mjs';
import {G, MECC} from '../../letture/calcolo.mjs';
import {anima, cursore, figurina, pannello, scritta, tasto} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Chi rimane in equilibrio su un solo piede oscilla di continuo, e corregge ogni oscillazione sulla base di una percezione già trascorsa, poiché fra il momento in cui il corpo si inclina e quello in cui la correzione ha effetto passano da uno a due decimi di secondo: le prime risposte automatiche dei muscoli hanno inizio dopo 50 o 100 millesimi, e altro tempo è necessario perché la loro contrazione produca una forza apprezzabile. Il timoniere di una grande nave si trova nella medesima condizione, giacché l’effetto di ogni manovra si manifesta quando la rotta è già mutata: se corregge con eccessiva energia, o in ritardo, la nave devia ora da un lato ora dall’altro, con ampiezza crescente.',
  'Dal termine greco che designa il timoniere Norbert Wiener trasse nel 1948 il nome della cibernetica, che studia il governo delle macchine e degli organismi mediante la retroazione, ossia mediante l’impiego degli effetti per regolare le cause; James Clerk Maxwell aveva già esaminato nel 1868 la stabilità dei regolatori impiegati nelle macchine a vapore. Il problema qui esposto riguarda la prontezza necessaria all’equilibrio, e ammette una risposta esatta: esiste un ritardo oltre il quale una correzione proporzionale all’inclinazione e alla sua velocità è inefficace, comunque sia regolata.',
  {titolo: 'La caduta e la correzione'},
  'Un corpo poco inclinato rispetto alla verticale accelera in proporzione alla propria inclinazione θ, secondo la legge θ″ = ω²θ, nella quale ω esprime la rapidità della caduta: se l’intera massa è supposta concentrata nel baricentro, all’altezza h, ω² è uguale a g/h, mentre per un’[[asta|asta uniforme]] di lunghezza L è uguale a 3g/2L. I corpi bassi hanno dunque un valore di ω maggiore, e cadono più rapidamente.',
  'La correzione è formata da due parti, delle quali la prima, proporzionale all’inclinazione secondo un coefficiente P, riconduce il corpo verso la verticale, e la seconda, proporzionale secondo un coefficiente D alla velocità con cui l’inclinazione varia, ne smorza il movimento. L’ipotesi è stata confrontata con le misure compiute su quattro ginnasti in verticale sulle mani, nei quali il momento esercitato dai polsi risulta una combinazione lineare delle due grandezze, rilevate da 160 a 240 millesimi di secondo prima. Se τ è il ritardo, l’equazione del moto diventa:',
  {formula: 'θ″(t)  =  ω² · θ(t) − P · θ(t − τ) − D · θ′(t − τ)'},
  {esperimento: true},
  {titolo: 'I moti elementari'},
  'Per stabilire se l’equilibrio sia mantenuto si considerano i moti più semplici, nei quali l’inclinazione è proporzionale a exp(st). Il numero s può essere complesso: la parte reale indica se il moto si amplifica, quando è positiva, o si estingue, quando è negativa, mentre la parte immaginaria ne esprime la frequenza di oscillazione. Poiché in un moto di questo genere ogni derivata equivale a una moltiplicazione per s, e un ritardo τ a una moltiplicazione per exp(−sτ), l’equazione si riduce a una condizione su s, che moltiplicata per exp(sτ) assume la forma seguente.',
  {formula: 'F(s)  =  (s² − ω²) · exp(sτ) + P + D · s  =  0'},
  'Una sola soluzione con parte reale positiva è sufficiente a compromettere l’equilibrio, poiché una perturbazione minima ne risulta amplificata fino alla caduta. Occorre pertanto stabilire se la scelta di P e di D consenta di confinare tutte le soluzioni fra i numeri con parte reale negativa, secondo il criterio al quale Maxwell ricondusse la stabilità dei regolatori.',
  {titolo: 'Un teorema di Gauss e Lucas'},
  'La dimostrazione si fonda su una proprietà dei polinomi: nessuno zero della derivata può trovarsi, nel piano dei numeri complessi, più a destra di tutti gli zeri del polinomio, ossia avere una parte reale maggiore di tutte le loro.',
  {
    conclusione:
      'Un polinomio con zeri z₁, …, zₙ è il prodotto delle differenze s − z₁, …, s − zₙ per una costante, e il rapporto fra la sua derivata e il polinomio stesso è la somma dei reciproci di quelle differenze. In un punto s più a destra di tutti gli zeri ogni differenza ha parte reale positiva, e altrettanto vale per il reciproco, poiché un numero complesso e il suo reciproco hanno parti reali dello stesso segno: la somma ha dunque parte reale positiva, è diversa da zero, e con essa è diversa da zero la derivata. L’enunciato ammette anche una lettura fisica, ricordata da John Baez: se in ogni zero un filo rettilineo, uniformemente carico, attraversa il piano perpendicolarmente, e tutti i fili recano la stessa carica, il campo elettrico si annulla nei punti in cui si annulla la derivata, e a destra di tutti i fili esso è rivolto verso destra. I fili sostituiscono qui le cariche puntiformi, il cui campo è inversamente proporzionale al quadrato della distanza, mentre la somma dei reciproci richiede una proporzionalità inversa alla distanza stessa.',
  },
  'La proprietà, applicata due volte, si estende alla derivata seconda e si presta a una lettura inversa: se la derivata seconda possiede uno zero con parte reale positiva, il polinomio ne possiede almeno uno con parte reale uguale o maggiore.',
  {titolo: 'La dimostrazione'},
  'La presenza dell’esponenziale esclude F dai polinomi, dei quali essa è tuttavia il limite. Si immagini che la percezione sia trasmessa attraverso n intermediari, ciascuno dei quali introduca un piccolo ritardo τ/n, rappresentato dal fattore 1 + sτ/n: al crescere di n il prodotto dei fattori tende a exp(sτ), e F è il limite dei polinomi',
  {formula: 'Fₙ(s)  =  (s² − ω²) · (1 + sτ/n)ⁿ + P + D · s'},
  'Se si deriva due volte, i termini P e D · s scompaiono, poiché la derivata seconda di una costante e quella di una funzione di primo grado sono nulle: la regolazione della correzione diventa così irrilevante, e la derivata seconda dipende soltanto dal corpo e dal ritardo.',
  {formula: 'F″(s)  =  exp(sτ) · ( τ²s² + 4τs + 2 − ω²τ² )'},
  {
    conclusione:
      'L’esponenziale è sempre diverso da zero, cosicché gli zeri di F″ sono quelli del trinomio. Se ω²τ² è maggiore di 2, il termine noto è negativo e il coefficiente di s² positivo, e una delle due soluzioni è un numero reale positivo a, nel quale F″ cambia segno. Per n sufficientemente grande anche la derivata seconda di Fₙ si annulla in prossimità di a, e per il teorema precedente Fₙ possiede uno zero con parte reale maggiore di a/2. Al crescere di n questi zeri rimangono in una regione limitata, poiché dove la parte reale è positiva il fattore (1 + sτ/n)ⁿ ha modulo maggiore di 1, e lontano dall’origine s² prevale su P + D · s: essi si addensano dunque attorno a un punto, che è uno zero di F, con parte reale uguale o maggiore di a/2. Qualunque siano P e D, esiste pertanto un moto elementare che si amplifica, e l’equilibrio è impossibile quando il ritardo supera il limite seguente.',
  },
  {formula: 'τ  =  √2 / ω'},
  'Se la massa è concentrata nel baricentro il limite è √(2h/g), ossia il tempo impiegato da un oggetto, lasciato cadere dall’altezza del baricentro, a raggiungere il suolo: per un’altezza di un metro, 0,45 secondi. Per ogni ritardo inferiore esistono invece correzioni efficaci, che nell’esperimento formano una regione delimitata da due condizioni: la prima richiede che la correzione superi il peso, ossia che P sia maggiore di ω², giacché altrimenti F, che nell’origine vale P − ω² e per valori grandi di s è positiva, si annulla in un numero reale positivo o nullo, e il corpo è incapace di ritornare alla verticale; la seconda esclude i valori di P e di D che innescano oscillazioni crescenti. La regione si restringe all’aumentare del ritardo e scompare quando questo raggiunge il limite.',
  {titolo: 'Il confronto con le misure'},
  'Un bastone mantenuto in equilibrio sulla punta di un dito consente di mettere alla prova la formula, che per un’asta uniforme si traduce in una lunghezza minima, 3gτ²/4. Il ritardo misurato in persone esperte è di 0,23 secondi, e a esso corrisponderebbe una lunghezza di 39 centimetri, mentre il bastone più corto mantenuto in equilibrio per quattro minuti ne misurava 32. Il sistema nervoso dispone dunque di mezzi ulteriori, e gli autori della ricerca ritengono probabile che esso calcoli lo stato presente a partire da quello percepito e dai comandi già inviati, anticipando in tal modo le proprie percezioni.',
  {titolo: 'Portata e limiti'},
  'L’ipotesi che la massa sia concentrata nel baricentro conduce a un valore approssimato per difetto, poiché un corpo esteso oppone alla rotazione un’inerzia maggiore e cade più lentamente: per un’asta uniforme il limite effettivo supera del 15 per cento quello calcolato collocandone l’intera massa nel punto medio. Nelle posizioni esaminate il ritardo tollerato è pertanto superiore a quello indicato, mentre l’ordine fra di esse dipende soprattutto dall’altezza del baricentro.',
  'Nella stazione eretta una parte della spinta proviene dalla rigidezza dei muscoli e dei tendini, che agisce senza ritardo e rallenta la caduta: in un modello nel quale essa compensa l’80 per cento del momento del peso, il ritardo tollerato risulta più che raddoppiato. Le inclinazioni inferiori a circa un decimo di grado sfuggono inoltre alla percezione, cosicché la correzione si attiva a intermittenza, e l’oscillazione di un corpo in stazione eretta rimane contenuta senza estinguersi.',
  'La superficie di appoggio, infine, ha un’estensione finita, della quale l’equazione non tiene conto: un’oscillazione destinata a smorzarsi può condurre il baricentro oltre il margine, esaminato nella pagina sulla [[appoggio|stabilità di un corpo appoggiato]], prima che la correzione abbia effetto. Il limite calcolato è pertanto una condizione necessaria per la retroazione di questo tipo, insufficiente da sola a garantire l’equilibrio.',
]);

export const nesso = traduci([
  'Nella sequenza degli appoggi sulle braccia il baricentro è basso, e la correzione deve essere pronta. Per una statura di 1,75 metri, e con la massa concentrata nel baricentro, ipotesi che sottostima il limite, il ritardo massimo è di 0,47 secondi in Vṛkṣāsana, di 0,32 in Bakāsana e di 0,29 in Ṭiṭṭibhāsana: a parità di tempo di reazione, le posizioni raccolte lasciano un margine minore, e la medesima regolazione che mantiene Vṛkṣāsana può risultare inefficace in Bakāsana.',
  'Nella verticale sulle mani il limite è di 0,43 secondi, e i ritardi rilevati nei ginnasti, da 0,16 a 0,24, ne occupano fra il 37 e il 55 per cento. Il calcolo riguarda la sola prontezza, e tace sulla forza richiesta, sull’ampiezza dell’appoggio e sull’esercizio, che nella ricerca sugli esperti risulta tanto più lungo quanto più corto è il bastone da mantenere in equilibrio.',
]);

export const fonti = traduci([
  [
    'J. Milton, R. Meyer, M. Zhvanetsky, S. Ridge, T. Insperger, l’equilibrio di un bastone negli esperti, 2016',
    'https://pmc.ncbi.nlm.nih.gov/articles/PMC4938085',
  ],
  [
    'C. A. Molnar, A. Zelei, T. Insperger, il ritardo critico e la tavola di equilibrio, 2021',
    'https://pmc.ncbi.nlm.nih.gov/articles/PMC8098706',
  ],
  [
    'J. Milton, T. Insperger, rigidezza passiva, soglia della percezione e ritardo nella stazione eretta, 2019',
    'https://pmc.ncbi.nlm.nih.gov/articles/PMC6661324',
  ],
  [
    'G. Stépán, Delay Effects in the Human Sensory System during Balancing, 2009',
    'https://galilei.mm.bme.hu/~stepan/docs/Trans_Roy_Soc_stepan.pdf',
  ],
  [
    'M. R. Yeadon, G. Trewartha, Control Strategy for a Hand Balance, Motor Control, 2003',
    'https://research.tees.ac.uk/en/publications/control-strategy-for-a-hand-balance/',
  ],
  ['J. C. Baez, The Gauss–Lucas Theorem, 2021', 'https://arxiv.org/abs/2112.00110'],
  [
    'Governors and Feedback Control, James Clerk Maxwell Foundation, 2015, con l’origine del termine cibernetica',
    'https://clerkmaxwellfoundation.org/Governors.pdf',
  ],
]);

/* ---------- the body, the limit and the region ---------- */
const STATURA = 1.75;
/** How fast a body falls whose mass is all at the height of the centre of mass. */
export const rapidita = k => Math.sqrt((100 * G) / (MECC[k][0] * STATURA));
export const limite = w => Math.SQRT2 / w;
/** The boundary of the corrections that work, for x = ωτ: pairs of P/ω² and D/ω along which the body neither falls nor
    comes to rest. The straight line P = ω² closes it. */
export function confine(x) {
  const punti = [];
  if (x >= Math.SQRT2) return punti;
  for (let n = 0.002; n < 400; n += Math.max(0.004, n / 200)) {
    const p = (1 + n * n) * Math.cos(n * x);
    if (p < 1) break;
    punti.push([p, ((1 + n * n) * Math.sin(n * x)) / n]);
  }
  return punti;
}
/** True if the correction (p, d) extinguishes every elementary motion. */
export function efficace(x, p, d) {
  if (x === 0) return p > 1 && d > 0;
  const v = confine(x);
  let dentro = false;
  v.forEach(([a, b], i) => {
    const [c, e] = v.at(i - 1);
    if (b > d !== e > d && p < ((c - a) * (d - b)) / (e - b) + a) dentro = !dentro;
  });
  return dentro;
}
const PASSO = 0.002;
/** The inclination, in degrees, from a sudden push of three degrees; before it the body was upright. */
export function simula(w, ritardo, p, d, durata, fine = Infinity) {
  const [P, D] = [p * w * w, d * w];
  const k = Math.round(ritardo / PASSO);
  const prima = (v, i) => (i < 0 ? 0 : v[i]);
  const angolo = [3];
  const velocita = [0];
  let a = w * w * 3 - (k ? 0 : P * 3);
  for (let i = 1; i * PASSO <= durata; i++) {
    const t = angolo[i - 1] + velocita[i - 1] * PASSO + (a * PASSO * PASSO) / 2;
    angolo.push(t);
    const meta = velocita[i - 1] + (a * PASSO) / 2;
    // Without a delay the velocity of the same instant is needed, and the equation is solved for the acceleration.
    a = k
      ? w * w * t - P * prima(angolo, i - k) - D * prima(velocita, i - k)
      : (w * w * t - P * t - D * meta) / (1 + (D * PASSO) / 2);
    velocita.push(meta + (a * PASSO) / 2);
    if (Math.abs(t) > fine) break;
  }
  return angolo;
}

/* ---------- the experiment ---------- */
const DURATA = 8;
const CADUTO = 12; // degrees
const MASSIMO = 4; // of both coefficients
const SUOLO = 106;
const ALTO = 100; // of the frame of a figure
const CARTA = {x: 142, y: 98, lato: 84};
const GRAFICO = {y: 158, alto: 26};
const inPunti = v => v.toFixed(2);
const entro = v => Math.min(MASSIMO, Math.max(0, v));
const inCarta = (p, d) => [
  CARTA.x + (entro(p) * CARTA.lato * 1.3) / MASSIMO,
  CARTA.y - (entro(d) * CARTA.lato) / MASSIMO,
];

export function esperimento() {
  const FIGURE = ['vrksasana', 'adho-mukha-vrksasana', 'bakasana'];
  let quale = FIGURE[0];
  let v = [];
  let ferma = () => {};
  let ora = 0;
  const tratto = a => el('path', {d: '', fill: 'none', 'stroke-linejoin': 'round', ...a});
  const regione = el('path', {d: '', fill: 'var(--campo)', 'fill-opacity': 0.4, stroke: 'var(--campo)'});
  const punto = el('circle', {r: 3.4, fill: 'var(--gold)', stroke: 'var(--deep)', 'stroke-width': 0.8});
  const vero = tratto({stroke: 'var(--gold)', 'stroke-width': 1.6});
  const visto = tratto({stroke: 'var(--soft)', 'stroke-width': 1, 'stroke-dasharray': '3 2.4'});
  const istante = el('line', {y1: GRAFICO.y - GRAFICO.alto, y2: GRAFICO.y + GRAFICO.alto, stroke: 'var(--bright)'});
  const corpi = el('g');
  const [x0, y0] = inCarta(0, 0);
  const [x1, y1] = inCarta(MASSIMO, MASSIMO);
  const [peso] = inCarta(1, 0);
  const inizio = {'text-anchor': 'start', 'font-size': 7};
  const svg = el(
    'svg',
    {
      viewBox: '0 0 260 200',
      class: 'few',
      role: 'img',
      'aria-label': tr`Un corpo in equilibrio, la figura percepita in ritardo, le correzioni efficaci e l’oscillazione nel tempo`,
    },
    el('line', {x1: 4, x2: 120, y1: SUOLO, y2: SUOLO, stroke: 'var(--edge)', 'stroke-width': 0.8}),
    corpi,
    el('rect', {x: x0, y: y1, width: x1 - x0, height: y0 - y1, fill: 'var(--surface)', stroke: 'var(--line)'}),
    regione,
    el('line', {x1: peso, x2: peso, y1: y0, y2: y1, stroke: 'var(--soft)', 'stroke-dasharray': '2 2'}),
    punto,
    scritta(x1, y0 + 9, tr`forza`, {...inizio, 'text-anchor': 'end'}),
    scritta(x0 + 2, y1 - 4, tr`smorzamento`, inizio),
    el('line', {x1: 4, x2: 256, y1: GRAFICO.y, y2: GRAFICO.y, stroke: 'var(--edge)', 'stroke-width': 0.6}),
    visto,
    vero,
    istante,
    scritta(4, GRAFICO.y + GRAFICO.alto + 11, '0', inizio),
    scritta(256, GRAFICO.y + GRAFICO.alto + 11, tr`${DURATA} s`, {...inizio, 'text-anchor': 'end'}),
  );
  const nota = h('p', {class: 'reading-line', role: 'status'});
  const chips = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Posizione`});
  const cifre = x => inCifre(x, 2);
  const cambia = () => mostra();
  const ritardo = cursore(tr`Ritardo`, {
    min: 0,
    max: 0.6,
    passo: 0.01,
    v: 0.2,
    mostra: x => tr`${cifre(x)} s`,
    cambia,
  });
  const forza = cursore(tr`Forza`, {min: 0, max: MASSIMO, passo: 0.05, v: 1.3, mostra: cifre, cambia});
  const smorza = cursore(tr`Smorzamento`, {min: 0, max: MASSIMO, passo: 0.05, v: 1.2, mostra: cifre, cambia});

  const ascissa = t => 4 + (252 * t) / DURATA;
  const angolo = t => {
    const i = Math.round(t / PASSO);
    return i < 0 ? 0 : v[Math.min(i, v.length - 1)];
  };
  // The body turns about its support; behind it, the inclination that the correction is answering.
  function posa() {
    const gira = (g, t) => {
      const a = angolo(t);
      g.setAttribute('transform', `rotate(${inPunti(Math.max(-CADUTO, Math.min(CADUTO, a)))} 62 ${SUOLO})`);
      return g;
    };
    const corpo = (colore, opaco) =>
      el(
        'g',
        {'fill-opacity': opaco},
        figurina(quale, 62, SUOLO - (GLIFI.g[quale].h * ALTO) / GLIFI.h / 2, ALTO, colore),
      );
    corpi.replaceChildren(gira(corpo('var(--soft)', 0.35), ora - ritardo.v), gira(corpo('var(--gold)', 1), ora));
    istante.setAttribute('x1', ascissa(ora));
    istante.setAttribute('x2', ascissa(ora));
  }
  function linea(sposta) {
    const punti = [];
    for (let t = 0; t <= (v.length - 1) * PASSO + sposta && t <= DURATA; t += 0.02) {
      const y = GRAFICO.y - (GRAFICO.alto * Math.max(-CADUTO, Math.min(CADUTO, angolo(t - sposta)))) / CADUTO;
      punti.push(`${punti.length ? 'L' : 'M'}${inPunti(ascissa(t))} ${inPunti(y)}`);
    }
    return punti.join('');
  }
  function mostra() {
    ferma();
    ora = 0;
    const w = rapidita(quale);
    const [t, p, d] = [ritardo.v, forza.v, smorza.v];
    v = simula(w, t, p, d, DURATA, CADUTO);
    const caduta = Math.abs(v.at(-1)) > CADUTO ? (v.length - 1) * PASSO : null;
    // The region, or the whole quadrant beyond the weight when there is no delay.
    const angoli = t
      ? confine(w * t)
      : [
          [1, 0],
          [MASSIMO, 0],
          [MASSIMO, MASSIMO],
          [1, MASSIMO],
        ];
    regione.setAttribute(
      'd',
      angoli
        .map(
          (c, i) =>
            (i ? 'L' : 'M') +
            inCarta(...c)
              .map(inPunti)
              .join(' '),
        )
        .join('') + (angoli.length ? 'Z' : ''),
    );
    const [cx, cy] = inCarta(p, d);
    punto.setAttribute('cx', cx);
    punto.setAttribute('cy', cy);
    vero.setAttribute('d', linea(0));
    visto.setAttribute('d', linea(t));
    posa();
    const massimo = cifre(limite(w));
    const esito =
      caduta === null ? tr`L’oscillazione cresce lentamente.` : tr`Il corpo cade dopo ${inCifre(caduta, 1)} secondi.`;
    nota.textContent =
      t > limite(w)
        ? tr`Il ritardo supera il limite di ${massimo} secondi, e nessuna correzione di questo tipo è efficace. ${esito}`
        : efficace(w * t, p, d)
          ? tr`La correzione è efficace: il ritardo è inferiore al limite di ${massimo} secondi, e l’oscillazione si estingue.`
          : p <= 1
            ? tr`La correzione è insufficiente a compensare il peso. ${esito}`
            : tr`La correzione è mal regolata rispetto al ritardo, sebbene questo sia inferiore al limite di ${massimo} secondi. ${esito}`;
    chips.replaceChildren(
      ...FIGURE.map(k => {
        const scegli = () => {
          quale = k;
          mostra();
        };
        return h('button', {type: 'button', 'aria-pressed': k === quale, onclick: scegli}, asana(k).n);
      }),
    );
  }
  const spinta = () => {
    ferma();
    const fine = Math.min(DURATA, (v.length - 1) * PASSO);
    ora = quieto() ? fine : 0;
    posa();
    if (quieto()) return;
    ferma = anima(svg, s => {
      ora = Math.min(fine, ora + s);
      posa();
      return ora < fine;
    });
  };
  mostra();
  return pannello(
    svg,
    [chips, ritardo.host, forza.host, smorza.host, tasto(tr`Una spinta`, spinta, true)],
    [
      nota,
      h(
        'p',
        {class: 'note'},
        tr`La figura in primo piano è quella effettiva, l’ombra è quella percepita, alla quale la correzione risponde; la spinta iniziale è di tre gradi, e oltre i ${CADUTO} il corpo è considerato caduto. A destra, le correzioni efficaci per il ritardo scelto: la forza è riferita al peso, che è compensato quando essa vale 1, come indica la linea tratteggiata, e lo smorzamento è riferito alla rapidità della caduta. In basso, l’inclinazione effettiva e quella percepita durante ${DURATA} secondi.`,
      ),
    ],
  );
}
