# Vinyāsa Vidyā

[Edizione italiana](https://marzione00.github.io/Vinyasa_Vidya/) · [English edition](https://marzione00.github.io/Vinyasa_Vidya/en/) · [English README](README.en.md)

Archivio bilingue dedicato alla storia, alla filologia, ai miti e alle filosofie dell’India e dello yoga. Il lessico raccoglie 222 voci. La cronologia confronta 213 nomi di āsana nelle fonti classificate. Trenta racconti distinguono i personaggi delle fonti dalle associazioni letterarie proposte dalla redazione.

La sezione di biomeccanica confronta 30 casi teorici con la letteratura scientifica. Conserva soltanto valori aggregati e discute separatamente stime, misure e limiti. L’archivio non fornisce istruzioni di pratica o valutazioni personali.

## Dialoghi tra pensiero indiano e scienze moderne

[Nove saggi](https://marzione00.github.io/Vinyasa_Vidya/#dialoghi) confrontano fonti in sanscrito e pāli con studi moderni. [Sei note critiche](https://marzione00.github.io/Vinyasa_Vidya/#dialoghi-limiti) esaminano i rischi di confondere i significati storici con grandezze fisiche o strutture anatomiche. La [revisione editoriale](docs/DIALOGHI.md) documenta anche le scelte sui 37 esperimenti dell’edizione precedente.

## Sviluppo

Il sito statico non richiede librerie esterne in produzione. Per consultarlo in locale si può usare `python3 -m http.server 8000 --bind 127.0.0.1` e aprire [l’indirizzo locale](http://127.0.0.1:8000/).

Per riprodurre i controlli si usano Node.js 22, Python 3.13 e un ambiente virtuale.

```sh
npm ci --ignore-scripts
python -m pip install --require-hashes --only-binary :all: -r requirements-dev.txt
python -m playwright install chromium firefox
npm run tutto
VINYASA_BROWSER=firefox npm run test:browser
python3 tools/pubblica.py _sito
```

Il pacchetto contiene una sola versione. I collegamenti dismessi tornano all’indice. Il sito legge solo il tema e la conferma di lettura. Non importa né cancella eventuali dati lasciati nel browser dalle edizioni precedenti.

[Guida editoriale e tecnica](docs/LINEE_GUIDA.md) · [Segnalazioni](SECURITY.md) · [Licenza](LICENSE.md) · [Crediti](NOTICE.md)
