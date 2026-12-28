// How far two distributions are: the metric of Fisher and Rao, and the sphere on which it becomes ordinary length.
import {h, el, quieto} from '../../interfaccia/dom.mjs';
import {inCifre} from '../../nucleo/testo.mjs';
import {asana, FAMIGLIE} from '../../nucleo/repertorio.mjs';
import {BLOCCHI, blocco} from '../../contenuti/blocchi.mjs';
import {pesi} from '../../letture/calcolo.mjs';
import {anima, cursore, pannello, scritta, tasto} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Una moneta che cade su testa 50 volte su 100 e una che vi cade 51 volte su 100 sono quasi indistinguibili: per riconoscere quale delle due si abbia in mano, con un rischio di errore del 5 per cento, occorrono circa 27.000 lanci. Se invece la prima non cade mai su testa e la seconda vi cade una volta su 100, è sufficiente attendere la prima testa, e con lo stesso rischio bastano 299 lanci. In entrambi i casi le due probabilità differiscono di un centesimo, e la semplice sottrazione è pertanto inadeguata a esprimere quanto due leggi del caso siano lontane.',
  'La questione riguarda anche le sequenze di āsana, ciascuna delle quali ripartisce il tempo fra le famiglie di posizioni e può essere descritta da un elenco di frazioni di somma 1, ossia da una distribuzione di probabilità, nella quale ogni frazione esprime la probabilità che un istante scelto a caso appartenga a quella famiglia. Una geometria fondata sulla facilità con cui due distribuzioni si distinguono fu concepita da Harold Hotelling nel 1929 e, indipendentemente, da Calyampudi Radhakrishna Rao, che la pubblicò a Calcutta nel 1945, a partire dalla nozione di informazione introdotta da Ronald Fisher.',
  {titolo: 'L’unità di misura'},
  'In una serie di n lanci la frazione delle teste oscilla attorno alla probabilità p, e la sua oscillazione tipica, detta scarto quadratico medio, è la radice quadrata di p(1 − p)/n: essa è massima per la moneta equilibrata e si riduce a zero quando uno dei due esiti diventa certo. Una piccola differenza δ fra due monete si riconosce quando supera tale oscillazione, e conviene pertanto assumere quest’ultima come unità di misura. Tralasciato il numero dei lanci, uguale per tutte le coppie, il quadrato della differenza così espressa è δ²/(p(1 − p)), che equivale a una somma di due termini.',
  {formula: 'ds²  =  δ²/p + δ²/(1 − p)'},
  'Ciascun termine riguarda un esito, giacché la probabilità di croce varia quanto quella di testa, in verso opposto, e la forma si estende immutata a un numero qualsiasi di esiti: il quadrato della distanza fra due distribuzioni vicine è la somma dei rapporti δ²/p, nella quale ogni esito contribuisce con la propria variazione e con la propria probabilità. Moltiplicata per il numero delle osservazioni, la somma coincide con la grandezza che Karl Pearson introdusse nel 1900 per confrontare le frequenze osservate con quelle attese, e sulla quale si fonda il test del chi quadrato.',
  {formula: 'ds²  =  somma di δ²/p'},
  'La formula vale per spostamenti piccoli, lungo i quali i denominatori possano considerarsi costanti, e svolge la funzione della scala in una carta geografica nella quale essa muti da un luogo all’altro. Per due distribuzioni lontane occorre dunque tracciare un cammino, sommare le lunghezze dei suoi tratti, ciascuna misurata con la scala del luogo, e scegliere il cammino più breve.',
  {esperimento: true},
  {titolo: 'Il passaggio alle radici'},
  'La ricerca del cammino più breve, laboriosa nelle coordinate originarie, diventa elementare se a ogni probabilità p si sostituisce la sua radice quadrata x. Poiché la somma delle probabilità è 1, è uguale a 1 anche la somma dei quadrati delle nuove coordinate, e per il teorema di Pitagora ogni distribuzione diventa un punto a distanza 1 dall’origine: con due esiti si ottiene un quarto di circonferenza, con tre un ottavo di sfera, e con un numero maggiore la figura corrispondente in uno spazio di altrettante dimensioni.',
  {formula: 'x  =  √p,    somma di x²  =  1'},
  {
    conclusione:
      'Quando p varia di δ, la radice varia di √(p + δ) − √p, differenza che, moltiplicata e divisa per la somma delle stesse radici, diventa δ/(√(p + δ) + √p). Per uno spostamento piccolo il denominatore è 2√p, cosicché il quadrato della variazione è δ²/(4p), e la somma dei rapporti δ²/p risulta quattro volte la somma dei quadrati delle variazioni di x, ossia quattro volte il quadrato della lunghezza ordinaria. La lunghezza statistica è dunque, in ogni punto e in ogni direzione, il doppio di quella misurata sulla superficie della sfera: la scala variabile è scomparsa, e gli ovali dell’esperimento, di ampiezza e forma diverse, diventano cerchi uguali.',
  },
  {titolo: 'Il cammino più breve sulla sfera'},
  'Si collochi al polo il primo dei due punti da congiungere, e si scomponga ogni piccolo tratto di un cammino in uno spostamento lungo il meridiano e in uno lungo il parallelo. I due spostamenti sono perpendicolari, e la lunghezza del tratto è pertanto almeno uguale a quella del primo. Per raggiungere il secondo punto gli spostamenti lungo i meridiani devono coprire almeno la sua distanza angolare dal polo, e il minimo si ottiene soltanto quando quelli lungo i paralleli sono tutti nulli, ossia percorrendo un solo meridiano, che è un arco di cerchio massimo.',
  {
    conclusione:
      'Sulla sfera di raggio 1 la lunghezza dell’arco è l’angolo fra i due raggi, il cui coseno è la somma dei prodotti delle coordinate corrispondenti: se p e q sono le probabilità che le due distribuzioni assegnano allo stesso esito, ogni prodotto è √p · √q, ossia √(p · q). L’arco rimane inoltre nella regione delle coordinate positive o nulle, poiché ogni suo punto si ottiene sommando i due estremi con coefficienti positivi, e corrisponde quindi a distribuzioni effettive. La distanza fra le due distribuzioni è il doppio di quell’angolo.',
  },
  {formula: 'D  =  2 · arccos( somma di √(p · q) )'},
  'La distanza è nulla soltanto fra distribuzioni identiche e raggiunge il valore massimo, π, quando le due distribuzioni sono prive di esiti in comune, poiché tutti i prodotti si annullano e i raggi sono perpendicolari. Fra le monete 0,50 e 0,51 essa vale 0,02, fra 0 e 0,01 vale 0,20, dieci volte tanto; e poiché per distribuzioni vicine il numero delle osservazioni necessarie è inversamente proporzionale al quadrato della distanza, il rapporto atteso fra i lanci è 100, prossimo al valore di 90 che si ricava dai numeri indicati all’inizio.',
  {titolo: 'L’effetto dei raggruppamenti'},
  'Chi riunisce due esiti in uno solo rinuncia a una parte dei dati, e la sua capacità di distinguere due distribuzioni può soltanto diminuire. Una distanza che misuri tale capacità deve pertanto ridursi, o rimanere uguale, a ogni raggruppamento, e la proprietà si verifica confrontando la somma che precede l’unione con quella che la segue.',
  {
    conclusione:
      'Siano p₁ e p₂ le probabilità dei due esiti nella prima distribuzione, q₁ e q₂ quelle nella seconda: nella somma il contributo √(p₁q₁) + √(p₂q₂) è sostituito da √((p₁ + p₂)(q₁ + q₂)). Il quadrato del secondo supera quello del primo di p₁q₂ + p₂q₁ − 2√(p₁q₂ · p₂q₁), che è il quadrato della differenza fra √(p₁q₂) e √(p₂q₁) ed è quindi positivo o nullo. La somma perciò aumenta o rimane uguale, e l’angolo diminuisce o rimane uguale. L’uguaglianza si verifica quando il rapporto fra p₁ e p₂ è lo stesso che fra q₁ e q₂, ossia quando le due distribuzioni ripartiscono il gruppo nello stesso modo, e la distinzione fra i due esiti era priva di utilità.',
  },
  'Nel 1972 Nikolaj Čencov dimostrò che la proprietà individua la metrica: fra tutte quelle espresse, come questa, da una formula di secondo grado negli spostamenti, la metrica di Fisher e Rao è la sola, a meno dell’unità di misura, che nessuna elaborazione dei dati accresca, qualunque sia il numero degli esiti. La dimostrazione, che richiede altri strumenti, è qui omessa.',
  {titolo: 'Portata e limiti'},
  'Il rapporto con il numero delle osservazioni è esatto soltanto al limite, per distribuzioni vicine e osservazioni numerose: fra distribuzioni lontane la lunghezza dell’arco rimane la somma di tratti dotati di quel significato, ma è insufficiente a stabilire da sola una probabilità di errore. Il valore dipende inoltre dagli esiti che si è scelto di distinguere, e quando le frequenze sono stimate da pochi dati due campioni della medesima distribuzione si trovano a una distanza positiva.',
  'Fra distribuzioni vicine la distanza si collega all’[[entropia|entropia]]: chi trasmette le figure di una sequenza con un codice costruito sulle frequenze di un’altra spende in media, oltre al limite di Shannon, circa 0,72 · D² bit per figura. L’informazione di Fisher fissa inoltre la precisione massima delle stime, secondo la disuguaglianza di Cramér e Rao, contenuta anch’essa nell’articolo del 1945, e nell’apprendimento automatico Shun’ichi Amari ne ricavò, negli anni Novanta, il gradiente naturale, che regola i passi dell’apprendimento sulla distanza fra le distribuzioni prodotte dal modello, indipendentemente dai parametri scelti per descriverle.',
]);

