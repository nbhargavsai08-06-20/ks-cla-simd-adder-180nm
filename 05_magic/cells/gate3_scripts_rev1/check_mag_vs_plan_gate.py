#!/usr/bin/env python3
"""Step 5E: compare the saved <cell>.mag with the APPROVED plan table (Bhargav Sai N, 2025102032).
Both are rasterised on a 1-lambda grid per Magic plane and every differing lambda square is listed.
The expected planes come from plan_tools/cellplan.paint (poly over ndiff -> nfet, poly over pdiff -> pfet,
a contact replaces what is under it and also sits on metal1, metal1 over a contact stays the contact);
that model reproduced the accepted INV inv.mag exactly (plan_tools/validate_on_inv.txt).
Labels (name, metal1, box) and port indices are checked against the LABELS order (= cells_4f.sp port order).
Usage: check_mag_vs_plan_gate.py <cell> <cell>.mag"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import plan_table as pt
import cellplan as cp

LONG = {'nwell': 'nwell', 'pwell': 'pwell', 'ndiffusion': 'ndiff', 'pdiffusion': 'pdiff',
        'ntransistor': 'nfet', 'ptransistor': 'pfet', 'polysilicon': 'poly',
        'ndcontact': 'ndc', 'pdcontact': 'pdc', 'psubstratepcontact': 'psc', 'nsubstratencontact': 'nsc',
        'polycontact': 'pc', 'metal1': 'm1'}

def planes_of(t):
    if t in ('nwell', 'pwell'): return ['well']
    if t in cp.CONTACTS: return ['active', 'metal']
    if t == 'm1': return ['metal']
    return ['active']

def read_mag(path):
    g = {'well': {}, 'active': {}, 'metal': {}}
    unknown, labels, sec, header = [], [], None, []
    lines = open(path).read().splitlines()
    for i, ln in enumerate(lines):
        s = ln.split()
        if not s: continue
        if s[0] == '<<':
            sec = s[1]; continue
        if sec is None:
            header.append(ln); continue
        if sec in ('checkpaint', 'end', 'properties'): continue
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
    return g, unknown, labels, header

def main():
    cell, mag = sys.argv[1], sys.argv[2]
    W, H, RECTS, LABELS = pt.load(cell)
    exp, notes = cp.paint(RECTS, W, H)
    got, unknown, labels, header = read_mag(mag)
    print(f'Step 5E {cell}: {os.path.basename(mag)} vs the approved plan table (1-lambda raster per plane)')
    print('plan:', os.path.relpath(pt.plan_path(cell)), '| drawn:', mag)
    print('mag header:', ' | '.join(header))
    for n in notes: print('NOTE (plan paint model)', n)
    bad = 0
    for pl in ('well', 'active', 'metal'):
        keys = set(exp[pl]) | set(got[pl])
        diff = sorted(k for k in keys if exp[pl].get(k) != got[pl].get(k))
        area = {}
        for v in got[pl].values(): area[v] = area.get(v, 0) + 1
        print(f'plane {pl:6s}: drawn area by type (lambda^2) {dict(sorted(area.items()))}; differing squares: {len(diff)}')
        for k in diff[:40]:
            print(f'   DIFF {pl} at {k}: plan {exp[pl].get(k)}  drawn {got[pl].get(k)}')
        bad += len(diff)
    for u in unknown:
        print('UNEXPECTED', u); bad += 1
    want = [(name, 'metal1', x1, y1, x2, y2, i) for i, (name, x1, y1, x2, y2) in enumerate(LABELS, 1)]
    print('labels in the .mag (name, layer, x1, y1, x2, y2, port index):')
    for l in labels: print('  ', l)
    for w in want:
        if w not in labels:
            print('LABEL MISMATCH, expected', w); bad += 1
    if len(labels) != len(want):
        print(f'LABEL COUNT {len(labels)} (expected {len(want)})'); bad += 1
    print('port order from the .mag indices:', ' '.join(l[0] for l in sorted(labels, key=lambda q: (q[-1] or 99))),
          '| expected', ' '.join(l[0] for l in LABELS))
    xs = [k[0] for pl in got for k in got[pl]]; ys = [k[1] for pl in got for k in got[pl]]
    if xs:
        print(f'painted extent (lambda): x {min(xs)}..{max(xs)+1}, y {min(ys)}..{max(ys)+1} '
              f'(plan cell {W} x {H} = {W*H*cp.LAMBDA_UM**2:.2f} um^2)')
        if (min(xs), min(ys), max(xs) + 1, max(ys) + 1) != (0, 0, W, H):
            print('EXTENT differs from the plan cell box'); bad += 1
    print(f'RESULT: PASS, drawn geometry and ports equal the approved {cell} plan' if bad == 0 else f'RESULT: FAIL, {bad} difference(s)')

main()
