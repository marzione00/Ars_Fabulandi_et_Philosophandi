// The mass and the stature that the reader gives to the body of the calculations, the same on every page.
import {h} from '../interfaccia/dom.mjs';
import {preferenza, ricorda} from '../nucleo/archivio.mjs';
import {tr} from '../nucleo/lingua.mjs';
import {corpo} from '../letture/calcolo.mjs';

/** Takes the measures given on an earlier visit. */
export function leggiMisure() {
  const salvate = preferenza('corpo', null);
  if (!Array.isArray(salvate)) return;
  const [massa, statura] = salvate;
  if (massa >= 30 && massa <= 200 && statura >= 1.2 && statura <= 2.2) Object.assign(corpo, {massa, statura});
}

/** The two fields; ridisegna is called when one of them changes. */
export function misureDelCorpo(ridisegna) {
  const campo = (nome, valore, min, max, cambia) => {
    const cambiato = e => {
      const v = +e.target.value;
      if (!(v >= min && v <= max)) return;
      cambia(v);
      ricorda('corpo', [corpo.massa, corpo.statura]);
      ridisegna();
    };
    return h('label', {}, nome, h('input', {type: 'number', value: valore, min, max, step: 1, onchange: cambiato}));
  };
  return h(
    'div',
    {class: 'body-size'},
    campo(tr`Massa, kg`, corpo.massa, 30, 200, v => {
      corpo.massa = v;
    }),
    campo(tr`Statura, cm`, Math.round(corpo.statura * 100), 120, 220, v => {
      corpo.statura = v / 100;
    }),
  );
}
