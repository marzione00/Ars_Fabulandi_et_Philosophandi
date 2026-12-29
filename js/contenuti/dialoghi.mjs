// k selects the editorial category. Only id, k and URLs are language independent.
import {traduci} from '../nucleo/lingua.mjs';
export const DIALOGHI = traduci([
  {
    id: 'panini',
    k: 'storia',
    passo: 'Pāṇini · Aṣṭādhyāyī 1.1.1',
    originale: 'vṛddhir ād-aic',
    titolo: 'La grammatica di Pāṇini e le regole formali',
    domanda: 'Come possono poche lettere designare una classe di suoni?',
    traduzione: 'Si chiamano vṛddhi le vocali ā, ai e au.',
    contesto:
      'Il primo sūtra dell’Aṣṭādhyāyī definisce un termine che ricorrerà nell’opera. La parola vṛddhi, che nel lessico comune può significare «crescita», assume qui un significato tecnico. La traduzione scioglie una delle abbreviazioni della grammatica. Il gruppo aic designa ai e au attraverso le convenzioni dell’elenco dei suoni che precede le regole.',
    scienza:
      'In una grammatica formale un simbolo può designare una classe di elementi. Una regola che richiama il simbolo si applica così a tutti i membri della classe nelle condizioni specificate. Gerald Penn e Paul Kiparsky hanno studiato che cosa possano generare determinati sistemi di sostituzione ispirati alla grammatica di Pāṇini.',
    esempio:
      'In notazione moderna la definizione si può rendere con V = {ā, ai, au}. La lettera e resta fuori da V, anche se compare nell’elenco dei suoni. L’esempio mostra perché conoscere l’alfabeto non basta a interpretare il sūtra. Occorre anche capire come l’autore costruisce le sue categorie.',
    limite:
      'È documentato lo studio moderno della grammatica antica con strumenti formali. La nostra lettera V e le parentesi appartengono alla riscrittura. Questo esempio da solo non determina la potenza espressiva dell’intera grammatica né una linea di discendenza verso i linguaggi di programmazione.',
    fonti: [
      [
        'Pāṇini · Aṣṭādhyāyī 1.1.1 · GRETIL',
        'https://gretil.sub.uni-goettingen.de/gretil/corpustei/transformations/html/sa_pANini-aSTAdhyAyI.htm',
      ],
      ['S. C. Vasu · The Aṣṭādhyāyī of Pāṇini, 1.1.1', 'https://ashtadhyayi.com/vasu_english/2'],
      [
        'G. Penn & P. Kiparsky · On Pāṇini and the Generative Capacity of Contextualized Replacement Systems',
        'https://web.stanford.edu/~kiparsky/Papers/panini-1.pdf',
      ],
    ],
  },
  {
    id: 'metrica',
    k: 'storia',
    passo: 'Piṅgala · Chandaḥsūtra 8.20–21',
    originale: 'dvikau glau / miśrau ca',
    titolo: 'Piṅgala, Hemacandra e i numeri della poesia',
    domanda: 'Perché tre sillabe danno otto schemi, mentre tre unità di durata ne danno solo tre?',
    traduzione: 'Due pesanti, due leggere e anche le combinazioni miste.',
    contesto:
      'Nella metrica sanscrita guru e laghu indicano la sillaba pesante e quella leggera. Nel passo di Piṅgala il prastāra è l’enumerazione delle combinazioni. La resa è esplicativa e segue la numerazione dello studio di Jayant Shah. A parità di numero di sillabe, ogni posto ammette due possibilità nel conteggio astratto.',
    scienza:
      'Una diversa domanda, documentata in Virahāṅka, Gopāla ed Hemacandra, riguarda la durata totale in mātrā. Nel modello elementare una sillaba leggera vale una unità e una pesante due. Gli schemi di durata n finiscono con una leggera oppure con una pesante. Togliendo l’ultima sillaba restano rispettivamente n − 1 o n − 2 unità.',
    esempio:
      'Con tre posti il numero di schemi è 2 × 2 × 2 = 8. Con tre unità di durata le sole possibilità sono LLL, LG e GL. Il secondo conteggio segue la ricorrenza C(n) = C(n − 1) + C(n − 2), con C(1) = 1 e C(2) = 2. Per quattro unità si ottengono quindi cinque schemi.',
    limite:
      'Il secondo conteggio produce numeri oggi detti di Fibonacci. Attribuire la ricorrenza a questi due sūtra di Piṅgala confonderebbe due problemi. L’identità del risultato matematico non documenta un passaggio diretto di testi dall’India a Leonardo Pisano. Un metro poetico reale può inoltre imporre ulteriori vincoli.',
    fonti: [
      [
        'J. Shah · A History of Piṅgala’s Combinatorics, § 3.1',
        'https://sanskrit.uohyd.ac.in/Algorithms_in_Ancient_India/Material/Pingala.pdf#page=13',
      ],
      [
        'P. Singh · The so-called Fibonacci numbers in ancient and medieval India, Historia Mathematica 12 (1985)',
        'https://doi.org/10.1016/0315-0860(85)90021-7',
      ],
      [
        'University of Hyderabad · Enumerative mathematics in Piṅgala’s Chandaḥ-sūtra, § 4',
        'https://sanskrit.uohyd.ac.in/Algorithms_in_Ancient_India/Material/Diophantine/DuttaSriramarticle.pdf#page=19',
      ],
    ],
  },
  {
    id: 'nomi',
    k: 'modello',
    passo: 'Pātañjalayogaśāstra · Bhāṣya ad II.46',
    originale: 'tadyathā padmāsanaṃ bhadrāsanaṃ svastikaṃ daṇḍāsanaṃ …',
    titolo: 'Un nome, più referenti. Il grafo degli āsana',
    domanda: 'Come si rappresenta la storia di una parola quando il suo significato cambia?',
    traduzione: 'Per esempio, Padmāsana, Bhadrāsana, Svastika, Daṇḍāsana…',
    contesto:
      'Queste parole aprono un elenco nel commento a II.46. Un catalogo di nomi è una testimonianza linguistica preziosa. Per confrontarlo con altre opere occorre però decidere quando due occorrenze della stessa parola designino la stessa cosa. La scelta dipende dal contesto e dalla lettura delle fonti.',
    scienza:
      'Il grafo bipartito del nostro archivio ha due insiemi di vertici. Da una parte ci sono le denominazioni, dall’altra le voci moderne usate come termini di confronto. Ogni linea collega un nome a un referente secondo una determinata lettura. Una parola può avere più collegamenti e più parole possono convergere sulla medesima voce.',
    esempio:
      'Nel repertorio una lettura dello Yogaśāstra di Hemacandra (4.127) associa il nome Vajrāsana alla voce moderna Baddha Padmāsana. La Haṭhapradīpikā (1.37) offre un collegamento con Siddhāsana. A questi due rapporti storici il grafico aggiunge l’uso odierno dello stesso nome. Le linee hanno dunque origini diverse.',
    limite:
      'Il numero di collegamenti misura quante associazioni sono state registrate in questa raccolta. Non dice quanto una parola fosse diffusa. Una linea non prova né una derivazione storica né l’identità fra due tradizioni. Una nuova lettura del manoscritto potrebbe cambiare il grafo.',
    fonti: [
      [
        'Pātañjalayogaśāstra · II.46 · GRETIL',
        'https://gretil.sub.uni-goettingen.de/gretil/corpustei/transformations/html/sa_pataJjali-yogasUtra-with-bhASya.htm',
      ],
      ['Haṭhapradīpikā · 1.37 · Oxford / Marburg', 'https://yoga.ames.ox.ac.uk/hp/'],
      [
        'J. Mallinson & M. Singleton · Roots of Yoga, ch. 3',
        'https://www.penguin.co.uk/books/254332/roots-of-yoga-by-james-mallinson-mark-singleton/9780241253045',
      ],
      [
        'University of Massachusetts Boston · Applied Discrete Mathematics, Graphs',
        'https://www.cs.umb.edu/~ryanc/24s/cs220/15-graphs.pdf#page=26',
      ],
    ],
  },
  {
    id: 'guna',
    k: 'analogia',
    passo: 'Īśvarakṛṣṇa · Sāṃkhyakārikā 13',
    originale: 'pradīpavac cārthato vṛttiḥ',
    titolo: 'I tre guṇa e il cambiamento di un sistema',
    domanda: 'Che cosa spiega la similitudine della lampada?',
    traduzione: 'Quanto al fine, la loro attività è come quella di una lampada.',
    contesto:
      'Nelle strofe 12 e 13 Īśvarakṛṣṇa presenta i tre guṇa della natura, prakṛti. A sattva associa leggerezza e luminosità, a rajas il movimento, a tamas il peso e la capacità di velare. Fra i tre descrive tanto la prevalenza dell’uno sull’altro quanto il sostegno reciproco. La lampada dà un’immagine della loro cooperazione.',
    scienza:
      'Nella teoria dei sistemi dinamici lo stato raccoglie le informazioni scelte per descrivere un sistema a un dato istante. Una legge di evoluzione specifica come gli stati si succedono. La scelta delle variabili e la legge sono due problemi distinti.',
    esempio:
      'Olio, stoppino e fiamma hanno ruoli diversi nel funzionamento di una lampada. La similitudine chiarisce come ciò che è eterogeneo possa concorrere a un esito comune. Per prevedere quanto durerà la luce, invece, servirebbero dati sul combustibile e sul suo consumo nel tempo.',
    limite:
      'Le strofe non assegnano ai guṇa unità, percentuali o equazioni. Anche rappresentarli come tre quote che sommano a cento introdurrebbe un’ipotesi moderna. Dal testo non si ricava un test per misurare il carattere di una persona.',
    fonti: [
      [
        'Īśvarakṛṣṇa · Sāṃkhyakārikā 12–13 · GRETIL',
        'https://gretil.sub.uni-goettingen.de/gretil/1_sanskr/6_sastra/3_phil/samkhya/iskar_u.htm',
      ],
      ['Internet Encyclopedia of Philosophy · Sāṃkhya', 'https://iep.utm.edu/sankhya/'],
      ['Scholarpedia · Dynamical Systems', 'https://www.scholarpedia.org/article/Dynamical_system'],
    ],
  },
  {
    id: 'memoria',
    k: 'analogia',
    passo: 'Patañjali · Yogasūtra I.11',
    originale: 'anubhūtaviṣayāsaṃpramoṣaḥ smṛtiḥ',
    titolo: 'Citta, vṛtti e la memoria di una parola',
    domanda: 'Che differenza c’è fra ricordare una parola e riconoscerla per errore?',
    traduzione: 'La memoria è il non perdere ciò che è stato oggetto di esperienza.',
    contesto:
      'Nei sūtra I.5–6 smṛti è una delle cinque modalità di attività della mente, citta. L’elenco comprende anche l’errore, viparyaya. Il composto di I.11 mette in rapporto la memoria con qualcosa di già esperito. La traduzione «non perdere» mantiene la costruzione negativa del termine asaṃpramoṣa.',
    scienza:
      'Nelle ricerche sul falso riconoscimento gli sperimentatori presentano elenchi di parole associate a un tema, omettendo una parola centrale. In una seconda fase registrano quante persone dichiarano di aver incontrato anche la parola assente. Il confronto con l’elenco originale rende verificabile la risposta.',
    esempio:
      'Un elenco immaginario comprende «cuscino», «notte» e «sogno». La parola «sonno» riassume bene il tema, ma non figura nell’elenco. Un partecipante che la riconoscesse come già letta conserverebbe un legame con il senso del materiale e commetterebbe insieme un errore sul singolo elemento.',
    limite:
      'Il confronto mette in luce una scelta di metodo. Il sūtra distingue concetti, mentre il laboratorio classifica risposte secondo un criterio osservabile. Non esiste qui una corrispondenza dimostrata fra le cinque vṛtti e cinque sistemi cerebrali.',
    fonti: [
      [
        'Patañjali · Yogasūtra I.5–6, I.8, I.11 · GRETIL',
        'https://gretil.sub.uni-goettingen.de/gretil/corpustei/transformations/html/sa_pataJjali-yogasUtra.htm',
      ],
      ['Internet Encyclopedia of Philosophy · Yoga Sūtras of Patañjali', 'https://iep.utm.edu/yoga/'],
      [
        'False recognition with the Deese–Roediger–McDermott–Reid–Solso procedure · PMID 15291231',
        'https://pubmed.ncbi.nlm.nih.gov/15291231/',
      ],
    ],
  },
  {
    id: 'maya',
    k: 'analogia',
    passo: 'Gauḍapāda · Māṇḍūkyakārikā II.17',
    originale: 'aniścitā yathā rajjur andhakāre vikalpitā',
    titolo: 'Māyā, la corda e il serpente',
    domanda: 'Quando due persone guardano la stessa cosa, che cosa determina ciò che vedono?',
    traduzione: 'Come una corda, non identificata al buio, viene immaginata altrimenti…',
    contesto:
      'Nelle strofe II.17–18 Gauḍapāda evoca una corda scambiata per un serpente o per altro. L’identificazione della corda scioglie l’errore. Il termine di paragone è l’ātman, il sé. La parola māyā non compare nel frammento citato. Il collegamento nasce dalla discussione più ampia sull’apparenza nell’Advaita Vedānta.',
    scienza:
      'La psicologia della percezione studia anche immagini ambigue. Nel vaso di Rubin lo stesso contorno può delimitare un vaso centrale oppure due profili umani. Il disegno resta identico mentre cambia ciò che emerge come figura rispetto allo sfondo.',
    esempio:
      'C’è una differenza decisiva fra i due esempi. Una luce migliore può sciogliere il dubbio sulla corda. Nel disegno, una volta riconosciuto il vaso, i due profili rimangono una lettura possibile. Un caso riguarda la correzione di un errore, l’altro l’alternanza fra due organizzazioni visive.',
    limite:
      'Ridurre māyā a un’illusione ottica lascerebbe fuori la domanda filosofica sul rapporto fra esperienza e realtà. Un esperimento sulla percezione non decide quale statuto attribuire al mondo nell’Advaita.',
    fonti: [
      [
        'Gauḍapāda · Māṇḍūkyakārikā II.17–18 · GRETIL',
        'https://gretil.sub.uni-goettingen.de/gretil/1_sanskr/1_veda/4_upa/gmandk_u.htm',
      ],
      ['Stanford Encyclopedia of Philosophy · Śaṅkara', 'https://plato.stanford.edu/entries/shankara/'],
      [
        'Hanover College · Perceptual Bistability, Vase/Face',
        'https://isle.hanover.edu/isle3/Ch09Attention/Ch09VaseFace.html',
      ],
    ],
  },
  {
    id: 'condizioni',
    k: 'modello',
    passo: 'Saṃyutta Nikāya 12.20 · Paccayasutta',
    originale: 'jātipaccayā, bhikkhave, jarāmaraṇaṃ',
    titolo: 'Origine dipendente e grafi causali',
    domanda: 'Che cosa si perde quando una frase diventa una freccia?',
    traduzione: 'Monaci, la vecchiaia e la morte hanno per condizione la nascita.',
    contesto:
      'La fonte è in pāli. Paṭiccasamuppāda è il termine corrispondente al sanscrito pratītyasamutpāda. Nel discorso il Buddha distingue l’origine dipendente dai fenomeni sorti in dipendenza da condizioni. Una cosa è la relazione, un’altra ciò che sorge e viene meno.',
    scienza:
      'Nei modelli causali moderni i nodi rappresentano variabili definite e le frecce esprimono le dipendenze ipotizzate dal modello. Una domanda tipica riguarda l’effetto che un intervento su una variabile avrebbe su un’altra, mantenendo determinate ipotesi sulle altre cause.',
    esempio:
      'Un diagramma con due nodi, «nascita» e «vecchiaia e morte», può registrare la direzione della frase. Restano aperte domande che il diagramma tace. Qual è l’unità osservata? La variabile indica un evento, una durata o una frequenza? Quali altre condizioni sono state lasciate fuori?',
    limite:
      'Questa è una rappresentazione editoriale del passo. Senza una definizione delle variabili e delle relazioni causali non consente stime statistiche. La formula del testo riguarda una dipendenza specifica. Tradurla come «tutto è connesso a tutto» ne cancellerebbe la direzione.',
    fonti: [
      ['Saṃyutta Nikāya 12.20 · Pāli / Bhikkhu Sujato · SuttaCentral', 'https://suttacentral.net/sn12.20/en/sujato'],
      ['Stanford Encyclopedia of Philosophy · Causal Models', 'https://plato.stanford.edu/entries/causal-models/'],
    ],
  },
  {
    id: 'yuga',
    k: 'metafora',
    passo: 'Bhagavadgītā VIII.17',
    originale: 'sahasrayugaparyantam ahar yad brahmaṇo viduḥ',
    titolo: 'Il giorno di Brahmā e le cosmologie cicliche',
    domanda: 'Che cosa significa «ciclo» per un poeta e per un cosmologo?',
    traduzione: 'Il giorno di Brahmā, che essi sanno estendersi per mille yuga…',
    contesto:
      'Il verso prosegue attribuendo alla notte una durata uguale. Nel verso successivo il giorno coincide con la comparsa delle realtà manifeste e la notte con il loro dissolversi nell’immanifesto. Il dialogo fra Kṛṣṇa e Arjuna colloca così anche il tempo di Brahmā entro il problema del ritorno e della liberazione.',
    scienza:
      'Fra le proposte della cosmologia moderna, il modello ciclico di Paul Steinhardt e Neil Turok descrive una successione di fasi di espansione e contrazione. È una specifica ipotesi fisica. Per valutarla occorre esaminare le sue equazioni e le previsioni che la distinguono da modelli concorrenti.',
    esempio:
      'Nel poema «giorno» e «notte» danno un ritmo familiare a una scala temporale smisurata. In cosmologia una fase di espansione si definisce attraverso l’evoluzione di una grandezza, il fattore di scala. Dalla sola immagine della notte non segue alcuna legge per la variazione di questa grandezza.',
    limite:
      'Il motivo comune è la ricorrenza. I mille yuga del verso non sono una misura osservativa del periodo di un universo ciclico. L’esistenza di una teoria moderna con cicli non verifica la cosmologia del poema.',
    fonti: [
      ['Bhagavadgītā VIII.17 · IIT Kanpur', 'https://heritage.iitk.ac.in/SBG/8.17?script=ro'],
      ['Bhagavadgītā VIII.18 · IIT Kanpur', 'https://heritage.iitk.ac.in/SBG/8.18'],
      ['P. J. Steinhardt & N. Turok · A Cyclic Model of the Universe', 'https://arxiv.org/abs/hep-th/0111030'],
      ['P. J. Steinhardt & N. Turok · Cosmic Evolution in a Cyclic Universe', 'https://arxiv.org/abs/hep-th/0111098'],
    ],
  },
  {
    id: 'siva',
    k: 'metafora',
    passo: 'Kūrmapurāṇa II.5.11',
    originale: 'nṛtyantaṃ dadṛśur devaṃ viśvakarmāṇam īśvaram',
    titolo: 'La danza di Śiva e la simmetria di un cerchio',
    domanda: 'Quale parte dell’immagine resta uguale dopo una rotazione?',
    traduzione: 'Videro il dio danzante, artefice del mondo, il Signore.',
    contesto:
      'Nel Kūrmapurāṇa la danza è una visione concessa ai veggenti. Un’altra testimonianza, in un linguaggio diverso, è il bronzo tamil di epoca Cōḻa conservato al Metropolitan Museum of Art. Nella lettura del museo il tamburo evoca il suono della creazione, il fuoco la distruzione. L’opera riunisce questi due momenti in una sola immagine.',
    scienza:
      'In geometria una trasformazione è una simmetria di una figura se la lascia nel complesso invariata. Un cerchio ideale rimane lo stesso dopo ogni rotazione intorno al suo centro. La proprietà cambia se al cerchio si aggiungono segni distinguibili.',
    esempio:
      'Immaginiamo una cornice circolare con dodici segni identici ed equidistanti. Una rotazione di 30° manda ogni segno sul successivo. Se uno solo dei dodici ha un colore diverso, la stessa rotazione non conserva più il disegno. Il numero dodici appartiene a questo esempio geometrico.',
    limite:
      'Il cerchio è un’astrazione ricavata dall’aureola. La simmetria del cerchio non si estende automaticamente al bronzo intero. Il significato religioso della danza richiede il confronto fra testi e immagini. Per applicare il teorema di Noether occorrerebbe specificare un sistema fisico e una simmetria continua della sua azione.',
    fonti: [
      ['Kūrmapurāṇa II.5.1–12 · GRETIL', 'https://gretil.sub.uni-goettingen.de/gretil/1_sanskr/3_purana/kurmp2_u.htm'],
      [
        'The Metropolitan Museum of Art · Shiva as Lord of Dance (Shiva Nataraja), Tamil Nadu',
        'https://www.metmuseum.org/art/collection/search/39329',
      ],
      [
        'Columbia University · Representation Theory and Physics',
        'https://www.math.columbia.edu/~hliu/shp/f19-representation-theory-and-physics.pdf#page=3',
      ],
      [
        'Utah State University · Symmetries and Conservation Laws, Noether’s theorem',
        'https://www.physics.usu.edu/torre/6010_Fall_2010/Lectures/05.pdf',
      ],
    ],
  },
]);
export const NOTE_CRITICHE = traduci([
  {
    id: 'prana',
    titolo: 'Prāṇa ed energia',
    testo:
      'La Praśna Upaniṣad III.3 fa sorgere il prāṇa dall’ātman. «Soffio vitale» ne rende un aspetto. In fisica l’energia è una grandezza esprimibile in joule. Chi traduce prāṇa con «energia» compie una scelta di lessico. Il testo non offre un procedimento per convertire il soffio vitale in joule.',
    fonti: [
      [
        'Praśna Upaniṣad III.3 · GRETIL',
        'https://gretil.sub.uni-goettingen.de/gretil/1_sanskr/1_veda/4_upa/prasup_u.htm',
      ],
      ['BIPM · SI Brochure', 'https://www.bipm.org/en/publications/si-brochure'],
    ],
  },
  {
    id: 'cakra',
    titolo: 'Cakra e plessi nervosi',
    testo:
      'Cakra significa «ruota». Nei testi tantrici può designare un centro del corpo sottile. Un plesso è un intreccio di strutture anatomiche. Sovrapporre due disegni può suggerire una somiglianza spaziale, ma non basta a identificare i centri di una tradizione con strutture nervose.',
    fonti: [
      [
        'G. Samuel · The Origins of Yoga and Tantra, ch. 11',
        'https://www.cambridge.org/core/books/abs/origins-of-yoga-and-tantra/subtle-bodies-longevity-and-internal-alchemy/4BFBCC16ED982543057E81D4C489076A',
      ],
      [
        'OpenStax · Anatomy and Physiology 2e, § 13.4',
        'https://openstax.org/books/anatomy-and-physiology-2e/pages/13-4-the-peripheral-nervous-system',
      ],
    ],
  },
  {
    id: 'kundalini',
    titolo: 'Kuṇḍalinī ed elettricità',
    testo:
      'Il nome femminile Kuṇḍalinī richiama ciò che è avvolto in spire e può designare una dea. L’immagine di una corrente è una metafora moderna. Una corrente elettrica ha una definizione quantitativa legata al passaggio di carica. La metafora non documenta un fenomeno elettrico.',
    fonti: [
      [
        'Oxford Bibliographies in Hinduism · Kuṇḍalinī',
        'https://academic.oup.com/reference/62357/reference-article-abstract/554520281',
      ],
      ['BIPM · SI Brochure', 'https://www.bipm.org/en/publications/si-brochure'],
    ],
  },
  {
    id: 'brahman',
    titolo: 'Brahman e campo quantistico',
    testo:
      'Nell’Advaita Vedānta brahman è la realtà ultima. La teoria quantistica dei campi usa oggetti matematici per descrivere fenomeni fisici e calcolare quantità confrontabili con gli esperimenti. L’aggettivo «fondamentale» ricorre in entrambi i discorsi, ma la somiglianza lessicale non fornisce una definizione fisica di brahman.',
    fonti: [
      ['Stanford Encyclopedia of Philosophy · Śaṅkara', 'https://plato.stanford.edu/entries/shankara/'],
      [
        'Stanford Encyclopedia of Philosophy · Quantum Field Theory',
        'https://plato.stanford.edu/entries/quantum-field-theory/',
      ],
    ],
  },
  {
    id: 'advaita',
    titolo: 'Non dualità ed entanglement',
    testo:
      'Nell’Advaita la non dualità riguarda il rapporto tra il sé e la realtà ultima. In fisica l’entanglement è una proprietà dello stato congiunto di sistemi quantistici. Gli esperimenti sulle disuguaglianze di Bell misurano correlazioni fra risultati ottenuti con diverse impostazioni degli strumenti. Non verificano una tesi sul sé.',
    fonti: [
      ['Stanford Encyclopedia of Philosophy · Śaṅkara', 'https://plato.stanford.edu/entries/shankara/'],
      [
        'Royal Swedish Academy of Sciences · Experimenting with Bell inequalities (2022)',
        'https://www.nobelprize.org/uploads/2022/10/popular-physicsprize2022-2.pdf',
      ],
    ],
  },
  {
    id: 'karman',
    titolo: 'Karman e terza legge di Newton',
    testo:
      'La Bhagavadgītā II.47 distingue l’azione dal suo frutto. La terza legge di Newton riguarda due forze simultanee, uguali in modulo e opposte in verso, esercitate da due corpi l’uno sull’altro. La parola «reazione» può suggerire una conseguenza successiva. Nella legge fisica le due forze appartengono alla stessa interazione e non esprimono un giudizio morale.',
    fonti: [
      ['Bhagavadgītā II.47 · IIT Kanpur', 'https://heritage.iitk.ac.in/SBG/2.47'],
      [
        'OpenStax · University Physics 1, § 5.5',
        'https://openstax.org/books/university-physics-volume-1/pages/5-5-newtons-third-law',
      ],
    ],
  },
]);
