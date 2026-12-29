import {$} from './interfaccia/dom.mjs';
import {caricaRepertorio} from './nucleo/repertorio.mjs';
import {avviaTema} from './interfaccia/tema.mjs';
import {caricaForze} from './pagine/forze.mjs';
import {avvertenzeAccettate, soglia} from './interfaccia/soglia.mjs';
import {destinazione, riguardaYoga, sezioneDi} from './pagine/instradamento.mjs';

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
      const chiusa = riguardaYoga(id) && !avvertenzeAccettate();
      let contenuto = chiusa ? soglia(mostra) : destinazione(id)();
      if (contenuto instanceof Promise) {
        contenuto = await contenuto;
        if (questa !== richiesta) return; // another page has been asked for meanwhile
      }
      const sezione = sezioneDi(id);
      pagina.replaceChildren(...contenuto);
      const titolo = pagina.querySelector('h1');
      titolo.tabIndex = -1;
      document.title = id === 'home' ? nome : `${titolo.textContent} · Ars Fabulandi et Philosophandi`;
      lingua.href = `${altra}#${id}`;
      for (const link of document.querySelectorAll('#menu a')) {
        if (link.getAttribute('href') === `#${sezione}`) link.setAttribute('aria-current', 'page');
        else link.removeAttribute('aria-current');
      }
      $('archivio').hidden = false;
      $('menu').hidden = false;
      $('guasto').hidden = true;
      const menu = $('menu');
      const corrente = menu.querySelector('[aria-current]');
      // On a phone the menu is wider than the screen.
      if (corrente) menu.scrollLeft += corrente.getBoundingClientRect().left - menu.getBoundingClientRect().left - 20;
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
