// The translations and studies from which the tales are told, named once.
import {traduci} from '../../nucleo/lingua.mjs';

/** The books: how they are cited and, where the text is free, their address. */
export const EDIZIONI = traduci({
  rigveda: ['traduzione di S. W. Jamison e J. P. Brereton, Oxford University Press, 2014'],
  debroy: ['edizione critica, traduzione di B. Debroy, Penguin, 2010–2014'],
  hindu: ['in W. Doniger O’Flaherty, Hindu Myths, Penguin, 1975'],
  asceta: ['in W. Doniger, Śiva, l’asceta erotico, Adelphi, 1997'],
  ardore: ['in R. Calasso, L’ardore, Adelphi, 2010'],
  ka: ['in R. Calasso, Ka, Adelphi, 1996'],
  perseus: [
    'testo antico e traduzione inglese nella Perseus Digital Library',
    'https://www.perseus.tufts.edu/hopper/collection?collection=Perseus:collection:Greco-Roman',
  ],
  oceano: ['traduzione di C. H. Tawney, 1880–1884', 'https://www.gutenberg.org/ebooks/40588'],
});

/**
 * Where a tale is told: the place in the work, a key of EDIZIONI, the volume, number or chapter of the book.
 * @param {string} luogo
 * @param {string} edizione
 * @param {string} [dove]
 */
export const passo = (luogo, edizione, dove) => ({luogo, edizione, dove});
