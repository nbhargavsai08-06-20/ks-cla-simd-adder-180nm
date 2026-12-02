"""Find the smallest parent metal1 fill (w,h 3..8) at each neck site that (1) removes the neck (3x3 anchors of the
local component become one group), (2) overlaps/touches only that component, (3) keeps offset >= 4 (gap >= 3)
from every other metal1 component. Writes route_gen_optC_rev1.json (fills appended as m1 geo of the stub's net)."""
import json, sys, numpy as np
sys.argv = [sys.argv[0], "route_gen_optC.json"]
exec(open('neckcheck.py').read().split('out = {}')[0])
from geom import _win
SITES = [(192,223),(342,223),(108,129),(150,119),(300,119),(42,60),(192,60),(342,60),(492,60),(642,60),
         (55,436),(205,436),(355,436),(505,436),(607,322)]
f = L['m1']; lab, k = components(f)
fills = []
for sx, sy in SITES:
    x0c, y0c = sx - 20, sy - 20
    best = None
    # component(s) touching the site neighbourhood
    near = set(np.unique(lab[sy-2:sy+3, sx-2:sx+3])) - {-1}
    assert len(near) == 1, (sx, sy, near); c = near.pop()
    for w in range(3, 9):
        for h in range(3, 9):
            if best and w * h >= best[0]: continue
            for x0 in range(sx - w - 1, sx + 3):
                for y0 in range(sy - h - 1, sy + 3):
                    r = (x0, y0, x0 + w, y0 + h)
                    # other components within offset <= 3 of the fill
                    zone = lab[r[1]-3:r[3]+3, r[0]-3:r[2]+3]
                    if set(np.unique(zone)) - {-1, c}: continue
                    if not (lab[r[1]-1:r[3]+1, r[0]-1:r[2]+1] == c).any(): continue
                    g = f[y0c:y0c+40, x0c:x0c+40].copy(); lc = (lab[y0c:y0c+40, x0c:x0c+40] == c)
                    g = lc.copy(); g[r[1]-y0c:r[3]-y0c, r[0]-x0c:r[2]-x0c] = True
                    an = _win(g, 3); la, ka = components(an)
                    gl, gk = components(g)
                    cc = gl[sy - y0c, sx - x0c] if g[sy - y0c, sx - x0c] else gl[r[1]-y0c, r[0]-x0c]
                    groups = set(np.unique(la[(gl == cc) & an]))
                    if len(groups) == 1:
                        best = (w * h, r)
    assert best, (sx, sy)
    # net of the parent stub touching this component near the site
    net = None
    for n_, l_, rr in R['geo']:
        if l_ in ('m1', 'm2c') and rr[0] <= sx + 4 and rr[2] >= sx - 4 and rr[1] <= sy + 4 and rr[3] >= sy - 4: net = n_
    fills.append((net, 'm1', list(map(int, best[1]))))
    print('site', (sx, sy), 'net', net, 'fill', best[1], 'area', best[0])
R2 = dict(R); R2['geo'] = R['geo'] + fills; R2['neck_fills'] = fills
json.dump(R2, open('route_gen_optC_rev1.json', 'w'))
