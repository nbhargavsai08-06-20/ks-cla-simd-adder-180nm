#!/usr/bin/env python3
"""Step 5F-T: compare the saved Magic cells with the APPROVED TSPC plans (Bhargav Sai N, 2025102032). NEW file.
Same method as gate3_scripts_rev1/check_mag_vs_plan_gate.py (unchanged): both sides are rasterised on a 1-lambda
grid per Magic plane (cellplan.paint model, validated on the accepted INV) and every differing square is listed.
  tspc9 <tspc9.mag>          : paint and ports vs make_tspc9_plan.py
  tspc11 <tspc11.mag>        : hierarchical parent: exactly the two approved instances (cell, position, no rotation),
                               the only parent paint = joiner #120, the six ports
  tspc11_flat <flat.mag>     : flattened cell vs the full flat table of make_tspc11_plan.py (tspc9 + INV + joiner)
Usage: check_mag_vs_plan_tspc.py tspc9|tspc11|tspc11_flat <file.mag>"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import plan_table_tspc as pt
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
    unknown, labels, uses, sec, header, rects = [], [], [], None, [], []
    lines = open(path).read().splitlines()
    cur = None
    for i, ln in enumerate(lines):
        s = ln.split()
        if not s: continue
        if s[0] == 'use':
            cur = dict(cell=s[1], inst=s[2] if len(s) > 2 else '', transform=None); uses.append(cur); sec = 'use'; continue
        if s[0] == 'transform' and cur is not None:
            cur['transform'] = tuple(int(v) for v in s[1:7]); continue
        if s[0] == '<<':
            sec = s[1]; cur = None; continue
        if sec is None:
            header.append(ln); continue
        if sec in ('checkpaint', 'end', 'properties', 'use'): continue
        if sec == 'labels':
            if s[0] in ('rlabel', 'flabel'):
                port = None
                if i + 1 < len(lines) and lines[i + 1].split()[:1] == ['port']:
                    port = int(lines[i + 1].split()[1])
                if s[0] == 'rlabel': labels.append((s[-1], s[1], *map(int, s[2:6]), port))
                else: labels.append((s[-1], s[2], *map(int, s[3:7]), port))
            continue
        if s[0] != 'rect': continue
        t = LONG.get(sec)
        x1, y1, x2, y2 = map(int, s[1:5])
        if t is None:
            unknown.append((sec, x1, y1, x2, y2)); continue
        rects.append((t, x1, y1, x2, y2))
        for x in range(x1, x2):
            for y in range(y1, y2):
                for pl in planes_of(t):
                    if (x, y) in g[pl] and g[pl][(x, y)] != t:
                        unknown.append((f'overlap {g[pl][(x, y)]}/{t}', x, y, x + 1, y + 1))
                    g[pl][(x, y)] = t
    return g, unknown, labels, header, uses, rects

def raster_compare(exp, got, W, H):
    bad = 0
    for pl in ('well', 'active', 'metal'):
        keys = set(exp[pl]) | set(got[pl])
        diff = sorted(k for k in keys if exp[pl].get(k) != got[pl].get(k))
        area = {}
        for v in got[pl].values(): area[v] = area.get(v, 0) + 1
        print(f'plane {pl:6s}: drawn area by type (lambda^2) {dict(sorted(area.items()))}; differing squares: {len(diff)}')
        for k in diff[:40]: print(f'   DIFF {pl} at {k}: plan {exp[pl].get(k)}  drawn {got[pl].get(k)}')
        bad += len(diff)
    xs = [k[0] for pl in got for k in got[pl]]; ys = [k[1] for pl in got for k in got[pl]]
    if xs:
        print(f'painted extent (lambda): x {min(xs)}..{max(xs)+1}, y {min(ys)}..{max(ys)+1} (plan cell {W} x {H} = {W*H*cp.LAMBDA_UM**2:.2f} um^2)')
        if (min(xs), min(ys), max(xs) + 1, max(ys) + 1) != (0, 0, W, H):
            print('EXTENT differs from the plan cell box'); bad += 1
    return bad

def label_compare(labels, LABELS):
    bad = 0
    want = [(name, 'metal1', x1, y1, x2, y2, i) for i, (name, x1, y1, x2, y2) in enumerate(LABELS, 1)]
    print('labels in the .mag (name, layer, x1, y1, x2, y2, port index):')
    for l in labels: print('  ', l)
    for w in want:
        if w not in labels: print('LABEL MISMATCH, expected', w); bad += 1
    if len(labels) != len(want): print(f'LABEL COUNT {len(labels)} (expected {len(want)})'); bad += 1
    print('port order from the .mag indices:', ' '.join(l[0] for l in sorted(labels, key=lambda q: (q[-1] or 99))),
          '| expected', ' '.join(l[0] for l in LABELS))
    return bad

def parent_label_compare(labels, LABELS):
    """rev 1: in the hierarchical parent tspc11 the six port labels sit over subcell metal1 only, so Magic stores
    them on 'space' (run1_draw). Accept 'space' or 'metal1' there; name, position and port index must match.
    The flat cell (used for DRC, extraction and LVS) is still required to have every label on metal1."""
    bad = 0
    print('labels in the .mag (name, layer, x1, y1, x2, y2, port index):')
    for l in labels: print('  ', l)
    for i, (name, x1, y1, x2, y2) in enumerate(LABELS, 1):
        hit = [l for l in labels if l[0] == name and l[2:] == (x1, y1, x2, y2, i)]
        if not hit: print('LABEL MISMATCH, expected', (name, 'metal1|space', x1, y1, x2, y2, i)); bad += 1
        elif hit[0][1] not in ('metal1', 'space'): print('LABEL LAYER', hit[0]); bad += 1
        elif hit[0][1] == 'space': print(f'NOTE label {name}: stored on space (parent has no metal1 there; the subcell metal1 is under it)')
    if len(labels) != len(LABELS): print(f'LABEL COUNT {len(labels)} (expected {len(LABELS)})'); bad += 1
    return bad

def main():
    which, mag = sys.argv[1], sys.argv[2]
    plan = 'tspc9' if which == 'tspc9' else 'tspc11'
    W, H, RECTS, LABELS = pt.load(plan)
    got, unknown, labels, header, uses, rects = read_mag(mag)
    print(f'Step 5F-T {which}: {os.path.basename(mag)} vs the approved plan {os.path.relpath(pt.plan_path(plan))}')
    print('mag header:', ' | '.join(header))
    bad = 0
    if which in ('tspc9', 'tspc11_flat'):
        exp, notes = cp.paint(RECTS, W, H)
        for n in notes: print('NOTE (plan paint model)', n)
        bad += raster_compare(exp, got, W, H)
        if uses: print('UNEXPECTED subcell uses in a flat cell:', uses); bad += len(uses)
    else:
        INST, PAR = pt.load_extra()
        print('subcell uses in the .mag:', uses)
        want = sorted((c, (1, 0, x, 0, 1, y)) for c, x, y in INST)
        have = sorted((u['cell'], u['transform']) for u in uses)
        print('expected (cell, transform a b c d e f):', want)
        if have != want: print('INSTANCES DIFFER from the plan'); bad += 1
        else: print('instances: equal to the plan (tspc9 at 0 0, inv at 66 0, no rotation or mirror)')
        exp, _ = cp.paint(PAR, W, H)
        bad += sum(1 for pl in ('well', 'active') if got[pl])
        d = sorted(set(exp['metal']) ^ set(got['metal']))
        print(f'parent paint: {rects} | expected {[r[1:6] for r in PAR]} | differing squares {len(d)}')
        bad += len(d)
    for u in unknown: print('UNEXPECTED', u); bad += 1
    bad += parent_label_compare(labels, LABELS) if which == 'tspc11' else label_compare(labels, LABELS)
    print(f'RESULT: PASS, {which} equals the approved plan' if bad == 0 else f'RESULT: FAIL, {bad} difference(s)')

main()
