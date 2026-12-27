"""Mechanical quantities of every pose, from the same body as the drawings: dati/meccanica.json.
  python3 tools/glifi/meccanica.py
Masses and centres of the segments are those tabulated by Winter after Dempster, as fractions of body mass
and of the length of the segment. Lengths are in hundredths of the standing height.
  h  height of the centre of mass        c  curvature of the spine, in degrees (+ extension, - flexion)
  t  turn of the shoulders on the pelvis, in degrees (+ to the right)     i  1 if the head is below the pelvis"""

import math
import sys
from pathlib import Path
import numpy as np
from body import *
import pose as C
from shapely.geometry import MultiPoint, Point

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from percorsi import DATI, scrivi_json

MASSE = dict(
    testa=0.081, tronco=0.497, braccio=0.028, avambraccio=0.016, mano=0.006, coscia=0.100, gamba=0.0465, piede=0.0145
)
assert (
    abs(
        MASSE['testa']
        + MASSE['tronco']
        + 2 * sum(MASSE[k] for k in ('braccio', 'avambraccio', 'mano', 'coscia', 'gamba', 'piede'))
        - 1
    )
    < 1e-9
)


def baricentro(b, solo=None):
    """Centre of mass; with solo='R' the other side repeats this one (poses drawn in profile)."""
    c, u, l, f = b.chest
    m = [(MASSE['tronco'], (b.pelvis + c) / 2)]
    head = b.crown
    m.append((MASSE['testa'], b.c7 + (head - b.c7) * 0.55))
    for s in 'LR':
        q = solo or s
        J = b.joint
        h = b.H[q]
        k, a = J[q + 'K'], J[q + 'A']
        m += [
            (MASSE['coscia'], h + (k - h) * 0.433),
            (MASSE['gamba'], k + (a - k) * 0.433),
            (MASSE['piede'], b.parts['shank' + q].chain[-2][0]),
        ]
        sh, e, w = J[q + 'S'], J[q + 'E'], J[q + 'W']
        m += [
            (MASSE['braccio'], sh + (e - sh) * 0.436),
            (MASSE['avambraccio'], e + (w - e) * 0.430),
            (MASSE['mano'], b.parts['farm' + q].chain[-2][0]),
        ]
    return sum(k * p for k, p in m) / sum(k for k, _ in m)


def suolo(b):
    return min(p[1] - r for part in b.parts.values() for h in part.hulls for p, r in h)


# Poses to which the balance of a body held still does not apply, with the reason.
SENZA_EQUILIBRIO = {
    'nakrasana': 'the body leaps from the hands',
    'parsva-dhanurasana': 'drawn as seen from above: the body lies on its side',
    'supta-kurmasana': 'the back that bears the body is above the head, by the inclination of the view',
}
APPOGGIO, PIANTA = 2.8, 1.6  # how near the ground a part, and its points, must be to bear weight


def fuori_appoggio(b):
    """Distance of the vertical of the centre of mass from the area enclosed by the points of support; 0 when inside."""
    parti = [[(q, q[1] - r) for h in p.hulls for q, r in h] for p in b.parts.values()]
    terra = max(-3.5, min(t for v in parti for _, t in v))
    punti = []
    for v in parti:
        y = min(t for _, t in v)
        if y < terra + APPOGGIO:
            punti += [(q[0], q[2]) for q, t in v if t < max(y, terra) + PIANTA]
    x, _, z = baricentro(b)
    return MultiPoint(punti).convex_hull.distance(Point(x, z))