export const nesso = traduci([
  'Secondo il tempo assegnato a ciascuna famiglia di posizioni, la prima serie completa e il nucleo di quella intermedia distano 1,53, quasi la metà del massimo. La loro [[distanza|distanza di modifica]] è invece la maggiore possibile, poiché nessuna posizione ricorre in entrambe: le due misure rispondono a domande diverse, l’una sulla ripartizione del tempo, l’altra sulla successione delle figure, cosicché fra una sequenza e la stessa in altro ordine la prima è nulla e la seconda positiva.',
  'L’effetto dei raggruppamenti è evidente nel confronto fra le posizioni sedute della prima serie e le āsana della Haṭhapradīpikā. Se le famiglie sono ridotte a tre gruppi, le due sequenze trascorrono a terra circa il 96 per cento del tempo e distano meno di 0,02; se tutte le famiglie sono distinte, la distanza sale a 1,92, poiché la prima dedica due terzi del tempo ai piegamenti in avanti, la seconda quasi la metà alle sedute e il 30 per cento alle posizioni supine. I tempi sono quelli adottati dal sito, e la misura tace sul respiro, sullo sforzo e sugli effetti.',
]);

export const fonti = traduci([
  [
    'I. Bengtsson, Geometrical Statistics: Classical and Quantum, 2005, con le ellissi e l’ottante di sfera',
    'https://arxiv.org/abs/quant-ph/0509017',
  ],
  ['F. Nielsen, An Elementary Introduction to Information Geometry, 2020', 'https://arxiv.org/abs/1808.08271'],
  [
    'C. R. Rao’s Foundational Contributions to Statistics, American Statistical Association, 2020',
    'https://magazine.amstat.org/blog/2020/09/01/crrao/',
  ],
  [
    'A. Fujiwara, Hommage to Chentsov’s Theorem, Information Geometry, 2022',
    'https://doi.org/10.1007/s41884-022-00077-7',
  ],
  [
    'S. Amari, Neural Learning in Structured Parameter Spaces: Natural Riemannian Gradient, 1996',
    'https://papers.nips.cc/paper/1996/hash/39e4973ba3321b80f37d9b55f63ed8b8-Abstract.html',
  ],
  ['Voce «Pearson’s chi-squared test», Wikipedia', 'https://en.wikipedia.org/wiki/Pearson%27s_chi-squared_test'],
]);

