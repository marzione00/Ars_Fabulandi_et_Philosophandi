// Text and numbers, in the language of the page.
import {REGIONE} from './lingua.mjs';

// Without accents and in lower case, for searching: «Śīrṣāsana» becomes «sirsasana».
export const piega = testo =>
  testo
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/’/g, "'")
    .toLowerCase();

export const parole = testo => piega(testo.trim()).split(/\s+/).filter(Boolean);

// A number with exactly d decimals and a true minus sign.
export const inCifre = (x, d = 0) =>
  x.toLocaleString(REGIONE, {maximumFractionDigits: d, minimumFractionDigits: d}).replace('-', '−');
