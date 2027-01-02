// The essays on the Indian philosophies, in the order in which the page of India lists them. Each text is in
// js/filosofia/<id>.mjs and is loaded when its page is opened. «Che cosa significa yoga?» is among the lessons, because the
// pages on yoga open after the disclaimer.
import {traduci} from '../nucleo/lingua.mjs';

export const SAGGI = traduci([
  {
    id: 'essere',
    titolo: 'L’essere e il non essere',
    sommario:
      'Un inno vedico si domanda da che cosa sia nato il mondo, e le Upaniṣad vi rispondono in due modi opposti.',
  },
  {
    id: 'spettatore',
    titolo: 'Lo spettatore e la danzatrice',
    sommario:
      'Il Sāṃkhya separa la natura che agisce dallo spirito che guarda, e deve spiegare come i due si incontrino.',
  },
  {
    id: 'argilla',
    titolo: 'L’argilla e il vaso',
    sommario: 'Le scuole discutono se il vaso esistesse già nell’argilla, o cominci a esistere con l’opera del vasaio.',
  },
  {
    id: 'io',
    titolo: 'L’io che ricorda',
    sommario: 'Se ogni pensiero dura un istante, resta da dire chi riconosca oggi ciò che fu veduto ieri.',
  },
  {
    id: 'atomi',
    titolo: 'Gli atomi, il sogno e il vuoto',
    sommario: 'Di che cosa sia fatto il mondo esterno, e se ve ne sia uno: il Vaiśeṣika, Vasubandhu e Nāgārjuna.',
  },
  {
    id: 'fumo',
    titolo: 'Il fumo sul monte',
    sommario: 'Con quali mezzi si conosce, e che cosa autorizza a passare da ciò che si vede a ciò che non si vede.',
  },
  {
    id: 'madreperla',
    titolo: 'La madreperla e l’argento',
    sommario: 'Un uomo raccoglie una conchiglia credendola argento, e le scuole discutono che cosa egli abbia veduto.',
  },
  {
    id: 'parola',
    titolo: 'Il suono e la parola',
    sommario: 'Nella parola «vacca» i suoni svaniscono uno dopo l’altro: le scuole cercano da dove venga il senso.',
  },
  {
    id: 'artefice',
    titolo: 'Se il mondo abbia un artefice',
    sommario: 'Il Nyāya dimostra Dio come causa del mondo; buddhisti, giainisti e Mīmāṃsaka respingono la prova.',
  },
  {
    id: 'gomitolo',
    titolo: 'Il gomitolo di Gosāla',
    sommario:
      'Se tutto è stabilito, a che cosa servono gli atti? Il determinismo degli Ājīvika, il karman e la grazia.',
  },
  {
    id: 'elefante',
    titolo: 'L’elefante e i punti di vista',
    sommario:
      'Per i giainisti ogni affermazione è vera per un certo riguardo; gli avversari li accusano di contraddirsi.',
  },
  {
    id: 'sapore',
    titolo: 'Il sapore dell’opera',
    sommario: 'Perché sulla scena il dolore è gradito: la teoria del rasa, da Bharata ad Abhinavagupta.',
  },
]);
