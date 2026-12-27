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
  breve: {
    campo: 'informatica',
    titolo: 'Ciclo in un programma',
    regge:
      'Le voci scritte sono trenta e i passi eseguiti cinquantadue, poiché il saluto si ripete tre volte fra un’apertura e una chiusura, come in un programma che contenga un ciclo, scritto una sola volta ed eseguito più volte.',
    limite:
      'Un calcolatore esegue ogni ripetizione in modo identico, mentre per una persona il terzo saluto differisce dal primo.',
    grado: 'esatta',
    esame:
      'Al variare del numero dei saluti cambia la durata, mentre la descrizione scritta conserva la stessa lunghezza, proprietà che distingue un ciclo da un elenco.',
  },
  dolce: {
    campo: 'fisica',
    titolo: 'Oscillatore smorzato',
    regge:
      'Nella fase iniziale la schiena oscilla otto volte fra 49 gradi di estensione e 77 di flessione, una volta per respiro; in seguito le oscillazioni cessano, le posizioni sono tenute a lungo e il baricentro scende, con poche risalite di lieve entità e una più ampia in Viparīta Karaṇī, fino al 6 per cento della statura.',
    limite:
      'In un oscillatore smorzato l’ampiezza si riduce a ogni ciclo, mentre in questa sequenza rimane costante per otto cicli e si annulla in modo repentino.',
    grado: 'immagine',
    esame:
      'Una variante nella quale l’ampiezza delle ultime oscillazioni si riducesse gradualmente sarebbe più vicina al modello fisico; le figure del repertorio, che hanno ampiezza fissa, consentono di costruirla soltanto in modo approssimato.',
  },
  mattino: {
    campo: 'chimica',
    titolo: 'Profilo di reazione',
    regge:
      'La sequenza comincia a quattro appoggi, con il baricentro al 23 per cento della statura, raggiunge il 62 in Vṛkṣāsana e termina al 6 in Śavāsana, con un profilo simile a quello di una reazione che libera energia, nella quale una barriera separa lo stato iniziale da uno stato finale più basso.',
    limite:
      'In una reazione la sommità corrisponde a uno stato di transizione di durata brevissima, mentre Vṛkṣāsana è tenuta otto respiri per lato.',
    grado: 'immagine',
    esame:
      'Se si elimina Vṛkṣāsana il massimo scende dal 62 al 60 per cento della statura, valore raggiunto da Ūrdhva Vṛkṣāsana nel saluto, e la forma complessiva del profilo rimane analoga.',
  },
  schiena: {
    campo: 'fisica',
    titolo: 'Molla caricata',
    regge:
      'La curvatura all’indietro raggiunge il massimo in Uṣṭrāsana, con 111 gradi, diminuisce negli archi successivi, che ne conservano 82, 74 e 47, e muta segno in Bālāsana, dove la schiena si flette di 54 gradi, analogamente a quanto accade in una molla che si avvolge e poi si distende, nella quale l’energia accumulata cresce con il quadrato dell’angolo e viene infine restituita.',
    limite:
      'La schiena è una catena di vertebre mossa da muscoli, la cui attivazione modifica la resistenza delle articolazioni anche a parità di angolo, cosicché nessuna costante elastica può descriverla nel suo insieme.',
    grado: 'immagine',
    esame:
      'Prima del massimo la curvatura è discontinua e assume i valori di 65, 52, 0, 13 e 66 gradi, poiché Adho Mukha Śvānāsana e l’affondo interrompono l’estensione, cosicché la fase di carico corrisponde soltanto agli ultimi passi che precedono Uṣṭrāsana.',
  },
  anche: {
    campo: 'fisica',
    titolo: 'Spazio delle configurazioni',
    regge:
      'Poiché le lunghezze delle cosce e delle gambe sono costanti, una posizione è descritta dai soli angoli articolari, e in uno spazio che abbia tali angoli per coordinate ogni posizione è un punto, mentre la sequenza è un cammino che passa per il loto.',
    limite:
      'I confini di tale spazio dipendono dalla conformazione ossea e dagli anni di pratica, mentre il modello del corpo ne adotta uno solo per tutti.',
    grado: 'parziale',
    esame:
      'Fra la posizione iniziale e il loto esistono infiniti cammini, dei quali la sequenza descrive uno solo, e un ordine diverso delle stesse posizioni ne descrive un altro.',
  },
  torsioni: {
    campo: 'fisica',
    titolo: 'Pendolo di torsione',
    regge:
      'Ogni torsione si esegue a destra e a sinistra con lo stesso angolo, e quando ai due versi si attribuiscono segni opposti la somma è nulla, come la media dell’angolo in un pendolo di torsione.',
    limite:
      'Il pendolo attraversa la posizione centrale alla massima velocità, mentre nella sequenza al centro corrisponde una pausa.',
    grado: 'parziale',
    esame:
      'La somma si annulla soltanto se i due lati hanno la stessa durata, mentre una sequenza asimmetrica lascia un residuo, come un pendolo che oscilli attorno a una posizione spostata.',
  },
  braccia: {
    campo: 'fisica',
    titolo: 'Pendolo inverso',
    regge:
      'Negli appoggi sulle mani l’altezza del baricentro è compresa fra il 17 e il 29 per cento della statura, al di sopra di una base poco più larga delle mani, e l’equilibrio, che è instabile, richiede correzioni continue, come quello di un’asta mantenuta verticale sul palmo.',
    limite: 'Per l’asta l’angolo da controllare è uno solo, mentre il corpo ne coordina molti simultaneamente.',
    grado: 'parziale',
    esame:
      'Le correzioni avvengono per mezzo delle dita, in quanto la pressione dei polpastrelli sposta in avanti il centro d’appoggio e riconduce il baricentro al di sopra delle mani.',
  },
  respiro: {
    campo: 'matematica',
    titolo: 'Punto fisso',
    regge:
      'Si dice punto fisso un valore che una trasformazione lascia immutato; nelle cinque posizioni sedute che precedono il riposo il respiro si ripete a ogni ciclo, e l’altezza del baricentro rimane compresa fra il 20 e il 21 per cento della statura.',
    limite:
      'Il torace e l’addome si muovono a ogni respiro, movimento che la figura immobile del modello non rappresenta.',
    grado: 'immagine',
    esame:
      'La costanza riguarda la sola altezza del baricentro, poiché le cinque figure differiscono fra loro per l’assetto degli arti.',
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
