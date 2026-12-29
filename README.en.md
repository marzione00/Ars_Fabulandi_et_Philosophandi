# Vinyāsa Vidyā

[English edition](https://marzione00.github.io/Vinyasa_Vidya/en/) · [Italian edition](https://marzione00.github.io/Vinyasa_Vidya/) · [README italiano](README.md)

A bilingual archive of Indian and yogic history, philology, mythology and philosophy. Its lexicon contains 222 entries. The chronology compares 213 āsana names across the classified sources. Thirty stories distinguish the characters in the sources from literary associations proposed by the editors.

The biomechanics section compares 30 theoretical cases with published research. It retains only aggregate values and discusses estimates, measurements and limitations separately. The archive offers no practice instructions or individual assessments.

## Dialogues between Indian thought and modern science

[Nine essays](https://marzione00.github.io/Vinyasa_Vidya/en/#dialoghi) compare Sanskrit and Pāli sources with modern scholarship. [Six critical notes](https://marzione00.github.io/Vinyasa_Vidya/en/#dialoghi-limiti) examine the risks of conflating historical meanings with physical quantities or anatomical structures. The [editorial review](docs/DIALOGHI.md) also documents decisions on all 37 experiments from the previous edition.

## Development

The static site has no external runtime dependencies. Run `python3 -m http.server 8000 --bind 127.0.0.1` and open [the local site](http://127.0.0.1:8000/en/).

The checks use Node.js 22, Python 3.13 and a virtual environment.

```sh
npm ci --ignore-scripts
python -m pip install --require-hashes --only-binary :all: -r requirements-dev.txt
python -m playwright install chromium firefox
npm run tutto
VINYASA_BROWSER=firefox npm run test:browser
python3 tools/pubblica.py _sito
```

The deployment package includes a single version. Retired links return to the index. The site reads only the theme and acknowledgement. It neither imports nor deletes browser data from previous editions.

[Editorial and technical guide](docs/LINEE_GUIDA.md) · [Reporting issues](SECURITY.md) · [Licence](LICENSE) · [Credits](NOTICE.md)
