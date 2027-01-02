# Guida editoriale e tecnica

## Perimetro

Il sito raccoglie miti e filosofie di più tradizioni e li pone a confronto. Lo yoga appartiene alla sezione indiana, con la sua storia, la filologia dei nomi e gli studi teorici di biomeccanica. Lo stesso criterio vale per entrambe le lingue, compresi dati, titoli, immagini, testi alternativi, metadati e materiali scaricabili.

- Una tradizione entra nell’indice quando esiste il suo simbolo, e diviene un collegamento quando ha almeno un racconto o un saggio (`aperta` in `js/contenuti/tradizioni.mjs`). Fino ad allora è annunciata come «in preparazione», nel menu e nella pagina iniziale.
- Una somiglianza fra tradizioni è esposta insieme alle differenze. Eredità comune, trasmissione e origine indipendente sono ipotesi distinte, e di ciascuna si indicano gli argomenti e i documenti.
- Ogni voce contiene il nome, una glossa lessicale e gli eventuali riferimenti. Una traduzione del composto resta una spiegazione linguistica. Sono esclusi descrizioni esecutive, dimostrazioni, progressioni, livelli, indicazioni respiratorie, tempi, varianti operative, consigli sanitari e soglie di sicurezza.
- Separare le datazioni dei testi da quelle dei nomi. Indicare quando la fonte cita solo un nome o una forma diversa. L’assenza di riferimenti nel corpus non prova l’assenza storica.
- I racconti riportano i passi e le versioni consultate.
- Per la biomeccanica distinguere popolazione, protocollo, grandezza, unità e statistica. I dati aggregati sono risultati teorici archiviati. Non pubblicare coordinate corporee, schemi da imitare o simulazioni personalizzate.

## Dialoghi tra pensiero indiano e scienze moderne

I nove saggi in `js/contenuti/dialoghi.mjs` presentano il passo originale in sanscrito o pāli, la traduzione, il contesto, il confronto e le fonti.

## Racconti

`js/contenuti/racconti/indice.mjs` elenca tutti i racconti con ciclo, opere, personaggi ricorrenti e racconti vicini. I trenta legati a una voce del lessico conservano il testo in `js/contenuti/miti/`. Gli altri hanno il testo in `js/racconti/<ciclo>.mjs`, caricato all’apertura della pagina, e la traduzione in `lingue/en/racconti/<ciclo>.json`.

Per aggiungere un racconto:

1. rileggere il passo nella fonte e annotarne luogo ed edizione. Le edizioni sono in `opere.mjs`;
2. scrivere racconto, versioni, personaggi e luoghi nel file del ciclo. Il testo è una nuova narrazione, senza frasi riprese dalle traduzioni consultate;
3. aggiungere la voce all’indice. Un personaggio entra in `personaggi.mjs` quando compare in almeno due racconti;
4. se il ciclo è nuovo, dichiararlo in `cicli.mjs` con la sua tradizione e aggiungerne il file di testi a `js/pagine/racconti.mjs`;
5. eseguire `node tools/parole.mjs --scrivi`, tradurre, rileggere l’inglese come testo autonomo.

### I racconti in capitoli

La misura di un racconto narrato per intero è di almeno 5.000 parole, e cresce con la fonte: una storia lunga il doppio ne richiede 10.000. Gli episodi vicini, dei quali i testi conservano poche righe, si riuniscono in un solo racconto, in modo che ogni pagina abbia un luogo preciso.

- Il testo è in `js/racconti/lunghi/<id>.mjs`, la traduzione in `lingue/en/racconti/lunghi/<id>.json`. Nell’indice la voce ha `lungo: true`, e `accoglie` elenca gli identificatori dei racconti brevi che vi sono confluiti: i loro vecchi indirizzi vi conducono.
- Ogni capitolo ha un titolo, da tre a sette capoversi e, dove occorre, le sue tavole.
- La nota sulle fonti dice da quale opera proviene ciascuna parte e dove le fonti discordano.

### Le tavole

Ogni racconto ha almeno tre o quattro tavole. Una tavola coglie un solo istante, con i protagonisti grandi e in primo piano e il mondo intorno a loro: non porta scritte, e sotto ha un titolo breve e un periodo che ne aggiunge un particolare. Le figure umane sono tornite, senza volto; morte, sangue e nudità si lasciano intendere.

