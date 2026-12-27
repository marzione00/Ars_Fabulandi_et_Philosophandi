// The forces in the asanas held still: laws of statics, measures published by others, completeness of the texts.
import assert from 'node:assert/strict';
import {test} from 'node:test';
import './preparazione.mjs';
import {FORZE, statica} from '../../js/letture/forze.mjs';
import {APPOGGI, ESITI, RISCONTRI, STUDI} from '../../js/contenuti/forze.mjs';
import {GLIFI, esiste} from '../../js/nucleo/repertorio.mjs';

const vicino = (a, b, entro, nota) => assert.ok(Math.abs(a - b) <= entro, `${nota}: ${a} e ${b}`);
const quote = k => Object.fromEntries(FORZE[k].a.map(([nome, q]) => [nome, q]));

test('pesi e reazioni si compensano, e il baricentro è la media dei segmenti', () => {
  for (const [k, f] of Object.entries(FORZE)) {
    const massa = f.s.reduce((s, [m]) => s + m, 0);
    vicino(massa, 1, 1e-9, k);
    f.g.forEach((x, i) => vicino(f.s.reduce((s, v) => s + v[0] * v[i + 1], 0) / massa, x, 0.11, k));
    vicino(
      f.a.reduce((s, [, q]) => s + q, 0),
      1,
      0.002,
      k,
    );
  }
});

test('la verticale del baricentro cade fra gli estremi degli appoggi, e la leva dà le quote', () => {
  for (const [k, {g, a}] of Object.entries(FORZE)) {
    assert.ok(g[0] >= Math.min(...a.map(x => x[5])) && g[0] <= Math.max(...a.map(x => x[6])), k);
    for (const [nome, q, min, max] of a) assert.ok(min >= 0 && min <= q && q <= max && max <= 1, `${k}: ${nome}`);
    if (a.length === 2) vicino((g[0] - a[0][4]) / (a[1][4] - a[0][4]), a[1][1], 0.02, k);
  }
});

test('i disegni delle forze rimangono nel riquadro della figura', () => {
  for (const [k, {g, s, o}] of Object.entries(FORZE)) {
    const {w, h} = GLIFI.g[k];
    const punti = [g, ...s.map(x => x.slice(1)), ...o.flatMap(([x, y, z, t]) => [[x, y], [z, t]])]; // prettier-ignore
    for (const [x, y] of punti) assert.ok(Math.abs(x) <= w / 2 + 1 && y > -1 && y <= h + 1, `${k}: ${x} ${y}`);
  }
});

test('le quote concordano con le misure dove il testo lo dichiara', () => {
  // Wilcox: front and back foot in the warriors, standing leg in the balances. Suprak: 69.16 % on the hands.
  const w = quote('virabhadrasana-ii');
  assert.ok(w.anteriore >= 0.52 && w.anteriore <= 0.68 && w.posteriore >= 0.32 && w.posteriore <= 0.47);
  for (const k of ['virabhadrasana-i', 'viparita-virabhadrasana', 'trikonasana', 'parsvottanasana']) {
    const {anteriore, posteriore} = quote(k);
    assert.ok(anteriore >= 0.52 && anteriore <= 0.68 && posteriore >= 0.32 && posteriore <= 0.475, k);
  }
  const cane = quote('urdhva-mukha-svanasana');
  assert.ok(cane.mani >= 0.5 && cane.mani <= 0.76 && cane.piedi >= 0.21 && cane.piedi <= 0.48);
  assert.ok(quote('vasisthasana').mano >= 0.62 && quote('vasisthasana').mano <= 0.66);
  for (const k of ['ardha-chandrasana', 'parivrtta-ardha-chandrasana']) assert.ok(quote(k).piede >= 0.84, k);
  const [, , min, max] = FORZE.phalakasana.a[1];
  assert.ok(min <= 0.6916 && 0.6916 <= max);
  vicino(quote('phalakasana').mani, 0.68, 0.005, 'phalakasana');
  // Where the text declares a difference, the difference is there.
  assert.ok(quote('chaturanga-dandasana').mani > 0.76);
  assert.ok(FORZE['adho-mukha-svanasana'].a[1][3] < 0.5);
});

test('newton e newton metri per la persona indicata', () => {
  const {peso, appoggi, momenti} = statica('chaturanga-dandasana', {massa: 70, statura: 1.75});
  vicino(peso, 686.5, 0.1, 'peso');
  vicino(appoggi[1].forza, 0.84 * 686.5, 4, 'mani');
  // By hand: 288 N at 22 cm from the shoulder, less the weight of the arm.
  vicino(momenti[2].valore, 57, 1, 'spalla');
  const doppio = statica('chaturanga-dandasana', {massa: 140, statura: 1.75});
  vicino(doppio.momenti[2].valore, 2 * momenti[2].valore, 1e-9, 'massa doppia');
  // Measured values quoted in the texts, in N m per kilogram.
  const perChilo = (k, i) => statica(k, {massa: 1, statura: 1.75}).momenti[i].valore;
  vicino(perChilo('utkatasana', 0), 0.74, 0.01, 'utkatasana');
  vicino(perChilo('virabhadrasana-iii', 0), 1.97, 0.01, 'virabhadrasana-iii');
  const citati = {
    'ardha-uttanasana': [1.04],
    vrksasana: [null, 0.27],
    garudasana: [0.24],
    natarajasana: [0.83],
    'utthita-hasta-padangusthasana': [0.98, 0.57],
    'utthita-parsvasahita': [1.28],
  };
  for (const [k, valori] of Object.entries(citati))
    valori.forEach((v, i) => v === null || vicino(perChilo(k, i), v, 0.0051, k));
});

test('ogni āsana calcolata ha lettura, riscontro e fonti', () => {
  assert.deepEqual(Object.keys(FORZE).sort(), Object.keys(RISCONTRI).sort());
  for (const [k, r] of Object.entries(RISCONTRI)) {
    assert.ok(esiste(k) && r.esito in ESITI && r.lettura && r.confronto && r.studi.length, k);
    assert.equal(r.giunti.length, FORZE[k].m.length, k);
    for (const s of r.studi) assert.ok(STUDI[s][1].startsWith('https:'), `${k}: ${s}`);
    for (const [nome] of FORZE[k].a) assert.ok(nome in APPOGGI, `${k}: ${nome}`);
  }
  for (const s of Object.keys(STUDI))
    assert.ok(
      Object.values(RISCONTRI).some(r => r.studi.includes(s)),
      s,
    );
});
