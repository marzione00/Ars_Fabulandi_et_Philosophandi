// The contents agree with one another: every key exists, every link leads somewhere, every idea is complete.
import assert from 'node:assert/strict';
import {existsSync, readdirSync} from 'node:fs';
import {test} from 'node:test';
import {RADICE, leggi} from './preparazione.mjs';
import {FAMIGLIE, GLIFI, LIVELLI, REP, SCHEDE, SERIE, esiste, serie} from '../../js/nucleo/repertorio.mjs';
import {BLOCCHI, GRUPPI, TEMI, blocco, chiavi} from '../../js/contenuti/blocchi.mjs';
import {CAMPI, CORRISPONDENZE, GRADI} from '../../js/contenuti/corrispondenze.mjs';
import {FONTI} from '../../js/contenuti/fonti.mjs';
import {LEZIONI} from '../../js/contenuti/lezioni.mjs';
import {CONTATE, NOTE, movimenti} from '../../js/contenuti/vinyasa.mjs';
import {IDEE} from '../../js/idee/indice.mjs';
import {disegnati} from '../../js/idee/segni.mjs';

const unici = v => new Set(v).size === v.length;
const PAGINE = [
  'home',
  'componi',
  'repertorio',
  'sequenze',
  'lezioni',
  'testi',
  'letture',
  'idee',
  'crediti',
  'avvertenze',
];
function esistePagina(hash) {
  if (PAGINE.includes(hash)) return true;
  const [, tipo, nome] = /^([a-z]+)-(.+)$/.exec(hash) ?? [];
  return {
    asana: () => esiste(nome),
    lezione: () => LEZIONI.some(l => l.id === nome),
    letture: () => nome in CAMPI,
    lettura: () => nome in CORRISPONDENZE,
    idea: () => IDEE.some(x => x.id === nome),
    sequenza: () => !!blocco(nome),
  }[tipo]?.();
}
const testiDi = x =>
  typeof x === 'string'
    ? [x]
    : Object.values(x)
        .flat(2)
        .filter(y => typeof y === 'string');
function controllaCollegamenti(testo, dove) {
  for (const [, dest] of testo.matchAll(/\[\[([^|\]]+)\|[^\]]+\]\]/g)) {
    const hash = dest[0] === '#' ? dest.slice(1) : `idea-${dest}`;
    assert.ok(esistePagina(hash), `${dove}: ${dest}`);
  }
  assert.ok(!/\[\[[^|\]]*\]\]/.test(testo), `${dove}: collegamento senza parole`);
}
function controllaFonti(fonti, dove) {
  assert.ok(fonti.length, dove);
  for (const [titolo, indirizzo] of fonti) {
    assert.ok(titolo, dove);
    assert.equal(new URL(indirizzo).protocol, 'https:', dove);
  }
}

test('ogni āsana ha una figura, una scheda e rimandi che esistono', () => {
  assert.ok(unici(REP.map(a => a.k)));
  for (const a of REP) {
    assert.ok(GLIFI.g[a.k]?.a, a.k);
    assert.ok(a.f in FAMIGLIE && a.g in LIVELLI, a.k);
    const s = SCHEDE[a.k];
    assert.ok(s?.c, a.k);
    for (const k of [...(s.p ?? []), ...(s.q ?? [])]) assert.ok(esiste(k), `${a.k}: ${k}`);
    if (s.v) assert.ok(serie(a.k) in SERIE, a.k);
  }
});

test('le preparazioni non formano cicli', () => {
  const chiuse = new Set();
  const visita = (k, via) => {
    assert.ok(!via.includes(k), [...via, k].join(' → '));
    if (chiuse.has(k)) return;
    for (const p of SCHEDE[k].p ?? []) visita(p, [...via, k]);
    chiuse.add(k);
  };
  for (const a of REP) visita(a.k, []);
});

test('un’attenzione al tratto cervicale non contraddice lo sguardo assegnato', () => {
  for (const [k, s] of Object.entries(SCHEDE)) {
    assert.ok(!(s.x?.includes('c') && /[HL]/.test(s.d ?? '')), `${k}: capo fermo e sguardo di lato`);
  }
});