- La scena è in TikZ, scritta in Lua: `tools/tavole/scene/<nome>.lua`. `ars.lua` contiene lo spazio isometrico e la luce, `fiaba.lua` le figure, gli animali, gli alberi, le case e il cielo, `ars.sty` i colori.
- `python3 tools/tavole/disegna.py <nome>` ne ricava `immagini/tavole/<nome>.svg`, nel quale i colori sono le variabili `--f-…` di `css/tema.css`, diverse nei due temi. Occorre LuaLaTeX.
- Nei dati la tavola è `{id, dopo, misura, titolo, testo}`; `dopo` è il numero del capoverso che la precede. `js/interfaccia/tavole.mjs` la mostra nella cornice delle figure degli altri siti Ars e la carica quando il lettore vi si avvicina.
- I tre materiali sono pietra, corallo e ghiaccio, con cinque toni ciascuno. Un disegno pesa meno di 140 KB. Una prova controlla colori, peso, didascalia e che ogni file sia usato una volta.

### La mappa dei miti

La pagina `#mappa` raccoglie tutti i miti trovati nelle opere consultate, anche quelli privi di un racconto esteso. I capitoli sono in `js/contenuti/mappa.mjs`, le voci in `js/mappa/<capitolo>.mjs`, le traduzioni in `lingue/en/mappa/<capitolo>.json`.

- Una voce ha titolo, testo e luoghi. Il testo narra l’episodio per intero in 60–110 parole e ne indica il senso. Nell’Oceano dei fiumi dei racconti bastano due o tre periodi.
- I luoghi usano le sigle di `OPERE_MAPPA`, con libro e capitolo: `M 3.186–188; ṚV 10.129`.
- Quando un mito riceve un racconto esteso, la sua voce ne riporta l’identificatore nel campo `esteso`. Titolo e testo propri si conservano solo se aggiungono qualcosa.
- Il numero delle voci di ciascun capitolo è dichiarato in `CAPITOLI`, e una prova lo confronta con i file.

## Saggi di filosofia

`js/contenuti/filosofia.mjs` elenca i saggi sulle filosofie dell’India, con titolo e sommario, nell’ordine della pagina della tradizione. Il testo, le fonti e le letture collegate sono in `js/filosofia/<id>.mjs`, caricato all’apertura della pagina, e la traduzione in `lingue/en/filosofia/<id>.json`. «Che cosa significa yoga?» rimane fra le lezioni, perché le pagine sullo yoga si aprono dopo le avvertenze.

- Un saggio tratta un solo problema, ne dichiara l’origine e fa parlare le scuole nell’ordine in cui si risposero.
- Ogni tesi attribuita a un autore porta il luogo del testo, riscontrato sull’originale o su una traduzione indicata fra le fonti.
- Il confronto con un filosofo europeo occupa un periodo o due, e dice dove cessa di valere.
- Per aggiungerne uno: voce nell’indice, file dei testi, riga in `js/pagine/filosofia.mjs`, traduzione.

## Prosa

Ogni genere di testo ha un modello. Se ne adotta il procedimento. Frasi, immagini e formule non vengono riprese.

### Miti e racconti: Roberto Calasso

_Le nozze di Cadmo e Armonia_, _K._, _L’ardore_ e _Ka_, alternati per variare l’andamento.

- Un testo comincia da una scena, da un oggetto o da un’affermazione.
- Periodi brevi e periodi ampi si alternano. La mediana è compresa fra 10 e 15 parole. Un periodo su cinque ne conta al più sei, uno su dodici supera le trenta.
- Prevale la coordinazione, e il nesso nasce dalla vicinanza dei fatti. Un particolare concreto tratto dalla fonte vale più di un aggettivo.
- Passato remoto e imperfetto per ciò che accade, presente per ciò che il racconto significa.
- Le varianti hanno pari dignità, ciascuna attribuita alla propria opera.
- Un’osservazione generale è breve e giunge dopo i fatti. Morali e riepiloghi finali sono esclusi.

### Andamento dei racconti lunghi: Thomas Bulfinch

_Bulfinch’s Mythology_, soprattutto per l’inglese.

- I fatti si succedono nell’ordine in cui accadono, e il lettore sa sempre dove si trova e chi parla.
- I personaggi parlano in discorso diretto, con battute brevi, e chi narra ne riferisce il gesto.
- Una spiegazione occupa un periodo, dopo l’episodio che la richiede.

### Descrizioni scientifiche: Douglas R. Hofstadter

_Gödel, Escher, Bach_.

- Si comincia da un caso che il lettore possa provare: un gioco, una domanda, un oggetto comune. La definizione giunge quando il caso l’ha resa necessaria, e distingue il senso tecnico da quello usuale.
- Si procede una regola alla volta, ciascuna con il proprio esempio, compreso quello sbagliato.
- Un’analogia dichiara le corrispondenze fra i due termini e il punto in cui cessa di valere.
- Il passaggio da un livello di descrizione a un altro è segnalato: si dice se si ragiona dentro il sistema o sul sistema.
- La mediana è di circa 20 parole. Un periodo su quattro ne supera trenta. Una domanda lasciata aperta riceve risposta più avanti, o si dice che non ne ha.

### Spiegazioni filosofiche: Giuseppe Tucci

_Storia della filosofia indiana_.

