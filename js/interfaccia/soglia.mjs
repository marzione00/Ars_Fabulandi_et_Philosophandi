// The gate of the pages about yoga: they open once the reader declares to have understood the disclaimer.
// The rest of the site asks for nothing. The text of the gate is in index.html.
import {$} from './dom.mjs';
import {ricorda, ricordato} from '../nucleo/archivio.mjs';

const {versione} = document.documentElement.dataset;
let accettate = ricordato('avvertenze')?.versione === versione;

/** Whether this version of the disclaimer has been accepted, now or in another visit. */
export const avvertenzeAccettate = () => accettate;

/** The gate, in the place of the page asked for: prosegui shows that page. If the browser cannot keep it, the declaration lasts for this visit. */
export function soglia(prosegui) {
  const {content} = /** @type {HTMLTemplateElement} */ ($('soglia-yoga'));
  const pagina = document.importNode(content, true);
  const modulo = pagina.querySelector('form');
  const pulsante = modulo.querySelector('button');
  // One text for the gate and for the page of the disclaimer.
  const testo = [...$('avvertenze').children].filter(x => x.tagName !== 'H1').map(x => x.cloneNode(true));
  pagina.querySelector('#testo-avvertenze').replaceChildren(...testo);
  const aggiorna = () => {
    pulsante.disabled = !modulo.checkValidity();
  };
  modulo.addEventListener('change', aggiorna);
  aggiorna();
  modulo.addEventListener('submit', e => {
    e.preventDefault();
    accettate = true;
    ricorda('avvertenze', {versione, data: new Date().toISOString()});
    prosegui();
  });
  return [...pagina.children];
}
