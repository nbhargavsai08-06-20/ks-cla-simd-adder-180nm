#!/usr/bin/env python3
"""Step 5E: same-shape notch check for a plan rectangle table (Bhargav Sai N, 2025102032). NEW file.
Why: the OAI21 run1_draw Magic DRC flagged "Metal1 spacing < 3" at box 35 28 37 34, a 1-lambda notch between
two metal1 rectangles of the SAME net (nMOS y contact x 30-34 and output vertical x 35-38, at y 28-31).
plan_tools/cellplan.py checks spacing between different shapes only, so it could not see this. Magic applies the
spacing rules inside one shape as well. This script scans each layer group of the painted plan, row by row and
column by column, and reports every gap of 1..(min-1) lambda between two painted squares of the same group.
Groups and minimum spacing (tech file): metal1 (all metal-plane types) 3 [L13408]; poly (poly, pc, nfet, pfet) 3
[L13159]; diffusion (all diffusion and diffusion-contact types) 3 [L13108]. Corner-to-corner gaps are not scanned.
Usage: check_plan_notches.py <make_<cell>_plan.py> [...]"""
import sys, os, ast
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '../plan_tools'))
import cellplan as cp

GROUPS = {'metal1': (None, 3, 'L13408'), 'poly': ({'poly', 'pc', 'nfet', 'pfet'}, 3, 'L13159'),
          'diffusion': ({'ndiff', 'pdiff', 'ndc', 'pdc', 'nfet', 'pfet', 'psc', 'nsc'}, 3, 'L13108')}

def load(path):
    v = {}
    for n in ast.parse(open(path).read()).body:
        if isinstance(n, ast.Assign):
            t = n.targets[0]
            names = [t.id] if isinstance(t, ast.Name) else [e.id for e in t.elts] if isinstance(t, ast.Tuple) else []
            if any(x in ('W', 'H', 'RECTS') for x in names):
                val = ast.literal_eval(n.value)
                v.update({names[0]: val} if len(names) == 1 else dict(zip(names, val)))
    return v['W'], v['H'], v['RECTS']

def notches(W, H, RECTS):
    g, _ = cp.paint(RECTS, W, H)
    out = []
    for name, (types, mn, rule) in GROUPS.items():
        plane = g['metal'] if types is None else g['active']
        S = {k for k, t in plane.items() if types is None or t in types}
        for y in range(H):
            row = [x for x in range(W) if (x, y) in S]
            out += [(name, rule, f'x {a+1}..{b}', f'y {y}..{y+1}', b - a - 1) for a, b in zip(row, row[1:]) if 1 < b - a <= mn]
        for x in range(W):
            col = [y for y in range(H) if (x, y) in S]
            out += [(name, rule, f'x {x}..{x+1}', f'y {a+1}..{b}', b - a - 1) for a, b in zip(col, col[1:]) if 1 < b - a <= mn]
    return out

bad = 0
for p in sys.argv[1:]:
    W, H, R = load(p)
    n = notches(W, H, R)
    print(f'{os.path.relpath(p)}: {len(n)} gap(s) below the minimum inside one layer group')
    for x in n: print('   NOTCH', x)
    bad += len(n)
print('RESULT: PASS, no notches' if bad == 0 else f'RESULT: FAIL, {bad} notch square(s)')
