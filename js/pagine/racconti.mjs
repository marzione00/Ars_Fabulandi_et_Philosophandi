// The tales: the index by cycles, the page of a tale and that of a character. The index is part of the site; the text of
// a tale that belongs to no entry of the lexicon is in js/racconti/<cycle>.mjs and is loaded when its page is opened.
import {h} from '../interfaccia/dom.mjs';
import {elencoFonti, voltaPagina} from '../interfaccia/parti.mjs';
import {CICLI} from '../contenuti/racconti/cicli.mjs';
import {TRADIZIONI} from '../contenuti/tradizioni.mjs';
import {EDIZIONI} from '../contenuti/racconti/opere.mjs';
import {PERSONAGGI} from '../contenuti/racconti/personaggi.mjs';
import {RACCOLTE, RACCONTI, racconto} from '../contenuti/racconti/indice.mjs';
import {parole, piega} from '../nucleo/testo.mjs';
import {caricaParole, tr} from '../nucleo/lingua.mjs';
import {conTavole} from '../interfaccia/tavole.mjs';
import {narrazione, nomiDelRacconto, storiaDelNome} from './mito.mjs';

/** The cycles with a file of texts. */
const TESTI = {
  origini: () => import('../racconti/origini.mjs'),
  siva: () => import('../racconti/siva.mjs'),
  skanda: () => import('../racconti/skanda.mjs'),
  dea: () => import('../racconti/dea.mjs'),
  astri: () => import('../racconti/astri.mjs'),
  visnu: () => import('../racconti/visnu.mjs'),
  re: () => import('../racconti/re.mjs'),
  bharata: () => import('../racconti/bharata.mjs'),
  fuoco: () => import('../racconti/fuoco.mjs'),
  veggenti: () => import('../racconti/veggenti.mjs'),
  animali: () => import('../racconti/animali.mjs'),
  dharma: () => import('../racconti/dharma.mjs'),
  buddha: () => import('../racconti/buddha.mjs'),
  rama: () => import('../racconti/rama.mjs'),
  titani: () => import('../racconti/titani.mjs'),
  platone: () => import('../racconti/platone.mjs'),
};
/** The tales divided into chapters, each with a file of its own in js/racconti/lunghi/. */
const LUNGHI = {
  ahalya: () => import('../racconti/lunghi/ahalya.mjs'),
  'bali-stalla': () => import('../racconti/lunghi/bali-stalla.mjs'),
  'elefante-gautama': () => import('../racconti/lunghi/elefante-gautama.mjs'),
  namuci: () => import('../racconti/lunghi/namuci.mjs'),
  'nascita-indra': () => import('../racconti/lunghi/nascita-indra.mjs'),
  vrtra: () => import('../racconti/lunghi/vrtra.mjs'),
};
async function testoDi(r) {
  if (r.della) return r.della;
  if (r.lungo) {
    await caricaParole(`racconti/lunghi/${r.id}`);
    return (await LUNGHI[r.id]()).RACCONTO;
  }
  await caricaParole(`racconti/${r.ciclo}`);
  return (await TESTI[r.ciclo]()).RACCONTI[r.id];
}

const tradizioneDi = c => TRADIZIONI.find(t => t.id === c.tradizione);
const link = r => `#mito-${r.id}`;
export const quanti = n => (n === 1 ? tr`1 racconto` : tr`${n} racconti`);
const opereDi = r => r.raccolte.map(k => RACCOLTE[k]).join(', ');
const nomeDi = k => PERSONAGGI[k].nome;
export const elenco = racconti =>
  h(
    'div',
    {class: 'dialogue-list'},
    racconti.map(r =>
      h('a', {href: link(r)}, h('small', {}, opereDi(r)), h('strong', {}, r.titolo), h('span', {}, r.sommario)),
    ),
  );
const briciole = (...passi) => h('p', {class: 'k'}, h('a', {href: '#miti'}, tr`Racconti`), ' / ', ...passi);

/* ---------- the index ---------- */
/** Whether a tale contains the words, in its title, summary, names and characters. */
function contiene(r, cercate) {
  const propri = r.della?.personaggi.map(([n]) => n) ?? r.altri ?? [];
  const testo = piega([r.titolo, r.sommario, ...r.presenti.map(nomeDi), ...propri].join(' '));
  return cercate.every(x => testo.includes(x));
}

