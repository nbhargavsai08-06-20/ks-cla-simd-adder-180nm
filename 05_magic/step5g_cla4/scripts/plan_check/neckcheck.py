"""Neck check (Magic width rule on the merged shape): a component of the layer that splits, or loses pixels that
connect two of its parts, when opened with a w x w square (erosion+dilation) has a neck narrower than w.
(anchor-connectivity model).  Reports by opening that lie between two opened sub-components of one component."""
import json, sys, numpy as np
from geom import CELLS, xf, paint, components, _win, _dil
P = json.load(open('place_5f_g18.json')); pl = P['place']; W = P['W']; H = P['H']
R = json.load(open(sys.argv[1]))
ROWY = {'R5': 0, 'R4': 94, 'R3': 188, 'R2': 282, 'R1': 376}
L = {k: np.zeros((H, W), bool) for k in ('m1', 'm2', 'm3')}
for n, v in pl.items():
    for r in CELLS[v['type']]['m1']: paint(L['m1'], xf(r, v['x'], v['y'], v['flip']))
    for r in CELLS[v['type']]['lay'].get('pm12contact', []): paint(L['m2'], xf(r, v['x'], v['y'], v['flip']))
for r, y0 in ROWY.items():
    fl = r in ('R1', 'R3', 'R5')
    gy = (y0 + 86, y0 + 94) if fl else (y0, y0 + 8); vy = (y0, y0 + 8) if fl else (y0 + 86, y0 + 94)
    paint(L['m1'], (0, gy[0], W, gy[1]))
    if r != 'R5': paint(L['m1'], (0, vy[0], W, vy[1]))
for net, lay, r in R['geo']:
    r = tuple(r)
    if lay == 'm2c': paint(L['m1'], r); paint(L['m2'], r)
    elif lay == 'm3c': paint(L['m2'], r); paint(L['m3'], r)
    else: paint(L[lay], r)
for r_, l_ in [('XRCO','XLCO'),('XRS3','XLS3'),('XRS2','XLS2'),('XRS1','XLS1'),('XRS0','XLS0')]:
    paint(L['m1'], (pl[r_]['x'] + 84, 54, pl[l_]['x'] + 4, 60))
out = {}
for lay in ('m1', 'm2', 'm3'):
    f = L[lay]; an = _win(f, 3)              # lower-left anchors of 3x3 squares fully inside the layer
    lab, k = components(f); la, ka = components(an)
    seen = {}
    ys, xs = np.nonzero(an)
    for y, x in zip(ys, xs): seen.setdefault(int(lab[y, x]), {}).setdefault(int(la[y, x]), (int(x), int(y)))
    sites = [(c, v) for c, v in seen.items() if len(v) > 1]
    out[lay] = [[c, sorted(v.values())[:4]] for c, v in sites]
    print('%s components with a diagonal/narrow neck: %d' % (lay, len(sites)))
    for c, v in sites[:30]:
        print('   comp', c, 'anchor groups', len(v), sorted(v.values())[:4])
json.dump(out, open('neck_out.json', 'w'))