- Si comincia dal problema al quale una dottrina risponde, e se ne indicano le premesse nelle dottrine precedenti.
- Un termine tecnico compare la prima volta dopo la sua resa italiana, fra parentesi, nella lingua originale.
- Le scuole parlano l’una contro l’altra: tesi, obiezione, risposta, ciascuna con il nome di chi la sostiene e il luogo del testo.
- L’esempio classico della tradizione, la corda e il serpente, il vaso e l’argilla, è riferito e spiegato.
- Si distingue ciò che un autore afferma da ciò che i commentatori ne hanno tratto, e dalle interpretazioni moderne.
- Il periodo è ampio e subordinato. La mediana è di circa 30 parole, e la metà dei periodi la supera.

### Per tutti i testi

Sono esclusi antitesi di maniera, trattini d’inciso, terne ornamentali, tono promozionale o colloquiale e calchi da un’altra lingua.

## Dati e traduzioni

`tools/repertorio.txt` raccoglie chiavi e nomi. I primi tre gruppi sono usati nel grafico storico. Il quarto comprende gli altri termini. `tools/schede.txt` contiene chiave, glossa e fonti. Le sigle in `js/contenuti/lezioni.mjs` e i periodi in `js/contenuti/cronologia.mjs` devono restare coerenti. La classificazione usa il testo italiano anche nell’edizione inglese.

`dati/forze.json` conserva le sole frazioni di reazione, in ordine decrescente, e i moduli dei momenti normalizzati per peso e statura, nell’ordine dei nomi in `js/contenuti/forze.mjs`. La fonte è il modello statico originario del progetto. Il file è un insieme di risultati congelati. I dati pubblicati non permettono di ricostruire la geometria di partenza.

```sh
python3 tools/testi.py
node tools/parole.mjs --scrivi
python3 tools/pagine.py
npm run tutto
```

Dopo la raccolta delle stringhe, tradurre le nuove chiavi in `lingue/en/`. Il valore `true` indica una grafia invariata. Il generatore delle pagine usa `pagina.json`, `index.html` e `manifest.webmanifest`.

## Aspetto

L’aspetto è quello comune ai siti Ars e non viene modificato qui. I valori di `css/ars.css` e della prima parte di `css/tema.css` sono quelli di Ars Programmandi e di Ars Cyberspatii Custodiendi: fondo nero caldo, ciano per ciò che deve distinguersi, Chakra Petch per i titoli, IBM Plex per il testo e per le etichette, angoli vivi, menu a gruppi, sfondo esagonale. Un cambiamento nasce in quei siti e viene poi riportato qui. Fa eccezione la tinta: `--accent` e i colori che ne derivano sono il corallo che il tema «Forme e miti» ha nel sito dell’autore (`src/hues.css`), perché ogni sito Ars porta il colore del proprio tema. Se la tinta cambia là, si aggiornano `css/tema.css`, `css/ars.css`, `js/sfondo.js`, `tools/simboli.py` e il segno in `immagini/`.

I simboli delle tradizioni sono piccole scene isometriche, scritte da `tools/simboli.py` in `immagini/simboli.svg`. Il segno del sito è un serpente che si morde la coda intorno a un uovo, entro l’esagono comune agli altri siti.

## Architettura e sicurezza

`js/avvio.mjs` gestisce l’avvio e il recupero da errori. Le pagine sullo yoga e sugli āsana, riconosciute da `riguardaYoga` in `js/pagine/instradamento.mjs`, si aprono dopo l’accettazione delle avvertenze (`js/interfaccia/soglia.mjs`); tutte le altre sono libere. `js/vista.mjs` collega la navigazione alle pagine. Il nucleo gestisce i dati, i contenuti raccolgono le fonti e le pagine compongono nodi DOM. Il testo resta testo anche quando proviene dal campo di ricerca. Il browser carica le risorse del sito dalla stessa origine. Le fonti esterne si aprono solo su richiesta del lettore.

La pubblicazione genera una cartella dedicata con una sola versione di codice, risorse e dizionari. I controlli sul pacchetto verificano anche la sostituzione di una pubblicazione esistente.

## English editorial policy

The site brings together the myths and the philosophies of several traditions and compares them. Yoga belongs to the Indian section, with its history, the philology of its names and theoretical biomechanics. Apply the same scope to source data, translations, images, metadata and exports. Keep glosses linguistic. Exclude instructions, demonstrations, routines, timings, personal advice and safety thresholds. Distinguish model estimates from measured results.

Stories are told anew from the passages cited: scenes before comments, short and long sentences in alternation, variants of equal standing, no closing moral. Scientific descriptions start from a case the reader can try, reach the definition through it, and say where an analogy ends. Philosophical expositions start from the problem, give the original term beside its translation, and let the schools answer one another. A resemblance between traditions is set out together with the differences.
