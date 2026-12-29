import {CHIAVE} from './config.mjs';
export function ricorda(chiave, valore) {
  try {
    localStorage.setItem(`${CHIAVE}-${chiave}`, JSON.stringify(valore));
  } catch {
    /* Session only. */
  }
}
export function ricordato(chiave) {
  try {
    return JSON.parse(localStorage.getItem(`${CHIAVE}-${chiave}`));
  } catch {
    return null; // storage not available, or damaged
  }
}
