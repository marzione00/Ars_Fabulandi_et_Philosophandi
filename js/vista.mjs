import {$} from './interfaccia/dom.mjs';
import {caricaRepertorio} from './nucleo/repertorio.mjs';
import {avviaTema} from './interfaccia/tema.mjs';
import {caricaForze} from './pagine/forze.mjs';
import {destinazione} from './pagine/instradamento.mjs';

/** The entry of the menu to which the pages without one belong. */
const SEZIONI = [
  ['asana-', 'repertorio'],
  ['dialogo-', 'dialoghi'],
  ['mito-', 'miti'],
  ['miti-', 'miti'],
  ['personaggio-', 'miti'],
  ['lezione-mitologia', 'miti'],
];

export async function avvia(guasto) {
  const lingua = /** @type {HTMLAnchorElement} */ ($('lingua'));
  const pagina = $('pagina');
  const altra = lingua.href;
  await Promise.all([caricaRepertorio(), caricaForze()]);
  let richiesta = 0;
  const mostra = async () => {
    const questa = ++richiesta;
    try {
      let id = location.hash.slice(1) || 'home';
      if (!destinazione(id)) {
        id = 'home';
        history.replaceState(null, '', '#home');
      }
      let contenuto = destinazione(id)();
      if (contenuto instanceof Promise) {
        contenuto = await contenuto;
        if (questa !== richiesta) return; // another page has been asked for meanwhile
      }
      pagina.replaceChildren(...contenuto);
      const titolo = pagina.querySelector('h1');
      titolo.tabIndex = -1;
      document.title = id === 'home' ? nome : `${titolo.textContent} · Vinyāsa Vidyā`;
      lingua.href = `${altra}#${id}`;
      const attivo = SEZIONI.find(([inizio]) => id.startsWith(inizio))?.[1] ?? id;
      for (const link of document.querySelectorAll('#menu a')) {
        if (link.getAttribute('href') === `#${attivo}`) link.setAttribute('aria-current', 'page');
        else link.removeAttribute('aria-current');
      }
      $('archivio').hidden = false;
      $('guasto').hidden = true;
      document.body.dataset.pronto = id;
      scrollTo(0, 0);
      titolo.focus({preventScroll: true});
    } catch {
      if (questa === richiesta) guasto();
    }
  };
  const nome = document.title;
  $('salta').onclick = e => {
    e.preventDefault();
    pagina.focus();
    pagina.scrollIntoView();
  };
  avviaTema();
  $('theme').hidden = false;
  window.addEventListener('hashchange', mostra);
  await mostra();
}