# What touches the ground, as the cards say: a plural asks for both sides, a singular for one at least.
CONTATTI = """
uttanasana piedi mani
adho-mukha-svanasana piedi mani
eka-pada-adho-mukha-svanasana piede mani
anjaneyasana ginocchio piede
virabhadrasana-i piedi
virabhadrasana-ii piedi
trikonasana piedi
parivrtta-trikonasana piedi mano
parsvakonasana piedi mano
parivrtta-parsvakonasana piedi mano
prasarita-padottanasana-a piedi mani
ardha-chandrasana piede mano
parivrtta-ardha-chandrasana piede mano
ardha-baddha-padmottanasana piede mano
vatayanasana ginocchio piede
dandasana mani
vajrasana ginocchia piedi
supta-virasana ginocchia piedi schiena capo
supta-vajrasana ginocchia capo
balasana ginocchia piedi capo
yoga-mudrasana capo
kurmasana petto capo
supta-matsyendrasana schiena capo
jathara-parivartanasana schiena capo
yoganidrasana schiena
bhairavasana schiena
supta-padangusthasana schiena capo
supta-parsvasahita schiena capo
supta-trivikramasana schiena
savasana schiena capo
apanasana schiena capo
ardha-apanasana schiena capo
ananda-balasana schiena capo
yastikasana schiena capo
urdhva-prasarita-padasana schiena capo
supta-baddha-konasana schiena capo
uttana-padasana capo
ardha-hanumanasana ginocchio piede
utthan-pristhasana gomiti mani piede
bhujangasana mani piedi
salamba-bhujangasana gomiti mani piedi
urdhva-mukha-svanasana mani piedi
purna-salabhasana capo petto
viparita-salabhasana capo petto
ganda-bherundasana capo petto
urdhva-dhanurasana mani piedi
eka-pada-urdhva-dhanurasana mani piede
laghu-vajrasana ginocchia piedi capo
kapotasana ginocchia piedi gomiti mani
dwi-pada-viparita-dandasana gomiti mani capo piedi
eka-pada-viparita-dandasana gomiti mani capo piede
setu-bandhasana capo piedi
setu-bandha-sarvangasana schiena capo piedi
eka-pada-setu-bandhasana schiena capo piede
camatkarasana mano piedi
purvottanasana mani piedi
matsyasana capo
chaturanga-dandasana mani piedi
phalakasana mani piedi
visvamitrasana mano piede
vasisthasana mano piede
kasyapasana mano piede
kala-bhairavasana mano piede
hamsasana mani piedi
sirsasana capo gomiti
sirsasana-ii capo mani
mukta-hasta-sirsasana capo mani
baddha-hasta-sirsasana capo gomiti
sarvangasana schiena capo gomiti
niralamba-sarvangasana schiena capo
eka-pada-sarvangasana schiena capo gomiti piede
halasana schiena capo piedi
parsva-halasana schiena capo gomiti piedi
karnapidasana schiena capo ginocchia piedi
supta-konasana schiena capo piedi
urdhva-padmasana schiena capo
pindasana schiena capo
viparita-karani schiena capo gomiti
catur-svanasana gomiti mani piedi
pincha-mayurasana gomiti mani
vrschikasana gomiti mani
makara-adho-mukha-svanasana gomiti mani piedi
advasana capo
makarasana gomiti
bharmanasana mani ginocchia
marjaryasana mani ginocchia
bitilasana mani ginocchia
vyaghrasana mani ginocchio
anahatasana mani ginocchia
parsva-balasana spalla ginocchia capo
ashtanga-namaskara piedi ginocchia mani petto capo
"""
CONTATTI = {r.split()[0]: r.split()[1:] for r in CONTATTI.split('\n') if r}
CONTATTO = 2.4  # greatest distance from the ground: about 4 cm for a person of 1.75 m
PLURALI = dict(mani='mano', gomiti='gomito', ginocchia='ginocchio', piedi='piede')


def sospesi(b, contatti):
    """The parts that should touch the ground and are drawn above it: {name: height}."""
    basso = lambda hulls: min(p[1] - r for h in hulls for p, r in h)
    terra = min(basso(p.hulls) for p in b.parts.values())
    o = dict(capo=basso(b.parts['head'].hulls[:5]))
    o['petto'] = o['schiena'] = basso(b.parts['torso'].hulls[36:])
    for q in 'LR':
        o['mano' + q] = basso(b.parts['farm' + q].hulls[20:])
        o['piede' + q] = basso(b.parts['shank' + q].hulls[-4:])
        o['gomito' + q] = b.joint[q + 'E'][1] - 1.95
        o['ginocchio' + q] = b.joint[q + 'K'][1] - 2.95
        o['spalla' + q] = b.joint[q + 'S'][1] - 3
    alto = {}
    for c in contatti:
        lati = [o[PLURALI.get(c, c) + q] for q in 'LR'] if PLURALI.get(c, c) + 'L' in o else [o[c]]
        y = (max if c in PLURALI else min)(lati) - terra
        if y > CONTATTO:
            alto[c] = round(float(y), 1)
    return alto


def misure(b):
    y = baricentro(b)[1] - max(-12, min(suolo(b), 60))
    (_, _u0, _l0, _f0), (_, _u1, _l1, _f1) = b.sp[0], b.sp[-1]
    piega = 0  # bending in the plane of the trunk, summed along the spine
    for (_, u, _l, f), (_, v, _, _) in zip(b.sp, b.sp[1:], strict=False):
        piega += math.degrees(math.asin(max(-1, min(1, -(v - u) @ f))))
    giro = 0
    for (_, _, _, f), (_, _, m, _) in zip(b.sp, b.sp[1:], strict=False):
        giro += math.degrees(math.asin(max(-1, min(1, -(m @ f)))))
    return y, piega, giro


if __name__ == '__main__':
    out = {}
    for k, (_, fn) in C.POSES.items():
        b, o, far = fn()
        if not hasattr(b, 'sp'):
            continue
        h, c, t = misure(b)
        out[k] = [round(h, 1), round(c), round(t), int(b.crown[1] < b.pelvis[1] - 8)]
    out['parsva-dhanurasana'][0] = 9.0  # drawn as seen from above: the body lies on its side
    for k in ('surya', 'chandra', 'jala'):
        out.pop(k, None)
    import movimento as M  # the salutation, sampled as in movimento.json

    n = int(round(M.T[-1] * 4))
    moto = []
    for t in np.linspace(0, M.T[-1], n + 1)[:-1]:
        b = M.figure(t)
        moto.append(
            round(
                float(
                    baricentro(b, 'R')[1]
                    - min(
                        0,
                        min(
                            p[1] - r
                            for q in ('torso', 'thighR', 'shankR', 'farmR')
                            for h in b.parts[q].hulls
                            for p, r in h
                        ),
                    )
                ),
                2,
            )
        )
    if '-v' in sys.argv:
        for k, v in out.items():
            print(k, *v)
    scrivi_json(DATI / 'meccanica.json', dict(p=out, moto=moto))
    print(len(out), 'poses,', len(moto), 'samples of the salutation, height from', min(moto), 'to', max(moto))
