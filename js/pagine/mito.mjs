// The story behind the name of an asana: a part of its card.
import {h} from '../interfaccia/dom.mjs';
import {elencoFonti} from '../interfaccia/parti.mjs';
import {mito} from '../contenuti/miti.mjs';
import {tr} from '../nucleo/lingua.mjs';

/** The button that leads from the head of the card to the story, or nothing. */
export function allaSezione(k) {
  if (!mito(k)) return null;
  const vai = () => {
    const titolo = document.getElementById('mito');
    titolo.scrollIntoView({block: 'start'});
    titolo.focus({preventScroll: true});
  };
  return h('button', {type: 'button', onclick: vai}, tr`Il mito e il nome`);
}

export function sezioneMito(k) {
  const m = mito(k);
  if (!m) return [];
  const paragrafi = testi => testi.map(x => h('p', {}, x));
  return [
    h('h2', {id: 'mito', tabindex: '-1'}, tr`Il mito e il nome`),
    h('h3', {}, m.titolo),
    h(
      'div',
      {class: 'myth'},
      h('div', {class: 'tale'}, paragrafi(m.racconto)),
      h(
        'dl',
        {class: 'facts', 'aria-label': tr`Figure del racconto`},
        m.personaggi.flatMap(([nome, chi]) => [h('dt', {}, nome), h('dd', {}, chi)]),
      ),
    ),
    ...(m.versioni ? [h('h3', {}, tr`Le versioni`), h('p', {class: 'tale'}, m.versioni)] : []),
    h('h3', {}, tr`Il nome accanto alla posizione`),
    h('p', {class: 'tale'}, m.nome),
    h('h3', {}, tr`Passi e fonti`),
    elencoFonti(m.fonti),
  ];
}
