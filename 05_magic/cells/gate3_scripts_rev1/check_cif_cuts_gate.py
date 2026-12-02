#!/usr/bin/env python3
"""Step 5E: list the contact cuts Magic generated in <cell>.cif and compare them with the cuts expected
from the approved plan (Bhargav Sai N, 2025102032). Expected cuts: every ndc/pdc/psc/nsc region -> CCA and
every pc region -> CCP, placed with the cifoutput rule 'squares 09 18 36' (plan_tools/cellplan.cuts).
CIF 'DS 1 a b' scales coordinates by a/b centimicron; lambda = 9 centimicron (cifoutput scalefactor 9).
Usage: check_cif_cuts_gate.py <cell> <cell>.cif"""
import sys, os, re
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import plan_table as pt
import cellplan as cp

cell, cif = sys.argv[1], sys.argv[2]
W, H, RECTS, LABELS = pt.load(cell)
g, _ = cp.paint(RECTS, W, H)
want = {'CCA': [], 'CCP': []}
for t, r in cp.contact_regions(g):
    want['CCP' if t == 'pc' else 'CCA'] += [tuple(float(v) for v in c) for c in cp.cuts(r)]
for k in want: want[k] = sorted(want[k])

txt = open(cif).read()
scale = 1.0
boxes, layer, cellname = {}, None, None
for stmt in txt.split(';'):
    s = stmt.strip()
    m = re.match(r'DS\s+\d+\s+(\d+)\s+(\d+)', s)
    if m: scale = int(m.group(1)) / int(m.group(2)); continue
    m = re.match(r'9\s+(\S+)', s)
    if m: cellname = m.group(1); continue
    m = re.match(r'L\s+(\w+)', s)
    if m: layer = m.group(1); continue
    m = re.match(r'B\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)', s)
    if m and layer:
        L, Wd, cx, cy = (int(v) * scale / 9.0 for v in m.groups())   # -> lambda
        boxes.setdefault(layer, []).append((cx - L / 2, cy - Wd / 2, cx + L / 2, cy + Wd / 2))
print(f'Step 5E {cell}: generated contact cuts in {os.path.basename(cif)} (lambda), CIF cell name {cellname}')
print('CIF layers and box counts:', {k: len(v) for k, v in sorted(boxes.items())})
bad = 0
for lay, w in want.items():
    got = sorted(tuple(round(v, 3) for v in b) for b in boxes.get(lay, []))
    print(f'{lay}: {len(got)} cut(s) generated, {len(w)} expected')
    print(f'   generated: {got}')
    sizes = sorted({(round(b[2] - b[0], 3), round(b[3] - b[1], 3)) for b in got})
    print(f'   cut sizes (lambda): {sizes}')
    if got != w:
        print(f'{lay}: DIFFERS from the plan {w}'); bad += 1
na, npc = len(want['CCA']), len(want['CCP'])
print(f'RESULT: PASS, cuts equal the plan ({na} active, {npc} poly)' if bad == 0 else f'RESULT: FAIL, {bad} layer(s) differ')
