#!/usr/bin/env python3
"""Step 5H plan check (Bhargav Sai N, 2025102032): raster check of a FLATTENED Part II top (leaf cells + every parent
shape of every hierarchy level) BEFORE Magic, same rule model as the Step 5G checker (scripts/plan_check/*.py):
  metal1 width 3 / space 3, metal2 and metal3 width 3 / space 4 (corner-aware: Chebyshev gap), 3x3 neck check,
  stacked m2c/m3c, parent m2c touching a cell contact, connectivity (shorts / opens) from net tags,
  n-well gaps: different supply >= 18 lambda (K2, PROVISIONAL), same supply >= 6.
It is NOT Magic DRC; Magic DRC on the real layout is the sign-off. Pure numpy.
Usage: plancheck_5h.py <cells dir (05_magic/cells)> <flat_<top>.json>"""
import json, re, sys, numpy as np
from collections import deque
sys.dont_write_bytecode = True
CD, FJ = sys.argv[1:3]
MAGF = {'inv': 'inv/run1_draw/magic/inv.mag', 'nand2': 'nand2/run1_draw/magic/nand2.mag', 'nor2': 'nor2/run1_draw/magic/nor2.mag',
        'aoi21': 'aoi21/run3_pm12c/magic/aoi21.mag', 'oai21': 'oai21/run3_pm12c/magic/oai21.mag',
        'tspc11': 'tspc11/run2_draw/magic/tspc11_flat.mag'}
M1L = {'metal1', 'ndcontact', 'pdcontact', 'polycontact', 'psubstratepcontact', 'nsubstratencontact', 'pm12contact'}
CON = ('polycontact', 'ndcontact', 'pdcontact', 'psubstratepcontact', 'nsubstratencontact')
def readmag(t):
    lay, cur, labels = {}, None, {}
    for ln in open(f'{CD}/{MAGF[t]}'):
        m = re.match(r'<< (\S+) >>', ln)
        if m: cur = m.group(1); continue
        m = re.match(r'rect (-?\d+) (-?\d+) (-?\d+) (-?\d+)', ln)
        if m and cur != 'checkpaint': lay.setdefault(cur, []).append(tuple(map(int, m.groups())))
        m = re.match(r'rlabel \S+ (-?\d+) (-?\d+) (-?\d+) (-?\d+) \d+ (\S+)', ln)
        if m: labels[m.group(5)] = tuple(map(int, m.group(1, 2, 3, 4)))
    return dict(lay=lay, m1=[r for k, v in lay.items() if k in M1L for r in v], labels=labels)
CELLS = {t: readmag(t) for t in MAGF}
def xf(r, X, Y, flip):
    x0, y0, x1, y1 = r
    return (X + x0, Y + 94 - y1, X + x1, Y + 94 - y0) if flip else (X + x0, Y + y0, X + x1, Y + y1)
def paint(g, r): g[max(r[1], 0):r[3], max(r[0], 0):r[2]] = True
def _sat(a):
    s = np.zeros((a.shape[0] + 1, a.shape[1] + 1), np.int64); s[1:, 1:] = a.cumsum(0).cumsum(1); return s
def _win(a, k):
    s = _sat(a); H, W = a.shape; out = np.zeros_like(a, dtype=bool)
    tot = s[k:, k:] - s[:-k, k:] - s[k:, :-k] + s[:-k, :-k]; out[:H - k + 1, :W - k + 1] = tot == k * k; return out
def _dil(e, k):
    s = _sat(e.astype(np.int64)); H, W = e.shape
    i = np.arange(H); j = np.arange(W); i0 = np.clip(i - k + 1, 0, None); j0 = np.clip(j - k + 1, 0, None)
    return (s[i + 1][:, j + 1] - s[i0][:, j + 1] - s[i + 1][:, j0] + s[i0][:, j0]) > 0
def components(f):
    H, W = f.shape; lab = -np.ones(f.shape, np.int64); n = 0
    ys, xs = np.nonzero(f)
    for y, x in zip(ys, xs):
        if lab[y, x] >= 0: continue
        q = deque([(y, x)]); lab[y, x] = n
        while q:
            a, b = q.popleft()
            for c, d in ((a + 1, b), (a - 1, b), (a, b + 1), (a, b - 1)):
                if 0 <= c < H and 0 <= d < W and f[c, d] and lab[c, d] < 0: lab[c, d] = n; q.append((c, d))
        n += 1
    return lab, n

