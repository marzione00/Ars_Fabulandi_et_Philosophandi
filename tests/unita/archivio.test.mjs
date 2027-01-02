import {DIALOGHI} from '../../js/contenuti/dialoghi.mjs';
import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync, readdirSync} from 'node:fs';
import {MITI, OPERE, mito} from '../../js/contenuti/miti.mjs';
import {NOMI_ANTICHI, FORME_PERDUTE, componenti} from '../../js/contenuti/nomi.mjs';
import {RISCONTRI, STUDI} from '../../js/contenuti/forze.mjs';
import {LEZIONI} from '../../js/contenuti/lezioni.mjs';
import {SAGGI} from '../../js/contenuti/filosofia.mjs';
import {cronologia, collocazione} from '../../js/contenuti/cronologia.mjs';
import {installa, esiste, REP, SCHEDE, trova, asana} from '../../js/nucleo/repertorio.mjs';
import {destinazione} from '../../js/pagine/instradamento.mjs';
import {RACCOLTE, RACCONTI, racconto} from '../../js/contenuti/racconti/indice.mjs';
import {CICLI} from '../../js/contenuti/racconti/cicli.mjs';
import {EDIZIONI} from '../../js/contenuti/racconti/opere.mjs';
import {CAPITOLI, LIBRI, OPERE_MAPPA, opereDi} from '../../js/contenuti/mappa.mjs';
import {PERSONAGGI} from '../../js/contenuti/racconti/personaggi.mjs';
const file = f => new URL('../../' + f, import.meta.url);
const leggi = f => JSON.parse(readFileSync(file(f), 'utf8'));
const repertorio = leggi('dati/repertorio.json');
const schede = leggi('dati/schede.json');
const moduli = async (cartella, nome) =>
  Object.fromEntries(
    await Promise.all(
      readdirSync(file(`js/${cartella}/`))
        .filter(f => f.endsWith('.mjs'))
        .map(async f => [f.slice(0, -4), (await import(`../../js/${cartella}/${f}`))[nome]]),
    ),
  );
/** The texts of the stories written for their cycles, cycle by cycle, and the entries of the map by chapter. */
const TESTI = await moduli('racconti', 'RACCONTI');
/** The stories in chapters, each with a file of its own. */
const LUNGHI = await moduli('racconti/lunghi', 'RACCONTO');
const MAPPA = await moduli('mappa', 'MITI');
const FILOSOFIA = await moduli('filosofia', 'SAGGIO');
installa(structuredClone({repertorio, schede}));

