// The page of the sequences that the site examines.
import {$, h} from '../interfaccia/dom.mjs';
import {glifo, fregio} from '../interfaccia/figure.mjs';
import {segnoCampo} from '../interfaccia/parti.mjs';
import {BLOCCHI, GRUPPI, TEMI, chiavi, misura} from '../contenuti/blocchi.mjs';
import {CAMPI, CORRISPONDENZE} from '../contenuti/corrispondenze.mjs';
import {apriBlocco} from '../compositore/compositore.mjs';
import {tr} from '../nucleo/lingua.mjs';

function riga(b) {
  const c = CORRISPONDENZE[b.id];
  return h(
    'li',
    {id: `sequenza-${b.id}`},
    h('span', {class: 'stand'}, glifo(b.figura, true)),
    h(
      'div',
      {},
      h('h3', {}, h('a', {href: `#lettura-${b.id}`}, b.titolo)),
      h('p', {class: 'use'}, b.uso),
      h('p', {}, b.testo),
      h('p', {class: 'eyebrow'}, misura(b)),
      h('p', {class: 'reads'}, segnoCampo(c.campo), ' ', c.titolo),
      h(
        'p',
        {class: 'copy'},
        h('a', {href: '#componi', onclick: () => apriBlocco(b)}, tr`Apri una copia nel compositore`),
      ),
    ),
    fregio(chiavi(b), 24),
  );
}

const FILTRI = {
  tema: [tr`Tema`, Object.entries(TEMI), (b, v) => b.temi.includes(v)],
  campo: [tr`Campo`, Object.entries(CAMPI).map(([k, c]) => [k, c.nome]), (b, v) => CORRISPONDENZE[b.id].campo === v],
};
function quante(n) {
  if (!n) return tr`Nessuna sequenza possiede queste caratteristiche.`;
  return n === 1 ? tr`Una sequenza.` : tr`${n} sequenze. Le durate sono calcolate con cinque secondi per respiro.`;
}
function elenca() {
  const attivi = Object.entries(FILTRI)
    .map(([nome, [, , passa]]) => [$(`s-${nome}`).value, passa])
    .filter(([valore]) => valore);
  const v = BLOCCHI.filter(b => attivi.every(([valore, passa]) => passa(b, valore)));
  $('quante-sequenze').textContent = quante(v.length);
  $('gruppi').replaceChildren(
    ...GRUPPI.map((g, i) => [g, v.filter(b => b.gruppo === i)])
      .filter(([, sue]) => sue.length)
      .flatMap(([g, sue]) => [h('h3', {class: 'group'}, g), h('ol', {class: 'choices'}, sue.map(riga))]),
  );
}

export function avviaSequenze() {
  $('filtri-sequenze').replaceChildren(
    ...Object.entries(FILTRI).map(([nome, [etichetta, voci]]) =>
      h(
        'label',
        {},
        etichetta,
        h(
          'select',
          {id: `s-${nome}`, onchange: elenca},
          h('option', {value: ''}, tr`tutti`),
          voci.map(([v, t]) => h('option', {value: v}, t)),
        ),
      ),
    ),
  );
  elenca();
}
