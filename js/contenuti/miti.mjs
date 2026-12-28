// The stories from which some asanas take their names, told again from the sources.
//   opera       a key of OPERE           figure      the asanas whose cards carry the story
//   titolo      its title                racconto    two paragraphs
//   personaggi  [name, who it is], names that appear in the story
//   versioni    how the sources differ, if it matters
//   nome        what is known of the name beside the posture
//   fonti       [text, address]
//   cosa        «animale», «oggetto» or «luna», if this is what the name denotes: the story then accompanies the name
//               and does not explain it
import {traduci} from '../nucleo/lingua.mjs';
import {EPICA} from './miti/epica.mjs';
import {LEGGENDE} from './miti/leggende.mjs';
import {NATURA} from './miti/natura.mjs';
import {VEDA} from './miti/veda.mjs';

/** The works, in the order in which the lesson presents them. */
export const OPERE = traduci({
  ved: 'Veda',
  mbh: 'Mahābhārata',
  ram: 'Rāmāyaṇa',
  pur: 'Purāṇa',
  nath: 'Leggende dei nātha',
  fav: 'Favole e poesia',
});
export const MITI = traduci([...VEDA, ...EPICA, ...LEGGENDE, ...NATURA]);

/** The story of an asana, or nothing. */
export const mito = k => MITI.find(m => m.figure.includes(k));
