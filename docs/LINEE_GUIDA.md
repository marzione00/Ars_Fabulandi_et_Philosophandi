# Guida editoriale e tecnica

## Perimetro

Sono ammessi storia, filologia, mitologia, filosofia indiana e yogica e studi teorici di biomeccanica. Lo stesso criterio vale per entrambe le lingue, compresi dati, titoli, immagini, testi alternativi, metadati e materiali scaricabili.

- Ogni voce contiene il nome, una glossa lessicale e gli eventuali riferimenti. Una traduzione del composto resta una spiegazione linguistica. Sono esclusi descrizioni esecutive, dimostrazioni, progressioni, livelli, indicazioni respiratorie, tempi, varianti operative, consigli sanitari e soglie di sicurezza.
- Separare le datazioni dei testi da quelle dei nomi. Indicare quando la fonte cita solo un nome o una forma diversa. L’assenza di riferimenti nel corpus non prova l’assenza storica.
- Nei racconti distinguere il passo, la versione consultata e l’interpretazione editoriale. Una corrispondenza iconografica può essere ipotetica.
- Per la biomeccanica distinguere popolazione, protocollo, grandezza, unità e statistica. I dati aggregati sono risultati teorici archiviati. Non pubblicare coordinate corporee, schemi da imitare o simulazioni personalizzate.

## Dialoghi tra pensiero indiano e scienze moderne

I dialoghi fanno parte della storia delle idee. Ogni saggio in `js/contenuti/dialoghi.mjs` presenta un passo identificabile in lingua originale, una breve traduzione redazionale, il suo contesto, la domanda scientifica, un esempio, i limiti e le fonti. La prima fonte è quella a cui rimanda la citazione. Il testo in pāli conserva la sua lingua. La classificazione editoriale distingue storia degli studi, modello, analogia e metafora.

Una somiglianza fra due formulazioni non prova che una abbia influenzato l’altra. Specificare il percorso documentato prima di parlare di trasmissione. Le note critiche esaminano separatamente gli accostamenti che potrebbero essere letti come equivalenze. Il [registro della revisione](DIALOGHI.md) riguarda anche i contenuti ritirati.

## Dati e traduzioni

`tools/repertorio.txt` raccoglie chiavi e nomi. I primi tre gruppi sono usati nel grafico storico. Il quarto comprende gli altri termini. `tools/schede.txt` contiene chiave, glossa e fonti. Le sigle in `js/contenuti/lezioni.mjs` e i periodi in `js/contenuti/cronologia.mjs` devono restare coerenti. La classificazione usa il testo italiano anche nell’edizione inglese.

`dati/forze.json` conserva le sole frazioni di reazione, in ordine decrescente, e i moduli dei momenti normalizzati per peso e statura, nell’ordine dei nomi in `js/contenuti/forze.mjs`. La fonte è il modello statico originario del progetto. Il file è un insieme di risultati congelati. I dati pubblicati non permettono di ricostruire la geometria di partenza.

```sh
python3 tools/testi.py
node tools/parole.mjs --scrivi
python3 tools/pagine.py
npm run tutto
```

Dopo la raccolta delle stringhe, tradurre le nuove chiavi in `lingue/en/`. Il valore `true` indica una grafia invariata. Il generatore delle pagine usa `pagina.json`, `index.html` e `manifest.webmanifest`. Dopo ogni modifica rivedere entrambe le lingue. I controlli lessicali automatici integrano la revisione umana.

## Architettura e sicurezza

`js/avvio.mjs` gestisce l’accesso e il recupero da errori. `js/vista.mjs` collega la navigazione alle pagine. Il nucleo gestisce i dati, i contenuti raccolgono le fonti e le pagine compongono nodi DOM. Il testo resta testo anche quando proviene dal campo di ricerca. Il browser carica le risorse del sito dalla stessa origine. Le fonti esterne si aprono solo su richiesta del lettore.

La pubblicazione genera una cartella dedicata con una sola versione di codice, risorse e dizionari. Non copiare file da revisioni precedenti. I controlli sul pacchetto verificano anche la sostituzione di una pubblicazione esistente.

## English editorial policy

The archive covers history, philology, mythology, Indian and yogic philosophy, and theoretical biomechanics. Apply the same scope to source data, translations, images, metadata and exports. Keep glosses linguistic. Exclude instructions, demonstrations, routines, timings, personal advice and safety thresholds. Distinguish textual evidence from editorial associations, and model estimates from measured results. Review both languages after regenerating the files. Automated checks supplement editorial review.

Each dialogue starts from a passage in its original language and identifies the work and location, editorial translation, context, scientific question, example, limits and references. The first source must support the passage. Distinguish documented scholarship, editorial models, analogies and metaphors. Claims of transmission require evidence beyond similarity. See the [editorial review](DIALOGHI.md).