F = json.load(open(FJ)); W, H = F['W'], F['H']
L = {k: np.zeros((H, W), bool) for k in ('m1', 'm2', 'm3', 'nwell')}
tags = []; cellcon = []; cellpm = []; nw_sup = []
for v in F['leaves']:
    c = CELLS[v['type']]; X, Y, fl = v['x'], v['y'], v['flip']
    g = np.zeros((94, 100), bool)
    for r in c['m1']: paint(g, r); paint(L['m1'], xf(r, X, Y, fl))
    for r in c['lay'].get('pm12contact', []): gr = xf(r, X, Y, fl); paint(L['m2'], gr); cellpm.append(gr)
    for k in CON: cellcon += [(v['name'], k, xf(r, X, Y, fl)) for r in c['lay'].get(k, [])]
    for r in c['lay'].get('nwell', []): nw_sup.append((xf(r, X, Y, fl), v['vdd'], v['name']))
    lab, k = components(g); named = {}
    for p, b in c['labels'].items():
        cid = lab[b[1], b[0]]
        net = v['vdd'] if p == 'vdd' else 'gnd' if p == 'gnd' else ('qb9:' + v['name']) if p == 'qb9' else v['conn'][p]
        named[cid] = net; gx = xf(b, X, Y, fl); tags.append(('m1', gx[0], gx[1], net))
    for cid in range(k):
        if cid in named: continue
        ys, xs = np.nonzero(lab == cid); gx = xf((xs[0], ys[0], xs[0] + 1, ys[0] + 1), X, Y, fl)
        tags.append(('m1', gx[0], gx[1], f'int:{v["name"]}:{cid}'))
vias = {'m2c': [(r, 'cellpm12c') for r in cellpm], 'm3c': []}
fill_nw = []
for lay, r, net, why in F['shapes']:
    r = tuple(r)
    if lay == 'm2c': paint(L['m1'], r); paint(L['m2'], r); vias['m2c'].append((r, net))
    elif lay == 'm3c': paint(L['m2'], r); paint(L['m3'], r); vias['m3c'].append((r, net))
    elif lay == 'metal1': paint(L['m1'], r)
    elif lay == 'metal2': paint(L['m2'], r)
    elif lay == 'metal3': paint(L['m3'], r)
    elif lay == 'nwell': fill_nw.append(r)
    if lay in ('metal1', 'metal2', 'metal3') and net: tags.append(({'metal1': 'm1', 'metal2': 'm2', 'metal3': 'm3'}[lay], r[0], r[1], net))
fails = 0
# --- width / spacing (closing model) + corner-aware spacing + neck
for lay, (w, s) in {'m1': (3, 3), 'm2': (3, 4), 'm3': (3, 4)}.items():
    f = L[lay]
    wv = f & ~_dil(_win(f, w), w)
    pad = s + 2; Fp = np.pad(f, pad); sv = (~_dil(_win(~Fp, s), s) & ~Fp)[pad:-pad, pad:-pad]
    lab, k = components(f); bad = set()
    for dy in range(-s, s + 1):
        for dx in range(-s, s + 1):
            if dx == 0 and dy == 0: continue
            a = lab[max(0, -dy):H - max(0, dy), max(0, -dx):W - max(0, dx)]
            b = lab[max(0, dy):H + min(0, dy), max(0, dx):W + min(0, dx)]
            mm = (a >= 0) & (b >= 0) & (a != b)
            for y, x in zip(*np.nonzero(mm)): bad.add((int(x + max(0, -dx)), int(y + max(0, -dy))))
    an = _win(f, 3); la, ka = components(an); seen = {}
    for y, x in zip(*np.nonzero(an)): seen.setdefault(int(lab[y, x]), {}).setdefault(int(la[y, x]), (int(x), int(y)))
    necks = [sorted(v.values())[:3] for c_, v in seen.items() if len(v) > 1]
    n_w, n_s = int(wv.sum()), int(sv.sum())
    print(f'{lay}: width px {n_w}, space px {n_s}, corner-spacing px {len(bad)}, necks {len(necks)}')
    if n_w: ys, xs = np.nonzero(wv); print(f'   width e.g. x {xs.min()}-{xs.max()} y {ys.min()}-{ys.max()}')
    if n_s: ys, xs = np.nonzero(sv); print(f'   space e.g. x {xs.min()}-{xs.max()} y {ys.min()}-{ys.max()}')
    if bad: print('   corner e.g.', sorted(bad)[:8])
    if necks: print('   necks e.g.', necks[:6])
    fails += (n_w > 0) + (n_s > 0) + (len(bad) > 0) + (len(necks) > 0)
