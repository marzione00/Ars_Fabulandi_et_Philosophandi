// The forces of an asana: the part of its card, and the table of the lesson.
import {h} from '../interfaccia/dom.mjs';
import {elencoFonti} from '../interfaccia/parti.mjs';
import {asana} from '../nucleo/repertorio.mjs';
import {arrotonda, inCifre, maiuscola} from '../nucleo/testo.mjs';
import {APPOGGI, ESITI, RISCONTRI, STUDI} from '../contenuti/forze.mjs';
import {FORZE, haForze, statica} from '../letture/forze.mjs';
import {SEGNI, forze} from '../letture/viste/forze.mjs';
import {misureDelCorpo} from './corpo.mjs';
import {tr} from '../nucleo/lingua.mjs';

const percento = x => arrotonda(x * 100);
/** «68 per cento del peso, fra 64 e 73» */
function quota({quota, min, max}) {
  if (quota === 1) return tr`tutto il peso`;
  return tr`${percento(quota)} per cento del peso, fra ${percento(min)} e ${percento(max)}`;
}
const giudizio = esito => h('span', {class: `grade ${esito}`}, ESITI[esito][0]);

function valori(k) {
  const {peso, appoggi, momenti} = statica(k);
  const nomeR = i => (appoggi.length > 1 ? `R${'₁₂'[i]}` : 'R');
  const righe = [
    [tr`P · Peso`, tr`${inCifre(peso)} N, applicato nel baricentro`],
    ...appoggi.map((a, i) => [`${nomeR(i)} · ${APPOGGI[a.nome][0]}`, `${inCifre(a.forza)} N, ${quota(a)}`]),
    ...momenti.map((m, i) => [`${SEGNI[i]} · ${RISCONTRI[k].giunti[i]}`, tr`momento di ${inCifre(m.valore)} N·m`]),
  ];
  return righe.flatMap(([nome, valore]) => [h('dt', {}, nome), h('dd', {}, valore)]);
}

export function sezioneForze(k) {
  if (!haForze(k)) return [];
  const {lettura, esito, confronto, studi} = RISCONTRI[k];
  const dati = h('dl', {class: 'facts', role: 'status'}, valori(k));
  return [
    h('h2', {id: 'forze'}, tr`Forze`),
    h(
      'div',
      {class: 'forces'},
      h('div', {class: 'plate'}, forze(k)),
      h(
        'div',
        {},
        h('p', {}, lettura),
        dati,
        misureDelCorpo(() => dati.replaceChildren(...valori(k))),
        h(
          'p',
          {class: 'note'},
          tr`In celeste i pesi dei segmenti e il peso complessivo, in oro le reazioni del suolo, nella stessa scala. L’intervallo indica come varia la quota spostando il centro di pressione da un estremo all’altro degli appoggi.`,
        ),
      ),
    ),
    h('h3', {}, tr`Riscontro con altre fonti`, ' ', giudizio(esito)),
    h('p', {}, confronto),
    elencoFonti(studi.map(x => STUDI[x])),
    h(
      'p',
      {class: 'note caution'},
      tr`Calcolo teorico su un corpo medio e immobile, privo di valore medico, diagnostico o prescrittivo. `,
      h('a', {href: '#lezione-forze'}, tr`Metodo e limiti`),
      '. ',
      h('a', {href: '#avvertenze'}, tr`Avvertenze e limitazione di responsabilità`),
      '.',
    ),
  ];
}

/** All the calculated asanas, for the lesson. */
export function tabellaForze() {
  const appoggi = k =>
    maiuscola(
      statica(k)
        .appoggi.map(a => tr`${APPOGGI[a.nome][1]}, ${percento(a.quota)} per cento`)
        .join('; '),
    );
  const riga = k =>
    h(
      'tr',
      {},
      h('th', {scope: 'row'}, h('a', {href: `#asana-${k}`}, asana(k).n), h('br'), giudizio(RISCONTRI[k].esito)),
      h('td', {}, appoggi(k)),
    );
  const capo = h('tr', {}, h('th', {scope: 'col'}, 'Āsana'), h('th', {scope: 'col'}, tr`Appoggi e quota del peso`));
  return h('div', {class: 'table'}, h('table', {}, h('thead', {}, capo), h('tbody', {}, Object.keys(FORZE).map(riga))));
}
export const legendaEsiti = () =>
  h(
    'dl',
    {class: 'facts'},
    Object.entries(ESITI).flatMap(([k, [, spiega]]) => [h('dt', {}, giudizio(k)), h('dd', {}, spiega)]),
  );
