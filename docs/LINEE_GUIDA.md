# Guida editoriale e tecnica

## Perimetro

Sono ammessi storia, filologia, mitologia, filosofia indiana e yogica e studi teorici di biomeccanica. Lo stesso criterio vale per entrambe le lingue, compresi dati, titoli, immagini, testi alternativi, metadati e materiali scaricabili.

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
4. se il ciclo è nuovo, dichiararlo in `cicli.mjs` e aggiungerne il file di testi a `js/pagine/racconti.mjs`;
5. eseguire `node tools/parole.mjs --scrivi`, tradurre, rileggere l’inglese come testo autonomo.

## Prosa

Il modello è la maniera di Roberto Calasso nelle _Nozze di Cadmo e Armonia_, in _K._ e nell’_Ardore_. Se ne adotta l’andamento. Frasi, immagini e formule sue non vengono riprese.

- Un testo comincia da una scena, da un oggetto o da un’affermazione.
- Periodi brevi e periodi ampi si alternano. La mediana di riferimento è di 14 o 15 parole. Un periodo su otto ne conta al più sei, uno su dieci supera le trenta.
- Prevale la coordinazione, e il nesso nasce dalla vicinanza dei fatti. Un particolare concreto tratto dalla fonte vale più di un aggettivo.
- Passato remoto e imperfetto per ciò che accade, presente per ciò che il racconto significa.
- Le varianti hanno pari dignità, ciascuna attribuita alla propria opera.
- Un’osservazione generale è breve e giunge dopo i fatti. Morali e riepiloghi finali sono esclusi.
- Sono esclusi antitesi di maniera, trattini d’inciso, terne ornamentali, tono promozionale o colloquiale e calchi da un’altra lingua.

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

## Architettura e sicurezza

`js/avvio.mjs` gestisce l’accesso e il recupero da errori. `js/vista.mjs` collega la navigazione alle pagine. Il nucleo gestisce i dati, i contenuti raccolgono le fonti e le pagine compongono nodi DOM. Il testo resta testo anche quando proviene dal campo di ricerca. Il browser carica le risorse del sito dalla stessa origine. Le fonti esterne si aprono solo su richiesta del lettore.

La pubblicazione genera una cartella dedicata con una sola versione di codice, risorse e dizionari. I controlli sul pacchetto verificano anche la sostituzione di una pubblicazione esistente.

## English editorial policy

The archive covers history, philology, mythology, Indian and yogic philosophy, and theoretical biomechanics. Apply the same scope to source data, translations, images, metadata and exports. Keep glosses linguistic. Exclude instructions, demonstrations, routines, timings, personal advice and safety thresholds. Distinguish model estimates from measured results.

The nine essays present the original Sanskrit or Pāli passage, its translation, context, comparison and references.

Stories are told anew from the passages cited: scenes before comments, short and long sentences in alternation, variants of equal standing, no closing moral.
