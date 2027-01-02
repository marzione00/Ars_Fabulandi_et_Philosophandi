# Ars Fabulandi et Philosophandi

[English edition](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/en/) · [Italian edition](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/) · [README italiano](README.md)

Comparative mythology and philosophy, in Italian and in English. The myths are told anew from the sources, each with its versions and with the passages it comes from. The philosophies that debated them are set out beside the tales.

| Tradition                                                                                 | Contents                                                                                                                                                                                                   |
| ----------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [Comparisons](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/en/#confronti)  | Nine essays that set a Sanskrit or Pāli passage beside a problem of the modern sciences                                                                                                                    |
| [India](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/en/#india)            | Map of 979 myths and stories, two hundred and eighty-two extended tales with their plates, six of them in chapters (from eight to thirteen thousand words), thirteen essays on philosophy, philology, yoga |
| [Greece and Rome](https://marzione00.github.io/Ars_Fabulandi_et_Philosophandi/en/#grecia) | Seven tales, from Hesiod to the myths of Plato                                                                                                                                                             |
| Ancient Near East, China, Japan, the North                                                | In preparation                                                                                                                                                                                             |

The section on yoga includes a lexicon of 222 entries, the chronology of 213 āsana names in the classified sources and 30 cases of theoretical biomechanics, compared with published research. It retains only aggregate values and discusses estimates, measurements and limitations separately. The site offers no practice instructions or individual assessments.

The look is that of the author’s other Ars sites.

## Development

The static site has no external runtime dependencies. Run `python3 -m http.server 8000 --bind 127.0.0.1` and open [the local site](http://127.0.0.1:8000/en/).

The checks use Node.js 22, Python 3.13 and a virtual environment.

```sh
npm ci --ignore-scripts
python -m pip install --require-hashes --only-binary :all: -r requirements-dev.txt
python -m playwright install chromium firefox
npm run tutto
ARS_BROWSER=firefox npm run test:browser
python3 tools/pubblica.py _sito
```

The deployment package includes a single version. Retired links return to the index. The site reads only the theme and the record of acceptance of the disclaimer. It neither imports nor deletes browser data from previous editions.

[Editorial and technical guide](docs/LINEE_GUIDA.md) · [Reporting issues](SECURITY.md) · [Licence](LICENSE) · [Credits](NOTICE.md)
