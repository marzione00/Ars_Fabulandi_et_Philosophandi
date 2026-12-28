// The calculations of the experiments give the known results.
import assert from 'node:assert/strict';
import {test} from 'node:test';
import {seme} from './preparazione.mjs';
import {SCHEDE} from '../../js/nucleo/repertorio.mjs';
import {blocco} from '../../js/contenuti/blocchi.mjs';
import * as L from '../../js/letture/calcolo.mjs';

const fisica = nome => import(`../../js/idee/fisica/${nome}.mjs`);
const chimica = nome => import(`../../js/idee/chimica/${nome}.mjs`);
const matematica = nome => import(`../../js/idee/matematica/${nome}.mjs`);
const informatica = nome => import(`../../js/idee/informatica/${nome}.mjs`);
const vicino = (a, b, errore = 1e-9) => assert.ok(Math.abs(a - b) < errore, `${a} non è ${b}`);
const interi = n => Array.from({length: n}, (_, i) => i);

test('asta: il tempo di caduta cresce con la radice della lunghezza', async () => {
  const {tempoCaduta} = await fisica('asta');
  vicino(tempoCaduta(2.8) / tempoCaduta(0.7), 2);
});
test('appoggio: angolo critico', async () => {
  const {critico} = await fisica('appoggio');
  vicino(critico(10, 109.2), 2.6, 0.05);
  vicino(critico(2, 1), 45);
});
test('ritardo: oltre il limite nessuna correzione è efficace, al di sotto la regione è quella calcolata', async () => {
  const {confine, efficace, limite, nesso, rapidita, simula, testo} = await fisica('ritardo');
  const caso = seme(5);
  const ampiezza = v => v.reduce((m, x) => Math.max(m, Math.abs(x)), 0);
  /** The ratio between the last oscillations and the previous ones, in the clock of the body. */
  const crescita = (x, p, d, durata = 120) => {
    const v = simula(1, x, p, d, durata, 1e9);
    const n = Math.floor(v.length / 3);
    return v.length * 0.002 < durata ? Infinity : ampiezza(v.slice(-n)) / ampiezza(v.slice(n, -n));
  };
  // The second derivative of (s² − ω²) exp(sτ) + P + D s contains neither P nor D.
  const [w, t] = [3, 0.2];
  const F = (s, P, D) => (s * s - w * w) * Math.exp(s * t) + P + D * s;
  for (const [P, D] of [
    [12, 4],
    [50, 1],
  ]) {
    const e = 1e-3;
    const seconda = (F(1 + e, P, D) - 2 * F(1, P, D) + F(1 - e, P, D)) / (e * e);
    vicino(seconda, Math.exp(t) * (t * t + 4 * t + 2 - w * w * t * t), 1e-4);
  }
  // Beyond the limit every correction lets the body fall.
  assert.deepEqual(confine(Math.SQRT2), []);
  for (let i = 0; i < 40; i++) assert.ok(crescita(1.6, 4 * caso(), 4 * caso()) > 1.5);
  // Below it, the corrections inside the region extinguish the motion and the others amplify it.
  for (const x of [0.4, 0.8, 1.1]) {
    const v = confine(x);
    const alto = k => v.reduce((m, c) => Math.max(m, c[k]), 0);
    assert.ok(v.length > 100 && Math.abs(v[0][0] - 1) < 1e-3 && Math.abs(v[0][1] - x) < 1e-3);
    // On the boundary the oscillation neither grows nor dies out.
    const [p, d] = v[Math.floor(v.length / 2)];
    vicino(crescita(x, p, d), 1, 0.03);
    const centro = [(1 + alto(0)) / 2, v.reduce((m, c) => (c[0] > m[0] ? c : m), [0, 0])[1]];
    assert.ok(efficace(x, ...centro) && crescita(x, ...centro) < 0.5);
    for (const [a, b] of [
      [0.8, d],
      [p * 1.15, d * (d > centro[1] ? 1.15 : 0.85)],
      [p, 0.3 * x],
    ])
      assert.ok(!efficace(x, a, b) && crescita(x, a, b) > 1.02, `${x} ${a} ${b}`);
  }
  // The limit is the time of a free fall from the centre of mass, and the values of the page follow from it.
  const secondi = k => limite(rapidita(k));
  vicino(limite(Math.sqrt(L.G)), Math.sqrt(2 / L.G));
  vicino(Math.sqrt(2 / L.G), 0.45, 0.005);
  for (const [k, x] of Object.entries({vrksasana: 0.47, bakasana: 0.32, tittibhasana: 0.29}))
    assert.ok(Math.abs(secondi(k) - x) < 0.005 && nesso[0].includes(String(x).replace('.', ',')), k);
  const verticale = secondi('adho-mukha-vrksasana');
  vicino(verticale, 0.43, 0.005);
  assert.deepEqual(
    [0.16, 0.24].map(x => Math.round((100 * x) / verticale)),
    [37, 55],
  );
  assert.equal(Math.round((100 * 3 * L.G * 0.23 ** 2) / 4), 39);
  assert.ok(testo.some(x => String(x).includes('39 centimetri')));
  assert.ok(limite(Math.sqrt(0.2)) / limite(1) > 2);
});
test('uranio: ogni ordine dei passi porta al piombo 206', async () => {
  const {URANIO, nuclei} = await fisica('uranio');
  assert.deepEqual(nuclei(URANIO).at(-1), [82, 206]);
  assert.deepEqual(nuclei('bbbbbbaaaaaaaa').at(-1), [82, 206]);
});
test('ricottura: raffreddare lentamente trova più spesso la valle profonda', async () => {
  const {corsa} = await fisica('ricottura');
  const caso = seme(11);
  const conta = freddo => interi(400).filter(() => corsa(6000, freddo, caso)).length;
  assert.ok(conta(false) > conta(true) + 100);
});
test('cammino: nel punto più rapido vale la legge di Snell', async () => {
  const {rapido, viaggio} = await fisica('cammino');
  const x = rapido(1.33);
  const [i, r] = viaggio.seni(x);
  vicino(i / r, 1.33, 1e-6);
  for (const d of [-0.5, 0.5]) assert.ok(viaggio.tempo(x, 1.33) < viaggio.tempo(x + d, 1.33));
});
test('noether: ciascun mondo conserva ciò che la sua simmetria impone', async () => {
  const {ampiezza, moto} = await fisica('noether');
  const varia = mondo => {
    const o = moto(mondo);
    return [0, 1, 2, 3].map(j => ampiezza(o, j) > 1e-3 * Math.max(1, Math.abs(o[0].g[j])));
  };
  assert.deepEqual(varia('vuoto'), [false, false, false, false]);
  assert.deepEqual(varia('peso'), [false, true, true, false]);
  assert.deepEqual(varia('centro'), [true, true, false, false]);
  assert.deepEqual(varia('battito'), [true, true, false, true]);
});
test('luce: fattore di dilatazione', async () => {
  const {fattore} = await fisica('luce');
  vicino(fattore(0.8), 5 / 3);
});
test('acca: H scende all’equilibrio, e gli urti ripetuti al contrario riportano all’inizio', async () => {
  const {Hmin, gas} = await fisica('acca');
  const g = gas(500, 4, seme(7));
  g.urta(8000);
  vicino(g.H(), Hmin(4), 0.06);
  assert.equal(
    g.e.reduce((s, x) => s + x, 0),
    2000,
  );
  g.inverti();
  g.urta(8000);
  vicino(g.H(), 0);
  assert.ok(g.e.every(v => v === 4));
});
test('ergodico: media nel tempo e area coincidono soltanto se lo spazio è indivisibile', async () => {
  const {frazione} = await fisica('ergodico');
  vicino(frazione('deriva', [0.1, 0.2], 200_000), Math.PI * 0.09, 0.004);
  vicino(frazione('gatto', [0.1234, 0.4321], 200_000), Math.PI * 0.09, 0.004);
  assert.notEqual(frazione('razionale', [0.1, 0.1], 1000), frazione('razionale', [0.02, 0.02], 1000));
});
test('diavolo: il lavoro di un bit a 300 kelvin', async () => {
  const {bitLavoro} = await fisica('diavolo');
  assert.equal(bitLavoro(300).toExponential(2), '2.87e-21');
});
test('bell: nessun accordo vince più di tre volte su quattro, i fotoni sì', async () => {
  const {accordo, fotoni, partite, vince} = await fisica('bell');
  const domande = [
    [0, 0],
    [0, 1],
    [1, 0],
    [1, 1],
  ];
  const vittorie = interi(16)
    .map(n => [0, 1, 2, 3].map(j => (n >> j) & 1))
    .map(r => domande.filter(([x, y]) => vince(x, y, ...accordo(r)(x, y))).length);
  assert.equal(Math.max(...vittorie), 3);
  vicino(partite(200_000, fotoni, seme(3)), Math.cos(Math.PI / 8) ** 2, 0.005);
});