/* ---------- distributions and distances ---------- */
const somma = v => v.reduce((s, x) => s + x, 0);
/** 2 arccos of the sum of the roots of the products. */
export const distanza = (p, q) => 2 * Math.acos(Math.min(1, somma(p.map((x, i) => Math.sqrt(x * q[i])))));
/** The three groups of the figure: standing, on arms or inverted, on the ground. */
export const gruppo = famiglia => (famiglia < 2 ? 0 : famiglia === 7 || famiglia === 8 ? 1 : 2);
/** The share of the time that a ready sequence gives to every family, or to every group. */
export function quote(id, classe = x => x, quante = FAMIGLIE.length) {
  const v = Array(quante).fill(0);
  for (const [k, n] of pesi(blocco(id).sezioni, 'istante')) v[classe(asana(k).f)] += n;
  const totale = somma(v);
  return v.map(x => x / totale);
}
export const inGruppi = id => quote(id, gruppo, 3);

const sequenzaDi = (n, f) => Array.from({length: n + 1}, (_, i) => f(i / n));
const quadrati = v => v.map(x => x * x);
/** The points of the shortest path, as probabilities. */
export function arco(p, q, n = 48) {
  const a = distanza(p, q) / 2;
  if (a < 1e-6) return [p, q];
  return sequenzaDi(n, t =>
    quadrati(p.map((x, i) => (Math.sin((1 - t) * a) * Math.sqrt(x) + Math.sin(t * a) * Math.sqrt(q[i])) / Math.sin(a))),
  );
}
/** The points of the straight segment, closer together towards the ends, where a probability may vanish. */
export const segmento = (p, q, n = 48) =>
  sequenzaDi(n, t => {
    const s = (1 - Math.cos(Math.PI * t)) / 2;
    return p.map((x, i) => (1 - s) * x + s * q[i]);
  });
