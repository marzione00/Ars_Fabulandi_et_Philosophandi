// Which pages may show the site inside themselves: only the author's site, at its two addresses.
import assert from 'node:assert/strict';
import {test} from 'node:test';
import {paginaAmmessa} from '../../js/nucleo/portale.mjs';

const PORTALI = ['https://marzione00.github.io', 'https://www.mdctopologicalmanifolds.it'];

/** A page around this one, of the given origin, that answers with the given message. */
function dentro(origine, risposta, {altra = false} = {}) {
  const bersaglio = new EventTarget();
  const chieste = [];
  const parent = {
    postMessage(messaggio, a) {
      chieste.push([messaggio, a]);
      if (!risposta || a !== origine) return;
      const e = {source: parent, origin: origine, data: 'mdc:portal', ...risposta};
      queueMicrotask(() => bersaglio.dispatchEvent(Object.assign(new Event('message'), e)));
    },
  };
  const finestra = {
    parent,
    top: altra ? {} : parent,
    addEventListener: (...x) => bersaglio.addEventListener(...x),
    removeEventListener: (...x) => bersaglio.removeEventListener(...x),
  };
  finestra.self = finestra;
  return {finestra, chieste};
}

test('una pagina aperta da sola si avvia subito', async () => {
  const finestra = {};
  finestra.top = finestra.self = finestra;
  assert.equal(await paginaAmmessa(finestra), true);
});

test("il sito dell'autore è ammesso dai suoi due indirizzi, i soli interrogati", async () => {
  for (const origine of PORTALI) {
    const {finestra, chieste} = dentro(origine, {});
    assert.equal(await paginaAmmessa(finestra), true, origine);
    assert.deepEqual(
      chieste,
      PORTALI.map(a => ['mdc:module', a]),
    );
  }
});

test('ogni altra pagina è rifiutata, qualunque cosa risponda', async t => {
  t.mock.timers.enable({apis: ['setTimeout']});
  const casi = {
    muta: dentro('https://esempio.invalid'),
    estranea: dentro(PORTALI[0], {origin: 'https://esempio.invalid'}),
    simile: dentro(PORTALI[0], {origin: `${PORTALI[0]}.esempio.invalid`}),
    altraFinestra: dentro(PORTALI[0], {source: {}}),
    altroTesto: dentro(PORTALI[0], {data: 'altro'}),
  };
  for (const [nome, {finestra}] of Object.entries(casi)) {
    const esito = paginaAmmessa(finestra);
    await Promise.resolve();
    t.mock.timers.tick(3000);
    assert.equal(await esito, false, nome);
  }
  assert.equal(await paginaAmmessa(dentro(PORTALI[0], {}, {altra: true}).finestra), false, 'due pagine intorno');
});