export function indiceRacconti(ciclo = '') {
  const conta = h('p', {role: 'status'});
  const lista = h('div', {class: 'cycles'});
  const cerca = h('input', {type: 'search', placeholder: tr`Titolo, personaggio, parola`});
  const scelta = (tutti, voci, valore = '') => {
    const s = h(
      'select',
      {},
      [['', tutti], ...voci].map(([v, t]) => h('option', {value: v}, t)),
    );
    s.value = valore;
    return s;
  };
  const cicli = scelta(
    tr`Tutti i cicli`,
    CICLI.map(c => [c.id, c.nome]),
    ciclo,
  );
  const presenti = TRADIZIONI.filter(t => CICLI.some(c => c.tradizione === t.id));
  const tradizioni = scelta(
    tr`Tutte le tradizioni`,
    presenti.map(t => [t.id, t.nome]),
  );
  const opere = scelta(tr`Tutte le opere`, Object.entries(RACCOLTE));
  const personaggi = scelta(
    tr`Tutti i personaggi`,
    Object.keys(PERSONAGGI)
      .map(k => [k, nomeDi(k)])
      .sort((a, b) => piega(a[1]).localeCompare(piega(b[1]))),
  );
  function aggiorna() {
    const cercate = parole(cerca.value);
    const scelti = cercate.length > 0 || [tradizioni, cicli, opere, personaggi].some(s => s.value);
    const trovati = RACCONTI.filter(
      r =>
        contiene(r, cercate) &&
        (!tradizioni.value || CICLI.find(c => c.id === r.ciclo).tradizione === tradizioni.value) &&
        (!cicli.value || r.ciclo === cicli.value) &&
        (!opere.value || r.raccolte.includes(opere.value)) &&
        (!personaggi.value || r.presenti.includes(personaggi.value)),
    );
    conta.textContent = tr`Racconti trovati · ${trovati.length}`;
    lista.replaceChildren();
    for (const c of CICLI) {
      const suoi = trovati.filter(r => r.ciclo === c.id);
      if (!suoi.length) continue;
      lista.append(
        h(
          'details',
          {open: scelti},
          h(
            'summary',
            {},
            h('strong', {}, c.nome),
            h('span', {}, `${tradizioneDi(c).nome}, ${quanti(suoi.length)}`),
            h('small', {}, c.sommario),
          ),
          elenco(suoi),
        ),
      );
    }
  }
  aggiorna();
  return [
    h('h1', {}, tr`Racconti`),
    h(
      'p',
      {class: 'lead'},
      tr`Il mito è una rete. Ogni episodio ne presuppone un altro, lo stesso personaggio vi ritorna con un volto diverso, e i fili passano da un popolo all’altro.`,
    ),
    h(
      'div',
      {class: 'filters pairs', oninput: aggiorna},
      h('label', {}, tr`Cerca`, cerca),
      h('label', {}, tr`Tradizione`, tradizioni),
      h('label', {}, tr`Ciclo`, cicli),
      h('label', {}, tr`Opera`, opere),
      h('label', {}, tr`Personaggio`, personaggi),
    ),
    conta,
    lista,
    h(
      'nav',
      {class: 'turn'},
      h('a', {href: '#lezione-mitologia'}, tr`I nomi sanscriti e i loro racconti`),
      h('a', {href: '#fonti'}, tr`Fonti`),
    ),
  ];
}

/* ---------- the page of a tale ---------- */
/** A source: [text, address], or a place of an edition with a no-break space inside «cap. IV». */
const luogo = l => {
  if (Array.isArray(l)) return l;
  const [edizione, indirizzo] = EDIZIONI[l.edizione];
  return [[l.luogo, edizione, l.dove?.replace(' ', '\u00a0')].filter(Boolean).join(', '), indirizzo];
};
const vicino = r => r && {href: link(r), testo: r.titolo};

/** A tale in chapters: their list, then the chapters one after another. */
function capitoli({capitoli: tutti}) {
  const titoli = tutti.map(c => h('h2', {tabindex: '-1'}, c.titolo));
  const vai = t => () => {
    t.scrollIntoView({block: 'start'});
    t.focus({preventScroll: true});
  };
  return [
    h(
      'details',
      {},
      h('summary', {}, h('strong', {}, tr`Capitoli`), h('span', {}, tutti.length)),
      h(
        'ol',
        {class: 'chapters'},
        tutti.map((c, i) => h('li', {}, h('button', {type: 'button', onclick: vai(titoli[i])}, c.titolo))),
      ),
    ),
    ...tutti.flatMap((c, i) => [titoli[i], ...conTavole(c.testo, c.tavole)]),
  ];
}

export async function paginaRacconto(r) {
  const t = await testoDi(r);
  const ciclo = CICLI.find(c => c.id === r.ciclo);
  const fratelli = RACCONTI.filter(x => x.ciclo === r.ciclo);
  const i = fratelli.indexOf(r);
  return [
    h(
      'p',
      {class: 'k'},
      h('a', {href: `#${ciclo.tradizione}`}, tradizioneDi(ciclo).nome),
      ' / ',
      h('a', {href: `#miti-${ciclo.id}`}, ciclo.nome),
    ),
    h('h1', {}, r.titolo),
    h('p', {class: 'lead'}, r.sommario),
    ...(t.capitoli ? [...capitoli(t), nomiDelRacconto(t)] : narrazione(t)),
    ...(t.versioni ? [h('h2', {}, tr`Le versioni`), ...[t.versioni].flat().map(x => h('p', {}, x))] : []),
    ...(r.della ? storiaDelNome(r.della) : []),
    h('h2', {}, tr`Passi e fonti`),
    elencoFonti((t.luoghi ?? t.fonti).map(luogo)),
    ...(r.presenti.length
      ? [
          h('h2', {}, tr`Personaggi ricorrenti`),
          h(
            'nav',
            {class: 'cast', 'aria-label': tr`Personaggi ricorrenti`},
            r.presenti.map(k => h('a', {href: `#personaggio-${k}`}, nomeDi(k))),
          ),
        ]
      : []),
    h('h2', {}, tr`Racconti vicini`),
    elenco(r.vedi.map(racconto)),
    voltaPagina(tr`Altri racconti del ciclo`, vicino(fratelli[i - 1]), vicino(fratelli[i + 1])),
  ];
}

/* ---------- the page of a character ---------- */
export function paginaPersonaggio(k) {
  const suoi = RACCONTI.filter(r => r.presenti.includes(k));
  return [
    briciole(tr`Personaggi`),
    h('h1', {}, nomeDi(k)),
    h('p', {class: 'lead'}, PERSONAGGI[k].chi),
    h('h2', {}, quanti(suoi.length)),
    elenco(suoi),
  ];
}
