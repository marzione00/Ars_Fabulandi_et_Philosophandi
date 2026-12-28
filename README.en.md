# Vinyāsa Vidyā

The site interprets a sequence of āsanas as motion, molecule, proof and message, and makes it possible to compose it with the figures and to print it as a PDF. The sequences are an object of study: the site neither proposes nor recommends that they be performed. It works in the browser on computers, tablets and phones, without accounts and without a server.

Site: <https://marzione00.github.io/Vinyasa_Vidya/en/> · in Italian: <https://marzione00.github.io/Vinyasa_Vidya/> · [README in italiano](README.md)

_Vinyāsa_ is ordered arrangement, _vidyā_ the knowledge of an art. Author: Marzio De Corato, 2026. Licence: [CC BY-NC-SA 4.0](LICENSE.md), non-commercial.

## Contents

- **Readings.** Each of the twelve sequences examined is set beside an idea from physics, chemistry, mathematics or computer science. The page presents the foundation of the comparison, its limits and the elements to examine, and judges it exact, partial or a mere image. The same four readings apply to any sequence open in the composer.
- **Proofs and algorithms.** Thirty-seven pages for the general reader, each with a problem, an experiment, the proof carried out in full, the sources and the connection with a sequence.
- **Repertoire.** 222 entries in thirteen families, all drawn from the same model of the body, with study cards and, for 61 āsanas, the numbered movements for entering and leaving.
- **Forces.** For thirty āsanas, weights, reactions of the ground and moments at the joints, calculated in static conditions and compared with published measurements and teaching descriptions.
- **Myths.** Thirty stories: twenty-three for the thirty-nine postures named after a god, a seer or a fabulous creature, seven for the fifteen that take their name from an animal, an object or the moon, drawn from the ancient texts with the reference to the passage and the history of the name beside the posture.
- **Disclaimer.** Access to the pages is subject to the reading and acceptance of the disclaimer, which states the theoretical nature of the calculations and the absence of prescriptive value.
- **Lessons, texts and sources.** Fourteen lessons, a guide to the works on which the site is based.
- **Composer.** Parts, repetitions, breaths, sides and notes; balance of the sequence; vector PDF in four formats; LaTeX source; playback of the figures.

The pairing rule, the reading of preparations as premises and the twelve comparisons are choices of this site and have no counterpart in the literature.

## Development

```
npm ci --ignore-scripts
pip install --require-hashes -r requirements-dev.txt
python3 -m playwright install chromium
npm run avvia     # http://localhost:8000/en/
npm run tutto     # every check
```

The site has no build step and no dependencies in production. The [guidelines](docs/LINEE_GUIDA.md), in Italian, set out the structure, the quality of the code, the rules for the figures, languages, compatibility, security and publication. Vulnerabilities are reported as described in [SECURITY.md](SECURITY.md).
