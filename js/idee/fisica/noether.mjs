// Ogni simmetria conserva qualcosa.
import {h, el, quieto} from '../../interfaccia/dom.mjs';
import {tasto, scritta, anima, pannello} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Nell’insegnamento scolastico energia, quantità di moto e momento angolare sono presentati come tre leggi distinte, delle quali Emmy Noether dimostrò nel 1918 l’origine comune, poiché ciascuna esprime l’invarianza delle leggi fisiche rispetto a una determinata operazione, compiuta sull’intero esperimento.',
  'Le operazioni sono tre, e consistono nel ripetere l’esperimento in un altro luogo, nel ruotare il laboratorio, nell’eseguire la prova in un altro momento: all’indifferenza delle leggi rispetto al luogo corrisponde la conservazione della quantità di moto, all’indifferenza rispetto alla direzione quella del momento angolare, all’indifferenza rispetto all’istante quella dell’energia.',
  {esperimento: true},
  {titolo: 'Il principio variazionale'},
  'La dimostrazione richiede una diversa descrizione del moto. Si consideri un corpo che si sposta da un punto a un altro in un tempo fissato, e si prendano in esame tutti i percorsi possibili, associando a ciascuno un numero, l’azione, che si ottiene sommando lungo l’intero percorso, istante per istante, la differenza fra l’energia cinetica K e l’energia potenziale U.',
  'Il percorso effettivo è contraddistinto da una proprietà: modificandolo di pochissimo a estremi fissi, l’azione rimane invariata, a meno di quantità trascurabili, così come sul fondo di una valle un piccolo spostamento in qualunque direzione lascia la quota pressoché immutata. Da questa condizione si deduce la meccanica di Newton, e una regola affine governa [[cammino|il percorso della luce]].',
  {titolo: 'La dimostrazione'},
  'Si supponga che le leggi siano indifferenti al luogo, vale a dire che l’azione rimanga la stessa quando un percorso viene traslato per intero, lateralmente, di un tratto ε piccolo a piacere.',
  'Si modifichi ora il percorso effettivo facendo in modo che all’inizio, in un tempo breve τ, il corpo si sposti lateralmente di ε, prosegua poi parallelamente alla traiettoria originale e vi ritorni poco prima della fine, in un secondo intervallo τ: poiché gli estremi sono rimasti immutati, l’azione deve conservare il valore iniziale, a meno di quantità trascurabili rispetto a ε.',
  'L’azione può variare in tre tratti. In quello centrale il percorso è semplicemente traslato e, in virtù della simmetria, il contributo è immutato, cosicché rimangono i due raccordi. Nel primo la velocità laterale v aumenta di ε/τ e l’energia cinetica ½mv² di mv · ε/τ, più un termine ½m(ε/τ)²; moltiplicando per la durata τ, l’azione aumenta di mvε, più un termine mε²/2τ che, fissato τ, è trascurabile rispetto a ε quando ε è molto minore di τ. Nel secondo raccordo la velocità diminuisce della stessa quantità e l’azione si riduce di mvε, dove v indica ora la velocità finale, mentre il contributo dell’energia potenziale, proporzionale a ετ, si annulla riducendo in seguito anche τ. Si ottiene così',
  {formula: 'm v(inizio) · ε  −  m v(fine) · ε  =  0'},
  {
    conclusione:
      'La quantità di moto mv ha pertanto lo stesso valore all’inizio e alla fine e, poiché i due istanti erano arbitrari, è costante durante l’intero moto. Per un corpo isolato la conclusione coincide con il principio di inerzia; il ragionamento si applica tuttavia senza modifiche a un sistema di più corpi che si attraggono o si respingono, traslati tutti insieme, e in questo caso a conservarsi è la somma delle quantità di moto, mentre quelle dei singoli corpi variano.',
  },
  {titolo: 'Rotazioni e traslazioni temporali'},
  'Per le rotazioni il procedimento è identico, poiché, se il percorso viene ruotato di un angolo ε attorno a un centro, un punto a distanza r si sposta di rε e nei raccordi compare mvr · ε, dove v è la componente della velocità perpendicolare al raggio: la grandezza conservata è mvr, il momento angolare.',
  'Nel caso del tempo il percorso viene ritardato di ε. La durata del primo raccordo aumenta di altrettanto, il che aggiunge all’azione (K − U)ε, ma il corpo lo percorre con velocità lievemente inferiore, e ciò sottrae 2Kε, cosicché il bilancio è −(K + U)ε, al quale all’arrivo si contrappone lo stesso termine con segno opposto.',
  {
    conclusione:
      'Se le leggi sono indifferenti all’istante, il contributo del tratto centrale è nullo e i due termini si compensano, dal che consegue che l’energia K + U ha lo stesso valore all’inizio e alla fine.',
  },
  {titolo: 'L’assenza di simmetria'},
  'Alla variazione di una grandezza corrisponde l’assenza di una simmetria: un sasso in caduta acquista quantità di moto verso il basso, poiché la presenza della Terra rende la direzione verticale diversa dalle altre, mentre nel piano orizzontale, dove tutti i luoghi si equivalgono, la quantità di moto è costante.',
  'Noether pervenne al teorema studiando la relatività generale, nella quale il bilancio dell’energia poneva difficoltà a David Hilbert e a Felix Klein. L’enunciato riguarda le simmetrie continue, composte di trasformazioni piccole a piacere, ed esula perciò da questa dimostrazione lo scambio fra destra e sinistra, che non è scomponibile in passaggi intermedi.',
]);

