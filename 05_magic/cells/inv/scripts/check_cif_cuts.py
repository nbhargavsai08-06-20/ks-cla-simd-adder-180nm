#!/usr/bin/env python3
"""Step 5C INV: list the contact cuts Magic generated in inv.cif and compare them with the plan
(Bhargav Sai N, 2025102032). CIF 'DS 1 a b' scales coordinates by a/b centimicron; lambda = 9 centimicron
(cifoutput scalefactor 9). Usage: check_cif_cuts.py inv.cif"""
import sys, os, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from inv_rev1_table import CUTS

txt = open(sys.argv[1]).read()
scale = 1.0
boxes, layer = {}, None
for stmt in txt.split(';'):
    s = stmt.strip()
    m = re.match(r'DS\s+\d+\s+(\d+)\s+(\d+)', s)
    if m: scale = int(m.group(1)) / int(m.group(2)); continue
    m = re.match(r'L\s+(\w+)', s)
    if m: layer = m.group(1); continue
    m = re.match(r'B\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)\s+(-?\d+)', s)
    if m and layer:
        L, W, cx, cy = (int(v) * scale / 9.0 for v in m.groups())   # -> lambda
        boxes.setdefault(layer, []).append((cx - L / 2, cy - W / 2, cx + L / 2, cy + W / 2))
print('Step 5C INV: generated contact cuts in inv.cif (lambda)')
print('CIF layers and box counts:', {k: len(v) for k, v in sorted(boxes.items())})
bad = 0
for lay, want in CUTS.items():
    got = sorted(tuple(round(v, 3) for v in b) for b in boxes.get(lay, []))
    print(f'{lay}: {len(got)} cut(s): {got}')
    sizes = sorted({(round(b[2] - b[0], 3), round(b[3] - b[1], 3)) for b in got})
    print(f'{lay}: cut sizes {sizes}')
    if got != [tuple(float(v) for v in w) for w in want]:
        print(f'{lay}: DIFFERS from plan {want}'); bad += 1
print('RESULT: PASS, cuts equal the plan (12 active, 1 poly)' if bad == 0 else f'RESULT: FAIL, {bad} layer(s) differ')
