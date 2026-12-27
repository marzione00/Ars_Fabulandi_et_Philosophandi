// The idea that each sequence borrows from a field, with the judgement on it: this is the file to correct.
// The numbers can be checked on the page of the reading.
import {traduci} from '../nucleo/lingua.mjs';

export const CAMPI = traduci({
  fisica: {
    nome: 'Fisica',
    lettura: 'Moto',
    descrizione:
      'Il corpo è considerato come un sistema meccanico, nel quale a ogni figura corrispondono un’altezza del baricentro e un’energia.',
  },
  chimica: {
    nome: 'Chimica',
    lettura: 'Molecola',
    descrizione: 'La sequenza è considerata come una catena, che si ripiega per effetto dei legami fra āsana uguali.',
  },
  matematica: {
    nome: 'Matematica',
    lettura: 'Dimostrazione',
    descrizione:
      'La sequenza è considerata come una derivazione, nella quale ogni āsana si fonda su quelle che la preparano.',
  },
  informatica: {
    nome: 'Informatica',
    lettura: 'Messaggio',
    descrizione: 'La sequenza è considerata come una successione di simboli, più o meno varia e più o meno ripetitiva.',
  },
});
export const GRADI = traduci({
  esatta: {
    nome: 'Esatta',
    descrizione: 'La struttura è effettivamente presente nella sequenza, come risulta da un conteggio.',
  },
  parziale: {
    nome: 'Parziale',
    descrizione: 'Coincide una sola relazione o una sola grandezza, mentre il resto differisce.',
  },
  immagine: {nome: 'Immagine', descrizione: 'La somiglianza ha funzione mnemonica ed è priva di valore probatorio.'},
});

/** regge: where the comparison holds; limite: where it stops; esame: what can be examined in it.
 * @type {Record<string, import('../tipi').Corrispondenza>} */