test('catena: massimo della sostanza di passaggio', async () => {
  const {massimo} = await chimica('catena');
  vicino(massimo(1, 10)[1], 0.0774, 1e-4);
  vicino(massimo(1, 1)[1], Math.exp(-1));
});
test('codoni: traduzione', async () => {
  const {amminoacidi} = await chimica('codoni');
  assert.equal(amminoacidi('AUGGCUAUCGUUAAAGGUCUGUAA').join(''), 'MAIVKGL*');
});
test('piega: la tabella e la lettura trovano le stesse coppie', async () => {
  const {tabella} = await chimica('piega');
  const k = L.una({sezioni: blocco('surya-a').sezioni}).map(e => e.a.k);
  assert.equal(tabella(11, (i, j) => k[i] === k[j]).coppie.length, L.piega(k).length);
  assert.equal(tabella(5, (i, j) => i === 0 && j === 4).forme, 2);
});

test('catena: le curvature citate sono quelle delle figure', async () => {
  const {nesso} = await chimica('catena');
  const c = ['shalabhasana', 'kapotasana', 'supta-vajrasana'].map(k => L.MECC[k][1]);
  for (const x of c) assert.match(nesso[0], new RegExp(`(?<!\\d)${x}(?!\\d)`), String(x));
  const v = blocco('estensioni').sezioni[0].a.map(a => L.MECC[a.k][1]);
  const cali = v.slice(0, v.indexOf(c[1])).filter((x, i) => i && x < v[i - 1]);
  assert.equal(cali.length, 2, 'le due interruzioni della crescita');
});