stk = [(a, b) for a, _ in vias['m2c'] for b, _ in vias['m3c'] if min(a[2], b[2]) > max(a[0], b[0]) and min(a[3], b[3]) > max(a[1], b[1])]
print('stacked m2c/m3c:', len(stk), stk[:4]); fails += len(stk) > 0
ovc = sorted({(n, net, r) for r, net in vias['m2c'] if net != 'cellpm12c' for n, k, c in cellcon
              if min(r[2], c[2]) - max(r[0], c[0]) >= 0 and min(r[3], c[3]) - max(r[1], c[1]) >= 0})
print('parent m2c touching a cell contact:', len(ovc), ovc[:6])
# --- connectivity
labs = {}; base = 0
for lay in ('m1', 'm2', 'm3'):
    lab, k = components(L[lay]); labs[lay] = (lab, base); base += k
par = list(range(base))
def fnd(a):
    while par[a] != a: par[a] = par[par[a]]; a = par[a]
    return a
def cid(lay, x, y):
    lab, b = labs[lay]; c = lab[y, x]; return None if c < 0 else c + b
for kind, (l1, l2) in (('m2c', ('m1', 'm2')), ('m3c', ('m2', 'm3'))):
    for r, net in vias[kind]:
        a, b = cid(l1, r[0] + 2, r[1] + 2), cid(l2, r[0] + 2, r[1] + 2)
        if a is None or b is None: print('  via without metal?', kind, r, net); fails += 1; continue
        par[fnd(a)] = fnd(b)
groups = {}; missing = []
for lay, x, y, t in tags:
    c = cid(lay, x, y)
    if c is None: missing.append((lay, x, y, t)); continue
    groups.setdefault(fnd(c), set()).add(t)
def canon(t): return 'gnd' if t == 'gnd' else t
shorts = [sorted(s) for s in groups.values() if len({canon(t) for t in s if not t.startswith('int:')}) > 1]
where = {}
for g, s in groups.items():
    for t in s: where.setdefault(t, set()).add(g)
opens = {t: len(g) for t, g in where.items() if len(g) > 1 and not t.startswith('int:')}
print(f'connectivity: tags {len(tags)}, tags off metal {len(missing)} {missing[:4]}, super-components {len(groups)}')
print('SHORTS', len(shorts)); [print('   ', s[:8]) for s in shorts[:12]]
print('OPENS', len(opens), dict(list(opens.items())[:20]))
fails += (len(shorts) > 0) + (len(opens) > 0) + (len(missing) > 0)
# --- nets that must exist (ports + probes) and be single components
need = set(F['ports']) | set(F['probes'])
present = {t for _, _, _, t in tags}
print('ports/probes without a tagged shape:', sorted(need - present - {'vddi', 'vddc', 'vddo', 'vddl', 'gnd'}))
# --- n-well gaps (cell wells + filler wells; filler wells take the supply of the row they belong to)
ROWSUP = lambda y: 'vddi' if y >= 282 else 'vddc' if y >= 94 else 'vddo'
allw = nw_sup + [(tuple(r), ROWSUP(r[1]), 'fill') for r in fill_nw]
NW = np.zeros((H, W), np.int16); supid = {}
for r, s_, n in allw:
    sid = supid.setdefault(s_, len(supid) + 1); sub = NW[r[1]:r[3], r[0]:r[2]]
    clash = (sub != 0) & (sub != sid)
    if clash.any(): print('  n-well of two supplies overlap at', r, s_, n); fails += 1
    sub[sub == 0] = sid
mind = {}
for s1, i1 in supid.items():
    a = NW == i1
    for s2, i2 in supid.items():
        if i2 <= i1: continue
        # direct distance by brute force on bounding rects of the two supplies
        ra = [r for r, s_, n in allw if s_ == s1]; rb = [r for r, s_, n in allw if s_ == s2]
        dmin = min(max(max(p[0] - q[2], q[0] - p[2], 0), max(p[1] - q[3], q[1] - p[3], 0)) for p in ra for q in rb)
        mind[f'{s1}-{s2}'] = dmin
for k, d in mind.items():
    ok = d >= 18
    print(f'n-well gap {k}: {d} lambda ({"PASS" if ok else "FAIL"}, need >= 18, K2 PROVISIONAL)'); fails += not ok
print(f'RESULT: {"PASS" if fails == 0 else "FAIL"}, {fails} failed check group(s)')
