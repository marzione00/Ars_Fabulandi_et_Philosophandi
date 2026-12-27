// The forces in an asana held still. Only computation; viste/forze.mjs draws.
//   FORZE[k] = {g: centre of mass, s: segments [fraction of the weight, x, y], o: bones [x, y, x, y],
//               a: supports [name, share of the weight, smallest, largest, x, from, to], m: joints [name, x, y, moment]}
// Coordinates are those of the figure; moments are fractions of weight times stature   (tools/glifi/forze.py)
import {leggiJson} from '../nucleo/config.mjs';
import {G, corpo} from './calcolo.mjs';

export let FORZE;
export const installaForze = dati => {
  FORZE = dati;
};
export async function caricaForze() {
  installaForze(await leggiJson('forze.json'));
}
export const haForze = k => Object.hasOwn(FORZE, k);

/** Newtons and newton metres for a person of that mass (kg) and stature (m). */
export function statica(k, {massa, statura} = corpo) {
  const peso = massa * G;
  const {a, m} = FORZE[k];
  return {
    peso,
    appoggi: a.map(([nome, quota, min, max]) => ({nome, quota, min, max, forza: quota * peso})),
    momenti: m.map(([nome, , , valore]) => ({nome, valore: valore * peso * statura})),
  };
}