test('le sequenze esaminate', () => {
  assert.ok(unici(BLOCCHI.map(b => b.id)));
  assert.deepEqual(BLOCCHI.map(b => b.id).sort(), Object.keys(CORRISPONDENZE).sort());
  for (const b of BLOCCHI) for (const k of chiavi(b)) assert.ok(esiste(k), `${b.id}: ${k}`);
  for (const b of BLOCCHI) {
    assert.ok(esiste(b.figura) && b.gruppo in GRUPPI, b.id);
    for (const t of b.temi) assert.ok(t in TEMI, `${b.id}: ${t}`);
    const c = CORRISPONDENZE[b.id];
    assert.ok(c.campo in CAMPI && c.grado in GRADI && c.regge && c.limite && c.esame, b.id);
  }
});

test('il sito studia le sequenze e non ne propone l’esecuzione', () => {
  const testi = [leggi('index.html'), JSON.stringify([BLOCCHI, CORRISPONDENZE])].join(' ');
  for (const x of [/sequenz\w+ pront/i, /pratica ora/i, /tempo a disposizione/i, /si consiglia/i, /è opportuno/i]) {
    assert.ok(!x.test(testi), String(x));
  }
});

test('i vinyāsa contati sono quanti la fonte dichiara, salvo le differenze annotate', () => {
  for (const k of CONTATE) {
    assert.ok(
      movimenti(k).every(m => esiste(m.k)),
      k,
    );
    if (movimenti(k).length !== SCHEDE[k].v?.[1]) assert.match(NOTE[k] ?? '', /dichiara/, k);
  }
});

test('le lezioni', () => {
  assert.ok(unici(LEZIONI.map(l => l.id)));
  for (const l of LEZIONI) {
    for (const k of l.figure) assert.ok(esiste(k), `${l.id}: ${k}`);
    if (l.sequenza) assert.ok(blocco(l.sequenza), l.id);
    for (const t of l.testo.flatMap(testiDi)) controllaCollegamenti(t, l.id);
    controllaFonti(l.fonti, l.id);
  }
  for (const g of FONTI) for (const [t, , , u] of g.opere) assert.ok(t && (u === null || u.startsWith('https:')), t);
});

test('ogni idea ha la voce, il disegno e il file', async t => {
  assert.ok(unici(IDEE.map(x => x.id)));
  assert.deepEqual(IDEE.map(x => x.id).sort(), [...disegnati].sort());
  const cartelle = Object.keys(CAMPI).flatMap(c => readdirSync(new URL(`js/idee/${c}/`, RADICE)).map(f => `${c}/${f}`));
  assert.deepEqual(cartelle.sort(), IDEE.map(x => `${x.campo}/${x.id}.mjs`).sort());
  for (const x of IDEE) {
    await t.test(x.id, async () => {
      assert.ok(existsSync(new URL(`js/idee/${x.campo}/${x.id}.mjs`, RADICE)));
      assert.ok(['Dimostrazione', 'Algoritmo'].includes(x.tipo));
      for (const s of [x.sequenza, ...(x.altre ?? [])]) assert.ok(blocco(s), s);
      const m = await import(`../../js/idee/${x.campo}/${x.id}.mjs`);
      const parti = m.testo.filter(p => typeof p !== 'string').map(p => Object.keys(p)[0]);
      const ammesse = ['titolo', 'formula', 'codice', 'conclusione', 'esperimento'];
      assert.ok(parti.every(p => ammesse.includes(p)));
      assert.equal(parti.filter(p => p === 'esperimento').length, 1);
      assert.ok(parti.includes('conclusione'));
      assert.equal(typeof m.esperimento, 'function');
      assert.ok(m.nesso.length);
      for (const p of [...m.testo, ...m.nesso].flatMap(testiDi)) controllaCollegamenti(p, x.id);
      controllaFonti(m.fonti, x.id);
    });
  }
});

test('la versione delle avvertenze è la data scritta in fondo alla pagina, nelle due lingue', () => {
  for (const [f, regione] of [
    ['index.html', 'it-IT'],
    ['en/index.html', 'en-GB'],
  ]) {
    const pagina = leggi(f);
    const versione = /<html [^>]*data-versione="([^"]+)"/.exec(pagina)[1];
    const data = new Date(`${versione.slice(0, 10)}T12:00:00Z`).toLocaleDateString(regione, {
      day: 'numeric',
      month: 'long',
      year: 'numeric',
    });
    assert.ok(pagina.includes(data), `${f}: ${data}`);
  }
});

export {esistePagina};

