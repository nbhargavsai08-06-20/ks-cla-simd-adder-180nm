"""Raster plan check of the full top cell: m1/m2/m3 width & spacing, stacked vias, connectivity (opens/shorts).
Not Magic DRC: a rule model of [L12979, L12985, L13009, L13015, L13024, L13408, L13435, L13469]."""
import json, sys, numpy as np
from geom import CELLS, xf, paint, width_viol, space_viol, components
P = json.load(open('place_5f_g18.json')); pl = P['place']; W = P['W']; H = P['H']
R = json.load(open(sys.argv[1] if len(sys.argv) > 1 else 'route_rev1.json'))
SUP = {'R1': 'vddi', 'R2': 'vddi', 'R3': 'vddc', 'R4': 'vddc', 'R5': 'vddo'}
ROWY = {'R5': 0, 'R4': 94, 'R3': 188, 'R2': 282, 'R1': 376}
L = {k: np.zeros((H, W), bool) for k in ('m1', 'm2', 'm3')}
tags = []          # (layer, x, y, tag)
CELLPM = []
# cells + per-instance component tags
for n, v in pl.items():
    c = CELLS[v['type']]; X, Y, fl = v['x'], v['y'], v['flip']
    g = np.zeros((94, c['w']), bool)
    for r in c['m1']: paint(g, r); paint(L['m1'], xf(r, X, Y, fl))
    for r in c['lay'].get('pm12contact', []):
        gr = xf(r, X, Y, fl); paint(L['m2'], gr); CELLPM.append(gr)
    lab, k = components(g)
    named = {}
    for p, b in c['labels'].items():
        cid = lab[b[1], b[0]]
        if p == 'vdd': net = 'vddl' if n.startswith('XL') else SUP[v['row']]
        elif p == 'gnd': net = 'gnd'
        elif p == 'qb9': net = 'qb9:' + n
        else: net = v['conn'][p]
        named[cid] = net
        gx = xf(b, X, Y, fl); tags.append(('m1', gx[0], gx[1], net))
    for cid in range(k):
        if cid in named: continue
        ys, xs = np.nonzero(lab == cid); r = (xs[0], ys[0], xs[0] + 1, ys[0] + 1)
        gx = xf(r, X, Y, fl); tags.append(('m1', gx[0], gx[1], 'int:%s:%d' % (n, cid)))
# fillers (L13): rails across the full width; R5: GND only
for r, y0 in ROWY.items():
    fl = r in ('R1', 'R3', 'R5')
    gy = (y0 + 86, y0 + 94) if fl else (y0, y0 + 8)
    vy = (y0, y0 + 8) if fl else (y0 + 86, y0 + 94)
    paint(L['m1'], (0, gy[0], W, gy[1]))
    if r != 'R5': paint(L['m1'], (0, vy[0], W, vy[1]))
# routing geometry
vias = {'m2c': [], 'm3c': []}
vias['m2c'] += [(r, 'cellpm12c') for r in CELLPM]
for net, lay, r in R['geo']:
    r = tuple(r)
    if lay == 'm2c': paint(L['m1'], r); paint(L['m2'], r); vias['m2c'].append((r, net))
    elif lay == 'm3c': paint(L['m2'], r); paint(L['m3'], r); vias['m3c'].append((r, net))
    elif lay == 'm1': paint(L['m1'], r)
    else: paint(L[lay], r)
    if lay in ('m2', 'm3'): tags.append((lay, r[0], r[1], net))
# R5 q -> load jumpers
for r_, l_ in [('XRCO', 'XLCO'), ('XRS3', 'XLS3'), ('XRS2', 'XLS2'), ('XRS1', 'XLS1'), ('XRS0', 'XLS0')]:
    paint(L['m1'], (pl[r_]['x'] + 84, 54, pl[l_]['x'] + 4, 60))
# --- rule checks
res = {}
for lay, (w, s) in {'m1': (3, 3), 'm2': (3, 4), 'm3': (3, 4)}.items():
    wv = width_viol(L[lay], w); sv = space_viol(L[lay], s)
    res[lay] = (int(wv.sum()), int(sv.sum()))
    for nm, vv in (('width', wv), ('space', sv)):
        if vv.any():
            ys, xs = np.nonzero(vv); print('  %s %s violation pixels %d, e.g. x %d-%d y %d-%d' % (lay, nm, vv.sum(), xs.min(), xs.max(), ys.min(), ys.max()))
stk = sum(1 for a, _ in vias['m2c'] for b, _ in vias['m3c'] if min(a[2], b[2]) > max(a[0], b[0]) and min(a[3], b[3]) > max(a[1], b[1]))
CON = ('polycontact','ndcontact','pdcontact','psubstratepcontact','nsubstratencontact')
cons = [(n, k, xf(r, v['x'], v['y'], v['flip'])) for n, v in pl.items() for k in CON for r in CELLS[v['type']]['lay'].get(k, [])]
ovc = []
for r, net in vias['m2c']:
    for n, k, c in cons:
        ox = min(r[2], c[2]) - max(r[0], c[0]); oy = min(r[3], c[3]) - max(r[1], c[1])
        if ox >= 0 and oy >= 0: ovc.append((net, r, n, k, 'overlap' if ox > 0 and oy > 0 else 'touch'))
print('m2c overlapping/touching a cell contact', len(ovc), sorted({(o[2], o[0]) for o in ovc})[:60])
print('rule check  m1 width/space', res['m1'], ' m2', res['m2'], ' m3', res['m3'], ' stacked m2c/m3c', stk)
# --- connectivity
comp = {}; base = 0; labs = {}
for lay in ('m1', 'm2', 'm3'):
    lab, k = components(L[lay]); labs[lay] = (lab, base); base += k
par = list(range(base))
def f(a):
    while par[a] != a: par[a] = par[par[a]]; a = par[a]
    return a
def u(a, b): par[f(a)] = f(b)
def cid(lay, x, y):
    lab, b = labs[lay]; c = lab[y, x]
    return None if c < 0 else c + b
for kind, (l1, l2) in (('m2c', ('m1', 'm2')), ('m3c', ('m2', 'm3'))):
    for r, net in vias[kind]:
        a, b = cid(l1, r[0] + 2, r[1] + 2), cid(l2, r[0] + 2, r[1] + 2); u(a, b)
groups = {}
missing = 0
for lay, x, y, t in tags:
    c = cid(lay, x, y)
    if c is None: missing += 1; continue
    groups.setdefault(f(c), set()).add(t)
shorts = [sorted(s) for s in groups.values() if len(s) > 1]
where = {}
for g, s in groups.items():
    for t in s: where.setdefault(t, set()).add(g)
opens = {t: len(g) for t, g in where.items() if len(g) > 1 and not t.startswith('int:')}
print('connectivity: tags', len(tags), 'untagged-missing', missing, 'super-components with tags', len(groups))
print('SHORTS', len(shorts)); [print('  ', s[:6]) for s in shorts[:10]]
print('OPENS', len(opens), opens)
nets = sorted({t for _, _, _, t in tags if not t.startswith('int:') and not t.startswith('qb9')})
print('nets checked', len(nets))
json.dump(dict(rules=res, stacked=stk, shorts=shorts, opens=opens, nets=nets), open('verify_out.json', 'w'))