test('only the cultural fields survive serialisation', () => {
  assert.deepEqual(readdirSync(file('dati/')).sort(), ['forze.json', 'repertorio.json', 'schede.json']);
  assert.equal(REP.length, 222);
  for (const a of REP) {
    assert.deepEqual(Object.keys(a).sort(), ['f', 'k', 'n']);
    assert.deepEqual(Object.keys(schede[a.k]).sort(), ['o', 's']);
    assert.ok(schede[a.k].s && destinazione('asana-' + a.k));
  }
  assert.ok(trova(asana('sirsasana'), ['sirsasana']));
  assert.ok(trova(asana('garudasana'), ['aquila']));
});
test('bilingual corpus excludes procedural material and tutorial links', () => {
  const dizionari = [
    'sito',
    'pagina',
    'repertorio',
    ...Object.keys(TESTI).map(k => 'racconti/' + k),
    ...Object.keys(LUNGHI).map(k => 'racconti/lunghi/' + k),
    ...Object.keys(MAPPA).map(k => 'mappa/' + k),
    ...Object.keys(FILOSOFIA).map(k => 'filosofia/' + k),
  ];
  const testi = dizionari.map(k => leggi('lingue/en/' + k + '.json'));
  const corpus = JSON.stringify([
    testi,
    schede,
    repertorio,
    LEZIONI,
    MITI,
    RACCONTI,
    TESTI,
    MAPPA,
    SAGGI,
    FILOSOFIA,
    RISCONTRI,
    DIALOGHI,
  ]);
  assert.doesNotMatch(
    corpus,
    /\b(?:inspirare|espirare|inspirando|espirando|inspira|espira|inhale|exhale|inhaling|exhaling|ripetizioni|repetitions|allineamento|alignment|preparatory poses|counterposes|sequenze guidate|guided sequences|come si configura|how to perform|come eseguire la posizione|mantieni|trattieni)\b|\/how-to\/|\d+ (?:respiri|breaths)/iu,
  );
  assert.deepEqual(LEZIONI.map(l => l.id).sort(), [
    'cronologia',
    'filosofia',
    'mitologia',
    'nomi',
    'nomi-antichi',
    'storia',
  ]);
  for (const {fonti} of [...LEZIONI, ...MITI, ...DIALOGHI, ...Object.values(FILOSOFIA)])
    for (const [t, u] of fonti) {
      assert.ok(t);
      if (u !== null) assert.equal(new URL(u).protocol, 'https:');
    }
});
test('each essay has its text, its sources and the pages near it', () => {
  assert.deepEqual(SAGGI.map(s => s.id).sort(), Object.keys(FILOSOFIA).sort());
  for (const {id, titolo, sommario} of SAGGI) {
    const {testo, fonti, vedi} = FILOSOFIA[id];
    assert.ok(titolo && sommario.length < 140 && sommario.endsWith('.'), id);
    assert.ok(destinazione('filosofia-' + id));
    assert.ok(testo[0].titolo && testo.filter(x => x.titolo).length >= 4, id);
    assert.ok(testo.filter(x => typeof x === 'string').length >= 7, id);
    assert.ok(fonti.length >= 5 && fonti.some(([, u]) => u), id);
    assert.ok(vedi.length >= 3 && new Set(vedi).size === vedi.length, id);
    for (const v of vedi) assert.ok(v !== 'filosofia-' + id && destinazione(v), `${id}: ${v}`);
  }
});
test('unique narrative links and explicit uncertainty', () => {
  assert.equal(MITI.length, 30);
  const nomi = MITI.flatMap(m => m.figure);
  assert.equal(nomi.length, 54);
  assert.equal(new Set(nomi).size, nomi.length);
  for (const m of MITI) {
    assert.ok(OPERE[m.opera] && m.racconto.length && m.nome && m.fonti.length);
    for (const k of m.figure) {
      assert.ok(esiste(k));
      assert.equal(mito(k), m);
    }
  }
  for (const a of REP.filter(a => a.k.includes('koundinya'))) assert.match(SCHEDE[a.k].s, /incerta/);
});
test('first references count each term once, including related forms', () => {
  const c = cronologia().flatMap(e => e.asana.map(x => x.k));
  assert.equal(c.length, 213);
  assert.equal(new Set(c).size, c.length);
  for (const k of ['utkatasana', 'ardha-matsyendrasana']) assert.equal(collocazione(SCHEDE[k].fonti).diversa, true);
  assert.equal(FORME_PERDUTE.length, 11);
  assert.ok(FORME_PERDUTE.every(x => Object.keys(x).sort().join() === 'fonte,k' && esiste(x.k)));
  assert.ok(NOMI_ANTICHI.every(x => esiste(x.forma) && (!x.oggi || esiste(x.oggi))));
  assert.ok(componenti().length > 0);
});
test('static coefficients have no coordinates or individual inputs', () => {
  const data = leggi('dati/forze.json');
  assert.equal(Object.keys(data).length, 30);
  assert.deepEqual(Object.keys(data).sort(), Object.keys(RISCONTRI).sort());
  for (const [k, d] of Object.entries(data)) {
    assert.ok(esiste(k));
    assert.deepEqual(Object.keys(d).sort(), ['momenti', 'quote']);
    assert.ok(d.quote.every(x => Number.isFinite(x) && x >= 0 && x <= 1));
    assert.ok(Math.abs(d.quote.reduce((a, b) => a + b, 0) - 1) < 0.001);
    assert.ok(d.momenti.every(x => Number.isFinite(x) && x >= 0));
    assert.equal(d.momenti.length, RISCONTRI[k].giunti.length);
    for (const id of RISCONTRI[k].studi) assert.ok(STUDI[id]);
  }
  assert.deepEqual(RISCONTRI.sirsasana.studi, ['hector', 'taiwan']);
  assert.equal((data['ardha-uttanasana'].momenti[0] * 9.80665 * 1.75).toFixed(2), '1.04');
});
test('retired links never become executable routes', () => {
  for (const id of [
    'compositore',
    'sequenza=x',
    'idee',
    'lezione-pranayama',
    'lezione-bandha',
    'asana-__proto__',
    'constructor',
    '<script>',
  ])
    assert.equal(destinazione(id), null);
});