test('la cronologia distribuisce tutte le posizioni, e i numeri della lezione sono quelli contati', async () => {
  const {EPOCHE, collocazione, cronologia} = await import('../../js/contenuti/cronologia.mjs');
  const {SIGLE} = await import('../../js/contenuti/lezioni.mjs');
  for (const e of EPOCHE) for (const s of e.sigle) assert.ok(s in SIGLE, s);
  assert.deepEqual(collocazione('V; VS 1.76–77; HYP 1.30'), {epoca: 'x', diversa: false});
  assert.deepEqual(collocazione('GhS, fra le trentadue, in altra forma; LoY'), {epoca: 'xviii', diversa: true});
  assert.deepEqual(collocazione(undefined), {epoca: 'assente', diversa: false});
  const v = cronologia();
  const quante = filtro => v.filter(filtro).flatMap(e => e.asana).length;
  const antica = e => !e.moderna && !e.fuori;
  assert.equal(
    quante(() => true),
    213,
  );
  assert.equal(
    quante(e => !e.fuori),
    170,
  );
  assert.equal(quante(antica), 71);
  assert.equal(
    quante(e => e.id === 'assente'),
    42,
  );
  assert.deepEqual(
    v.find(e => e.id === 'discussa').asana.map(a => a.k),
    ['sukhasana'],
  );
  assert.equal(v.filter(antica).flatMap(e => e.asana.filter(a => a.diversa)).length, 32);
  const inPiedi = filtro => v.filter(filtro).flatMap(e => e.asana.filter(a => a.gruppo === 0)).length;
  assert.deepEqual([inPiedi(() => true), inPiedi(antica), inPiedi(e => e.id === 'mysore')], [48, 13, 17]);
  const inPiediDiverse = v.filter(antica).flatMap(e => e.asana.filter(a => a.gruppo === 0 && a.diversa));
  assert.equal(inPiediDiverse.length, 8);
  // The seats of the commentary on the Yogasūtra: five, and two that share the name alone.
  assert.deepEqual(
    [false, true].map(d => v[0].asana.filter(a => a.diversa === d).length),
    [5, 2],
  );
  const nellaPaddhati = v.find(e => e.id === 'xviii').asana.filter(a => !/GhS/.test(SCHEDE[a.k].o));
  assert.equal(nellaPaddhati.length, 18);
});

test('ogni mito appartiene a schede esistenti e rinvia ai passi da cui è tratto', async () => {
  const {MITI, OPERE, mito} = await import('../../js/contenuti/miti.mjs');
  const viste = MITI.flatMap(m => m.figure);
  assert.equal(new Set(viste).size, viste.length);
  for (const m of MITI) {
    for (const k of m.figure) assert.ok(esiste(k) && mito(k) === m, k);
    assert.ok(m.opera in OPERE && m.racconto.length === 2 && m.nome && m.personaggi.length, m.titolo);
    const indirizzi = m.fonti.map(f => f[1]);
    assert.ok(indirizzi.length > 1 && indirizzi.every(i => i.startsWith('https:')), m.titolo);
    assert.equal(new Set(indirizzi).size, indirizzi.length, m.titolo);
    // Those who are listed beside the story appear in it, or in what follows it.
    const testo = [...m.racconto, m.versioni ?? ''].join(' ');
    for (const [nomi] of m.personaggi) for (const n of nomi.split(' e ')) assert.ok(testo.includes(n), n);
  }
  assert.equal(mito('tadasana'), undefined);
});

