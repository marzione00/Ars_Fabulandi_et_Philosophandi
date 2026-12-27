"""Weights, reactions of the ground and moments at the joints of some poses held still: dati/forze.json.
  python3 tools/glifi/forze.py        -v lists the values
The body is a chain of rigid segments, each with its weight in its own centre of mass (Winter, chapters 4 and 5). Only
vertical forces are considered. Lengths are in hundredths of the standing height, forces in fractions of body weight,
moments in fractions of weight times height, so that the page can show them for any person.

Every pose declares its supports. A foot, or a pair of hands side by side, is one support: the ground pushes on the
vertical of the centre of mass, which must fall within it. With two supports the share of each follows from the
position of the centre of pressure, taken at the middle of the area of contact; the range is the one found by moving it
from one end to the other of both areas."""

import sys
from pathlib import Path
import numpy as np
import pose as C
from meccanica import MASSE, baricentro, suolo
from shapely.geometry import MultiPoint, Point

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from percorsi import DATI, scrivi_json

LATI = 'LR'
ORLO = 1  # half width of a sole or of a palm around the points of contact, a little less than 2 cm
PIEDE, MANO = 'shank', 'farm'

# key: supports {name: parts}, joints whose moment is shown. A joint is left out when the hypotheses do not determine it: in
# wide stances and in the dog the feet and the hands also push horizontally on the ground, in the headstand head and
# forearms share the weight in a way that only a measure can tell.
POSE = {
    'tadasana': (dict(piedi=('shankL', 'shankR')), ()),
    'utkatasana': (dict(piedi=('shankL', 'shankR')), ('ancaR', 'ginocchioR')),
    'ardha-uttanasana': (dict(piedi=('shankL', 'shankR')), ('ancaR',)),
    'virabhadrasana-i': (dict(posteriore=('shankL',), anteriore=('shankR',)), ()),
    'virabhadrasana-ii': (dict(posteriore=('shankR',), anteriore=('shankL',)), ('spallaL',)),
    'viparita-virabhadrasana': (dict(posteriore=('shankR',), anteriore=('shankL',)), ()),
    'trikonasana': (dict(posteriore=('shankR',), anteriore=('shankL',)), ()),
    'parsvottanasana': (dict(posteriore=('shankL',), anteriore=('shankR',)), ()),
    'vrksasana': (dict(piede=('shankR',)), ('ancaR', 'cavigliaR')),
    'garudasana': (dict(piede=('shankR',)), ('cavigliaR',)),
    'utthita-hasta-padangusthasana': (dict(piede=('shankL',)), ('ancaL', 'cavigliaL')),
    'utthita-parsvasahita': (dict(piede=('shankR',)), ('ancaR', 'cavigliaR')),
    'natarajasana': (dict(piede=('shankR',)), ('ancaR', 'cavigliaR')),
    'virabhadrasana-iii': (dict(piede=('shankR',)), ('ancaR', 'ancaL', 'spallaR')),
    'ardha-chandrasana': (dict(piede=('shankL',), mano=('farmL',)), ('ancaR',)),
    'parivrtta-ardha-chandrasana': (dict(piede=('shankR',), mano=('farmR',)), ('ancaL',)),
    'navasana': (dict(bacino=('torso',)), ('ancaR',)),
    'urdhva-mukha-svanasana': (dict(piedi=('shankL', 'shankR'), mani=('farmL', 'farmR')), ('polsoR', 'spallaR')),
    'urdhva-dhanurasana': (dict(piedi=('shankL', 'shankR'), mani=('farmL', 'farmR')), ()),
    'purvottanasana': (dict(piedi=('shankL', 'shankR'), mani=('farmL', 'farmR')), ('polsoR', 'spallaR')),
    'phalakasana': (dict(piedi=('shankL', 'shankR'), mani=('farmL', 'farmR')), ('polsoR', 'gomitoR', 'spallaR')),
    'chaturanga-dandasana': (
        dict(piedi=('shankL', 'shankR'), mani=('farmL', 'farmR')),
        ('polsoR', 'gomitoR', 'spallaR'),
    ),
    'vasisthasana': (dict(piedi=('shankL', 'shankR'), mano=('farmL',)), ('polsoL', 'spallaL')),
    'bakasana': (dict(mani=('farmL', 'farmR')), ('polsoR', 'gomitoR')),
    'tittibhasana': (dict(mani=('farmL', 'farmR')), ('polsoR',)),
    'mayurasana': (dict(mani=('farmL', 'farmR')), ('polsoR',)),
    'adho-mukha-svanasana': (dict(piedi=('shankL', 'shankR'), mani=('farmL', 'farmR')), ()),
    'sirsasana': (dict(base=('head', 'farmL', 'farmR')), ()),
    'pincha-mayurasana': (dict(avambracci=('farmL', 'farmR')), ('spallaR',)),
    'adho-mukha-vrksasana': (dict(mani=('farmL', 'farmR')), ('polsoR',)),
}
CATENE = dict(
    caviglia=('piede',),
    ginocchio=('piede', 'gamba'),
    anca=('piede', 'gamba', 'coscia'),
    polso=('mano',),
    gomito=('mano', 'avambraccio'),
    spalla=('mano', 'avambraccio', 'braccio'),
)
GAMBA = ('caviglia', 'ginocchio', 'anca')