export const CORRISPONDENZE = traduci({
  'surya-a': {
    campo: 'chimica',
    titolo: 'Forcina di RNA',
    regge:
      'Le prime quattro āsana ritornano al termine in ordine inverso e formano quattro coppie, come le basi nel gambo di una forcina, mentre le tre posizioni intermedie rimangono libere e costituiscono l’ansa; tre è anche il numero minimo di basi richiesto da un’ansa di RNA per potersi curvare.',
    limite:
      'Nell’RNA si legano basi diverse e complementari, e il legame libera energia, mentre in questo caso la coppia è formata da due posizioni uguali, associate soltanto dall’ordine della sequenza.',
    grado: 'esatta',
    esame:
      'Nelle tre coppie interne coincidono sia la figura sia la fase del respiro, mentre cambia la posizione che le precede, cosicché la simmetria riguarda i simboli e lascia fuori il contesto in cui compaiono.',
  },
  'surya-b': {
    campo: 'matematica',
    titolo: 'Dimostrazione per casi',
    regge:
      'Vīrabhadrāsana I si esegue prima a destra e poi a sinistra, e a ciascun lato segue lo stesso passaggio di Caturaṅga Daṇḍāsana, Ūrdhva Mukha Śvānāsana e Adho Mukha Śvānāsana, secondo uno schema analogo a quello di una dimostrazione che suddivida le possibilità in casi esaustivi e li tratti tutti con il medesimo argomento.',
    limite:
      'In matematica, quando i casi sono simmetrici, il secondo viene omesso, mentre il corpo deve eseguirli entrambi.',
    grado: 'esatta',
    esame:
      'Il confronto fra i due lati, condotto passo per passo, mostra quale parte della sequenza rimane identica e quale muta soltanto di verso.',
  },
  bihar: {
    campo: 'chimica',
    titolo: 'Enantiomeri',
    regge:
      'I due mezzi giri comprendono le stesse posizioni nello stesso ordine e differiscono per lo scambio fra destra e sinistra, come due molecole che siano l’una l’immagine speculare dell’altra, cosicché un giro completo, che le contiene in ugual quantità, è assimilabile a una miscela racemica.',
    limite:
      'Due enantiomeri si comportano in modo diverso in presenza di altre molecole chirali, mentre i due mezzi giri richiedono al corpo lo stesso lavoro.',
    grado: 'esatta',
    esame:
      'Una sequenza che contenga un solo mezzo giro perde la simmetria fra i lati, come una sostanza composta di uno solo dei due enantiomeri.',
  },
  luna: {
    campo: 'fisica',
    titolo: 'Ciclo delle fasi',
    regge:
      'Ciascuna metà comprende quattordici posizioni, quanti sono i giorni interi contenuti in mezzo mese lunare, la cui durata è di 14,8 giorni, e l’altezza del baricentro diminuisce e aumenta con un profilo quasi simmetrico, come la parte illuminata della Luna.',
    limite:
      'Le fasi lunari sono determinate dal moto degli astri, mentre il numero quattordici della sequenza è una scelta simbolica compiuta nel Novecento.',
    grado: 'immagine',
    esame:
      'La simmetria del profilo è approssimata, e il confronto fra discesa e risalita indica in quali posizioni le due metà si discostano.',
  },
  'in-piedi': {
    campo: 'matematica',
    titolo: 'Invariante',
    regge:
      'Nelle quattro forme di Prasārita Pādottānāsana varia la presa delle mani, mentre la flessione della schiena rimane di 63 gradi e l’altezza del baricentro è compresa fra il 24,5 e il 26,9 per cento della statura, cosicché la flessione costituisce l’invariante del gruppo.',
    limite:
      'Un invariante matematico si conserva esattamente, mentre in una persona la flessione dipende in lieve misura dalla presa; che nelle figure del sito rimanga identica è una convenzione del modello del corpo, e non costituisce una misura.',
    grado: 'parziale',
    esame:
      'Le quattro forme permettono di distinguere ciò che varia, ossia la presa delle mani e l’assetto delle braccia, da ciò che il modello mantiene costante.',
  },
  'serie-1': {
    campo: 'fisica',
    titolo: 'Ricottura',
    regge:
      'L’altezza media del baricentro è pari al 38 per cento della statura nelle posizioni in piedi, al 17 in quelle sedute e al 6 nel riposo, con una diminuzione complessiva interrotta da risalite in corrispondenza dei saluti, degli archi e delle inversioni. Nella ricottura simulata, l’algoritmo che trae il nome dal trattamento dei metalli, l’energia decresce allo stesso modo, attraverso temporanee risalite che divengono via via più rare.',
    limite:
      'Nell’algoritmo le risalite sono casuali e servono ad abbandonare soluzioni mediocri, mentre l’ordine della serie, e con esso la collocazione di ogni risalita, è stabilito in anticipo, passo per passo.',
    grado: 'immagine',
    esame:
      'Risalite di minore entità compaiono anche all’interno delle singole parti, sei fra le posizioni in piedi e quattordici nella prima serie, cosicché la discesa si riconosce confrontando le medie e si perde nella successione dei singoli passi.',
  },
  'serie-2': {
    campo: 'matematica',
    titolo: 'Teorema con lemmi',
    regge:
      'Śalabhāsana prepara Uṣṭrāsana, che prepara Laghu Vajrāsana, che prepara Kapotāsana, e in questa catena di preparazioni, la più lunga della serie, le prime tre posizioni svolgono rispetto all’ultima la funzione dei lemmi rispetto a un teorema. La curvatura all’indietro vale, nell’ordine, 26, 111, 88 e 140 gradi.',
    limite:
      'Un lemma dimostrato è acquisito in modo definitivo, mentre una preparazione deve essere ripetuta a ogni pratica e non garantisce l’esito.',
    grado: 'parziale',
    esame:
      'Se una delle tre premesse viene eliminata la catena delle preparazioni si interrompe, come una dimostrazione alla quale manchi un lemma.',
  },
  sedute: {
    campo: 'informatica',
    titolo: 'Sottoprogramma',
    regge:
      'Il passaggio composto da Caturaṅga Daṇḍāsana, Ūrdhva Mukha Śvānāsana e Adho Mukha Śvānāsana è scritto una sola volta, come regola valida per l’intera parte, e richiamato fra un lato e l’altro e fra una posizione e la successiva, come un sottoprogramma: alle ventisette voci scritte corrispondono trentotto posizioni tenute e, applicando la regola alla lettera, trentasette richiami.',
    limite:
      'Un sottoprogramma è eseguito per intero a ogni richiamo, mentre la tradizione ammette eccezioni, come fra Kūrmāsana e Supta Kūrmāsana, che si succedono senza passaggio intermedio.',
    grado: 'parziale',
    esame:
      'Il conteggio distingue la lunghezza della descrizione da quella dell’esecuzione: eliminando la regola, e trascrivendo ogni passaggio per esteso, le voci diverrebbero centoquarantanove, a parità di movimenti compiuti.',
  },
  estensioni: {
    campo: 'fisica',
    titolo: 'Molla caricata',
    regge:
      'La curvatura all’indietro è di 26 gradi in Śalabhāsana e di 51 in Bhekāsana e Dhanurāsana, sale a 111 in Uṣṭrāsana e raggiunge il massimo di 140 in Kapotāsana, analogamente a quanto accade in una molla che si avvolge, nella quale l’energia accumulata cresce con il quadrato dell’angolo. Supta Vajrāsana ne conserva 103, e la restituzione avviene nella posizione che segue nella serie, Bakāsana, dove la schiena si flette di 84 gradi.',
    limite:
      'La schiena è una catena di vertebre mossa da muscoli, la cui attivazione modifica la resistenza delle articolazioni anche a parità di angolo, cosicché nessuna costante elastica può descriverla nel suo insieme.',
    grado: 'immagine',
    esame:
      'La crescita è interrotta due volte, in Pārśva Dhanurāsana, con 45 gradi, e in Laghu Vajrāsana, con 88, cosicché il carico progressivo si riconosce nell’insieme e viene meno nella successione dei singoli passi.',
  },
  appoggi: {
    campo: 'fisica',
    titolo: 'Pendolo inverso',
    regge:
      'Nelle quattro posizioni sorrette interamente dalle mani o dagli avambracci l’altezza del baricentro è compresa fra il 18 per cento della statura in Mayūrāsana e il 40 in Piñcha Mayūrāsana, al di sopra di una base ristretta, e l’equilibrio, che è instabile, richiede correzioni continue, come quello di un’asta mantenuta verticale sul palmo.',
    limite: 'Per l’asta l’angolo da controllare è uno solo, mentre il corpo ne coordina molti simultaneamente.',
    grado: 'parziale',
    esame:
      'Poiché il tempo di caduta cresce con la radice quadrata dell’altezza, a parità di base la posizione più alta concede un margine maggiore per la correzione; le correzioni avvengono per mezzo delle dita, la cui pressione sposta in avanti il centro d’appoggio.',
  },
  chiusura: {
    campo: 'matematica',
    titolo: 'Corollari',
    regge:
      'Da Sarvāṅgāsana discendono Halāsana e Ūrdhva Padmāsana, e da queste Karṇapīḍāsana e Piṇḍāsana, quattro conseguenze di una sola posizione, raggiunte senza abbandonare l’appoggio sulle spalle.',
    limite:
      'Un corollario discende dal teorema senza ulteriori condizioni, mentre in questo caso ogni passaggio richiede una capacità aggiuntiva, e Ūrdhva Padmāsana presuppone il loto.',
    grado: 'parziale',
    esame:
      'Le quattro conseguenze formano due rami, dei quali quello di Halāsana e Karṇapīḍāsana è indipendente dal loto, mentre quello di Ūrdhva Padmāsana e Piṇḍāsana lo presuppone.',
  },
  hatha: {
    campo: 'matematica',
    titolo: 'Assiomi',
    regge:
      'Delle quattordici posizioni una sola, Siddhāsana, è preparata da un’altra dell’elenco, Svastikāsana, mentre le altre tredici sono assunte senza premesse, come gli assiomi di una teoria; nel testo, inoltre, esse precedono l’esposizione del respiro e dei bandha, dei quali costituiscono il fondamento.',
    limite:
      'Un sistema di assiomi rende esplicito tutto ciò che presuppone, mentre le posizioni del testo richiedono ulteriori preparazioni, che l’elenco non menziona.',
    grado: 'parziale',
    esame:
      'La scelta degli assiomi varia da un trattato all’altro, e con essa il loro numero, che nella Gheraṇḍasaṃhitā è di trentadue.',
  },
});
