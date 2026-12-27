import assert from 'node:assert/strict';
import {test} from 'node:test';
import './preparazione.mjs';
import * as L from '../../js/letture/calcolo.mjs';
import {BLOCCHI, blocco} from '../../js/contenuti/blocchi.mjs';
import {CORRISPONDENZE} from '../../js/contenuti/corrispondenze.mjs';
import {comeSequenza} from '../../js/nucleo/tempi.mjs';

const sequenza = id => comeSequenza(blocco(id).sezioni);
const chiavi = id => L.una(sequenza(id)).map(e => e.a.k);

test('molecola: il primo saluto è una forcina con quattro coppie e un’ansa di tre', () => {
  assert.deepEqual(L.forcina(L.piega(chiavi('surya-a')), 11), {gambo: 4, ansa: 3});
});

test('messaggio: il vinyāsa ritorna tre volte nel secondo saluto', () => {
  const m = L.motivo(chiavi('surya-b'));
  assert.deepEqual(m.chiavi, ['chaturanga-dandasana', 'urdhva-mukha-svanasana', 'adho-mukha-svanasana']);
  assert.equal(m.dove.length, 3);
  assert.equal(L.entropia(['a', 'a', 'b', 'b']), 1);
  assert.equal(L.distanza([...'gatto'], [...'ratti']), 2);
});

test('moto: nella prima serie le torsioni dei due lati si compensano', () => {
  assert.equal(L.moto(sequenza('sedute')).giro, 0);
});

test('dimostrazione: le premesse precedono sempre le conclusioni', () => {
  for (const b of BLOCCHI) {
    const p = L.prova(sequenza(b.id));
    assert.ok(
      p.righe.every((r, i) => r.da.every(j => j < i)),
      b.id,
    );
  }
  const seconda = L.prova(sequenza('serie-2'));
  assert.equal(seconda.righe[seconda.tesi].k, 'kapotasana');
  assert.equal(seconda.alto, 3);
  assert.equal(L.prova(sequenza('hatha')).assunte, 13);
  assert.equal(L.prova(sequenza('bihar')).alto, 0);
});

test('la somma dei dislivelli del saluto si chiude', () => {
  assert.equal(L.somme(sequenza('surya-a')).at(-1).s, 0);
});

test('i valori citati nelle corrispondenze sono quelli delle figure', () => {
  const h = k => L.MECC[k][0];
  const c = k => Math.abs(L.MECC[k][1]);
  const media = v => v.reduce((s, x) => s + x, 0) / v.length;
  const parti = (id, titolo) =>
    blocco(id)
      .sezioni.find(s => s.t === titolo)
      .a.map(a => a.k);
  const salite = v => v.filter((k, i) => i && h(k) > h(v[i - 1]) + 0.05).length;
  const cita = (id, campo, numeri) => {
    for (const x of numeri) {
      assert.match(CORRISPONDENZE[id][campo], new RegExp(`(?<![\\d,])${x}(?![\\d,]*\\d)`), `${id}, ${campo}: ${x}`);
    }
  };
  const interi = v => v.map(x => Math.round(x));
  const piedi = parti('serie-1', 'Posizioni in piedi');
  const sedute = parti('serie-1', 'Prima serie');
  cita('serie-1', 'regge', interi([media(piedi.map(h)), media(sedute.map(h)), h('savasana')]));
  assert.deepEqual([salite(piedi), salite(sedute)], [6, 14]); // written in words
  cita('serie-2', 'regge', ['shalabhasana', 'ustrasana', 'laghu-vajrasana', 'kapotasana'].map(c));
  const archi = parti('estensioni', 'Estensioni');
  assert.equal(c('bhekasana'), c('dhanurasana'));
  assert.equal(Math.max(...archi.map(c)), c('kapotasana'));
  const saldi = ['shalabhasana', 'dhanurasana', 'ustrasana', 'kapotasana', 'supta-vajrasana', 'bakasana'];
  cita('estensioni', 'regge', saldi.map(c));
  cita('estensioni', 'esame', ['parsva-dhanurasana', 'laghu-vajrasana'].map(c));
  const mani = ['tittibhasana', 'pincha-mayurasana', 'karandavasana', 'mayurasana'].map(h);
  cita('appoggi', 'regge', interi([Math.min(...mani), Math.max(...mani)]));
  // Written in words: 27 entries, 38 postures held, 37 passages of three figures, 149 steps.
  const righe = blocco('sedute').sezioni[0].a;
  const tenute = righe.length + righe.filter(a => a.l === '2').length;
  assert.deepEqual([righe.length, tenute, tenute + 3 * (tenute - 1)], [27, 38, 149]);
});

test('le parti esaminate separatamente sono tratti contigui delle serie', () => {
  const testo = v => v.map(a => JSON.stringify(a)).join();
  const intera = id => testo(blocco(id).sezioni.flatMap(s => s.a));
  for (const [parte, serie] of [
    ['in-piedi', 'serie-1'],
    ['sedute', 'serie-1'],
    ['chiusura', 'serie-1'],
    ['estensioni', 'serie-2'],
    ['appoggi', 'serie-2'],
  ])
    assert.ok(intera(serie).includes(intera(parte)), parte);
});