def segmenti(b):
    """Segments of the body: {name: (fraction of the weight, centre of mass)}."""
    o = {
        'tronco': (MASSE['tronco'], (b.pelvis + b.chest[0]) / 2),
        'testa': (MASSE['testa'], b.c7 + (b.crown - b.c7) * 0.55),
    }
    for q in LATI:
        h, k, a, s, e, w = articolazioni(b, q)
        o |= {
            'coscia' + q: (MASSE['coscia'], h + (k - h) * 0.433),
            'gamba' + q: (MASSE['gamba'], k + (a - k) * 0.433),
            'piede' + q: (MASSE['piede'], b.parts['shank' + q].chain[-2][0]),
            'braccio' + q: (MASSE['braccio'], s + (e - s) * 0.436),
            'avambraccio' + q: (MASSE['avambraccio'], e + (w - e) * 0.430),
            'mano' + q: (MASSE['mano'], b.parts['farm' + q].chain[-2][0]),
        }
    return o


def articolazioni(b, q):
    J = b.joint
    return b.H[q], J[q + 'K'], J[q + 'A'], J[q + 'S'], J[q + 'E'], J[q + 'W']


def contatto(b, parti):
    """Points of the parts that touch the ground, seen from above: (x, z)."""
    v = []
    for n in parti:
        p = [(q, q[1] - r) for h in b.parts[n].hulls for q, r in h]
        y = min(t for _, t in p)
        v += [(q[0], q[2]) for q, t in p if t < y + 1.6]
    return np.array(v)


def fuori(b, parti):
    """Distance of the vertical of the centre of mass from the area of support; 0 when it falls within it."""
    g = baricentro(b)
    return MultiPoint(contatto(b, parti)).convex_hull.buffer(ORLO).distance(Point(g[0], g[2]))


def ripartizione(b, appoggi):
    """Share of the weight on each support, its smallest and largest value, and the centre of pressure (x, z)."""
    g = baricentro(b)[[0, 2]]
    if len(appoggi) == 1:
        return {n: (1.0, 1.0, 1.0, g) for n in appoggi}
    (n1, p1), (n2, p2) = appoggi.items()
    a, c = contatto(b, p1), contatto(b, p2)
    mezzo = lambda v: (v.min(0) + v.max(0)) / 2
    m1, m2 = mezzo(a), mezzo(c)
    d = m2 - m1
    u = d / np.linalg.norm(d)
    quota = lambda x1, x2: (g @ u - x1) / (x2 - x1)
    s = quota(m1 @ u, m2 @ u)
    v = [quota(x1, x2) for x1 in ((a @ u).min(), (a @ u).max()) for x2 in ((c @ u).min(), (c @ u).max())]
    return {n1: (1 - s, 1 - max(v), 1 - min(v), m1), n2: (s, min(v), max(v), m2)}


