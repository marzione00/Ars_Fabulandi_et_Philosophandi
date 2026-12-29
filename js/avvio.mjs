// The static error message works even when an English dictionary or module fails.
import {$} from './interfaccia/dom.mjs';
const guasto = () => {
  $('guasto').hidden = false;
  $('riprova').focus();
};
$('riprova').onclick = () => location.reload();
if (location.hash.startsWith('#sequenza=')) history.replaceState(null, '', '#home');
try {
  const {avvia} = await import('./vista.mjs');
  await avvia(guasto);
} catch {
  guasto();
}
