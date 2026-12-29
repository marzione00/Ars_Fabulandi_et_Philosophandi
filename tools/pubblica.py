"""Build a single version of the bilingual site. Never re-publish archived content."""

import re
import shutil
import subprocess
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent
VERSIONATE = ['js', 'css', 'dati', 'caratteri', 'lingue']
FISSE = ['en', 'immagini', 'manifest.webmanifest', 'LICENSE', 'LICENSE.md', 'NOTICE.md']
PAGINE = ['index.html', 'en/index.html']


def git(*argomenti):
    return subprocess.run(['git', *argomenti], cwd=RADICE, capture_output=True, check=False)


def versione(commit):
    return f'v/{commit[:10]}'


def pubblica(uscita):
    uscita = Path(uscita).resolve()
    if uscita == RADICE or uscita in RADICE.parents or uscita in (RADICE / x for x in VERSIONATE + FISSE):
        raise ValueError(uscita)
    if uscita.exists():
        if any(uscita.iterdir()) and not ((uscita / 'v').is_dir() and (uscita / 'index.html').is_file()):
            raise ValueError(f'Not a site output directory: {uscita}')
        shutil.rmtree(uscita)
    uscita.mkdir(parents=True)
    attuale = versione(git('rev-parse', 'HEAD').stdout.decode().strip() or 'locale')
    for nome in VERSIONATE:
        shutil.copytree(
            RADICE / nome, uscita / attuale / nome, ignore=shutil.ignore_patterns('*.ttf', '.*', '__pycache__')
        )
    for nome in FISSE:
        (shutil.copytree if (RADICE / nome).is_dir() else shutil.copy)(RADICE / nome, uscita / nome)
    for nome in PAGINE:
        pagina = (RADICE / nome).read_text(encoding='utf8')
        pagina, n = re.subn(rf'(href|src)="((?:\.\./)*)({"|".join(VERSIONATE)})/', rf'\1="\2{attuale}/\3/', pagina)
        assert n >= 3, f'{nome} names no files to redirect'
        (uscita / nome).write_text(pagina, encoding='utf8')
    return attuale


if __name__ == '__main__':
    print(pubblica(sys.argv[1]))
