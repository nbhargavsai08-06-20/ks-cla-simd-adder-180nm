"""Step 5E (gate3_scripts_rev1 copy; only change: reads <cell>/plan_rev1/, the approved OAI21 rev 1 plan): read the APPROVED rectangle table of a cell from its plan script (Bhargav Sai N, 2025102032).
The plan script (05_magic/cells/<cell>/plan/make_<cell>_plan.py) is only parsed with ast, never run or
changed, so the drawn cell uses exactly the approved numbers."""
import ast, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '../plan_tools'))   # cellplan.py: paint model, cuts, mini-extractor

def plan_path(cell):
    return os.path.join(HERE, f'../{cell}/plan_rev1/make_{cell}_plan.py')   # gate3_scripts_rev1: approved rev 1 plan (Nov 8)

def load(cell):
    src = open(plan_path(cell)).read()
    vals = {}
    for node in ast.parse(src).body:
        if isinstance(node, ast.Assign) and isinstance(node.targets[0], (ast.Name, ast.Tuple)):
            t = node.targets[0]
            names = [t.id] if isinstance(t, ast.Name) else [e.id for e in t.elts]
            if any(n in ('W', 'H', 'RECTS', 'LABELS') for n in names):
                v = ast.literal_eval(node.value)
                if len(names) == 1: vals[names[0]] = v
                else: vals.update(dict(zip(names, v)))
    return vals['W'], vals['H'], vals['RECTS'], vals['LABELS']
