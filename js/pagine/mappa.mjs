// The map of the Indian myths: the chapters with a search through all of them, and the page of each chapter.
import {h} from '../interfaccia/dom.mjs';
import {voltaPagina} from '../interfaccia/parti.mjs';
import {CAPITOLI, LIBRI, OPERE_MAPPA, luoghiDi, opereDi} from '../contenuti/mappa.mjs';
import {racconto} from '../contenuti/racconti/indice.mjs';
import {parole, piega} from '../nucleo/testo.mjs';
import {caricaParole, tr} from '../nucleo/lingua.mjs';

const VOCI = {
  origini: () => import('../mappa/origini.mjs'),
  indra: () => import('../mappa/indra.mjs'),
  fuoco: () => import('../mappa/fuoco.mjs'),
  astri: () => import('../mappa/astri.mjs'),
  siva: () => import('../mappa/siva.mjs'),
  skanda: () => import('../mappa/skanda.mjs'),
  visnu: () => import('../mappa/visnu.mjs'),
  dea: () => import('../mappa/dea.mjs'),
  veggenti: () => import('../mappa/veggenti.mjs'),
  re: () => import('../mappa/re.mjs'),
  animali: () => import('../mappa/animali.mjs'),
  bharata: () => import('../mappa/bharata.mjs'),
  dharma: () => import('../mappa/dharma.mjs'),
  buddha: () => import('../mappa/buddha.mjs'),
  rama: () => import('../mappa/rama.mjs'),
  oceano: () => import('../mappa/oceano.mjs'),
};
async function vociDi(c) {
  await caricaParole(`mappa/${c.id}`);
  return (await VOCI[c.id]()).MITI;
}

const TOTALE = CAPITOLI.reduce((n, c) => n + c.numero, 0);
const titoloDi = v => v.titolo ?? racconto(v.esteso).titolo;
const testoDi = v => v.testo ?? racconto(v.esteso).sommario;
const quante = n => (n === 1 ? tr`1 voce` : tr`${n} voci`);

/** A story: its title and, when it is opened, what happens in it, the places and the tale at length. */
const voce = (v, aperta) =>
  h(
    'details',
    {open: aperta},
    h('summary', {}, h('strong', {}, titoloDi(v)), v.esteso ? h('span', {}, tr`racconto esteso`) : null),
    h('p', {}, testoDi(v)),
    v.esteso ? h('p', {}, h('a', {href: `#mito-${v.esteso}`}, tr`Leggere il racconto esteso`)) : null,
    v.sigle ? h('p', {class: 'sources'}, luoghiDi(v)) : null,
  );
const elenco = (voci, aperte = false) =>
  h(
    'div',
    {class: 'cycles'},
    voci.map(v => voce(v, aperte)),
  );

/** The chapters as cards. */
export const capitoli = () =>
  h(
    'div',
    {class: 'readings'},
    CAPITOLI.map(c =>
      h('a', {href: `#mappa-${c.id}`}, h('strong', {}, c.nome), h('span', {}, `${quante(c.numero)}. ${c.sommario}`)),
    ),
  );

export function indiceMappa() {
  const conta = h('p', {role: 'status'});
  const esito = h('div');
  const cerca = h('input', {type: 'search', placeholder: tr`Titolo, nome, parola`});
  const opere = h(
    'select',
    {},
    [['', tr`Tutte le opere`], ...Object.entries(OPERE_MAPPA)].map(([v, t]) => h('option', {value: v}, t)),
  );
  const intera = () => {
    conta.textContent = quante(TOTALE);
    esito.replaceChildren(capitoli());
  };
  let turno = 0;
  async function aggiorna() {
    const mio = ++turno;
    const cercate = parole(cerca.value);
    if (!cercate.length && !opere.value) return intera();
    const tutte = await Promise.all(CAPITOLI.map(vociDi));
    if (mio !== turno) return; // the reader has gone on writing
    const gruppi = CAPITOLI.map((c, i) => ({
      c,
      trovate: tutte[i].filter(v => {
        const testo = piega(`${titoloDi(v)} ${testoDi(v)}`);
        return cercate.every(x => testo.includes(x)) && (!opere.value || opereDi(v).includes(opere.value));
      }),
    })).filter(g => g.trovate.length);
    conta.textContent = tr`Voci trovate · ${gruppi.reduce((n, g) => n + g.trovate.length, 0)}`;
    esito.replaceChildren(
      ...gruppi.flatMap(g => [
        h('h2', {}, h('a', {href: `#mappa-${g.c.id}`}, g.c.nome)),
        elenco(g.trovate, cercate.length > 0),
      ]),
    );
  }
  intera();
  return [
    h('p', {class: 'k'}, h('a', {href: '#india'}, tr`India`)),
    h('h1', {}, tr`Mappa dei miti`),
    h(
      'p',
      {class: 'lead'},
      tr`Tutti i miti e tutte le storie trovati nelle opere consultate, ciascuno narrato in breve, spiegato e accompagnato dai suoi luoghi.`,
    ),
    h(
      'p',
      {},
      tr`I numeri dopo il titolo di un’opera indicano il libro e il capitolo del Mahābhārata, secondo l’edizione critica; il libro e l’inno del Ṛgveda; il mito o il capitolo negli altri volumi. Una voce che possiede un racconto esteso vi conduce.`,
    ),
    h(
      'div',
      {class: 'filters pairs', oninput: aggiorna},
      h('label', {}, tr`Cerca`, cerca),
      h('label', {}, tr`Opera`, opere),
    ),
    conta,
    esito,
    h('nav', {class: 'turn'}, h('a', {href: '#miti'}, tr`Racconti`), h('a', {href: '#fonti'}, tr`Fonti`)),
  ];
}

const vicino = c => c && {href: `#mappa-${c.id}`, testo: c.nome};
export async function capitoloMappa(c) {
  const voci = await vociDi(c);
  const i = CAPITOLI.indexOf(c);
  const corpo = h(
    'div',
    {},
    c.id === 'oceano'
      ? Object.entries(LIBRI).flatMap(([n, nome]) => [
          h('h2', {}, tr`Libro ${n}`, '. ', nome),
          elenco(voci.filter(v => v.libro === n)),
        ])
      : elenco(voci),
  );
  const apri = h('button', {type: 'button', 'aria-pressed': 'false'}, tr`Aprire tutte le voci`);
  apri.onclick = () => {
    const aperte = apri.getAttribute('aria-pressed') !== 'true';
    apri.setAttribute('aria-pressed', String(aperte));
    apri.textContent = aperte ? tr`Chiudere tutte le voci` : tr`Aprire tutte le voci`;
    for (const d of corpo.querySelectorAll('details')) d.open = aperte;
  };
  return [
    h('p', {class: 'k'}, h('a', {href: '#india'}, tr`India`), ' / ', h('a', {href: '#mappa'}, tr`Mappa dei miti`)),
    h('h1', {}, c.nome),
    h('p', {class: 'lead'}, c.sommario),
    h('p', {}, `${quante(c.numero)}. `, apri),
    corpo,
    voltaPagina(tr`Altri capitoli della mappa`, vicino(CAPITOLI[i - 1]), vicino(CAPITOLI[i + 1])),
  ];
}