export const lunghezza = via => somma(via.slice(1).map((p, i) => distanza(via[i], p)));

/* The frequencies observed in OSSERVATE trials fall 95 times in 100, or little less, within this angle on the sphere:
   the square of the statistical distance, multiplied by the trials, follows the chi squared law with two degrees. */
export const OSSERVATE = 100;
const CHI = 5.991;
const RAGGIO = Math.sqrt(CHI / OSSERVATE) / 2;
export function cerchio(p) {
  const c = p.map(Math.sqrt);
  // Two directions perpendicular to the radius and to each other.
  const k = c.indexOf(Math.min(...c));
  const u = c.map((x, i) => (i === k ? 1 : 0) - x * c[k]);
  const lungo = Math.hypot(...u);
  const e = u.map(x => x / lungo);
  const f = [c[1] * e[2] - c[2] * e[1], c[2] * e[0] - c[0] * e[2], c[0] * e[1] - c[1] * e[0]];
  return sequenzaDi(48, t => {
    const g = 2 * Math.PI * t;
    return quadrati(
      c.map((x, i) => Math.cos(RAGGIO) * x + Math.sin(RAGGIO) * (Math.cos(g) * e[i] + Math.sin(g) * f[i])),
    );
  });
}

/* ---------- the experiment ---------- */
const CENTRI = [
  [1 / 3, 1 / 3, 1 / 3],
  [0.8, 0.1, 0.1],
  [0.1, 0.8, 0.1],
  [0.1, 0.1, 0.8],
  [0.45, 0.45, 0.1],
  [0.45, 0.1, 0.45],
  [0.1, 0.45, 0.45],
];
const S = {x: 130, y: 106, scala: 112};
/** A distribution seen along the diagonal of the three axes, with every probability raised to a power. */
export function veduta(p, esponente) {
  const [a, b, c] = p.map(x => Math.max(0, x) ** esponente);
  return [S.x + (S.scala * (b - a)) / Math.SQRT2, S.y - (S.scala * (2 * c - a - b)) / Math.sqrt(6)];
}
const linea = (punti, e) =>
  punti
    .map(
      (p, i) =>
        (i ? 'L' : 'M') +
        veduta(p, e)
          .map(x => inPunti(x))
          .join(' '),
    )
    .join('');