test('i numeri della lezione sul mito sono quelli contati, e nessun nome mitico è rimasto senza racconto', async () => {
  const {MITI, OPERE, mito} = await import('../../js/contenuti/miti.mjs');
  const {EPOCHE, collocazione} = await import('../../js/contenuti/cronologia.mjs');
  // The characters, whose name the posture bears, and the animals and things, which have a story beside the name.
  const figure = MITI.filter(m => !m.cosa).flatMap(m => m.figure);
  const cose = MITI.filter(m => m.cosa).flatMap(m => m.figure);
  assert.deepEqual([MITI.length, figure.length, cose.length], [30, 39, 15]);
  assert.deepEqual(new Set(MITI.map(m => m.opera)), new Set(Object.keys(OPERE)));
  const epoca = d => EPOCHE.find(e => e.id === d.epoca);
  const conta = chiavi => {
    const dove = chiavi.map(k => collocazione(SCHEDE[k].o));
    const antiche = dove.filter(d => !epoca(d).moderna && !epoca(d).fuori);
    const moderne = dove.filter(d => epoca(d).moderna);
    return [
      antiche.length,
      antiche.filter(d => d.diversa).length,
      moderne.length,
      dove.filter(d => epoca(d).fuori).length,
    ];
  };
  assert.deepEqual(conta(figure), [9, 6, 26, 4]);
  assert.deepEqual(conta(cose), [7, 4, 5, 3]);
  // The names, each of which counts once, that a source earlier than the twentieth century already bears.
  const antico = k =>
    (SCHEDE[k].o ?? '').split(';').some(parte => {
      const e = epoca(collocazione(parte));
      return !e.moderna && !e.fuori && !/, come (?!altro nome)/.test(parte);
    });
  const nomiAntichi = cosa => MITI.filter(m => Boolean(m.cosa) === cosa).map(m => m.figure.some(antico));
  assert.deepEqual(
    [false, true].map(c => [nomiAntichi(c).filter(Boolean).length, nomiAntichi(c).length]),
    [
      [7, 23],
      [5, 7],
    ],
  );
  const nomi =
    /Skanda|Āñjaneya|Vīrabhadra|Garuḍa|Naṭarāja|Trivikrama|Durvāsas|Gorakṣa|Marīci|Matsyendra|Bharadvāja|Hanumān|Virañci|Bhairava|Ananta|Vasiṣṭha|Viśvāmitra|Kaśyapa|Aṣṭāvakra|Kauṇḍinya|Gālava|bheruṇḍa|cakora/;
  const animali = /krauñca|setu bandha|setu, ponte|matsya, pesce|kūrma|vajra|ṭiṭṭibha|candra/;
  for (const {k, f} of REP) {
    if (FAMIGLIE[f] === 'Marcatori') continue;
    const m = mito(k);
    assert.equal(nomi.test(SCHEDE[k].s), Boolean(m && !m.cosa), k);
    assert.equal(animali.test(SCHEDE[k].s), Boolean(m?.cosa), k);
  }
});

test('ogni lezione ha un indirizzo proprio', () => {
  assert.ok(unici(LEZIONI.map(l => l.id)));
});

test('i nomi antichi della lezione sono quelli delle schede, e i suoi numeri quelli contati', async () => {
  const {FORME_PERDUTE, NOMI_ANTICHI, componenti, relazione} = await import('../../js/contenuti/nomi.mjs');
  const {EPOCHE, collocazione} = await import('../../js/contenuti/cronologia.mjs');
  const antica = parte => {
    const e = EPOCHE.find(x => x.id === collocazione(parte).epoca);
    return !e.moderna && !e.fuori;
  };
  for (const x of NOMI_ANTICHI) {
    assert.ok(esiste(x.forma) && (!x.oggi || esiste(x.oggi)) && Boolean(x.senso) !== Boolean(x.oggi), x.antico);
    if (x.oggi) assert.equal(REP.find(a => a.k === x.oggi).n, x.antico);
  }
  const perdute = new Set(FORME_PERDUTE.map(x => x.k));
  const spostati = new Set(NOMI_ANTICHI.map(x => x.oggi));
  const conta = {insieme: 0, forma: 0, altro: 0};
  for (const {k, f} of REP) {
    if (f > 10) continue;
    const parti = (SCHEDE[k].o ?? '')
      .split(';')
      .map(x => x.trim())
      .filter(antica);
    for (const p of parti) {
      const nome = /, come (?!altro nome|accosciata)([^,]+)/.exec(p)?.[1];
      if (nome) {
        const x = NOMI_ANTICHI.find(y => y.antico === nome && y.forma === k);
        assert.ok(x, `${k}: ${nome}`);
        assert.equal(Boolean(x.affine), /forma affine/.test(p), `${k}: ${nome}`);
      }
      if (/altra forma/.test(p)) assert.ok(perdute.has(k) || spostati.has(k), k);
    }
    const stessaForma = parti.filter(p => !collocazione(p).diversa);
    if (stessaForma.some(p => !/, come /.test(p))) conta.insieme++;
    else if (stessaForma.length) conta.forma++;
    else if (parti.length) conta.altro++;
  }
  assert.deepEqual(conta, {insieme: 29, forma: 14, altro: 28});
  const quanti = x => new Set(relazione().map(c => c[x])).size;
  const v = componenti();
  assert.deepEqual([quanti('nome'), quanti('forma'), v.length], [72, 46, 28]);
  assert.deepEqual([v[0].nomi.size, v[0].forme.size], [9, 7]);
});