test('scacchiera: le disposizioni di trenta tessere sono quelle citate', async () => {
  // Matchings counted square by square; stato: which of the next eight squares are already covered.
  let stati = new Map([[0, [1]]]);
  const tolta = n => n === 0 || n === 63;
  for (let n = 0; n < 64; n++) {
    const nuovi = new Map();
    const somma = (stato, p, tessere) => {
      const q = nuovi.get(stato) ?? [];
      p.forEach((x, i) => (q[i + tessere] = (q[i + tessere] ?? 0) + (x ?? 0)));
      nuovi.set(stato, q);
    };
    for (const [stato, p] of stati) {
      const resto = stato >> 1;
      somma(resto, p, 0);
      if (stato & 1 || tolta(n)) continue;
      if (n % 8 < 7 && !(resto & 1) && !tolta(n + 1)) somma(resto | 1, p, 1);
      if (n < 56 && !tolta(n + 8)) somma(resto | 128, p, 1);
    }
    stati = nuovi;
  }
  const p = stati.get(0);
  assert.equal(p[31] ?? 0, 0);
  assert.equal(p[30], 355644584);
  const {testo} = await matematica('scacchiera');
  assert.ok(JSON.stringify(testo).includes('più di 355 milioni'));
});
test('primi: il prodotto dei primi sei, più uno', async () => {
  const {scomponi} = await matematica('primi');
  assert.deepEqual(scomponi(30031), [59, 509]);
});
test('triangolo: gli angoli nelle tre geometrie', async () => {
  const {angoloEquilatero} = await matematica('triangolo');
  vicino((angoloEquilatero(Math.PI / 2, 'sfera') * 540) / Math.PI, 270, 1e-6);
  assert.ok(angoloEquilatero(2, 'disco') < Math.PI / 3);
});
test('godel: ogni formula ha un numero, da cui si ritrova', async () => {
  const {leggiFormula, numeroFormula} = await matematica('godel');
  assert.equal(numeroFormula([...'0=0']), 2430n);
  assert.equal(leggiFormula(numeroFormula([...'¬D(d(x))'])).join(''), '¬D(d(x))');
  assert.equal(leggiFormula(10n), null);
});
test('mappa: il punto fisso resta fermo', async () => {
  const {fisso} = await matematica('mappa');
  const [x, y] = fisso(0.5, 0.7, 9, 4);
  const c = 0.5 * Math.cos(0.7);
  const s = 0.5 * Math.sin(0.7);
  vicino(c * x - s * y + 9, x);
  vicino(s * x + c * y + 4, y);
});
test('thue: i turni pareggiano posti e quadrati dei posti', async () => {
  const {potenze, turni} = await matematica('thue');
  const t = turni(8, 'thue');
  assert.deepEqual(potenze(t, 1), [14, 14]);
  assert.deepEqual(potenze(t, 2), [70, 70]);
  assert.deepEqual(potenze(turni(8, 'alterna'), 1), [12, 16]);
});
test('metri: i ritmi di dieci unità sono 89', async () => {
  const {metri} = await matematica('metri');
  assert.equal(metri(10).length, 89);
});
test('euclide', async () => {
  const {euclide} = await matematica('euclide');
  assert.equal(euclide(30, 12).mcd, 6);
});

