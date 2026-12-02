"""rev2 full check = verify.py (widths, connectivity) + corner-aware spacing + contact clearance (cell-pm12c pins exempt)."""
import json, sys, subprocess
from geom import CELLS, xf
f = sys.argv[1]
o = subprocess.run(['python3', 'verify.py', f], capture_output=True, text=True).stdout
for l in o.splitlines():
    if l.startswith(('rule', 'connectivity', 'SHORTS', 'OPENS', 'nets')): print('  verify.py |', l[:160])
o = subprocess.run(['python3', 'cornercheck.py', f], capture_output=True, text=True).stdout
for l in o.splitlines(): print('  corner    |', l)
P = json.load(open('place_5f_g18.json')); pl = P['place']; R = json.load(open(f))
ex = set()  # variant cells: the parent has no m2c at the 32 a/c pins
v2p = {tuple(v): k for net, (T, vs) in R['state'].items() for k, v in vs.items()}
CON = ('polycontact','ndcontact','pdcontact','psubstratepcontact','nsubstratencontact','pm12contact')
cons = [xf(r, v['x'], v['y'], v['flip']) for n, v in pl.items() for k in CON for r in CELLS[v['type']]['lay'].get(k, [])]
hits = set()
for net, l, r in R['geo']:
    if l != 'm2c': continue
    pin = v2p.get((r[0], r[1]), 'fixed:' + net)
    if pin in ex: continue
    for c in cons:
        if min(r[2], c[2]) - max(r[0], c[0]) >= 0 and min(r[3], c[3]) - max(r[1], c[1]) >= 0: hits.add(pin)
print('  contacts  | parent m2c touching/overlapping a cell contact:', len(hits), sorted(hits)[:10], '| exempt cell-pm12c pins:', len(ex))
