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

test('moto: nelle torsioni i due lati si compensano', () => {
  assert.equal(L.moto(sequenza('torsioni')).giro, 0);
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
  const archi = parti('schiena', 'Aperture della schiena');
  const colmo = archi.indexOf('ustrasana');
  cita('schiena', 'esame', archi.slice(0, colmo).map(c));
  cita('schiena', 'regge', archi.slice(colmo).map(c));
  cita('mattino', 'regge', interi([h('bitilasana'), h('vrksasana'), h('savasana')]));
  cita('mattino', 'esame', interi([h('vrksasana'), h('urdhva-vrksasana')]));
  const mani = parti('braccia', 'Equilibri').map(h);
  cita('braccia', 'regge', interi([Math.min(...mani), Math.max(...mani)]));
  const seduti = parti('respiro', 'Respiro e raccoglimento').slice(0, -1).map(h);
  cita('respiro', 'regge', interi([Math.min(...seduti), Math.max(...seduti)]));
  cita('dolce', 'regge', ['bitilasana', 'marjaryasana'].map(c));
});
