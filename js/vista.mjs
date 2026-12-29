import {$} from './interfaccia/dom.mjs';
import {caricaRepertorio} from './nucleo/repertorio.mjs';
import {avviaTema} from './interfaccia/tema.mjs';
import {caricaForze} from './pagine/forze.mjs';
import {destinazione} from './pagine/instradamento.mjs';

export async function avvia(guasto) {
  const lingua = /** @type {HTMLAnchorElement} */ ($('lingua'));
  const pagina = $('pagina');
  const altra = lingua.href;
  await Promise.all([caricaRepertorio(), caricaForze()]);
  const mostra = () => {
    try {
      let id = location.hash.slice(1) || 'home';
      if (!destinazione(id)) {
        id = 'home';
        history.replaceState(null, '', '#home');
      }
      pagina.replaceChildren(...destinazione(id)());
      const titolo = pagina.querySelector('h1');
      titolo.tabIndex = -1;
      document.title = id === 'home' ? nome : `${titolo.textContent} · Vinyāsa Vidyā`;
      lingua.href = `${altra}#${id}`;
      const attivo = id.startsWith('asana-')
        ? 'repertorio'
        : id.startsWith('dialogo-') || id === 'dialoghi-limiti'
          ? 'dialoghi'
          : id;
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
      guasto();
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
  mostra();
}