export const nesso = traduci([
  'Nelle quattro forme di Prasārita Pādottānāsana varia la presa delle mani, mentre la flessione della schiena, che il modello del corpo assume identica, rimane di 63 gradi: la costanza è in questo caso una convenzione del disegno, adottata per rappresentare ciò che le quattro forme hanno in comune.',
  'Il teorema di Noether fornisce qualcosa di ulteriore, ossia la ragione per cui una costanza è necessaria, e di una simile necessità nella sequenza non vi è traccia; la simmetria fra destra e sinistra, che vi ricorre di frequente, appartiene inoltre al tipo escluso dal teorema.',
]);

export const fonti = traduci([
  [
    'P. J. Olver, Emmy Noether: Symmetry and Conservation, 2017',
    'https://www-users.cse.umn.edu/~olver/t_/noether-sdea.pdf',
  ],
  ['C. Quigg, Colloquium: A Century of Noether’s Theorem', 'https://arxiv.org/pdf/1902.01989v1'],
  [
    'N. Byers, E. Noether’s Discovery of the Deep Connection Between Symmetries and Conservation Laws',
    'https://arxiv.org/pdf/physics/9807044',
  ],
]);

/* ---------- a body in four worlds ---------- */
export const MONDI = {
  vuoto: {
    t: tr`Nessuna forza`,
    f: () => [0, 0],
    U: () => 0,
    da: [-50, -20, 14, 6],
    dice: tr`Tutti i luoghi, le direzioni e gli istanti si equivalgono, e ogni grandezza è costante.`,
  },
  peso: {
    t: tr`Peso`,
    f: () => [0, -6],
    U: (x, y) => 6 * y,
    da: [-52, -34, 13, 27],
    dice: tr`La direzione verticale è diversa dalle altre, e la quantità di moto verticale varia. In orizzontale i luoghi si equivalgono.`,
  },
  centro: {
    t: tr`Centro attrattivo`,
    f: (x, y) => forzaCentro(x, y, 1),
    U: (x, y) => potCentro(x, y, 1),
    da: [36, 0, 0, 12],
    dice: tr`Il sistema è invariante per rotazioni attorno al centro, e il momento angolare è costante. I luoghi differiscono fra loro, e la quantità di moto varia.`,
  },
  battito: {
    t: tr`Centro variabile`,
    f: (x, y, t) => forzaCentro(x, y, 1 + 0.45 * Math.sin(1.1 * t)),
    U: (x, y, t) => potCentro(x, y, 1 + 0.45 * Math.sin(1.1 * t)),
    da: [36, 0, 0, 12],
    dice: tr`L’attrazione varia nel tempo, e con essa l’energia. Le direzioni continuano a equivalersi, e il momento angolare è costante.`,
  },
};
const KC = 7000;
const SOFT = 60;
const forzaCentro = (x, y, s) => {
  const r = (x * x + y * y + SOFT) ** 1.5;
  return [(-s * KC * x) / r, (-s * KC * y) / r];
};
const potCentro = (x, y, s) => (-s * KC) / Math.sqrt(x * x + y * y + SOFT);
export function moto(id, T = 8, passi = 1600) {
  const m = MONDI[id];
  const dt = T / passi;
  const d = ([x, y, u, v], t) => [u, v, ...m.f(x, y, t)];
  const piu = (a, b, k) => a.map((q, i) => q + k * b[i]);
  const o = [];
  let s = m.da;
  for (let i = 0; i <= passi; i++) {
    const t = i * dt;
    const [x, y, u, v] = s;
    o.push({t, x, y, g: [u, v, x * v - y * u, (u * u + v * v) / 2 + m.U(x, y, t)]});
    const a = d(s, t);
    const b = d(piu(s, a, dt / 2), t + dt / 2);
    const c = d(piu(s, b, dt / 2), t + dt / 2);
    const e = d(piu(s, c, dt), t + dt);
    s = s.map((q, j) => q + (dt / 6) * (a[j] + 2 * b[j] + 2 * c[j] + e[j]));
  }
  return o;
}
export const ampiezza = (o, i) => Math.max(...o.map(p => p.g[i])) - Math.min(...o.map(p => p.g[i]));
export function esperimento() {
  const NOMI = [tr`moto orizzontale, mv`, tr`moto verticale, mv`, tr`momento angolare`, tr`energia`];
  const svg = el('svg', {
    viewBox: '0 0 260 124',
    class: 'few',
    role: 'img',
    'aria-label': tr`La traiettoria di un corpo e l’andamento di quattro grandezze`,
  });
  const nota = h('p', {class: 'reading-line', role: 'status'});
  const chi = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Mondo`});
  let o;
  let ferma = null;
  let palla;
  let segni;
  const X = x => 62 + x * 0.92;
  const Y = y => 62 - y * 0.92;
  const tx = i => 134 + (i / (o.length - 1)) * 120;
  const scala = [];
  const posa = i => {
    const p = o[i];
    palla.setAttribute('cx', X(p.x));
    palla.setAttribute('cy', Y(p.y));
    segni.forEach((e, j) => {
      e.setAttribute('cx', tx(i));
      e.setAttribute('cy', scala[j](p.g[j]));
    });
  };
  const scegli = k => {
    ferma?.();
    o = moto(k);
    chi.replaceChildren(
      ...Object.entries(MONDI).map(([q, m]) =>
        h('button', {type: 'button', 'aria-pressed': q === k, onclick: () => scegli(q)}, m.t),
      ),
    );
    const v = o.filter((_, i) => i % 8 === 0);
    const righe = NOMI.map((n, j) => {
      const a = ampiezza(o, j);
      const fisso = a < 1e-3 * Math.max(1, Math.abs(o[0].g[j]));
      const min = Math.min(...o.map(p => p.g[j]));
      const y0 = 16 + j * 29;
      scala[j] = q => (fisso ? y0 + 5 : y0 + 11 - ((q - min) / a) * 14);
      return [
        scritta(134, y0 - 7, n, {'text-anchor': 'start', fill: fisso ? 'var(--campo)' : 'var(--soft)'}),
        el('path', {
          d: v.map((p, i) => `${i ? 'L' : 'M'}${tx(i * 8).toFixed(1)} ${scala[j](p.g[j]).toFixed(1)}`).join(''),
          fill: 'none',
          stroke: fisso ? 'var(--campo)' : 'var(--muted)',
          'stroke-width': fisso ? 1.6 : 0.9,
        }),
      ];
    });
    palla = el('circle', {r: 3, fill: 'var(--bright)', stroke: 'var(--campo)', 'stroke-width': 1});
    segni = NOMI.map(() => el('circle', {r: 1.8, fill: 'var(--bright)'}));
    svg.replaceChildren(
      el('rect', {x: 4, y: 4, width: 116, height: 116, fill: 'none', stroke: 'var(--line-2)', 'stroke-width': 0.5}),
      k === 'centro' || k === 'battito'
        ? el('circle', {cx: X(0), cy: Y(0), r: 4, fill: 'var(--gold)'})
        : k === 'peso'
          ? el('path', {d: 'M112 12V28M109 24L112 28L115 24', fill: 'none', stroke: 'var(--gold)', 'stroke-width': 1.2})
          : '',
      el('path', {
        d: v.map((p, i) => `${i ? 'L' : 'M'}${X(p.x).toFixed(1)} ${Y(p.y).toFixed(1)}`).join(''),
        fill: 'none',
        stroke: 'var(--gold)',
        'stroke-width': 0.7,
        'stroke-opacity': 0.7,
      }),
      palla,
      ...righe.flat(),
      ...segni,
    );
    posa(0);
    nota.textContent = MONDI[k].dice;
  };
  const via = () => {
    ferma?.();
    let t = 0;
    if (quieto()) return posa(o.length - 1);
    ferma = anima(svg, d => {
      t += d;
      posa(Math.min(o.length - 1, Math.round((t / 8) * (o.length - 1))));
      return t < 8;
    });
  };
  scegli('peso');
  return pannello(
    svg,
    [chi, tasto(tr`Avvia`, via, true)],
    [
      nota,
      h(
        'p',
        {class: 'note'},
        tr`Le linee colorate rappresentano le grandezze conservate. Il momento angolare è calcolato rispetto al centro del riquadro.`,
      ),
    ],
  );
}
