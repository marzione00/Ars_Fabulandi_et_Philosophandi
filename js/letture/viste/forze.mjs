// An asana with its weights and the reactions of the ground, all on one scale.
import {el} from '../../interfaccia/dom.mjs';
import {GLIFI, asana} from '../../nucleo/repertorio.mjs';
import {tr} from '../../nucleo/lingua.mjs';
import {FORZE} from '../forze.mjs';

const LUNGA = 20; // length of the arrow of the whole weight, in units of the figure
const SOTTO = 33; // room under the ground, for the reactions and their names
const LATO = 14;
const PESO = 'var(--cyan)';
const SUOLO = 'var(--gold)';
const linea = (x1, y1, x2, y2, a) => el('line', {x1, y1: -y1, x2, y2: -y2, ...a});

/** A vertical arrow from y1 to y2. */
function freccia(x, y1, y2, colore, spesso) {
  const verso = Math.sign(y2 - y1);
  const punta = Math.min(spesso * 3, Math.abs(y2 - y1));
  const base = y2 - verso * punta;
  const triangolo = [
    [x, y2],
    [x - punta * 0.5, base],
    [x + punta * 0.5, base],
  ];
  return el(
    'g',
    {},
    linea(x, y1, x, base, {stroke: colore, 'stroke-width': spesso}),
    el('polygon', {points: triangolo.map(([a, b]) => `${a.toFixed(2)},${(-b).toFixed(2)}`).join(' '), fill: colore}),
  );
}
const lettera = (x, y, t, colore, a = {}) =>
  el('text', {x, y: -y, 'font-size': 5, fill: colore, 'font-family': 'Vidya Mono', class: 'force-name', ...a}, t);

export const SEGNI = 'ABC';
export function forze(k) {
  const f = FORZE[k];
  const g = GLIFI.g[k];
  const alto = g.h + 6;
  const largo = Math.max(g.w, 70) + 2 * LATO;
  const svg = el('svg', {
    viewBox: `${-largo / 2} ${-alto} ${largo} ${alto + SOTTO}`,
    role: 'img',
    'aria-label': tr`${asana(k).n}: il peso di ciascun segmento, il baricentro e le reazioni del suolo`,
  });
  const corpo = el('g', {fill: 'var(--edge)'});
  if (g.b) corpo.append(el('path', {d: g.b, 'fill-opacity': 0.35}));
  corpo.append(el('path', {d: g.a, 'fill-opacity': 0.7}));
  svg.append(
    linea(-largo / 2 + 3, 0, largo / 2 - 3, 0, {stroke: 'var(--line-2)', 'stroke-width': 0.6}),
    corpo,
    ...f.o.map(([a, b, c, d]) => linea(a, b, c, d, {stroke: 'var(--ink)', 'stroke-width': 0.5, 'stroke-opacity': 0.8})),
    ...f.s.map(([m, x, y]) => freccia(x, y, y - m * LUNGA, PESO, 0.6)),
  );
  // The reactions are drawn under the ground, where they do not cover the figure: the point touches the support.
  f.a.forEach(([, quota, , , x, da, a], i) => {
    const nome = f.a.length > 1 ? `R${'₁₂'[i]}` : 'R';
    const ancora = f.a.length === 1 ? 'middle' : x < f.a[1 - i][4] ? 'end' : 'start';
    svg.append(linea(da, -0.7, a, -0.7, {stroke: SUOLO, 'stroke-width': 1.4}));
    if (quota * LUNGA > 0.5) svg.append(freccia(x, -1.6 - quota * LUNGA, -1.6, SUOLO, 1.3));
    svg.append(lettera(x, -8 - quota * LUNGA, nome, SUOLO, {'text-anchor': ancora}));
  });
  const [x, y] = f.g;
  // The name of the weight goes on the side where it meets no joint.
  const occupato = f.m.some(([, a, b]) => a > x && a < x + 10 && Math.abs(b - y + LUNGA / 2) < 9);
  const lato = occupato ? -1 : 1;
  svg.append(
    linea(x, y, x, 0, {stroke: PESO, 'stroke-width': 0.4, 'stroke-dasharray': '1.6 1.6'}),
    freccia(x, y, y - LUNGA, PESO, 1.3),
    el('circle', {cx: x, cy: -y, r: 1.8, fill: PESO}),
    lettera(x + lato * 3, y - LUNGA / 2 - 1.6, 'P', PESO, {'text-anchor': lato > 0 ? 'start' : 'end'}),
  );
  f.m.forEach(([, a, b], i) => {
    svg.append(
      el('circle', {cx: a, cy: -b, r: 3.1, fill: 'var(--deep)', stroke: 'var(--bright)', 'stroke-width': 0.6}),
      lettera(a, b - 1.6, SEGNI[i], 'var(--bright)', {'text-anchor': 'middle', 'font-size': 4.6}),
    );
  });
  return svg;
}
