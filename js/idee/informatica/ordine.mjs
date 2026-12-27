// Mettere in ordine ciò che dipende.
import {h, quieto} from '../../interfaccia/dom.mjs';
import {glifo} from '../../interfaccia/figure.mjs';
import {SCHEDE, asana} from '../../nucleo/repertorio.mjs';
import {voce} from '../../nucleo/sequenza.mjs';
import {tasto, anima} from '../strumenti.mjs';
import {tr, traduci} from '../../nucleo/lingua.mjs';

export const testo = traduci([
  'Nel vestirsi è necessario indossare i calzini prima delle scarpe e la camicia prima della giacca, mentre fra i calzini e la camicia l’ordine è indifferente; un piano di studi, il montaggio di un mobile e la costruzione di un edificio presentano lo stesso problema con centinaia di voci. Alla fine degli anni Cinquanta le grandi opere di ingegneria comportavano reti di attività così estese da rendere gravoso l’ordinamento manuale, e nel 1962 A. B. Kahn pubblicò un algoritmo che lo affida al calcolatore.',
  'In questa pagina le voci sono le āsana e i vincoli sono le preparazioni indicate nelle schede: data una posizione, se ne raccolgono le preparazioni, le preparazioni di queste ultime e così via, e si cerca un ordine nel quale ciascuna segua quelle che richiede.',
  {esperimento: true},
  {titolo: 'Il procedimento'},
  'A ogni posizione si associa il numero delle preparazioni mancanti, e quelle per cui il numero è zero sono eseguibili. Se ne sceglie una e si diminuisce di uno il numero di tutte le posizioni che la richiedevano, alcune delle quali potranno raggiungere lo zero e divenire a loro volta eseguibili, e il procedimento continua finché ne rimangono.',
  {
    codice: [
      'eseguibili ← posizioni senza preparazioni',
      'finché eseguibili non è vuoto:',
      '    p ← estrai la prima da eseguibili',
      '    scrivi p',
      '    per ogni q preparata da p:',
      '        mancanti[q] ← mancanti[q] − 1',
      '        se mancanti[q] = 0: aggiungi q a eseguibili',
      'se rimangono posizioni: esiste un ciclo',
    ].join('\n'),
  },
  {titolo: 'La correttezza dell’algoritmo'},
  'Una posizione viene scritta soltanto quando tutte le sue preparazioni sono già state scritte, e l’ordine ottenuto è quindi corretto; occorre ancora escludere che a un certo punto nessuna posizione sia eseguibile mentre alcune rimangono in attesa.',
  'Si supponga che ciò accada. A ogni posizione in attesa manca almeno una preparazione, anch’essa in attesa, e a partire da una posizione qualsiasi si può dunque risalire a una preparazione mancante, da questa a una delle sue, e così di seguito; poiché le posizioni sono in numero finito e la risalita non ha termine, si incontrerà necessariamente una posizione già visitata.',
  {
    conclusione:
      'Il cammino che da quella posizione riconduce a sé stessa costituisce un ciclo, nel quale la prima richiede la seconda, la seconda la terza, l’ultima la prima. In assenza di cicli il blocco è dunque impossibile e l’algoritmo ordina tutte le posizioni; se invece si blocca, un ciclo esiste e il procedimento lo ha individuato.',
  },
  {titolo: 'Un ordine completo e un blocco'},
  'Nelle schede le preparazioni sono registrate in modo da non formare cicli, e l’algoritmo perviene sempre a un ordine completo, che per Kapotāsana comprende diciotto posizioni. L’ultimo comando dell’esperimento aggiunge un vincolo reciproco, richiedendo che Baddha Koṇāsana preceda Sukhāsana, della quale è già una conseguenza, e il procedimento verso Padmāsana diviene impossibile fin dal primo passo. Nella pratica una simile reciprocità è sensata, in quanto ciascuna delle due posizioni agevola l’altra; un programma esige invece che si stabilisca da quale delle due cominciare.',
  'Poiché ogni posizione e ogni vincolo vengono esaminati una sola volta, il numero delle operazioni è proporzionale al loro numero complessivo, e l’algoritmo ha per questo una diffusione larghissima, dai fogli di calcolo, che devono determinare l’ordine di aggiornamento delle celle, ai programmi per l’installazione di altri programmi.',
]);

export const nesso = traduci([
  'La sequenza ottenuta può essere aperta nel compositore; essa rispetta le preparazioni e prescinde da ogni altro criterio, quali la durata, le compensazioni, il riposo e le transizioni.',
  'Va dunque considerata una struttura di partenza, poiché quando più posizioni sono eseguibili nello stesso momento l’algoritmo ne sceglie una per convenzione, mentre nella composizione la scelta può fondarsi su criteri migliori.',
]);

export const fonti = traduci([
  [
    'A. B. Kahn, Topological sorting of large networks, Communications of the ACM, 1962',
    'https://doi.org/10.1145/368996.369025',
  ],
]);

/* ---------- Kahn on the preparations of the cards ---------- */
const schede = k => SCHEDE[k].p ?? [];
/** The same preparations, plus one that makes two asanas each require the other: the cards contain no such pair. */
export const reciproci = k => (k === 'sukhasana' ? [...schede(k), 'baddha-konasana'] : schede(k));

