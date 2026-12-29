// The gate: nothing of the site is shown or loaded until the reader declares to have understood the disclaimer.
// js/tema.js opens it at once to those who have already accepted the version written in the page.
import {$} from './dom.mjs';
import {ricorda} from '../nucleo/archivio.mjs';

const radice = document.documentElement;

/** Waits for the declaration. If the browser cannot keep it, it lasts for this visit. */
export function dichiarazione() {
  if (radice.dataset.avvertenze) return Promise.resolve();
  const modulo = /** @type {HTMLFormElement} */ ($('modulo-soglia'));
  const pulsante = modulo.querySelector('button');
  // One text for the gate and for the page of the disclaimer.
  const testo = [...$('avvertenze').children].filter(x => x.tagName !== 'H1').map(x => x.cloneNode(true));
  $('testo-avvertenze').replaceChildren(...testo);
  const aggiorna = () => {
    pulsante.disabled = !modulo.checkValidity();
  };
  modulo.addEventListener('change', aggiorna);
  aggiorna();
  return new Promise(risolvi => {
    modulo.addEventListener('submit', e => {
      e.preventDefault();
      ricorda('avvertenze', {versione: radice.dataset.versione, data: new Date().toISOString()});
      radice.dataset.avvertenze = 'accettate';
      scrollTo(0, 0);
      risolvi(undefined);
    });
  });
}