def momento(b, nome, appoggi, quote):
    """Horizontal vector (x, z): sum of the vertical forces beyond the joint times their distance from it."""
    j, q = nome[:-1], nome[-1]
    h, k, a, s, e, w = articolazioni(b, q)
    centro = dict(anca=h, ginocchio=k, caviglia=a, spalla=s, gomito=e, polso=w)[j][[0, 2]]
    seg = segmenti(b)
    m = sum(-seg[n + q][0] * (seg[n + q][1][[0, 2]] - centro) for n in CATENE[j])
    arto = (PIEDE if j in GAMBA else MANO) + q
    for n, parti in appoggi.items():
        if arto in parti:
            p = quote[n][3]
            if len(parti) == 2:  # the two sides carry the same: this one pushes in its own plane
                qui, altro = (contatto(b, (x,)).mean(0) for x in (arto, next(x for x in parti if x != arto)))
                u = (qui - altro) / np.linalg.norm(qui - altro)
                p = p + u * ((qui - p) @ u)
            m = m + quote[n][0] / len(parti) * (p - centro)
    return m / 100


def scheda(k):
    """What the page needs, in the coordinates of the figure in dati/glifi.json (y upwards)."""
    appoggi, giunti = POSE[k]
    b, ordine, lontane = C.POSES[k][1]()
    if len(appoggi) == 1:
        assert fuori(b, *appoggi.values()) == 0, f'{k}: the vertical of the centre of mass falls outside the support'
    cx, y0, z = C.riquadro(*C.disegno(b, ordine, lontane))
    vista = lambda p: b.cam(p)[:2]
    pos = lambda p: [round(float(v), 1) for v in ((vista(p) - (cx, y0)) * z)]
    terra = lambda x, w: pos((x, suolo(b), w))[0]
    quote = ripartizione(b, appoggi)
    giunto = lambda n: dict(
        zip(('anca', 'ginocchio', 'caviglia', 'spalla', 'gomito', 'polso'), articolazioni(b, n[-1]), strict=True)
    )[n[:-1]]
    ossa = [(b.pelvis, b.chest[0]), (b.c7, b.crown)]
    for q in LATI:
        h, g, a, s, e, w = articolazioni(b, q)
        ossa += [(h, g), (g, a), (s, e), (e, w)]
    voci = []
    for n, parti in appoggi.items():
        s, lo, hi, p = quote[n]
        bordo = [terra(*c) for c in contatto(b, parti)]
        limiti = [round(float(min(1, max(0, v))), 4) for v in (s, lo, hi)]
        voci.append([n, *limiti, terra(*p), round(min(bordo) - ORLO * z, 1), round(max(bordo) + ORLO * z, 1)])
    return dict(
        g=pos(baricentro(b)),
        s=[[round(m, 4), *pos(p)] for m, p in segmenti(b).values()],
        o=[[*pos(p), *pos(r)] for p, r in ossa],
        a=voci,
        m=[[n[:-1], *pos(giunto(n)), round(float(np.hypot(*momento(b, n, appoggi, quote))), 4)] for n in giunti],
    )


if __name__ == '__main__':
    out = {k: scheda(k) for k in POSE}
    scrivi_json(DATI / 'forze.json', out)
    for k, v in out.items() if '-v' in sys.argv else ():
        print(k, *(f'{n} {s:.2f} [{lo:.2f} {hi:.2f}]' for n, s, lo, hi, *_ in v['a']))
        print(
            '   ',
            *(f'{n} {m * 70 * 9.80665 * 1.75:.0f} N m ({m * 9.80665 * 1.75:.2f} N m/kg)' for n, _, _, m in v['m']),
        )
    print(len(out), 'poses')
