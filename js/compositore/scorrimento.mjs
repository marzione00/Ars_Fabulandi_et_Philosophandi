// The figures of the sequence one at a time, forwards and backwards.
import {h} from '../interfaccia/dom.mjs';
import {glifo} from '../interfaccia/figure.mjs';
import {asana} from '../nucleo/repertorio.mjs';
import {LATI, passi} from '../nucleo/tempi.mjs';
import {tr} from '../nucleo/lingua.mjs';

const INTERVALLO = 2500; // milliseconds between two figures, the same for all

/** Shows the figures in host and returns {ferma}. */
export function avviaScorrimento(host, q) {
  const P = passi(q);
  let i = 0;
  let via = 0;
  if (!P.length) {
    host.replaceChildren(h('p', {class: 'empty'}, tr`La sequenza è vuota. Aggiungi un’āsana dal repertorio.`));
    return {ferma() {}};
  }
  const nome = p => asana(p.a.k).n + (p.l === 'd' || p.l === 's' ? `, ${LATI[p.l]}` : '');
  const stand = h('span', {class: 'stand'});
  const parte = h('p', {class: 'eyebrow'});
  const titolo = h('p', {class: 'now'});
  const posto = h('p', {class: 'count'});
  const riga = h('i');
  const nota = h('p');
  const poi = h('p', {class: 'next'});
  const avvia = h('button', {type: 'button', class: 'primary', onclick: () => (via ? ferma() : parti())}, tr`Avvia`);
  const vai = n => {
    if (n < 0 || n >= P.length) return;
    i = n;
    const p = P[i];
    stand.replaceChildren(glifo(p.a.k, true));
    parte.textContent = p.s.t + (p.s.n > 1 ? tr`, ${p.g} di ${p.s.n}` : '');
    titolo.textContent = nome(p);
    posto.textContent = tr`Figura ${i + 1} di ${P.length}`;
    riga.style.width = `${(100 * (i + 1)) / P.length}%`;
    nota.textContent = p.a.n;
    nota.hidden = !p.a.n;
    poi.textContent = P[i + 1] ? tr`Segue: ${nome(P[i + 1])}` : tr`È l’ultima figura.`;
  };
  const ferma = () => {
    clearInterval(via);
    via = 0;
    avvia.textContent = tr`Avvia`;
  };
  const parti = () => {
    vai(i === P.length - 1 ? 0 : i + 1);
    avvia.textContent = tr`Pausa`;
    via = setInterval(() => (i < P.length - 1 ? vai(i + 1) : ferma()), INTERVALLO);
  };
  // Moving by hand stops the automatic succession.
  const sposta = n => {
    ferma();
    vai(n);
  };
  host.replaceChildren(
    h(
      'div',
      {class: 'viewer'},
      stand,
      h(
        'div',
        {},
        parte,
        titolo,
        posto,
        h('div', {class: 'bar'}, riga),
        h(
          'div',
          {class: 'tools'},
          h('button', {type: 'button', onclick: () => sposta(i - 1)}, tr`Precedente`),
          avvia,
          h('button', {type: 'button', onclick: () => sposta(i + 1)}, tr`Successiva`),
        ),
        nota,
        poi,
        h(
          'p',
          {class: 'note'},
          tr`Le figure si succedono a intervalli uguali, indipendenti dalle durate indicate nella sequenza, e servono a esaminarne l’ordine.`,
        ),
      ),
    ),
  );
  vai(0);
  return {ferma};
}
