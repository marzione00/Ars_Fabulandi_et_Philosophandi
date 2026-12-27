// A chi tocca per primo.
import {h, el} from '../../interfaccia/dom.mjs';
import {inCifre} from '../../nucleo/testo.mjs';
import {cursore, scritta, pannello} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Due bambini si dividono una torta scegliendo a turno la fetta migliore fra quelle rimaste, e chi comincia gode di un vantaggio che, con un’alternanza semplice, si ripete a ogni giro. Per compensarlo si può invertire l’ordine nel secondo giro, facendo scegliere prima Anna e poi Bruno, quindi prima Bruno e poi Anna; permane un vantaggio di entità minore, per eliminare il quale si inverte l’intero blocco di quattro turni, e il procedimento può essere proseguito indefinitamente, con un raddoppio a ogni passaggio.',
  'Indicando i due bambini con A e B si ottiene A B, poi A B B A, poi A B B A B A A B. La successione che ne risulta prende il nome da Axel Thue, che la studiò nel 1906, e da Marston Morse, che la riscoprì nel 1921, sebbene l’avesse già impiegata Eugène Prouhet nel 1851, in virtù della proprietà di cui si tratta in questa pagina.',
  {esperimento: true},
  {titolo: 'Le quantità che si equivalgono'},
  'Numerando i turni a partire da 0, con otto turni ad A spettano 0, 3, 5, 6 e a B 1, 2, 4, 7: le due somme sono uguali, 14 e 14, e lo sono anche le somme dei quadrati, 70 e 70, mentre con sedici turni l’uguaglianza si estende ai cubi.',
  'Il significato è il seguente. Se il valore di ciò che si riceve diminuisce di una quantità fissa a ogni turno, contano soltanto le somme dei numeri di turno, e quattro turni sono sufficienti a garantire l’equità; se la diminuzione accelera intervengono anche i quadrati, e ne occorrono otto; l’alternanza semplice favorisce chi comincia, qualunque sia il numero dei turni.',
  {titolo: 'La dimostrazione'},
  'Si consideri un blocco di n turni nel quale ad A e a B spettino lo stesso numero di turni e le stesse somme delle potenze fino a un determinato grado d. Il blocco doppio si ottiene accostandogli una copia con i ruoli scambiati: ad A spettano allora i precedenti turni di A e, traslati di n, i precedenti turni di B; a B spetta l’insieme complementare.',
  'Si confrontino ora le somme delle potenze di grado d + 1. Per i turni traslati occorre sviluppare (x + n)ᵈ⁺¹, che è uguale a xᵈ⁺¹ più una combinazione di potenze di grado inferiore, e poiché i termini di grado massimo compaiono, per ciascuno dei due, una volta sui precedenti turni di A e una volta su quelli di B, il totale è lo stesso, e nella differenza essi si elidono.',
  {
    conclusione:
      'Rimangono potenze di grado non superiore a d, le cui somme erano uguali per ipotesi e si elidono anch’esse, cosicché il blocco doppio estende l’uguaglianza di un grado. A partire da un solo turno, ogni raddoppio aumenta di uno il grado: con due turni si equivale il numero dei turni, con quattro la somma, con otto i quadrati, con sedici i cubi.',
  },
  {titolo: 'Il calcolo diretto di un termine'},
  'Per stabilire a chi spetti il turno n non è necessario ricostruire i precedenti, poiché è sufficiente scrivere n in base due e contare le cifre 1: se il loro numero è pari il turno spetta ad A, se è dispari a B, cosicché il turno 6, che in base due è 110 e contiene due 1, spetta ad A. Per leggere le cifre e conservare la parità basta una macchina con due soli stati, del genere descritto a proposito della [[palindromo|memoria degli automi]]. Thue dimostrò inoltre che nella successione, per quanto la si prolunghi, nessun blocco compare tre volte consecutive.',
]);

export const nesso = traduci([
  'Nell’Ashtanga l’esecuzione comincia di norma dal lato destro, cosicché il sinistro è sempre praticato con il corpo lievemente più affaticato, o più caldo; se il lato iniziale seguisse, da una posizione alla successiva, l’ordine destra, sinistra, sinistra, destra, l’asimmetria si ripartirebbe fra i due lati.',
  'Il calcolo considera il solo ordine; la scelta della tradizione può essere dipesa da altre ragioni.',
]);

