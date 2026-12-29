// The static error message works even when an English dictionary or module fails.
import {dichiarazione} from './interfaccia/soglia.mjs';
import {$} from './interfaccia/dom.mjs';
const guasto = () => {
  $('guasto').hidden = false;
  $('riprova').focus();
};
$('riprova').onclick = () => location.reload();
if (location.hash.startsWith('#sequenza=')) history.replaceState(null, '', '#home');
try {
  await dichiarazione();
  $('soglia').hidden = true;
  const {avvia} = await import('./vista.mjs');
  await avvia(guasto);
} catch {
  guasto();
}
