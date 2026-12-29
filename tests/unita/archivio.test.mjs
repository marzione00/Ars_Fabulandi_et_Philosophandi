import {DIALOGHI, NOTE_CRITICHE} from '../../js/contenuti/dialoghi.mjs';
import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync, readdirSync} from 'node:fs';
import {MITI, OPERE, mito} from '../../js/contenuti/miti.mjs';
import {NOMI_ANTICHI, FORME_PERDUTE, componenti} from '../../js/contenuti/nomi.mjs';
import {RISCONTRI, STUDI} from '../../js/contenuti/forze.mjs';
import {LEZIONI} from '../../js/contenuti/lezioni.mjs';
import {cronologia, collocazione} from '../../js/contenuti/cronologia.mjs';
import {installa, esiste, REP, SCHEDE, trova, asana} from '../../js/nucleo/repertorio.mjs';
import {destinazione} from '../../js/pagine/instradamento.mjs';
const file = f => new URL('../../' + f, import.meta.url);
const leggi = f => JSON.parse(readFileSync(file(f), 'utf8'));
const repertorio = leggi('dati/repertorio.json');
const schede = leggi('dati/schede.json');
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
  const testi = ['sito', 'pagina', 'repertorio'].map(k => leggi('lingue/en/' + k + '.json'));
  const corpus = JSON.stringify([testi, schede, repertorio, LEZIONI, MITI, RISCONTRI, DIALOGHI, NOTE_CRITICHE]);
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
  for (const {fonti} of [...LEZIONI, ...MITI, ...DIALOGHI, ...NOTE_CRITICHE])
    for (const [t, u] of fonti) {
      assert.ok(t);
      if (u !== null) assert.equal(new URL(u).protocol, 'https:');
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

test('each comparison identifies its source, modern interpretation and boundary', () => {
  assert.equal(DIALOGHI.length, 9);
  assert.equal(NOTE_CRITICHE.length, 6);
  const all = [...DIALOGHI, ...NOTE_CRITICHE];
  assert.equal(new Set(all.map(x => x.id)).size, all.length);
  assert.deepEqual(new Set(DIALOGHI.map(x => x.k)), new Set(['storia', 'modello', 'analogia', 'metafora']));
  const en = leggi('lingue/en/sito.json');
  for (const x of DIALOGHI) {
    assert.ok(destinazione('dialogo-' + x.id));
    assert.equal(en[x.originale], true);
    assert.equal(en[x.passo], true);
    for (const key of ['titolo', 'domanda', 'traduzione', 'contesto', 'scienza', 'esempio', 'limite']) {
      assert.ok(x[key] && typeof en[x[key]] === 'string' && en[x[key]] !== x[key], x.id + '/' + key);
    }
    assert.ok(x.fonti.length >= 2);
    assert.ok(DIALOGHI.every(s => s.id === x.id || s.originale !== x.originale));
  }
  for (const n of NOTE_CRITICHE) {
    assert.ok(n.testo && typeof en[n.testo] === 'string' && en[n.testo] !== n.testo);
    assert.ok(n.fonti.length >= 2);
  }
  for (const item of all) {
    const u = item.fonti.map(([, url]) => new URL(url));
    assert.equal(new Set(u.map(url => url.href)).size, u.length);
    assert.ok(u.every(url => url.protocol === 'https:'));
  }
  assert.ok(destinazione('dialoghi') && destinazione('dialoghi-limiti'));
  assert.equal(destinazione('dialogo-__proto__'), null);
});
test('historical name comparisons agree with the lexicon', () => {
  const riferimenti = NOMI_ANTICHI.filter(x => x.antico === 'Vajrāsana');
  assert.deepEqual(riferimenti.map(x => x.forma).sort(), ['baddha-padmasana', 'siddhasana']);
  const esempio = DIALOGHI.find(s => s.id === 'nomi').esempio;
  for (const {forma} of riferimenti) assert.ok(esempio.includes(asana(forma).n), asana(forma).n);
});