test('palindromo: un contatore con quattro stati si confonde a cinque passi', async () => {
  const {contatore} = await informatica('palindromo');
  assert.deepEqual([contatore(4, 5, 3), contatore(4, 3, 3), contatore(4, 5, 5)], [true, true, false]);
});
test('fermata: la grandine partita da 27', async () => {
  const {grandine} = await informatica('fermata');
  assert.equal(grandine(27).length - 1, 111);
  assert.equal(Math.max(...grandine(27)), 9232);
});
test('omega: limiti e prime cifre del linguaggio giocattolo', async () => {
  const {cifreBinarie, destino, stima} = await informatica('omega');
  assert.deepEqual(stima(0), [0.5, 1]);
  const [basso, alto] = stima(1000);
  vicino(basso, 0.8476, 1e-4);
  vicino(alto, 0.9408, 1e-4);
  assert.equal(cifreBinarie(basso, 3), '110');
  assert.equal(cifreBinarie(basso + 1 / 32, 3), '111');
  assert.deepEqual([destino(7)[0], destino(13)[0]], ['corso', 'ciclo']);
  assert.deepEqual(destino(15), ['fermo', 14]);
});
test('kolmogorov: i programmi scrivono le cifre promesse', async () => {
  const {FILE} = await informatica('kolmogorov');
  const cifre = k => FILE[k][1]();
  for (const k of ['periodo', 'interi', 'pi']) assert.equal(cifre(k).length, 1000);
  assert.ok(cifre('pi').startsWith('314159265358979') && cifre('pi').endsWith('4201989'.slice(0, 6)));
  assert.ok(String(FILE.pi[1]).length < 416, 'il programma è più corto dell’elenco');
});
test('ordine: le preparazioni vengono prima, e un cerchio si riconosce', async () => {
  const {antenati, kahn, reciproci} = await informatica('ordine');
  const k = kahn(antenati('kapotasana'));
  assert.equal(k.resto.length, 0);
  assert.equal(k.ordine.length, 18, 'il numero scritto nel testo');
  assert.ok(k.ordine.every((x, i) => (SCHEDE[x].p ?? []).every(q => k.ordine.indexOf(q) < i)));
  assert.equal(kahn(antenati('padmasana')).resto.length, 0);
  assert.equal(kahn(antenati('padmasana', reciproci), reciproci).ordine.length, 0);
});
test('eulero: il giro percorre una volta ogni passaggio', async () => {
  const {giro} = await informatica('eulero');
  const g = giro(4);
  assert.equal(new Set(g.slice(1).map((b, i) => g[i] * 4 + b)).size, 12);
  assert.equal(g.length, 13);
  assert.equal(g[0], g.at(-1));
});
test('commesso: il metodo esatto non è mai peggiore dello scambio', async () => {
  const {dueOpt, heldKarp, lungo, nesso, piano} = await informatica('commesso');
  const {k, D} = piano('estensioni');
  const base = interi(k.length);
  assert.ok(lungo(D, heldKarp(D)) <= lungo(D, dueOpt(D, base)) + 1e-9);
  assert.ok(lungo(D, dueOpt(D, base)) < lungo(D, base));
  for (const x of [lungo(D, heldKarp(D)), lungo(D, base)]) assert.ok(nesso[0].includes(` ${Math.round(x)}`), String(x));
});
test('commesso: il disegno ingrandito rimane nel riquadro e conserva le proporzioni', async () => {
  const {ingrandito, piano} = await informatica('commesso');
  for (const id of ['estensioni', 'in-piedi', 'serie-2']) {
    const {P} = piano(id);
    const {Q} = ingrandito(P, 25);
    for (const [x, y] of Q) assert.ok(x > 14 && x < 246 && y > 14 && y < 134, `${id}: ${x}, ${y}`);
    const d = (v, i) => Math.hypot(v[i][0] - v[0][0], v[i][1] - v[0][1]);
    const f = d(Q, 1) / d(P, 1);
    for (let i = 2; i < P.length; i++) vicino(d(Q, i), f * d(P, i), 1e-6);
  }
});
test('ricorsione: il programma scrive sé stesso, e con altri comandi dispone del proprio testo', async () => {
  const {COMANDI, D, esegui, programma, testo} = await informatica('ricorsione');
  for (const comando of Object.keys(COMANDI)) {
    const p = programma(comando, `${comando} D(*)`);
    assert.equal(p, D(`${comando} D(*)`));
    assert.deepEqual(esegui(p), {testo: p, risultato: COMANDI[comando](p)});
  }
  const quine = 'scrivi D(«scrivi D(*)»)';
  assert.equal(esegui(quine).risultato, quine);
  assert.ok(testo.some(x => x.formula === quine));
  assert.equal(esegui('scrivi D(«a * b»)').risultato, 'a «a * b» b');
  for (const x of ['scrivi «a»', 'constructor D(«a»)', '']) assert.equal(esegui(x), null);
  // The sentence for a person: the text, then the text in quotation marks.
  const [frase] = testo.filter(x => x.formula?.startsWith('Scrivi')).map(x => x.formula);
  const [, x] = /^(.*) «(.*)»$/.exec(frase);
  assert.equal(`${x} «${x}»`, frase);
});
test('entropia: nessun codice scende sotto il limite, e quello di Huffman è il migliore', async () => {
  const {albero, condizionata, foglie, media, nesso, pesi, testo} = await informatica('entropia');
  // The example of Huffman's article has frequencies in hundredths and an average length of 3.42.
  const HUFFMAN = [20, 18, 10, 10, 10, 6, 6, 4, 4, 4, 4, 3, 1];
  const codice = v => foglie(albero(new Map(v.map((n, i) => [i, n]))));
  vicino(media(codice(HUFFMAN)), 3.42);
  // Powers of one half: the limit is reached exactly.
  vicino(media(codice([8, 4, 2, 1, 1])), L.entropiaDi([8, 4, 2, 1, 1]));
  const caso = seme(5);
  for (let giro = 0; giro < 200; giro++) {
    const v = interi(2 + Math.floor(caso() * 14)).map(() => 1 + Math.floor(caso() * 40));
    const [c, H] = [codice(v), L.entropiaDi(v)];
    assert.ok(media(c) > H - 1e-9 && media(c) < H + 1);
    vicino(
      c.reduce((s, x) => s + 2 ** -x.parola.length, 0),
      1,
    );
    for (const a of c) for (const b of c) assert.ok(a === b || !b.parola.startsWith(a.parola));
    // The lengths of the proof: they respect the constraint and cost less than one bit more.
    const n = v.reduce((s, x) => s + x, 0);
    const lunghe = v.map(x => Math.ceil(Math.log2(n / x) - 1e-12));
    assert.ok(lunghe.reduce((s, l) => s + 2 ** -l, 0) <= 1 + 1e-9);
    assert.ok(media(c) <= v.reduce((s, x, i) => s + (x * lunghe[i]) / n, 0) + 1e-9);
  }
  // The values quoted in the page.
  const dati = (id, modo) => {
    const f = pesi(id, modo);
    const totale = [...f.values()].reduce((s, x) => s + x, 0);
    return {f, totale, H: L.entropiaDi([...f.values()]), c: foglie(albero(f))};
  };
  const virgola = x => x.toFixed(2).replace('.', ',');
  const t = dati('surya-a', 'istante');
  assert.equal(t.c[0].k, 'adho-mukha-svanasana');
  assert.equal(t.c[0].parola, '1');
  assert.equal(Math.round((100 * t.c[0].n) / t.totale), 48);
  for (const x of [media(t.c), t.H]) assert.ok(nesso[0].includes(` ${virgola(x)}`), String(x));
  const passi = L.distesa({sezioni: blocco('surya-a').sezioni}).map(a => a.k);
  const seguenti = Map.groupBy(new Set(L.passaggi(passi).map(([x, y]) => `${x} ${y}`)), x => x.split(' ')[0]);
  assert.equal(Math.max(...[...seguenti.values()].map(x => x.length)), 2);
  const s = dati('surya-a', 'passo');
  vicino(s.H, L.entropia(passi));
  assert.ok(testo.some(x => String(x).includes(`da ${virgola(s.H)} a ${virgola(condizionata(passi))} bit`)));
  const p = dati('serie-1', 'passo');
  assert.ok(nesso[1].includes(`${p.totale} passi e ${p.f.size} figure`));
  const bit = [7 * p.totale, media(p.c) * p.totale, p.H * p.totale].map(x => Math.round(x));
  assert.deepEqual(bit, [1218, 875, 864]);
  assert.equal(condizionata(['a', 'b', 'a', 'b', 'a']), 0);
});
test('distanza: la tabella concorda con le letture, e i valori citati sono quelli calcolati', async () => {
  const {allinea, figure, nesso, posizioni} = await informatica('distanza');
  const d = (a, b, costo) => allinea(posizioni(a), posizioni(b), costo).distanza;
  const ids = ['surya-a', 'surya-b', 'bihar', 'luna', 'in-piedi', 'hatha'];
  for (const a of ids) {
    assert.equal(d(a, a), 0);
    for (const b of ids) {
      assert.equal(d(a, b), L.distanza(posizioni(a), posizioni(b)));
      vicino(d(a, b, figure), d(b, a, figure));
      for (const c of ids) assert.ok(d(a, c, figure) <= d(a, b, figure) + d(b, c, figure) + 1e-9);
    }
  }
  // Every column with different contents costs one, and the columns give back both sequences.
  const [a, b] = [posizioni('surya-a'), posizioni('surya-b')];
  const {colonne} = allinea(a, b);
  assert.deepEqual(
    colonne.flatMap(([i]) => (i < 0 ? [] : [a[i]])),
    a,
  );
  assert.deepEqual(
    colonne.flatMap(([, j]) => (j < 0 ? [] : [b[j]])),
    b,
  );
  const sostituite = colonne.filter(([i, j]) => i >= 0 && j >= 0 && a[i] !== b[j]);
  assert.deepEqual(
    sostituite.map(([i, j]) => [a[i], b[j]]),
    Array(2).fill(['urdhva-vrksasana', 'utkatasana']),
  );
  assert.deepEqual(
    [d('surya-a', 'surya-b'), d('bihar', 'luna'), d('serie-1', 'serie-2'), d('surya-a', 'bihar')],
    [10, 4, 90, 23],
  );
  vicino(d('surya-a', 'bihar', figure) - 13, 1.9, 0.05);
  for (const x of [' 10:', ' 4,', ' 90,']) assert.ok(nesso[0].includes(x), x);
  // The alignments of 11 and 19 elements are the paths of a table with three steps.
  const vie = Array.from({length: 12}, () => Array(20).fill(1));
  for (let i = 1; i < 12; i++)
    for (let j = 1; j < 20; j++) vie[i][j] = vie[i - 1][j] + vie[i][j - 1] + vie[i - 1][j - 1];
  assert.ok(vie[11][19] > 1e10 && vie[11][19] < 1.1e10);
});
test('fisher: la metrica diventa lunghezza sulla sfera, e i valori citati sono quelli calcolati', async () => {
  const F = await matematica('fisher');
  const {distanza, inGruppi, lunghezza, nesso, quote, testo} = F;
  const caso = seme(7);
  const legge = n => {
    const v = interi(n).map(() => caso() ** 2);
    const t = v.reduce((s, x) => s + x, 0);
    return v.map(x => x / t);
  };
  const vicina = (p, passo) => {
    const d = p.map(() => caso() - 0.5);
    const m = d.reduce((s, x) => s + x, 0) / d.length;
    return p.map((x, i) => x + passo * (d[i] - m));
  };
  for (let i = 0; i < 200; i++) {
    // For small displacements the square of the distance is the sum of δ²/p, and the excess of the wrong code follows it.
    const c = legge(5).map(x => 0.75 * x + 0.05);
    const w = vicina(c, 1e-4);
    const ds2 = c.reduce((s, x, j) => s + (w[j] - x) ** 2 / x, 0);
    vicino(distanza(c, w) ** 2 / ds2, 1, 0.01);
    const eccesso = c.reduce((s, x, j) => s + x * Math.log2(x / w[j]), 0);
    vicino(eccesso / distanza(c, w) ** 2, 0.72, 0.01);
    // It is a distance, no other path is shorter, and no grouping makes it grow.
    const [p, q, r] = [legge(5), legge(5), legge(5)];
    vicino(distanza(p, q), distanza(q, p));
    assert.ok(distanza(p, r) <= distanza(p, q) + distanza(q, r) + 1e-9);
    const unita = v => [v[0] + v[3], v[1], v[2] + v[4]];
    assert.ok(distanza(unita(p), unita(q)) <= distanza(p, q) + 1e-9);
    vicino(lunghezza(F.arco(p, q)), distanza(p, q), 1e-6);
    assert.ok(lunghezza(F.segmento(p, q, 400)) >= distanza(p, q) - 1e-6);
    for (const x of F.arco(p, q))
      vicino(
        x.reduce((s, y) => s + y, 0),
        1,
      );
  }
  vicino(distanza([1, 0], [0, 1]), Math.PI);
  // Grouping outcomes divided in the same way changes nothing.
  vicino(distanza([0.1, 0.3, 0.6], [0.2, 0.6, 0.2]), distanza([0.4, 0.6], [0.8, 0.2]));
  // The coins of the beginning.
  const moneta = p => [p, 1 - p];
  vicino(distanza(moneta(0.5), moneta(0.51)), 0.02, 1e-4);
  vicino(distanza(moneta(0), moneta(0.01)), 0.2, 1e-3);
  const nessunaTesta = n => 0.99 ** n;
  assert.ok(nessunaTesta(299) <= 0.05 && nessunaTesta(298) > 0.05);
  const lanci = ((1.645 * (0.5 + Math.sqrt(0.51 * 0.49))) / 0.01) ** 2;
  assert.equal(Math.round(lanci / 1000), 27);
  assert.equal(Math.round(lanci / 299), 90);
  for (const x of ['27.000', '299']) assert.ok(testo[0].includes(x));
  // Every oval has the same radius on the sphere, and holds the frequencies of a hundred trials about 95 times in 100.
  const centro = [0.45, 0.45, 0.1];
  const raggi = F.cerchio(centro).map(p => distanza(centro, p));
  for (const x of raggi) vicino(x, raggi[0], 1e-6);
  const N = F.OSSERVATE;
  const ln = [0];
  for (let i = 1; i <= N; i++) ln.push(ln[i - 1] + Math.log(i));
  let dentro = 0;
  for (let a = 0; a <= N; a++)
    for (let b = 0; a + b <= N; b++) {
      const k = [a, b, N - a - b];
      if (
        distanza(
          centro,
          k.map(x => x / N),
        ) <= raggi[0]
      )
        dentro += Math.exp(ln[N] + k.reduce((s, x, i) => s + x * Math.log(centro[i]) - ln[x], 0));
    }
  assert.ok(dentro > 0.935 && dentro < 0.955, String(dentro));
  // What the page says of the sequences.
  const d = (a, b, f = quote) => distanza(f(a), f(b));
  vicino(d('serie-1', 'serie-2'), 1.53, 0.005);
  vicino(d('sedute', 'hatha'), 1.92, 0.005);
  assert.ok(d('sedute', 'hatha', inGruppi) < 0.02);
  for (const id of ['sedute', 'hatha']) assert.equal(Math.round(100 * inGruppi(id)[2]), 96);
  assert.equal(Math.round(300 * quote('sedute')[3]), 200);
  assert.deepEqual(
    [2, 9].map(f => Math.round(100 * quote('hatha')[f])),
    [45, 30],
  );
  assert.ok(nesso[0].includes('1,53') && nesso[1].includes('1,92'));
});
test('nofree: in media su tutte le regole ogni metodo vale una moneta', async () => {
  const {METODI, REGOLE8, ordinate, precisione} = await informatica('nofree');
  for (const visti of [[1, 4, 6], [0], [2, 3, 7], interi(7)]) {
    for (const m of Object.keys(METODI)) assert.equal(precisione(m, visti, REGOLE8), 0.5);
  }
  const regolari = REGOLE8.filter(ordinate);
  assert.equal(regolari.length, 16);
  assert.equal(precisione('vicino', [1, 4, 6], regolari), 0.875);
});
