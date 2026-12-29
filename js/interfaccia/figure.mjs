import {h} from './dom.mjs';
import {asana} from '../nucleo/repertorio.mjs';
export const tesseraScheda = k => h('li', {}, h('a', {href: `#asana-${k}`}, asana(k).n));
