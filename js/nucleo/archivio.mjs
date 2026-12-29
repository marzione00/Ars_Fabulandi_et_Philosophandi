import {CHIAVE} from './config.mjs';
export function ricorda(chiave, valore) {
  try {
    localStorage.setItem(`${CHIAVE}-${chiave}`, JSON.stringify(valore));
  } catch {
    /* Session only. */
  }
}
