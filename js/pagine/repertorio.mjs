import {h} from '../interfaccia/dom.mjs';
import {REP, SCHEDE, trova} from '../nucleo/repertorio.mjs';
import {parole} from '../nucleo/testo.mjs';
import {tr} from '../nucleo/lingua.mjs';
import {haForze} from './forze.mjs';
import {mito} from '../contenuti/miti.mjs';
import {collocazione, EPOCHE} from '../contenuti/cronologia.mjs';
export function lessico() {
  const lista = h('ul', {class: 'gallery'});
  const conta = h('p', {role: 'status'});
  const cerca = h('input', {type: 'search', placeholder: tr`Nome o significato`});
  const scelta = v =>
    h(
      'select',
      {},
      v.map(([value, t]) => h('option', {value}, t)),
    );
  const tema = scelta([
    ['', tr`Tutte le voci`],
    ['miti', tr`Racconti`],
    ['forze', tr`Biomeccanica teorica`],
  ]);
  const epoca = scelta([['', tr`Tutte le epoche`], ...EPOCHE.map(e => [e.id, e.quando])]);
  const date = new Map(REP.filter(a => a.f < 3).map(a => [a.k, collocazione(SCHEDE[a.k].fonti).epoca]));
  function aggiorna() {
    const termini = parole(cerca.value);
    const risultati = REP.filter(
      a =>
        trova(a, termini) &&
        (!tema.value || (tema.value === 'miti' ? mito(a.k) : haForze(a.k))) &&
        (!epoca.value || date.get(a.k) === epoca.value),
    );
    conta.textContent = tr`Voci trovate · ${risultati.length}`;
    lista.replaceChildren(
      ...risultati.map(a => h('li', {}, h('a', {href: `#asana-${a.k}`}, a.n), h('small', {}, SCHEDE[a.k].s))),
    );
  }
  const filtri = h(
    'div',
    {class: 'filters', oninput: aggiorna},
    h('label', {}, tr`Cerca`, cerca),
    h('label', {}, tr`Tema`, tema),
    h('label', {}, tr`Prima fonte`, epoca),
  );
  aggiorna();
  return [
    h('h1', {}, tr`Lessico`),
    h(
      'p',
      {class: 'lead'},
      tr`Nomi sanscriti, significati e testimonianze. La ricerca accetta anche grafie senza segni diacritici.`,
    ),
    filtri,
    conta,
    lista,
  ];
}
