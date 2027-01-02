"""The plates of the tales: a scene of TikZ, written in Lua, becomes an SVG whose colours are those of the page.

    python3 tools/tavole/disegna.py mada-1 mada-2     tools/tavole/scene/<name>.lua -> immagini/tavole/<name>.svg

It needs LuaLaTeX with TikZ. The first line of a scene gives its size in points: -- 640 600.
"""

import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

QUI = Path(__file__).resolve().parent
SCENE, TAVOLE = QUI / 'scene', QUI.parents[1] / 'immagini/tavole'
K = 4  # units of the drawing to a point
TINTE = {
    tuple(int(esa[i : i + 2], 16) for i in (0, 2, 4)): nome
    for nome, esa in re.findall(r'\\arscolore\{(\w+)\}\{([0-9A-F]{6})\}', (QUI / 'ars.sty').read_text())
}


def tinta(canali):
    """The name of a colour of ars.sty, as a variable of css/tema.css."""
    c = tuple(round(float(x) * 255) for x in canali)
    vicina = min(TINTE, key=lambda n: sum(abs(a - b) for a, b in zip(n, c, strict=True)))
    assert sum(abs(a - b) for a, b in zip(vicina, c, strict=True)) <= 3, (c, vicina)
    return f'var(--f-{TINTE[vicina]})'


def lontani(a, b):
    """Whether two boxes (left, top, right, bottom) have nothing in common."""
    return a[2] < b[0] or b[2] < a[0] or a[3] < b[1] or b[3] < a[1]


def num(v):
    s = f'{v:.1f}'
    return s[:-2] if s.endswith('.0') else s


def scelti(p, soglia=0.11):
    """The points of a line without those that the eye cannot tell from it (Ramer, Douglas and Peucker)."""
    if len(p) < 3:
        return p
    (x0, y0), (x1, y1) = p[0], p[-1]
    dx, dy = x1 - x0, y1 - y0
    n = (dx * dx + dy * dy) ** 0.5
    distanze = [
        abs((x - x0) * dy - (y - y0) * dx) / n if n > 1e-9 else ((x - x0) ** 2 + (y - y0) ** 2) ** 0.5
        for x, y in p[1:-1]
    ]
    m = max(distanze)
    if m <= soglia:
        return [p[0], p[-1]]
    k = distanze.index(m) + 1
    return scelti(p[: k + 1], soglia)[:-1] + scelti(p[k:], soglia)


def sfoltisci(d):
    if 'C' in d:
        return re.sub(r'M[^MLCZ]*(?=M|$)', '', d)
    r = ''
    for tratto in re.findall(r'M[^M]*', d):
        chiuso = tratto.endswith('Z')
        v = [float(x) for x in re.findall(r'-?\d+\.?\d*', tratto)]
        p = list(zip(v[::2], v[1::2], strict=True))
        if len(p) < 2:
            continue
        if chiuso and len(p) > 3:
            k = max(range(len(p)), key=lambda i: (p[i][0] - p[0][0]) ** 2 + (p[i][1] - p[0][1]) ** 2)
            p = scelti(p[: k + 1])[:-1] + scelti(p[k:] + [p[0]])[:-1]
            if len(p) < 3:
                continue
        else:
            p = scelti(p)
        r += 'M' + 'L'.join(f'{num(x)} {num(y)}' for x, y in p) + ('Z' if chiuso else '')
    return r


def corto(d):
    """Whole numbers, and only the steps from one point to the next."""
    r = []
    x = y = x0 = y0 = 0
    for c, a in re.findall(r'([MLCZ])([^MLCZ]*)', sfoltisci(d)):
        n = [round(float(v) * K) for v in a.split()]
        if c == 'Z':
            r.append('z')
            x, y = x0, y0
        elif c == 'M':
            r.append(f'M{n[0]} {n[1]}')
            x, y = x0, y0 = n
        else:
            passi = ' '.join(str(v - (x, y)[i % 2]) for i, v in enumerate(n))
            s = c.lower()
            if r and r[-1][0] == s:
                r[-1] += ' ' + passi
            else:
                r.append(s + passi)
            x, y = n[-2:]
    return ''.join(r).replace(' -', '-')


