#!/usr/bin/env python3
"""Step 5C INV: compare the saved inv.mag with the approved rev-1 rectangle table (Bhargav Sai N, 2025102032).
Both are rasterised on a 1-lambda grid, one grid per Magic plane, and every differing lambda square is listed.
The expected planes come from applying the rev-1 paint order with Magic's paint results for these layers:
  poly over ndiff -> ntransistor, poly over pdiff -> ptransistor, a contact replaces what is under it
  (it is a stacked type that carries its own diffusion/poly and metal1), metal1 over a contact stays the contact.
Labels and port indices are checked too. Usage: check_mag_vs_plan.py inv.mag"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from inv_rev1_table import RECTS, PORTS

LONG = {'nwell': 'nwell', 'pwell': 'pwell', 'ndiffusion': 'ndiff', 'pdiffusion': 'pdiff',
        'ntransistor': 'ntransistor', 'ptransistor': 'ptransistor', 'polysilicon': 'poly',
        'ndcontact': 'ndc', 'pdcontact': 'pdc', 'psubstratepcontact': 'psc', 'nsubstratencontact': 'nsc',
        'polycontact': 'pc', 'metal1': 'm1'}
CONTACTS = {'ndc', 'pdc', 'psc', 'nsc', 'pc'}
WELL = {'nwell', 'pwell'}
ACTIVE = {'ndiff', 'pdiff', 'poly', 'ntransistor', 'ptransistor'} | CONTACTS

def planes_of(t):
    if t in WELL: return ['well']
    if t in CONTACTS: return ['active', 'metal1']
    if t == 'm1': return ['metal1']
    return ['active']

def expected():
    g = {'well': {}, 'active': {}, 'metal1': {}}
    notes = []
    for n, t, x1, y1, x2, y2, _ in RECTS:
        for x in range(x1, x2):
            for y in range(y1, y2):
                for pl in planes_of(t):
                    e = g[pl].get((x, y))
                    if pl == 'active' and t == 'poly':
                        new = {'ndiff': 'ntransistor', 'pdiff': 'ptransistor', None: 'poly', 'poly': 'poly'}.get(e)
                        if new is None: notes.append(f'#{n} poly over {e} at {(x, y)} (not modelled)'); new = e
                    elif pl == 'active' and t in ('ndiff', 'pdiff'):
                        new = t if e in (None, t) else e
                        if e not in (None, t): notes.append(f'#{n} {t} over {e} at {(x, y)} (not modelled)')
                    elif pl == 'metal1' and t == 'm1':
                        new = e if e in CONTACTS else 'm1'
                    else:
                        new = t
                    g[pl][(x, y)] = new
    return g, notes

def read_mag(path):
    g = {'well': {}, 'active': {}, 'metal1': {}}
    unknown, labels, sec = [], [], None
    lines = open(path).read().splitlines()
    for i, ln in enumerate(lines):
        s = ln.split()
        if not s: continue
        if s[0] == '<<':
            sec = s[1]; continue
        if sec in ('checkpaint', 'end') or sec is None: continue
        if sec == 'labels':
            if s[0] in ('rlabel', 'flabel'):
                port = None
                if i + 1 < len(lines) and lines[i + 1].split()[:1] == ['port']:
                    port = int(lines[i + 1].split()[1])
                if s[0] == 'rlabel':
                    labels.append((s[-1], s[1], *map(int, s[2:6]), port))
                else:
                    labels.append((s[-1], s[2], *map(int, s[3:7]), port))
            continue
        if s[0] != 'rect': continue
        t = LONG.get(sec)
        x1, y1, x2, y2 = map(int, s[1:5])
        if t is None:
            unknown.append((sec, x1, y1, x2, y2)); continue
        for x in range(x1, x2):
            for y in range(y1, y2):
                for pl in planes_of(t):
                    if (x, y) in g[pl] and g[pl][(x, y)] != t:
                        unknown.append((f'overlap {g[pl][(x, y)]}/{t}', x, y, x + 1, y + 1))
                    g[pl][(x, y)] = t
    return g, unknown, labels

def main():
    exp, notes = expected()
    got, unknown, labels = read_mag(sys.argv[1])
    print('Step 5C INV: inv.mag vs approved rev-1 table (1-lambda raster per plane)')
    print('file:', sys.argv[1])
    for n in notes: print('NOTE', n)
    bad = 0
    for pl in ('well', 'active', 'metal1'):
        keys = set(exp[pl]) | set(got[pl])
        diff = sorted(k for k in keys if exp[pl].get(k) != got[pl].get(k))
        area = {}
        for v in got[pl].values(): area[v] = area.get(v, 0) + 1
        print(f'plane {pl:7s}: drawn area by type (lambda^2) {dict(sorted(area.items()))}; differing squares: {len(diff)}')
        for k in diff[:40]:
            print(f'   DIFF {pl} at {k}: plan {exp[pl].get(k)}  drawn {got[pl].get(k)}')
        bad += len(diff)
    for u in unknown:
        print('UNEXPECTED', u); bad += 1
    # labels / ports
    want = [(name, 'metal1', x1, y1, x2, y2, p) for p, name, x1, y1, x2, y2 in PORTS]
    print('labels in inv.mag (name, layer, x1, y1, x2, y2, port):')
    for l in labels: print('  ', l)
    for w in want:
        if w not in labels:
            print('LABEL MISMATCH, expected', w); bad += 1
    if len(labels) != len(want):
        print(f'LABEL COUNT {len(labels)} (expected {len(want)})'); bad += 1
    xs = [k[0] for pl in got for k in got[pl]]; ys = [k[1] for pl in got for k in got[pl]]
    if xs: print(f'painted extent (lambda): x {min(xs)}..{max(xs)+1}, y {min(ys)}..{max(ys)+1}')
    print('RESULT: PASS, drawn geometry and ports equal the rev-1 plan' if bad == 0 else f'RESULT: FAIL, {bad} difference(s)')

main()
