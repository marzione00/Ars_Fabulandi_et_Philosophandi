export const CHIAVE = 'ars-fabulandi';
export const DATI = new URL('../../dati/', import.meta.url).href;
export async function leggiJson(nome) {
  const risposta = await fetch(DATI + nome);
  if (!risposta.ok) throw new Error(nome);
  return risposta.json();
}