const inPunti = x => x.toFixed(2);
const vertice = i => [0, 1, 2].map(j => (i === j ? 1 : 0));
const LATI = [0, 1, 2].map(i => segmento(vertice(i), vertice((i + 1) % 3)));
// The lines on which one probability is constant.
const RETE = [0.2, 0.4, 0.6, 0.8].flatMap(c =>
  [0, 1, 2].map(i => {
    const estremo = j => [0, 1, 2].map(k => (k === i ? c : k === (i + j) % 3 ? 1 - c : 0));
    return segmento(estremo(1), estremo(2), 24);
  }),
);
const COLORI = ['var(--gold)', 'var(--bright)'];

function disegnaSfera(svg, scelte, e) {
  const [p, q] = scelte.map(inGruppi);
  const contorno = `${LATI.map((l, i) => linea(l, e).replace('M', i ? 'L' : 'M')).join('')}Z`;
  const punto = (v, a) => {
    const [cx, cy] = veduta(v, e).map(inPunti);
    return el('circle', {cx, cy, ...a});
  };
  // The letters keep to the outer sides of the two points.
  const verso = veduta(p, e)[0] <= veduta(q, e)[0] ? 1 : -1;
  const segno = (v, lettera, i) => {
    const [x, y] = veduta(v, e);
    return [
      punto(v, {r: 3.4, fill: COLORI[i], stroke: 'var(--deep)', 'stroke-width': 0.8}),
      scritta(inPunti(x + (i ? 1 : -1) * verso * 8.4), inPunti(y + 2.9), lettera, {
        'font-size': 8,
        'font-weight': 600,
        fill: COLORI[i],
        stroke: 'var(--deep)',
        'stroke-width': 2,
        'paint-order': 'stroke',
      }),
    ];
  };
  const tratto = (d, a) => el('path', {d, fill: 'none', 'stroke-linejoin': 'round', ...a});
  const nomi = [tr`in piedi`, tr`appoggi, inversioni`, tr`a terra`];
  const sotto = 13 + 34 * (1 - e); // the lower side swells as the triangle becomes a sphere
  const nome = (i, dy) => {
    const [x, y] = veduta(vertice(i), e);
    // The longest name ends at the edge of the drawing.
    const dove = i === 1 ? [258, 'end'] : [inPunti(x), 'middle'];
    return scritta(dove[0], inPunti(y + dy), nomi[i], {'font-size': 7, 'text-anchor': dove[1]});
  };
  svg.replaceChildren(
    el('path', {d: contorno, fill: 'var(--campo)', 'fill-opacity': 0.1, stroke: 'var(--campo)', 'stroke-width': 1}),
    ...RETE.map(l => tratto(linea(l, e), {stroke: 'var(--campo)', 'stroke-opacity': 0.4, 'stroke-width': 0.5})),
    ...CENTRI.map(c =>
      el('path', {
        d: `${linea(cerchio(c), e)}Z`,
        fill: 'var(--campo)',
        'fill-opacity': 0.42,
        stroke: 'var(--campo)',
        'stroke-width': 0.8,
      }),
    ),
    tratto(linea(segmento(p, q), e), {stroke: 'var(--soft)', 'stroke-width': 1, 'stroke-dasharray': '3 2.4'}),
    ...BLOCCHI.filter(b => !scelte.includes(b.id)).map(b => {
      const altro = punto(inGruppi(b.id), {r: 1.7, fill: 'var(--soft)'});
      altro.append(el('title', {}, b.titolo));
      return altro;
    }),
    tratto(linea(arco(p, q), e), {stroke: 'var(--bright)', 'stroke-width': 2}),
    ...segno(p, 'A', 0),
    ...segno(q, 'B', 1),
    nome(0, sotto),
    nome(1, sotto),
    nome(2, -6),
  );
}

