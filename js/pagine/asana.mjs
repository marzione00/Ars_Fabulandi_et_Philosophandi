import {h} from '../interfaccia/dom.mjs';
import {REP, SCHEDE, asana} from '../nucleo/repertorio.mjs';
import {voltaPagina} from '../interfaccia/parti.mjs';
import {allaSezione, sezioneMito} from './mito.mjs';
import {sezioneForze} from './forze.mjs';
import {sigle} from './sigle.mjs';
import {tr} from '../nucleo/lingua.mjs';
export function schedaAsana(k) {
  const a = asana(k);
  const s = SCHEDE[k];
  const i = REP.indexOf(a);
  const vicino = x => x && {href: `#asana-${x.k}`, testo: x.n};
  return [
    h('p', {class: 'k'}, h('a', {href: '#repertorio'}, tr`Lessico`)),
    h('h1', {}, a.n),
    h('p', {class: 'lead'}, s.s),
    allaSezione(k),
    h('h2', {}, tr`Attestazioni e confronti`),
    h('p', {}, s.o ? sigle(s.o) : tr`Nessun riferimento identificato nel corpus consultato.`),
    h('a', {href: '#lezione-storia'}, tr`Sigle e contesto storico`),
    ...sezioneMito(k),
    ...sezioneForze(k),
    voltaPagina(tr`Ordine alfabetico`, vicino(REP[i - 1]), vicino(REP[i + 1])),
  ].filter(Boolean);
}
