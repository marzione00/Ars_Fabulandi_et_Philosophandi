import {h} from '../interfaccia/dom.mjs';
import {elencoFonti, voltaPagina} from '../interfaccia/parti.mjs';
import {DIALOGHI} from '../contenuti/dialoghi.mjs';
import {tr} from '../nucleo/lingua.mjs';

const gruppi = {
  storia: [
    tr`Storia degli studi`,
    tr`Documenti antichi e ricerche moderne permettono di ricostruire la storia di un problema.`,
  ],
  modello: [tr`Modello editoriale`, tr`Un grafo rende visibili le scelte di chi interpreta e classifica le fonti.`],
  analogia: [tr`Analogia concettuale`, tr`Due discipline pongono domande simili e le affrontano con metodi diversi.`],
  metafora: [
    tr`Metafora`,
    tr`Un’immagine suggerisce una domanda scientifica. La risposta richiede prove indipendenti.`,
  ],
};
const titolo = tr`Dialoghi tra pensiero indiano e scienze moderne`;
const indice = () => h('p', {class: 'k'}, h('a', {href: '#dialoghi'}, tr`Tutti i dialoghi`));
const link = s => `#dialogo-${s.id}`;

export function indiceDialoghi() {
  return [
    h('p', {class: 'k'}, tr`Storia delle idee`),
    h('h1', {}, titolo),
    h(
      'p',
      {class: 'lead'},
      tr`Quando due tradizioni usano la stessa immagine, che cosa possiamo davvero concludere? Nove saggi partono dalle parole delle fonti e indicano dove si ferma il confronto.`,
    ),
    h(
      'p',
      {class: 'note'},
      tr`I passi sono traslitterati, con separazione delle parole e punteggiatura uniformate. Le brevi traduzioni sono redazionali. Le formule e gli esempi moderni sono distinti dai testi citati.`,
    ),
    ...Object.entries(gruppi).flatMap(([k, [nome, intro]]) => [
      h('h2', {}, nome),
      h('p', {}, intro),
      h(
        'div',
        {class: 'dialogue-list'},
        DIALOGHI.filter(s => s.k === k).map(s =>
          h('a', {href: link(s)}, h('small', {}, s.passo), h('strong', {}, s.titolo), h('span', {}, s.domanda)),
        ),
      ),
    ]),
  ];
}
function metrica() {
  const righe = [
    [1, 2, 1],
    [2, 4, 2],
    [3, 8, 3],
    [4, 16, 5],
    [5, 32, 8],
  ];
  return h(
    'table',
    {class: 'counts'},
    h('caption', {}, tr`Due modi di contare gli schemi metrici`),
    h(
      'thead',
      {},
      h(
        'tr',
        {},
        ['n', tr`Con n sillabe`, tr`Con n unità di durata`].map(t => h('th', {scope: 'col'}, t)),
      ),
    ),
    h(
      'tbody',
      {},
      righe.map(([n, s, d]) => h('tr', {}, h('th', {scope: 'row'}, n), h('td', {}, s), h('td', {}, d))),
    ),
  );
}
const correlati = {
  nomi: ['#lezione-nomi-antichi', tr`Il grafo dei nomi nel lessico`],
  siva: ['#asana-natarajasana', tr`Il racconto della danza di Śiva`],
  panini: ['#lezione-nomi', tr`Traslitterazione e lessico`],
  metrica: ['#lezione-nomi', tr`Traslitterazione e lessico`],
  guna: ['#lezione-filosofia', tr`Filosofia`],
  memoria: ['#lezione-filosofia', tr`Filosofia`],
  yuga: ['#lezione-filosofia', tr`Filosofia`],
};
export function dialogo(s) {
  const i = DIALOGHI.indexOf(s);
  const vicino = x => x && {href: link(x), testo: x.titolo};
  const pali = s.id === 'condizioni';
  const extra = correlati[s.id];
  return [
    indice(),
    h('h1', {}, s.titolo),
    h('span', {class: 'kind'}, gruppi[s.k][0]),
    h('p', {class: 'lead'}, s.domanda),
    h(
      'div',
      {class: 'passage'},
      h('p', {class: 'k'}, pali ? tr`Fonte in pāli` : tr`Fonte in sanscrito`),
      h('blockquote', {lang: pali ? 'pi-Latn' : 'sa-Latn'}, s.originale),
      h('p', {}, s.traduzione),
      h('cite', {}, h('a', {href: s.fonti[0][1]}, s.passo)),
    ),
    h('h2', {}, tr`Contesto del passo`),
    h('p', {}, s.contesto),
    h('h2', {}, tr`La domanda scientifica`),
    h('p', {}, s.scienza),
    h('h2', {}, tr`Il confronto`),
    h('p', {}, s.esempio),
    ...(s.id === 'metrica' ? [metrica()] : []),
    h('div', {class: 'boundary'}, h('h2', {}, tr`Limiti del confronto`), h('p', {}, s.limite)),
    h('h2', {}, tr`Testi e riferimenti`),
    elencoFonti(s.fonti),
    ...(extra
      ? [h('nav', {class: 'related', 'aria-label': tr`Letture collegate`}, h('a', {href: extra[0]}, extra[1]))]
      : []),
    voltaPagina(tr`Altri dialoghi`, vicino(DIALOGHI[i - 1]), vicino(DIALOGHI[i + 1])),
  ];
}