const RIGA = 20;
function disegnaQuote(svg, scelte) {
  const v = scelte.map(id => quote(id));
  const righe = FAMIGLIE.map((nome, f) => ({nome, f})).filter(({f}) => v.some(x => x[f] > 0));
  const massimo = Math.max(...v.flat());
  // The bars begin after the longest name, which on a telephone takes 5.4 units for every letter.
  const inizio = 5 + 5.4 * Math.max(...righe.map(r => r.nome.length));
  const largo = 230 - inizio;
  svg.setAttribute('viewBox', `0 0 260 ${righe.length * RIGA + 2}`);
  svg.replaceChildren(
    ...righe.flatMap(({nome, f}, i) => [
      scritta(0, inPunti((i + 0.5) * RIGA + 2.6), nome, {'text-anchor': 'start', 'font-size': 7.4}),
      ...v.flatMap((x, j) => {
        const y = i * RIGA + 2.4 + j * 8.2;
        const fine = inizio + (x[f] / massimo) * largo;
        return [
          el('rect', {x: inPunti(inizio), y: inPunti(y), width: inPunti(fine - inizio), height: 6.6, fill: COLORI[j]}),
          scritta(inPunti(fine + 4), inPunti(y + 5.9), `${inCifre(100 * x[f], 0)}%`, {
            'text-anchor': 'start',
            'font-size': 7,
          }),
        ];
      }),
    ]),
  );
}

export function esperimento() {
  const scelte = ['serie-1', 'serie-2'];
  const sfera = el('svg', {
    class: 'few',
    viewBox: '0 0 260 196',
    role: 'img',
    'aria-label': tr`Le ripartizioni del tempo fra tre gruppi, come punti di un triangolo o di un ottavo di sfera`,
  });
  const barre = el('svg', {
    class: 'few',
    role: 'img',
    'aria-label': tr`Quota di tempo di ogni famiglia nelle due sequenze`,
  });
  const nota = h('p', {class: 'reading-line', role: 'status'});
  let ferma = () => {};
  const trasforma = cursore(tr`Esponente`, {
    min: 0,
    max: 100,
    v: 0,
    mostra: t => inCifre(1 - t / 200, 2),
    cambia: () => {
      ferma();
      disegna();
    },
  });
  const passa = tasto('', () => {
    ferma();
    const meta = trasforma.v < 100 ? 100 : 0;
    if (quieto()) {
      trasforma.metti(meta);
      return disegna();
    }
    let t = trasforma.v;
    ferma = anima(sfera, d => {
      t = meta ? Math.min(100, t + 70 * d) : Math.max(0, t - 70 * d);
      trasforma.metti(Math.round(t));
      disegna();
      return t !== meta;
    });
  });
  function disegna() {
    disegnaSfera(sfera, scelte, 1 - trasforma.v / 200);
    passa.textContent = trasforma.v < 100 ? tr`Passa alle radici` : tr`Torna alle probabilità`;
  }
  function mostra() {
    disegna();
    disegnaQuote(barre, scelte);
    const [p, q] = scelte.map(inGruppi);
    const D = distanza(...scelte.map(id => quote(id)));
    nota.textContent = tr`Distanza fra A e B: ${inCifre(D, 2)}, su un massimo di ${inCifre(Math.PI, 2)}, se tutte le famiglie sono distinte; ${inCifre(distanza(p, q), 3)} se sono riunite nei tre gruppi della figura, dove il segmento rettilineo misurerebbe ${inCifre(lunghezza(segmento(p, q, 400)), 3)}.`;
  }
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
  mostra();
  return pannello(
    h('div', {class: 'alignment'}, sfera, barre),
    [menu(tr`Sequenza A`, 0), menu(tr`Sequenza B`, 1), trasforma.host, passa],
    [
      nota,
      h(
        'p',
        {class: 'note'},
        tr`Ogni punto del triangolo è una ripartizione del tempo fra tre gruppi di famiglie, e ciascun vertice rappresenta una sequenza composta di un solo gruppo; i punti minori sono le altre sequenze del sito. Ogni ovale comprende le frequenze che si osservano, circa 95 volte su 100, esaminando ${OSSERVATE} istanti scelti a caso. Il cursore eleva le probabilità a una potenza, dall’esponente 1 fino a un mezzo, che equivale alla radice quadrata: il triangolo diventa un ottavo di sfera e gli ovali diventano cerchi uguali, che la prospettiva assottiglia verso i bordi. La linea continua è il cammino più breve, quella tratteggiata il segmento rettilineo. Sotto, la quota di ogni famiglia nelle due sequenze.`,
      ),
    ],
  );
}
