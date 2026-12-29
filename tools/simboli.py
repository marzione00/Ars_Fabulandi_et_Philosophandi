"""Draws immagini/simboli.svg: python3 tools/simboli.py

One symbol for each tradition, in the manner of the other Ars sites: a small isometric scene in a square of 64, where x
goes down to the right, y down to the left, z up. The method is that of tools/symbols.py of Ars Cyberspatii Custodiendi.
"""

import re
from math import cos, pi, sin, sqrt
from pathlib import Path

DARK, LOW, MID, HIGH, ICE = '#1a110f', '#3c221c', '#794438', '#c7715f', '#4fb3c6'
C, S = sqrt(3) / 2, 0.5


class Scene:
    def __init__(self, centre=(32, 34)):
        self.c, self.out = centre, []

    def at(self, x, y, z=0):
        return (self.c[0] + (x - y) * C, self.c[1] + (x + y) * S - z)

    def path(self, points, close=True, fill='none', **more):
        d = 'M' + 'L'.join(f'{x:.1f} {y:.1f}' for x, y in (self.at(*p) for p in points)) + ('Z' if close else '')
        extra = ''.join(f' {k.replace("_", "-")}="{v}"' for k, v in more.items())
        self.out.append(f'<path d="{d}"' + (f' fill="{fill}"' if fill != 'none' else '') + extra + '/>')

    def line(self, *points, **more):
        self.path(points, close=False, **more)

    def box(self, x, y, z, w, d, h, top=MID, left=DARK, right=LOW):
        self.path([(x, y + d, z), (x + w, y + d, z), (x + w, y + d, z + h), (x, y + d, z + h)], fill=left)
        self.path([(x + w, y, z), (x + w, y + d, z), (x + w, y + d, z + h), (x + w, y, z + h)], fill=right)
        self.path([(x, y, z + h), (x + w, y, z + h), (x + w, y + d, z + h), (x, y + d, z + h)], fill=top)

    def ring(self, x, y, z, r, plane='xy', fill='none', **more):
        pts = []
        for i in range(37):
            u, v = r * cos(2 * pi * i / 36), r * sin(2 * pi * i / 36)
            pts.append({'xy': (x + u, y + v, z), 'xz': (x + u, y, z + v), 'yz': (x, y + u, z + v)}[plane])
        self.path(pts, fill=fill, **more)


def confronti():
    s = Scene(centre=(32, 40))
    # Two steles on their bases, and the slab that rests on both.
    for y in (-20, 8):
        s.box(-12, y, -4, 24, 12, 4, top=LOW)
        s.box(-7, y + 2, 0, 14, 8, 22, top=HIGH)
    s.box(-9, -21, 22, 18, 42, 5, top=ICE)
    return s


def india():
    s = Scene(centre=(32, 42))
    # The altar of bricks, layer upon layer, and the fire.
    for k, (r, top) in enumerate(((22, LOW), (16, MID), (10, HIGH))):
        s.box(-r, -r, 6 * k - 6, 2 * r, 2 * r, 6, top=top)
        for t in range(-r + 11, r, 11):
            s.line((t, r, 6 * k - 6), (t, r, 6 * k))
            s.line((r, t, 6 * k - 6), (r, t, 6 * k))
    s.path([(-5, 5, 12), (5, 5, 12), (0, 0, 30)], fill=ICE)
    s.path([(5, 5, 12), (5, -5, 12), (0, 0, 30)], fill='#2f7f90')
    return s


def grecia():
    s = Scene(centre=(32, 42))
    # A temple: steps, columns, architrave and roof, with the god inside.
    s.box(-22, -15, -7, 44, 30, 3, top=LOW)
    s.box(-20, -13, -4, 40, 26, 3, top=MID)
    s.box(-4, -4, -1, 8, 8, 14, top=ICE)
    for x in (-18, -7, 4, 15):
        s.box(x, 9, -1, 3, 3, 18, top=HIGH)
    for y in (-11, -1):
        s.box(15, y, -1, 3, 3, 18, top=HIGH)
    s.box(-20, -13, 17, 40, 26, 3, top=HIGH)
    s.path([(-20, 13, 20), (20, 13, 20), (20, 0, 30), (-20, 0, 30)], fill=MID)
    s.path([(20, 13, 20), (20, -13, 20), (20, 0, 30)], fill=LOW)
    return s