def converti(pdf):
    """Reads the drawing operators of an uncompressed PDF page."""
    raw = pdf.read_bytes()
    box = [float(v) for v in re.search(rb'/MediaBox\s*\[([^\]]+)\]', raw)[1].split()]
    w, h = box[2] - box[0], box[3] - box[1]
    opachi = re.finditer(rb'/(pgf@ca[\d.]+)\s*<<\s*/ca\s+([\d.]+)', raw)
    opachi = {m[1].decode(): float(m[2]) for m in opachi}
    flussi = [m[1] for m in re.finditer(rb'stream\r?\n(.*?)endstream', raw, re.S)]
    flusso = max((f for f in flussi if b' cm' in f or b' m\n' in f), key=len).decode('latin1')
    t = [1, 0, 0, 1, 0, 0]
    s = {'f': (0, 0, 0), 's': (0, 0, 0), 'w': 1, 'd': '', 'o': 1}
    pila, tratti, a, p = [], [], [], ''

    def punto(x, y):
        return f'{num(t[0] * x + t[2] * y + t[4])} {num(h - (t[1] * x + t[3] * y + t[5]))}'

    def dipingi(pieno, linea):
        if not p:
            return
        veste = {'fill': tinta(s['f']) if pieno else 'none'}
        if linea:
            veste |= {'stroke': tinta(s['s']), 'stroke-width': num(s['w'] * K)}
            if s['d']:
                veste['stroke-dasharray'] = s['d']
        if s['o'] < 1:
            veste['opacity'] = f'{s["o"]:g}'
        v = [float(x) for x in re.findall(r'-?\d+\.?\d*', p)]
        orlo = (min(v[::2]), min(v[1::2]), max(v[::2]), max(v[1::2]))
        # Consecutive paths in the same dress become one, unless they let what is below show through; filled shapes
        # that overlap stay apart, or a hole could open where they meet.
        unibili = tratti and tratti[-1][0] == veste and 'opacity' not in veste
        if unibili and (not pieno or all(lontani(orlo, c) for c in tratti[-1][2])):
            tratti[-1][1] += p
            tratti[-1][2].append(orlo)
        else:
            tratti.append([veste, p, [orlo]])

    for o in re.findall(r'/[^\s/\[\]<>()]+|\[[^\]]*\]|[-+]?\d*\.?\d+|[A-Za-z*]+|\((?:\\.|[^)])*\)', flusso):
        if re.fullmatch(r'[-+]?\d*\.?\d+', o):
            a.append(float(o))
            continue
        if o[0] in '/[(':
            a.append(o)
            continue
        match o:
            case 'q':
                pila.append((t[:], dict(s)))
            case 'Q':
                t, s = pila.pop()
            case 'cm':
                m = a[-6:]
                t = [
                    *(m[i] * t[j] + m[i + 1] * t[j + 2] for i in (0, 2) for j in (0, 1)),
                    *(m[4] * t[j] + m[5] * t[j + 2] + t[j + 4] for j in (0, 1)),
                ]
            case 'm':
                p += 'M' + punto(*a[-2:])
            case 'l':
                p += 'L' + punto(*a[-2:])
            case 'c':
                p += 'C' + ' '.join(punto(*a[i : i + 2]) for i in (-6, -4)) + ' ' + punto(*a[-2:])
            case 'h':
                p += 'Z'
            case 're':
                x, y, l, b = a[-4:]
                p += f'M{punto(x, y)}L{punto(x + l, y)}L{punto(x + l, y + b)}L{punto(x, y + b)}Z'
            case 'f' | 'f*' | 'S' | 'B' | 'B*' | 'n':
                if o != 'n':
                    dipingi(o[0] in 'fB', o[0] in 'SB')
                p = ''
            case 'rg':
                s['f'] = tuple(a[-3:])
            case 'RG':
                s['s'] = tuple(a[-3:])
            case 'g':
                s['f'] = (a[-1],) * 3
            case 'G':
                s['s'] = (a[-1],) * 3
            case 'w':
                s['w'] = a[-1]
            case 'd':
                s['d'] = ' '.join(num(float(x) * K) for x in a[-2].strip('[]').split())
            case 'gs':
                s['o'] = opachi.get(a[-1][1:], s['o'])
        a = []
    forme = ''.join(
        f'<path d="{d}" ' + ' '.join(f'{k}="{v}"' for k, v in veste.items()) + '/>'
        for veste, d in ((v, corto(d)) for v, d, _ in tratti)
        if d
    )
    return w, h, f'<g stroke-linejoin="round" stroke-linecap="round">{forme}</g>'


def disegna(nome):
    scena = SCENE / f'{nome}.lua'
    w, h = re.match(r'-- (\d+) (\d+)', scena.read_text(encoding='utf8')).groups()
    with tempfile.TemporaryDirectory() as d:
        for f in (QUI / 'ars.lua', QUI / 'fiaba.lua', QUI / 'ars.sty', scena):
            shutil.copy(f, d)
        documento = rf'\begin{{scena}}{{{w}}}{{{h}}}\directlua{{dofile("{nome}.lua")}}\end{{scena}}'
        Path(d, 't.tex').write_text(
            rf'\documentclass{{article}}\usepackage{{ars}}\begin{{document}}{documento}\end{{document}}'
        )
        fatto = subprocess.run(
            ['lualatex', '-interaction=nonstopmode', '-halt-on-error', 't.tex'], cwd=d, capture_output=True, text=True
        )
        if fatto.returncode:
            raise SystemExit(f'{nome}: {fatto.stdout[-1500:]}')
        w, h, forme = converti(Path(d, 't.pdf'))
    TAVOLE.mkdir(exist_ok=True)
    cornice = f'viewBox="0 0 {num(w * K)} {num(h * K)}"'
    svg = f'<svg xmlns="http://www.w3.org/2000/svg"><symbol id="{nome}" {cornice}>{forme}</symbol></svg>\n'
    (TAVOLE / f'{nome}.svg').write_text(svg)
    print(nome, len(svg))


if __name__ == '__main__':
    for nome in sys.argv[1:]:
        disegna(nome)
