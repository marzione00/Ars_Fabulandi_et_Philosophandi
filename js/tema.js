// What the first drawing of the page needs of what the browser remembers: the theme. The first visit is dark.
(() => {
  'use strict';
  try {
    if (localStorage.getItem('ars-fabulandi-tema') === 'chiaro') document.documentElement.dataset.theme = 'chiaro';
  } catch {
    /* storage not available */
  }
})();
