// Another site could show this one inside its own page and lead the reader to press something without knowing it. The
// security policy of a page written in HTML cannot forbid it, so a page shown in that way does not start. The exception
// is the author's site, which opens this one in a window of its own.
//
// The question is sent to the two addresses of that site, and the browser delivers a message only to the origin it is
// meant for; the reply counts when it comes from the page around this one and from one of those origins.
const PORTALI = ['https://marzione00.github.io', 'https://www.mdctopologicalmanifolds.it'];
const ATTESA = 3000;

/** True when the page stands on its own, or when the author's site is showing it. */
export function paginaAmmessa(finestra = window) {
  if (finestra.top === finestra.self) return Promise.resolve(true);
  if (finestra.parent !== finestra.top) return Promise.resolve(false);
  return new Promise(risolvi => {
    const concludi = esito => {
      clearTimeout(limite);
      finestra.removeEventListener('message', risposta);
      risolvi(esito);
    };
    const risposta = e => {
      if (e.source === finestra.parent && PORTALI.includes(e.origin) && e.data === 'mdc:portal') concludi(true);
    };
    const limite = setTimeout(concludi, ATTESA, false);
    finestra.addEventListener('message', risposta);
    for (const portale of PORTALI) finestra.parent.postMessage('mdc:module', portale);
  });
}
