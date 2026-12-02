#!/usr/bin/env python3
"""Step 5G K2 check (Bhargav Sai N, 2025102032): n-well gaps in the FLATTENED top cell, which Magic DRC cannot check
for wells at different potential (the deck has only the 6 lambda same-potential rule, Mosis #1.3, L13091).
Each n-well component is assigned its supply from the placement: R1/R2 -> vddi, R3/R4 -> vddc, R5 -> vddo (TSPC11)
or vddl (load INV). PASS if: 12 components (1 vddi, 1 vddc, 5 vddo, 5 vddl); every different-supply gap >= 18 lambda
(MOSIS SUBM rule 1.2 [W&H inside back cover], used as the conservative ASSUMPTION for DEEP; not confirmed by the TA);
every gap >= 6 lambda (deck). Gap = max(dx, dy) between rectangles (Chebyshev), lambda.
Usage: check_wells.py cla4_top_flat.mag place_5f_g18.json"""
import sys, re, json, itertools
sys.dont_write_bytecode = True
mag, plj = sys.argv[1:3]
rects, cur = [], None
for ln in open(mag):
    m = re.match(r'<< (\S+) >>', ln)
    if m: cur = m.group(1); continue
    t = ln.split()
    if cur == 'nwell' and t and t[0] == 'rect': rects.append(tuple(map(int, t[1:5])))
def gap(a, b):
    return max(0, b[0] - a[2], a[0] - b[2]), max(0, b[1] - a[3], a[1] - b[3])
par = list(range(len(rects)))
def f(i):
    while par[i] != i: par[i] = par[par[i]]; i = par[i]
    return i
for i, j in itertools.combinations(range(len(rects)), 2):
    dx, dy = gap(rects[i], rects[j])
    if dx == 0 and dy == 0 and not ((rects[i][2] == rects[j][0] or rects[j][2] == rects[i][0]) and (rects[i][3] == rects[j][1] or rects[j][3] == rects[i][1])):
        par[f(i)] = f(j)      # overlapping or edge-sharing (corner-only contact is not a connection)
comps = {}
for i in range(len(rects)): comps.setdefault(f(i), []).append(rects[i])
pl = json.load(open(plj))['place']
inv5 = [(v['x'], v['x'] + v['w']) for n, v in pl.items() if n.startswith('XL')]
def supply(rs):
    x0 = min(r[0] for r in rs); x1 = max(r[2] for r in rs); y0 = min(r[1] for r in rs); y1 = max(r[3] for r in rs)
    if y0 >= 282: return 'vddi'
    if y0 >= 94: return 'vddc'
    return 'vddl' if any(a <= x0 and x1 <= b for a, b in inv5) else 'vddo'
C = []
for k, rs in comps.items():
    bb = (min(r[0] for r in rs), min(r[1] for r in rs), max(r[2] for r in rs), max(r[3] for r in rs))
    C.append((supply(rs), bb, rs))
C.sort(key=lambda c: (c[0], c[1]))
fails = []
def chk(ok, msg): print(('PASS | ' if ok else 'FAIL | ') + msg); ok or fails.append(msg)
cnt = {s: sum(1 for c in C if c[0] == s) for s in ('vddi', 'vddc', 'vddo', 'vddl')}
print(f'n-well rectangles {len(rects)}, components {len(C)}: {cnt}')
for s, bb, rs in C: print(f'  {s:5s} bbox {bb}')
chk(cnt == {'vddi': 1, 'vddc': 1, 'vddo': 5, 'vddl': 5}, 'one n-well per supply region (1 vddi, 1 vddc, 5 vddo, 5 vddl)')
mins = {}
for (s1, b1, r1), (s2, b2, r2) in itertools.combinations(C, 2):
    g = min(max(gap(a, b)) for a in r1 for b in r2)
    k = tuple(sorted((s1, s2))); mins[k] = min(mins.get(k, 10**9), g)
for k, g in sorted(mins.items()):
    diff = k[0] != k[1]
    need = 18 if diff else 6
    chk(g >= need, f'min n-well gap {k[0]}-{k[1]} = {g} lambda (need >= {need}: {"different supply, SUBM 1.2 assumption" if diff else "same supply, deck 1.3"})')
print(f'RESULT: {"PASS" if not fails else "FAIL"}, {len(fails)} failed check(s); K2 stays PROVISIONAL (18 lambda is an assumption, not TA-approved)')
