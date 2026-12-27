// The chronology of the asanas: a bar for every period, then the figures of each.
import {el, h} from '../interfaccia/dom.mjs';
import {tesseraScheda} from '../interfaccia/figure.mjs';
import {GRUPPI_CRONOLOGIA, cronologia} from '../contenuti/cronologia.mjs';
import {tr} from '../nucleo/lingua.mjs';

const COLORI = ['var(--gold)', 'var(--cyan)', 'var(--edge)'];
const quante = n => (n === 1 ? tr`1 posizione` : tr`${n} posizioni`);

export function barreCronologia() {
  const v = cronologia();
  const RIGA = 17;
  const [X0, LARGO] = [92, 136];
  const max = Math.max(...v.map(e => e.asana.length));
  const scritta = (x, y, t, a) =>
    el('text', {x, y, 'font-size': 8.6, 'font-family': 'Vidya Sans', fill: 'var(--soft)', ...a}, t);
  const svg = el('svg', {
    viewBox: `0 0 260 ${v.length * RIGA + 4}`,
    role: 'img',
    'aria-label': tr`Numero delle posizioni la cui prima attestazione appartiene a ciascun periodo`,
  });
  v.forEach((e, i) => {
    const y = i * RIGA + 3;
    svg.append(scritta(X0 - 6, y + 9.6, e.quando, {'text-anchor': 'end'}));
    let x = X0;
    COLORI.forEach((fill, g) => {
      const largo = (e.asana.filter(a => a.gruppo === g).length / max) * LARGO;
      if (largo) svg.append(el('rect', {x, y, width: largo, height: RIGA - 5, fill}));
      x += largo;
    });
    svg.append(scritta(x + 4, y + 9.6, String(e.asana.length), {fill: 'var(--bright)'}));
    if (e.moderna && !v[i - 1].moderna) {
      const linea = {stroke: 'var(--gold)', 'stroke-width': 0.6, 'stroke-dasharray': '2 2'};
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
        h(
          'span',
          {},
          el(
            'svg',
            {viewBox: '0 0 10 10', 'aria-hidden': 'true'},
            el('rect', {width: 10, height: 10, fill: COLORI[g]}),
          ),
          nome,
        ),
      ),
    ),
  );
}

export function elencoCronologia() {
  return h(
    'div',
    {class: 'periods'},
    cronologia().map(e =>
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