def nord():
    s = Scene(centre=(32, 44))
    # A standing stone with its runes.
    s.box(-14, -18, -5, 28, 36, 5, top=LOW)
    s.path([(3, 12, 0), (3, 12, 30), (3, 6, 38), (3, -6, 38), (3, -12, 30), (-4, -12, 30), (-4, -12, 0)], fill=DARK)
    s.path([(-4, 12, 0), (3, 12, 0), (3, 12, 30), (-4, 12, 30)], fill=DARK)
    s.path([(-4, 12, 30), (3, 12, 30), (3, 6, 38), (-4, 6, 38)], fill=MID)
    s.path([(-4, 6, 38), (3, 6, 38), (3, -6, 38), (-4, -6, 38)], fill=HIGH)
    s.path([(3, 12, 0), (3, 12, 30), (3, 6, 38), (3, -6, 38), (3, -12, 30), (3, -12, 0)], fill=LOW)
    w = {'stroke': ICE, 'stroke_width': '2.2'}
    s.line((3, 6, 8), (3, 6, 28), **w)
    s.line((3, 6, 27), (3, 1, 23), **w)
    s.line((3, 6, 20), (3, 1, 16), **w)
    s.line((3, -4, 8), (3, -4, 28), **w)
    s.line((3, -4, 28), (3, -9, 23), (3, -4, 18), **w)
    return s


def cina():
    s = Scene(centre=(32, 40))
    # Slips of bamboo tied into a book, half open.
    for i in range(7):
        s.box(-22 + 6 * i, -17, -3, 5, 34, 3, top=ICE if i == 3 else HIGH if i % 2 else MID)
    for y in (-9, 9):
        s.line(*[(-22 + 6 * i + d, y, 0.6) for i in range(7) for d in (0, 5)], stroke_width='2')
    s.ring(24, -17, 6, 6, plane='xz', fill=DARK)
    s.path([(24, -17, 12), (24, 17, 12), (29.5, 17, 8), (29.5, -17, 8)], fill=HIGH)
    s.path([(29.5, -17, 8), (29.5, 17, 8), (29.5, 17, 3), (29.5, -17, 3)], fill=LOW)
    s.ring(24, 17, 6, 6, plane='xz', fill=LOW)
    s.ring(24, 17, 6, 2.6, plane='xz')
    return s


def giappone():
    s = Scene(centre=(32, 46))
    # The gate before a shrine.
    s.box(-10, -24, -5, 20, 48, 3, top=LOW)
    s.box(-2, -16, -2, 4, 4, 30, top=MID)
    s.box(-2, -20, 17, 4, 40, 3, top=MID)
    s.box(-2, 12, -2, 4, 4, 30, top=MID)
    s.box(-2, -2, 20, 4, 4, 8, top=ICE)
    s.box(-3, -25, 28, 6, 50, 4, top=HIGH)
    return s


def oriente():
    s = Scene(centre=(32, 42))
    # A tablet of clay with its wedges.
    s.box(-15, -19, -6, 30, 38, 7, top=MID)
    for i, riga in enumerate(((0, 1, 2, 3), (0, 1, 3), (0, 2, 3), (1, 2))):
        x = -10 + 6.4 * i
        for j in riga:
            y = 13 - 8.4 * j
            fill = ICE if i == 1 else HIGH
            s.path([(x - 1.8, y + 2.6, 1), (x + 1.8, y + 2.6, 1), (x, y - 3.6, 1)], fill=fill)
    return s


def frame(drawn):
    """The smallest square that holds the whole drawing, never smaller than 56."""
    xs, ys = [], []
    for piece in drawn:
        path = re.search(r' d="([^"]*)"', piece).group(1)
        points = [(float(a), float(b)) for a, b in re.findall(r'(-?[\d.]+) (-?[\d.]+)', path)]
        xs += [x for x, _ in points]
        ys += [y for _, y in points]
    side = max(max(xs) - min(xs), max(ys) - min(ys), 50) + 6
    return f'{(min(xs) + max(xs) - side) / 2:.1f} {(min(ys) + max(ys) - side) / 2:.1f} {side:.1f} {side:.1f}'


if __name__ == '__main__':
    out = ['<!-- Symbols of Ars Fabulandi et Philosophandi, CC BY-NC-SA 4.0. Written by tools/simboli.py. -->']
    out.append('<svg xmlns="http://www.w3.org/2000/svg">')
    for draw in (confronti, india, grecia, nord, cina, giappone, oriente):
        drawn = draw().out
        out.append(
            f'<symbol id="{draw.__name__}" viewBox="{frame(drawn)}"><g fill="none" stroke="currentColor" '
            f'stroke-width="1.3" stroke-linejoin="round" stroke-linecap="round">{"".join(drawn)}</g></symbol>'
        )
    out.append('</svg>\n')
    (Path(__file__).resolve().parent.parent / 'immagini/simboli.svg').write_text('\n'.join(out), encoding='utf8')
