"""Step 5F-T: read the APPROVED TSPC plan tables (Bhargav Sai N, 2025102032). tspc_scripts_rev1/ copy (run 2):
tspc11 is read from tspc11/plan_rev1/ (fix G1, joiner #120 at x 59-70); tspc9 still from tspc11/plan/ (unchanged).
The plan scripts 05_magic/cells/tspc11/plan/make_tspc9_plan.py and make_tspc11_plan.py are only parsed with
ast, never run or changed, so the drawn cells use exactly the approved numbers.
  tspc9  -> W, H, RECTS, LABELS                    (the new 9T cell)
  tspc11 -> W, H, RECTS (flat view), LABELS, plus INSTANCES and PARENT_RECTS via load_extra()"""
import ast, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '../plan_tools'))   # cellplan.py: paint model, cuts, mini-extractor

def plan_path(cell):
    return os.path.join(HERE, f'../tspc11/{"plan_rev1" if cell == "tspc11" else "plan"}/make_{cell}_plan.py')

def _vals(cell, want):
    vals = {}
    for node in ast.parse(open(plan_path(cell)).read()).body:
        if isinstance(node, ast.Assign) and isinstance(node.targets[0], (ast.Name, ast.Tuple)):
            t = node.targets[0]
            names = [t.id] if isinstance(t, ast.Name) else [e.id for e in t.elts]
            if any(n in want for n in names):
                v = ast.literal_eval(node.value)
                if len(names) == 1: vals[names[0]] = v
                else: vals.update(dict(zip(names, v)))
    return vals

def load(cell):
    v = _vals(cell, ('W', 'H', 'RECTS', 'LABELS'))
    return v['W'], v['H'], v['RECTS'], v['LABELS']

def load_extra():
    """tspc11 parent: INSTANCES [(cell, x, y)] and the parent-only rectangles (#120, the qb9 joiner)"""
    v = _vals('tspc11', ('INSTANCES', 'RECTS'))
    return v['INSTANCES'], [r for r in v['RECTS'] if r[0] == 120]