test('each comparison includes the passage, translation, context and references', () => {
  assert.equal(DIALOGHI.length, 9);
  assert.equal(new Set(DIALOGHI.map(x => x.id)).size, DIALOGHI.length);
  const en = leggi('lingue/en/sito.json');
  for (const x of DIALOGHI) {
    assert.ok(destinazione('dialogo-' + x.id));
    assert.equal(en[x.originale], true);
    assert.equal(en[x.passo], true);
    const keys = ['titolo', 'traduzione', 'contesto', 'scienza'];
    if (x.esempio) keys.push('esempio');
    for (const key of keys) {
      assert.ok(x[key] && typeof en[x[key]] === 'string' && en[x[key]] !== x[key], x.id + '/' + key);
    }
    assert.ok(x.fonti.length >= 2);
    assert.ok(DIALOGHI.every(s => s.id === x.id || s.originale !== x.originale));
    const u = x.fonti.map(([, url]) => new URL(url));
    assert.equal(new Set(u.map(url => url.href)).size, u.length);
    assert.ok(u.every(url => url.protocol === 'https:'));
  }
  assert.ok(destinazione('dialoghi'));
  assert.equal(destinazione('dialogo-__proto__'), null);
});
test('historical name comparisons agree with the lexicon', () => {
  const riferimenti = NOMI_ANTICHI.filter(x => x.antico === 'Vajrāsana');
  assert.deepEqual(riferimenti.map(x => x.forma).sort(), ['baddha-padmasana', 'siddhasana']);
  const esempio = DIALOGHI.find(s => s.id === 'nomi').esempio;
  for (const {forma} of riferimenti) assert.ok(esempio.includes(asana(forma).n), asana(forma).n);
});
test('every story is complete, and its links stay within the archive', () => {
  const unici = v => new Set(v).size === v.length;
  assert.ok(unici(RACCONTI.map(r => r.id)) && unici(CICLI.map(c => c.id)));
  // The stories of the lexicon are all here. The others have a text of their own in the file of their cycle.
  assert.deepEqual(RACCONTI.flatMap(r => r.della?.id ?? []).sort(), MITI.map(m => m.id).sort());
  for (const [ciclo, suoi] of Object.entries(TESTI)) {
    const voci = RACCONTI.filter(r => r.ciclo === ciclo && !r.della && !r.lungo);
    assert.deepEqual(Object.keys(suoi).sort(), voci.map(r => r.id).sort());
  }
  assert.deepEqual(Object.keys(LUNGHI).sort(), RACCONTI.flatMap(r => (r.lungo ? r.id : [])).sort());
  // A cycle appears with its first story, a character with the second.
  assert.deepEqual(new Set(RACCONTI.map(r => r.ciclo)), new Set(CICLI.map(c => c.id)));
  for (const k of Object.keys(PERSONAGGI)) {
    assert.ok(RACCONTI.filter(r => r.presenti.includes(k)).length > 1, `${k}: one story only`);
    assert.ok(destinazione('personaggio-' + k));
  }
  for (const r of RACCONTI) {
    assert.match(r.id, /^[a-z]+(-[a-z]+)*$/);
    assert.ok(destinazione('mito-' + r.id) && destinazione('miti-' + r.ciclo));
    assert.ok(r.sommario.endsWith('.') && r.sommario.length < 140, r.sommario);
    assert.ok(r.raccolte.length && r.raccolte.every(k => Object.hasOwn(RACCOLTE, k)), r.id);
    assert.ok(unici(r.presenti) && r.presenti.every(k => Object.hasOwn(PERSONAGGI, k)), r.id);
    assert.ok(r.vedi.length && unici(r.vedi) && r.vedi.every(v => v !== r.id && racconto(v)), r.id);
    if (r.della) continue;
    const x = r.lungo ? LUNGHI[r.id] : TESTI[r.ciclo][r.id];
    const testo = r.lungo ? x.capitoli.flatMap(k => [k.titolo, ...k.testo]) : x.racconto;
    assert.ok(testo.length >= 2 && x.versioni.length && x.luoghi.length, r.id);
    if (r.lungo) {
      // The length that the author asks of a story told in full, and the pages that lead to it under their old names.
      assert.ok(testo.join(' ').split(/\s+/).length >= 5000, r.id);
      for (const k of r.accoglie) assert.ok(destinazione('mito-' + k) && !racconto(k), k);
    } else assert.ok(testo.length <= 4, r.id);
    // Whoever is named beside the story is named in it.
    const scritto = [r.titolo, r.sommario, ...testo, ...x.versioni].join(' ');
    const nomi = [...x.personaggi.flatMap(([n]) => n.split(' e ')), ...(r.altri ?? [])];
    for (const n of nomi) assert.ok(scritto.includes(n), `${r.id}: ${n}`);
    for (const l of x.luoghi) {
      if (Array.isArray(l)) assert.equal(new URL(l[1]).protocol, 'https:');
      else assert.ok(l.luogo && Object.hasOwn(EDIZIONI, l.edizione), l.luogo);
    }
  }
  for (const id of ['mito-__proto__', 'miti-x', 'personaggio-constructor']) assert.equal(destinazione(id), null);
});
test('every plate has its drawing, its place in the story and a caption', () => {
  const colori = new Set([...readFileSync(file('css/tema.css'), 'utf8').matchAll(/^ {2}(--f-\w+):/gm)].map(m => m[1]));
  const tema = readFileSync(file('css/tema.css'), 'utf8').split(":root[data-theme='chiaro']");
  for (const k of colori)
    assert.ok(
      tema.every(t => t.includes(`${k}: #`)),
      `${k}: one theme only`,
    );
  const disegni = new Set(readdirSync(file('immagini/tavole/')));
  const gruppi = [
    ...Object.values(TESTI).flatMap(t => Object.values(t).map(x => [x.racconto, x.tavole])),
    ...Object.values(LUNGHI).flatMap(x => x.capitoli.map(k => [k.testo, k.tavole])),
    ...MITI.map(m => [m.racconto, m.tavole]),
  ];
  for (const [testo, tavole = []] of gruppi) {
    for (const t of tavole) {
      assert.ok(t.dopo >= 1 && t.dopo <= testo.length, t.id);
      assert.ok(t.titolo.length < 50 && t.testo.length <= 170 && t.testo.endsWith('.'), t.id);
      assert.ok(disegni.delete(`${t.id}.svg`), `${t.id}: no drawing, or used twice`);
      const svg = readFileSync(file(`immagini/tavole/${t.id}.svg`), 'utf8');
      assert.ok(svg.includes(`<symbol id="${t.id}" viewBox="0 0 ${t.misura.join(' ')}">`), t.id);
      assert.ok(svg.length < 140000, `${t.id}: ${svg.length}`);
      assert.match(svg, /^<svg xmlns="http:\/\/www\.w3\.org\/2000\/svg">(?:<\/?(?:symbol|g|path)[^<>]*>)+<\/svg>\s*$/);
      for (const [, k] of svg.matchAll(/(?:fill|stroke)="(?!none)([^"]+)"/g)) assert.ok(colori.has(k.slice(4, -1)), k);
    }
  }
  assert.deepEqual([...disegni], [], 'drawings that no story shows');
});
test('the map holds every Indian story, each explained and placed', () => {
  assert.deepEqual(CAPITOLI.map(c => c.id).sort(), Object.keys(MAPPA).sort());
  const titoli = new Set();
  for (const c of CAPITOLI) {
    assert.equal(MAPPA[c.id].length, c.numero, c.id);
    assert.ok(c.nome && c.sommario && destinazione('mappa-' + c.id), c.id);
    for (const v of MAPPA[c.id]) {
      assert.ok(v.titolo ? v.testo.endsWith('.') || /[?»]$/.test(v.testo) : v.esteso, JSON.stringify(v));
      if (v.esteso) assert.ok(racconto(v.esteso), v.esteso);
      assert.ok(v.sigle || v.esteso, v.titolo);
      assert.ok(
        opereDi(v).every(k => Object.hasOwn(OPERE_MAPPA, k)),
        v.sigle,
      );
      if (c.id === 'oceano') assert.ok(Object.hasOwn(LIBRI, v.libro), v.titolo);
      const nome = `${c.id}: ${v.titolo ?? v.esteso}`;
      assert.ok(!titoli.has(nome), nome);
      titoli.add(nome);
    }
  }
  // The long tales of India are all in it.
  const estesi = new Set(Object.values(MAPPA).flatMap(v => v.flatMap(x => x.esteso ?? [])));
  const indiani = new Set(CICLI.filter(c => c.tradizione === 'india').map(c => c.id));
  for (const r of RACCONTI) if (indiani.has(r.ciclo)) assert.ok(estesi.has(r.id), r.id);
});