export const fonti = traduci([
  [
    'J.-P. Allouche, J. Shallit, The ubiquitous Prouhet-Thue-Morse sequence',
    'https://cs.uwaterloo.ca/%7Eshallit/Papers/ubiq.pdf',
  ],
  [
    'Voce «Thue-Morse sequence», Encyclopedia of Mathematics',
    'https://encyclopediaofmath.org/wiki/Thue-Morse_sequence',
  ],
]);

/* ---------- taking turns ---------- */
export const turni = (n, modo) =>
  Array.from({length: n}, (_, i) =>
    modo === 'alterna' ? i % 2 : modo === 'coppie' ? [0, 1, 1, 0][i % 4] : i.toString(2).replace(/0/g, '').length % 2,
  );
export const potenze = (v, p) => [0, 1].map(l => v.reduce((s, x, i) => (x === l ? s + i ** p : s), 0));
export function esperimento() {
  const MODI = [
    ['alterna', tr`Sempre la destra per prima`],
    ['coppie', tr`A coppie invertite`],
    ['thue', tr`Thue e Morse`],
  ];
  const svg = el('svg', {
    viewBox: '0 0 260 96',
    class: 'few',
    role: 'img',
    'aria-label': tr`Qualità di ogni turno, per lato`,
  });
  const nota = h('p', {class: 'reading-line', role: 'status'});
  const LETTERE = [tr`destra`, tr`sinistra`].map(x => x[0].toUpperCase());
  const scelta = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Ordine dei turni`});
  let modo = 'alterna';
  const mostra = () => {
    const n = 2 ** E.v;
    const v = turni(n, modo);
    const q = i => 100 - A.v * i - B.v * i * i;
    const w = 244 / n;
    const m = [0, 1].map(l => v.reduce((s, x, i) => (x === l ? s + q(i) : s), 0) / (n / 2));
    const [p1, p2, p3] = [1, 2, 3].map(p => potenze(v, p));
    svg.replaceChildren(
      el('line', {x1: 8, x2: 252, y1: 80.5, y2: 80.5, stroke: 'var(--edge)', 'stroke-width': 0.5}),
      ...v.flatMap((x, i) => [
        el('rect', {
          x: 8 + i * w + w * 0.1,
          width: w * 0.8,
          y: 80 - q(i) * 0.7,
          height: q(i) * 0.7,
          fill: x ? 'var(--campo)' : 'var(--gold)',
          'fill-opacity': 0.85,
        }),
        scritta(8 + i * w + w / 2, 90, LETTERE[x], {fill: x ? 'var(--campo)' : 'var(--gold)'}),
      ]),
    );
    scelta.replaceChildren(
      ...MODI.map(([k, t]) =>
        h(
          'button',
          {
            type: 'button',
            'aria-pressed': k === modo,
            onclick: () => {
              modo = k;
              mostra();
            },
          },
          t,
        ),
      ),
    );
    nota.textContent = tr`Qualità media dei turni: destra ${inCifre(m[0], 2)}, sinistra ${inCifre(m[1], 2)}. Somme dei numeri di turno, contati da zero: ${p1[0]} e ${p1[1]}; dei quadrati: ${inCifre(p2[0])} e ${inCifre(p2[1])}; dei cubi: ${inCifre(p3[0])} e ${inCifre(p3[1])}.`;
  };
  const E = cursore(tr`Turni`, {min: 1, max: 4, v: 3, mostra: x => String(2 ** x), cambia: () => mostra()});
  const A = cursore(tr`Diminuzione a ogni turno`, {
    min: 0,
    max: 3,
    passo: 0.25,
    v: 2,
    mostra: x => inCifre(x, 2),
    cambia: () => mostra(),
  });
  const B = cursore(tr`Accelerazione della diminuzione`, {
    min: 0,
    max: 0.2,
    passo: 0.02,
    v: 0.1,
    mostra: x => inCifre(x, 2),
    cambia: () => mostra(),
  });
  mostra();
  return pannello(svg, [scelta, E.host, A.host, B.host], nota);
}
