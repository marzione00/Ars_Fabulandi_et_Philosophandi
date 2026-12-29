// What the browser remembers and the first drawing of the page needs: the theme, and whether the reader has accepted this
// version of the disclaimer. The first visit is dark, and shows only the gate (js/interfaccia/soglia.mjs).
(() => {
  'use strict';
  const radice = document.documentElement;
  try {
    if (localStorage.getItem('ars-fabulandi-tema') === 'chiaro') radice.dataset.theme = 'chiaro';
    const accettate = JSON.parse(localStorage.getItem('ars-fabulandi-avvertenze'));
    if (accettate?.versione === radice.dataset.versione) radice.dataset.avvertenze = 'accettate';
  } catch {
    /* storage not available, or damaged: the gate stays closed */
  }
})();
