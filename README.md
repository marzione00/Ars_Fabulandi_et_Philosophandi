# Ars Fabulandi et Philosophandi

[Edizione italiana](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/) · [English edition](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/en/) · [English README](README.en.md)

Mitologia e filosofia comparate, in italiano e in inglese. I miti sono narrati di nuovo a partire dalle fonti, ciascuno con le sue versioni e con i passi dai quali proviene. Le filosofie che ne discussero sono esposte accanto ai racconti.

| Tradizione                                                                           | Contenuto                                                                                                                                                                                   |
| ------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [Confronti](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/#confronti)  | Nove saggi che accostano un passo sanscrito o pāli a un problema delle scienze moderne                                                                                                      |
| [India](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/#india)          | Mappa di 979 miti e storie, duecentottantadue racconti estesi con le loro tavole, sei dei quali in capitoli (da ottomila a tredicimila parole), tredici saggi di filosofia, filologia, yoga |
| [Grecia e Roma](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/#grecia) | Sette racconti, da Esiodo ai miti di Platone                                                                                                                                                |
| Vicino Oriente antico, Cina, Giappone, Nord                                          | In preparazione                                                                                                                                                                             |

La sezione sullo yoga comprende un lessico di 222 voci, la cronologia di 213 nomi di āsana nelle fonti classificate e 30 casi di biomeccanica teorica, confrontati con la letteratura scientifica. Conserva soltanto valori aggregati e discute separatamente stime, misure e limiti. Il sito non fornisce istruzioni di pratica o valutazioni personali.

L’aspetto è quello degli altri siti Ars dello stesso autore.

## Sviluppo

Il sito statico non richiede librerie esterne in produzione. Per consultarlo in locale si può usare `python3 -m http.server 8000 --bind 127.0.0.1` e aprire [l’indirizzo locale](http://127.0.0.1:8000/).

Per riprodurre i controlli si usano Node.js 22, Python 3.13 e un ambiente virtuale.

```sh
npm ci --ignore-scripts
python -m pip install --require-hashes --only-binary :all: -r requirements-dev.txt
python -m playwright install chromium firefox
npm run tutto
ARS_BROWSER=firefox npm run test:browser
python3 tools/pubblica.py _sito
```

Il pacchetto contiene una sola versione. I collegamenti dismessi tornano all’indice. Il sito legge solo il tema e l’accettazione delle avvertenze. Non importa né cancella eventuali dati lasciati nel browser dalle edizioni precedenti.

[Guida editoriale e tecnica](docs/LINEE_GUIDA.md) · [Segnalazioni](SECURITY.md) · [Licenza](LICENSE.md) · [Crediti](NOTICE.md)
