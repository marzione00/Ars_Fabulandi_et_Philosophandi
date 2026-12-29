import {h} from '../interfaccia/dom.mjs';
import {leggiJson} from '../nucleo/config.mjs';
import {tr} from '../nucleo/lingua.mjs';
import {inCifre} from '../nucleo/testo.mjs';
import {REP} from '../nucleo/repertorio.mjs';
import {RISCONTRI, STUDI} from '../contenuti/forze.mjs';
import {tesseraScheda} from '../interfaccia/figure.mjs';
import {elencoFonti} from '../interfaccia/parti.mjs';

/** @type {Record<string,import('../tipi').Modello>} */
const modelli = {};
export const haForze = k => Object.hasOwn(RISCONTRI, k);
export async function caricaForze() {
  try {
    const dati = await leggiJson('forze.json');
    for (const [k, {giunti}] of Object.entries(RISCONTRI)) {
      const {quote, momenti} = dati[k] ?? {};
      if (!Array.isArray(quote) || !Array.isArray(momenti)) continue;
      if (
        quote.length &&
        quote.every(x => Number.isFinite(x) && x >= 0 && x <= 1) &&
        Math.abs(quote.reduce((a, b) => a + b, 0) - 1) < 0.001 &&
        momenti.length === giunti.length &&
        momenti.every(x => Number.isFinite(x) && x >= 0)
      ) {
        modelli[k] = {quote, momenti};
      }
    }
  } catch {
    /* The qualitative notes and bibliography remain available. */
  }
}
const avviso = () =>
  h(
    'p',
    {class: 'note'},
    tr`Il modello descrive un caso ideale. Le cifre non sono obiettivi, limiti di sicurezza o valutazioni individuali.`,
  );
export function indiceForze() {
  return [
    h('p', {class: 'k'}, tr`Studi e modelli`),
    h('h1', {}, tr`Biomeccanica teorica`),
    h(
      'p',
      {class: 'lead'},
      tr`Quanto può dirci l’equilibrio delle forze? Trenta casi mettono a confronto un modello statico, misure sperimentali e limiti delle fonti.`,
    ),
    avviso(),
    h('h2', {}, tr`Metodo e unità`),
    h(
      'p',
      {},
      tr`Il modello originario rappresentava il corpo con segmenti rigidi e frazioni di massa derivate da Winter. L’archivio conserva solo risultati numerici aggregati. Le reazioni verticali sono espresse in percentuale del peso e ordinate per grandezza. La loro somma vale 100% per costruzione.`,
    ),
    h(
      'p',
      {},
      tr`Il momento misura l’effetto rotatorio di una forza. Il coefficiente adimensionale è il modulo del momento diviso per il prodotto di peso e statura. Moltiplicandolo per 9,80665 m/s² e per la statura convenzionale di 1,75 m si ottiene il momento per unità di massa (N·m/kg). Due valori per la stessa articolazione distinguono i due lati del modello.`,
    ),
    h(
      'p',
      {},
      tr`Il modello trascura accelerazioni e reazioni orizzontali. Non stima la pressione sui tessuti o la forza di un singolo muscolo. Le medie di gruppo, i picchi nel tempo e i risultati statici rispondono a domande diverse.`,
    ),
    h('h2', {}, tr`Indice dei casi`),
    h(
      'ul',
      {class: 'gallery'},
      REP.filter(a => haForze(a.k)).map(a => tesseraScheda(a.k)),
    ),
    h('h2', {}, tr`Bibliografia scientifica`),
    elencoFonti(Object.values(STUDI)),
  ];
}
export function sezioneForze(k) {
  if (!haForze(k)) return [];
  const {giunti, confronto, studi} = RISCONTRI[k];
  const m = modelli[k];
  return [
    h('h2', {}, tr`Biomeccanica teorica`),
    avviso(),
    m
      ? h(
          'dl',
          {class: 'facts'},
          h('dt', {}, tr`Reazioni aggregate (% del peso)`),
          h('dd', {}, m.quote.map(q => `${inCifre(q * 100, 1)}%`).join(' · ')),
          m.momenti.flatMap((v, i) => [
            h('dt', {}, giunti[i]),
            h('dd', {}, `${inCifre(v * 9.80665 * 1.75, 2)} N·m/kg`),
          ]),
        )
      : h('p', {role: 'status'}, tr`Dati numerici non disponibili.`),
    h(
      'p',
      {class: 'note'},
      tr`Modello statico con statura teorica di 1,75 m. Valori arrotondati.`,
      ' ',
      h('a', {href: '#forze'}, tr`Metodo e unità`),
    ),
    h('h3', {}, tr`Limiti del confronto`),
    h('p', {}, confronto),
    elencoFonti(studi.map(id => STUDI[id])),
  ];
}