export function antenati(k, prepara = schede) {
  const s = new Set();
  const p = [k];
  while (p.length) {
    const x = p.pop();
    if (!s.has(x)) {
      s.add(x);
      p.push(...prepara(x));
    }
  }
  return s;
}
export function kahn(insieme, prepara = schede) {
  // [states]: after each step, the order so far and how many preparations each one still lacks
  const v = [...insieme].reverse();
  const manca = new Map(v.map(k => [k, prepara(k).filter(p => insieme.has(p)).length]));
  const pronte = v.filter(k => !manca.get(k));
  const ordine = [];
  const stati = [{ordine: [], manca: new Map(manca), pronte: [...pronte]}];
  while (pronte.length) {
    const p = pronte.shift();
    ordine.push(p);
    for (const q of v) {
      if (prepara(q).includes(p)) {
        manca.set(q, manca.get(q) - 1);
        if (!manca.get(q)) pronte.push(q);
      }
    }
    stati.push({ordine: [...ordine], manca: new Map(manca), pronte: [...pronte]});
  }
  return {stati, ordine, resto: v.filter(k => !ordine.includes(k)), v};
}
export function esperimento({apri}) {
  const METE = [
    {k: 'hanumanasana', prepara: schede},
    {k: 'pincha-mayurasana', prepara: schede},
    {k: 'kapotasana', prepara: schede},
    {k: 'padmasana', prepara: schede},
    {k: 'padmasana', prepara: reciproci},
  ];
  const griglia = h('ol', {class: 'kahn'});
  const nota = h('p', {class: 'reading-line', role: 'status'});
  const scelta = h('div', {class: 'chips', role: 'group', 'aria-label': tr`Posizione da preparare`});
  let r;
  let n = 0;
  let meta;
  let prepara;
  let ferma = null;
  const crea = tasto(tr`Apri nel compositore`, () => {
    apri({titolo: tr`Verso ${asana(meta).n}`, sezioni: [{t: tr`Preparazione`, n: 1, x: '', a: r.ordine.map(voce)}]});
    location.hash = '#componi';
  });
  const mostra = () => {
    const st = r.stati[n];
    const fine = n === r.stati.length - 1;
    griglia.replaceChildren(
      ...r.v.map(k => {
        const i = st.ordine.indexOf(k);
        const m = st.manca.get(k);
        const stato = i >= 0 ? 'done' : !m ? 'ready' : fine ? 'stuck' : 'wait';
        return h(
          'li',
          {class: stato + (k === meta ? ' goal' : '')},
          glifo(k, true),
          h('span', {class: 'who'}, asana(k).n),
          h(
            'span',
            {class: 'how'},
            i >= 0 ? tr`${i + 1}ª` : !m ? tr`pronta` : m === 1 ? tr`manca 1` : tr`mancano ${m}`,
          ),
        );
      }),
    );
    crea.disabled = !fine || !!r.resto.length;
    const u = st.ordine.at(-1);
    nota.textContent =
      !n && !fine
        ? tr`Per ${asana(meta).n} occorrono ${r.v.length - 1} posizioni, comprese le preparazioni indirette. Eseguibili: ${st.pronte.length}.`
        : !fine
          ? tr`Passo ${n}: ${asana(u).n}. Eseguibili: ${st.pronte.length ? st.pronte.map(k => asana(k).n).join(', ') : tr`nessuna`}.`
          : r.resto.length
            ? cerchio()
            : tr`Ordinamento completato: ${r.ordine.length} posizioni, ciascuna successiva alle proprie preparazioni.`;
  };
  const cerchio = () => {
    let k = r.resto[0];
    const via = [];
    while (!via.includes(k)) {
      via.push(k);
      k = prepara(k).find(p => r.resto.includes(p));
    }
    const c = via.slice(via.indexOf(k));
    return tr`Nessuna posizione è eseguibile: l’algoritmo ${n ? tr`si arresta` : tr`non può cominciare`}, e ne rimangono ${r.resto.length}. Le dipendenze contengono un ciclo: ${c.map((x, i) => tr`${asana(x).n} richiede ${asana(c[(i + 1) % c.length]).n}`).join(', ')}.`;
  };
  const scegli = m => {
    ferma?.();
    meta = m.k;
    prepara = m.prepara;
    r = kahn(antenati(meta, prepara), prepara);
    n = 0;
    scelta.replaceChildren(
      ...METE.map(q =>
        h(
          'button',
          {type: 'button', 'aria-pressed': q === m, onclick: () => scegli(q)},
          q.prepara === reciproci ? tr`${asana(q.k).n}, con un vincolo reciproco` : asana(q.k).n,
        ),
      ),
    );
    mostra();
  };
  scegli(METE[0]);
  return h(
    'div',
    {},
    h('div', {class: 'controls'}, scelta),
    h('div', {class: 'stagebox flat'}, griglia),
    nota,
    h(
      'div',
      {class: 'controls'},
      tasto(
        tr`Un passo`,
        () => {
          ferma?.();
          if (n < r.stati.length - 1) {
            n++;
            mostra();
          }
        },
        true,
      ),
      tasto(tr`Fino al termine`, () => {
        ferma?.();
        if (quieto()) {
          n = r.stati.length - 1;
          return mostra();
        }
        let a = 1;
        ferma = anima(griglia, d => {
          a += d;
          if (a > 0.45) {
            a = 0;
            if (n < r.stati.length - 1) {
              n++;
              mostra();
            }
          }
          return n < r.stati.length - 1;
        });
      }),
      tasto(tr`Ricomincia`, () => {
        ferma?.();
        n = 0;
        mostra();
      }),
      crea,
    ),
  );
}

// A drawing centred on a point.
