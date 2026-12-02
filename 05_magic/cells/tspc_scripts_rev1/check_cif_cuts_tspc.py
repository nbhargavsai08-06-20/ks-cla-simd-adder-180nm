#!/usr/bin/env python3
"""Step 5F-T: list the contact cuts Magic generated in a CIF file and compare them with the cuts expected from
the approved plan (Bhargav Sai N, 2025102032). NEW file; same method as gate3_scripts_rev1/check_cif_cuts_gate.py
(unchanged): every ndc/pdc/psc/nsc region -> CCA, every pc region -> CCP, 'squares 09 18 36' (cellplan.cuts).
Only the boxes of the top cell are read (the flat cell and tspc9 have no subcells).
Usage: check_cif_cuts_tspc.py tspc9|tspc11 <file.cif>     (tspc11 = the flattened tspc11_flat.cif)"""
import sys, os, re
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import plan_table_tspc as pt
import cellplan as cp

plan, cif = sys.argv[1], sys.argv[2]
W, H, RECTS, LABELS = pt.load(plan)
g, _ = cp.paint(RECTS, W, H)
want = {'CCA': [], 'CCP': []}
for t, r in cp.contact_regions(g):
    want['CCP' if t == 'pc' else 'CCA'] += [tuple(float(v) for v in c) for c in cp.cuts(r)]
for k in want: want[k] = sorted(want[k])
txt = open(cif).read()
scale, boxes, layer, cellname, ncells = 1.0, {}, None, None, 0
for stmt in txt.split(';'):
    s = stmt.strip()
    m = re.match(r'DS\s+\d+\s+(\d+)\s+(\d+)', s)
    if m: scale = int(m.group(1)) / int(m.group(2)); ncells += 1; continue
    m = re.match(r'9\s+(\S+)', s)
    if m: cellname = m.group(1); continue
    m = re.match(r'L\s+(\w+)', s)
    if m: layer = m.group(1); continue
    m = re.match(r'B\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)', s)
    if m and layer:
        L, Wd, cx, cy = (int(v) * scale / 9.0 for v in m.groups())
        boxes.setdefault(layer, []).append((cx - L / 2, cy - Wd / 2, cx + L / 2, cy + Wd / 2))
print(f'Step 5F-T {plan}: generated contact cuts in {os.path.basename(cif)} (lambda), CIF cell name {cellname}, {ncells} cell definition(s)')
print('CIF layers and box counts:', {k: len(v) for k, v in sorted(boxes.items())})
bad = 0 if ncells == 1 else 1
for lay, w in want.items():
    got = sorted(tuple(round(v, 3) for v in b) for b in boxes.get(lay, []))
    print(f'{lay}: {len(got)} cut(s) generated, {len(w)} expected')
    print(f'   generated: {got}')
    print(f'   cut sizes (lambda): {sorted({(round(b[2]-b[0], 3), round(b[3]-b[1], 3)) for b in got})}')
    if got != w: print(f'{lay}: DIFFERS from the plan {w}'); bad += 1
print(f'RESULT: PASS, cuts equal the plan ({len(want["CCA"])} active, {len(want["CCP"])} poly)' if bad == 0 else f'RESULT: FAIL, {bad} difference(s)')
