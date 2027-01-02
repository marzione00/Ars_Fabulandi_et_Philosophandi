// The plates of the tales. They are drawn in TikZ (tools/tavole/) and kept in immagini/tavole/, one symbol for each file;
// their colours are the variables --f-… of css/tema.css, so that they follow the theme.
import {el, h} from './dom.mjs';

const indirizzo = id => {
  const marchio = /** @type {HTMLImageElement} */ (document.querySelector('.brand img'));
  return `${new URL(`tavole/${id}.svg`, marchio.src).href}#${id}`;
};
/** A plate is loaded when the reader comes near it, or when the page is printed. */
const attese = new Map();
const mostra = svg => {
  svg.append(el('use', {href: indirizzo(attese.get(svg))}));
  attese.delete(svg);
  vicine?.unobserve(svg);
};
const vicine =
  'IntersectionObserver' in globalThis &&
  new IntersectionObserver(viste => viste.forEach(v => v.isIntersecting && mostra(v.target)), {
    rootMargin: '900px 0px',
  });
globalThis.addEventListener?.('beforeprint', () => [...attese.keys()].forEach(mostra));

/** @param {{id: string, misura: number[], titolo: string, testo: string}} t */
export function tavola(t) {
  const svg = el('svg', {class: 'scene', viewBox: `0 0 ${t.misura.join(' ')}`, role: 'img', 'aria-label': t.titolo});
  attese.set(svg, t.id);
  if (vicine) vicine.observe(svg);
  else mostra(svg);
  return h(
    'figure',
    {class: 'figure'},
    h('div', {class: 'stage'}, svg),
    h('figcaption', {}, h('strong', {}, t.titolo), ' ', t.testo),
  );
}

/** The paragraphs of a text, each followed by its plates: `dopo` is the number of the paragraph before the plate. */
export const conTavole = (testo, tavole = []) =>
  testo.flatMap((x, i) => [h('p', {}, x), ...tavole.filter(t => t.dopo === i + 1).map(tavola)]);
