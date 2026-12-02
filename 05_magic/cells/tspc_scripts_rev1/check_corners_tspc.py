#!/usr/bin/env python3
"""Step 5F-T rev 1: Magic-style CONCAVE-CORNER width check on a plan (Bhargav Sai N, 2025102032). NEW file.
Why: in tspc11/run1_draw Magic reported "Metal1 width < 3" at {62 40 65 41}, which the plan checker
(plan_tools/cellplan.py, square-cover width test, left unchanged) did not see. Magic checks width from every
edge, and where an edge ends at an inside (concave) corner it also checks a d x d square on the material side,
past the end of the edge. Two rectangles joined with a 1-lambda offset fail that test even though every
material square lies inside some full d x d square. This script adds that test for metal1 (d 3), active (d 3),
poly (d 2) and the wells (d 12), on the same 1-lambda raster as cellplan.paint.
Usage:
  check_corners_tspc.py plan tspc9|tspc11     plan tables (tspc11 = flat view, plan rev 1)
  check_corners_tspc.py validate <make_*_plan.py | *_table.py> ...   any plan files with a RECTS list (read with ast)
Last line: RESULT: PASS/FAIL. [Derived] geometry check; it is NOT a Magic DRC result."""
import ast, os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import plan_table_tspc as pt
import cellplan as cp

RULES = [('metal', cp.M1_ALL, 3, 'Metal1 width < 3'), ('active', cp.DIFF_ALL, 3, 'Diffusion width < 3'),
         ('active', cp.POLY_ALL, 2, 'Poly width < 2'), ('well', {'nwell'}, 12, 'N-well width < 12'),
         ('well', {'pwell'}, 12, 'P-well width < 12')]

def corner_errors(S, d):
    """S = set of material squares (x, y). Returns a sorted list of (x, y, where) at concave corners that fail."""
    errs = set()
    for T in (False, True):                       # vertical edges, then horizontal edges (by transposing)
        M = {(y, x) for x, y in S} if T else S
        edges = {}
        for (x, y) in M:
            for side, nx in ((-1, x - 1), (1, x + 1)):
                if (nx, y) not in M:
                    edges.setdefault((x if side == -1 else x + 1, side), set()).add(y)
        for (ex, side), ys in edges.items():
            ys = sorted(ys); runs = []; s = p = ys[0]
            for y in ys[1:]:
                if y != p + 1: runs.append((s, p + 1)); s = y
                p = y
            runs.append((s, p + 1))
            space_col = ex if side == 1 else ex - 1
            mat_cols = range(ex - d, ex) if side == 1 else range(ex, ex + d)
            for y0, y1 in runs:
                for yc, ext in ((y0 - 1, range(y0 - d, y0)), (y1, range(y1, y1 + d))):
                    if (space_col, yc) in M:      # the edge ends at a concave corner
                        if any((x, y) not in M for x in mat_cols for y in ext):
                            pt_ = (ex, y0 if yc < y0 else y1)
                            errs.add((pt_[1], pt_[0]) if T else pt_)
    return sorted(errs)

def check(rects, W, H, title):
    g, _ = cp.paint(rects, W, H)
    bad = 0
    print(f'== {title}')
    for plane, types, d, rule in RULES:
        S = cp.cells_of(g, plane, types)
        if not S: continue
        e = corner_errors(S, d)
        print(f'{"OK  " if not e else "FAIL"} | {rule} (concave-corner extension, d = {d}) | {len(e)} corner(s) {e[:6] if e else ""}')
        bad += len(e)
    return bad

def rects_of(path):
    for node in ast.parse(open(path).read()).body:
        if isinstance(node, ast.Assign) and isinstance(node.targets[0], ast.Name) and node.targets[0].id == 'RECTS':
            return ast.literal_eval(node.value)

if __name__ == '__main__':
    mode = sys.argv[1]
    print('Step 5F-T rev 1 concave-corner width check [Derived, plan geometry; not a Magic DRC result]')
    bad = 0
    if mode == 'plan':
        cell = sys.argv[2]
        W, H, RECTS, _ = pt.load(cell)
        bad = check(RECTS, W, H, f'{cell} plan: {os.path.relpath(pt.plan_path(cell))}')
        print(f'RESULT: PASS, {cell} plan has no concave-corner width error' if bad == 0 else f'RESULT: FAIL, {bad} corner error(s)')
    else:
        nfail = 0
        for f in sys.argv[2:]:
            r = rects_of(f)
            if not r: print(f'== {f}: no RECTS list, skipped'); continue
            W = max(q[4] for q in r); H = max(q[5] for q in r)
            b = check(r, W, H, os.path.relpath(f)); nfail += (b > 0); bad += b
        print(f'RESULT: {bad} corner error(s) in {nfail} file(s)')
