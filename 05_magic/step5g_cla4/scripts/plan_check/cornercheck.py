"""Corner-aware spacing: any two DIFFERENT 4-connected components of one layer whose Chebyshev gap < s
(i.e. pixel offset max(|dx|,|dy|) <= s) is a violation (Magic corner extension; misses of the closing model)."""
import json, sys, numpy as np
from geom import CELLS, xf, paint, components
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
tot = 0
for lay, s in (('m1', 3), ('m2', 4), ('m3', 4)):
    lab, k = components(L[lay]); bad = set()
    for dy in range(-s, s + 1):
        for dx in range(-s, s + 1):
            if dx == 0 and dy == 0: continue
            a = lab[max(0, -dy):H - max(0, dy), max(0, -dx):W - max(0, dx)]
            b = lab[max(0, dy):H - max(0, -dy) if dy < 0 else H, max(0, dx):W - max(0, -dx) if dx < 0 else W]
            b = lab[max(0, dy):H + min(0, dy), max(0, dx):W + min(0, dx)]
            m = (a >= 0) & (b >= 0) & (a != b)
            ys, xs = np.nonzero(m)
            for y, x in zip(ys[:2000], xs[:2000]): bad.add((x + max(0, -dx), y + max(0, -dy)))
    print(lay, "corner/edge spacing pixels", len(bad)); tot += len(bad); json.dump(sorted((int(a),int(b)) for a,b in bad), open("corner_"+lay+".json","w"))
print('TOTAL', tot)
