// The chronology of the asanas: a bar for every period, then the figures of each.
import {el, h} from '../interfaccia/dom.mjs';
import {tesseraScheda} from '../interfaccia/figure.mjs';
import {GRUPPI_CRONOLOGIA, cronologia} from '../contenuti/cronologia.mjs';
import {tr} from '../nucleo/lingua.mjs';

// Two full colours and an empty bar, which stay distinct in both themes.
const TINTE = [{fill: 'var(--accent)'}, {fill: 'var(--cyan)'}, {fill: 'var(--raised)', stroke: 'var(--soft)'}];
const barra = (g, x, y, width, height) => {
  const s = TINTE[g].stroke ? 0.7 : 0;
  const misure = {x: x + s / 2, y: y + s / 2, width: width - s, height: height - s};
  return el('rect', {...misure, 'stroke-width': s, ...TINTE[g]});
};
const quante = n => (n === 1 ? tr`1 voce` : tr`${n} voci`);

export function barreCronologia() {
  const v = cronologia();
  const RIGA = 17;
  const [X0, LARGO] = [92, 136];
  const max = Math.max(...v.map(e => e.asana.length));
  const scritta = (x, y, t, a) =>
    el('text', {x, y, 'font-size': 8.6, 'font-family': 'Ars Sans', fill: 'var(--soft)', ...a}, t);
  const svg = el('svg', {
    viewBox: `0 0 260 ${v.length * RIGA + 4}`,
    role: 'img',
    'aria-label': tr`Numero delle posizioni la cui prima attestazione appartiene a ciascun periodo`,
  });
  v.forEach((e, i) => {
    const y = i * RIGA + 3;
    svg.append(scritta(X0 - 6, y + 9.6, e.quando, {'text-anchor': 'end'}));
    let x = X0;
    TINTE.forEach((_, g) => {
      const largo = (e.asana.filter(a => a.gruppo === g).length / max) * LARGO;
      if (largo) svg.append(barra(g, x, y, largo, RIGA - 5));
      x += largo;
    });
    svg.append(scritta(x + 4, y + 9.6, String(e.asana.length), {fill: 'var(--bright)'}));
    if (e.moderna && !v[i - 1].moderna) {
      const linea = {stroke: 'var(--accent)', 'stroke-width': 0.6, 'stroke-dasharray': '2 2'};
      svg.append(el('line', {x1: 0, x2: 260, y1: y - 2.5, y2: y - 2.5, ...linea}));
    }
  });
  return h(
    'figure',
    {class: 'chronology'},
    svg,
    h(
      'figcaption',
      {},
      GRUPPI_CRONOLOGIA.map((nome, g) =>
        h('span', {}, el('svg', {viewBox: '0 0 10 10', 'aria-hidden': 'true'}, barra(g, 0, 0, 10, 10)), nome),
      ),
    ),
  );
}

export function elencoCronologia() {
  const gruppi = cronologia();
  const antiche = gruppi.filter(e => !e.moderna && !e.fuori).flatMap(e => e.asana);
  const totale = gruppi.flatMap(e => e.asana).length;
  const diverse = antiche.filter(a => a.diversa).length;
  return h(
    'div',
    {class: 'periods'},
    h(
      'p',
      {class: 'note'},
      tr`Su ${totale} voci, ${antiche.length} hanno un riscontro anteriore al Novecento. In ${diverse} di queste il primo riscontro segnala una differenza o attesta soltanto il nome.`,
    ),
    gruppi.map(e =>
      h(
        'details',
        {},
        h('summary', {}, h('strong', {}, e.quando), h('span', {}, quante(e.asana.length)), h('small', {}, e.opere)),
        h(
          'ul',
          {class: 'gallery'},
          e.asana.map(({k, diversa}) => {
            const tessera = tesseraScheda(k);
            if (diversa) tessera.append(h('span', {class: 'grade'}, tr`forma diversa o solo nome`));
            return tessera;
          }),
        ),
      ),
    ),
  );
}
