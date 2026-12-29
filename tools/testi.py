"""Builds dati/repertorio.json and dati/schede.json from repertorio.txt and schede.txt.
python3 tools/testi.py
python3 tools/testi.py --verifica    (writes nothing: checks that the JSON files are up to date)"""

import json
import sys

from percorsi import DATI, STRUMENTI, scrivi_json


def righe(f):
    for l in (STRUMENTI / f).open(encoding='utf8'):
        l = l.rstrip('\n')
        if l.strip() and l[0] != '#':
            yield l


def uguale(percorso, dati):
    assert json.loads(percorso.read_text(encoding='utf8')) == dati, f'{percorso.name}: python3 tools/testi.py'


def scrivi(scrivi_json=scrivi_json):
    fams, asana, cards = [], [], {}
    for row in righe('repertorio.txt'):
        if row.startswith('[') and row.endswith(']'):
            fams.append(row[1:-1])
            continue
        key, name = row.split('|')
        assert key and name and fams
        asana.append(dict(k=key, n=name, f=len(fams) - 1))
    keys = {a['k'] for a in asana}
    assert len(keys) == len(asana)
    for row in righe('schede.txt'):
        key, gloss, reference = row.split('|')
        assert key in keys and key not in cards and gloss
        cards[key] = dict(s=gloss, o=reference)
    assert keys == set(cards), keys - set(cards)
    for f, d in (('repertorio.json', dict(asana=asana)), ('schede.json', cards)):
        scrivi_json(DATI / f, d)
    print(len(asana), 'entries in', len(fams), 'families, with their cards')
    return asana


if __name__ == '__main__':
    scrivi(uguale if '--verifica' in sys.argv[1:] else scrivi_json)
