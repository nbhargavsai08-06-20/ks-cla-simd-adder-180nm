#!/usr/bin/env python3
"""Step 5D: validate the plan checker on the accepted Step 5C INV before trusting it for NAND2/NOR2
(Bhargav Sai N, 2025102032). Run from 05_magic/cells/plan_tools:  python3 -B validate_on_inv.py
Reads (never writes) ../inv/scripts/inv_rev1_table.py and ../../../04_spice/cla4/lib/cells_4f.sp.
Known truth for the INV (Step 5C run1_draw, [Meas]): Magic DRC 0 errors; extracted nfet W 0.90 um,
pfet W 1.80 um, AS=AD 0.405 / 0.81 um2, PS=PD 2.70 / 4.50 um; 13 cuts.
Expected here: 0 FAIL on the accepted geometry, and a FAIL for each deliberately broken copy."""
import os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import cellplan as cp
import plan_report as pr

ns = {}
exec(open(os.path.join(HERE, '../inv/scripts/inv_rev1_table.py')).read(), ns)
RECTS, PORTS = ns['RECTS'], ns['PORTS']
LABELS = [(n, x1, y1, x2, y2) for _, n, x1, y1, x2, y2 in PORTS]
CELLS_SP = os.path.join(HERE, '../../../04_spice/cla4/lib/cells_4f.sp')
W, H = 24, 94

def run(rects, tag):
    A = pr.analyse('inv', rects, LABELS, W, H, CELLS_SP, 'inv')
    nf = A['chk'].report() + A['nbad'] + len(A['probs'])
    fails = [r for r in A['chk'].rows if r[0].startswith('FAIL')]
    return nf, fails, A

out = []
nf, fails, A = run(RECTS, 'accepted')
out.append(f'accepted INV rev 1 geometry: {len(A["chk"].rows)} rule checks, failures = {nf} (expected 0)')
for f in fails: out.append('   ' + ' | '.join(map(str, f)))
ncut = sum(len(cp.cuts(r)) for t, r in A['regs'])
out.append(f'cuts predicted: {ncut} (Magic generated 13 [Meas, run1_draw/verify/cif_cuts.log])')
for d in A['devs']:
    out.append(f"device {d['kind']} g={d['gate']} s/d={d['sd']} b={d['bulk']} W={d['W']} L={d['L']}")
for (nm, k), v in sorted(A['nodes'].items()):
    out.append(f"node {nm} ({k}): area {v['area']} l2 = {v['area']*0.0081:.4f} um2, perim {v['perim']} l = {v['perim']*0.09:.3f} um")
out.append('Magic [Meas]: nfet AS=AD 0.405 um2 PS=PD 2.70 um; pfet AS=AD 0.81 um2 PS=PD 4.50 um')
for r in A['cmp']: out.append(r)
ok_base = nf == 0 and ncut == 13

# deliberately broken copies: each must produce at least one FAIL of the named rule
def mutate(n, new):
    return [((r[0], r[1]) + tuple(new) + (r[6],)) if r[0] == n else r for r in RECTS]
cases = [
    ('m1 input pad moved 1 right (2 from output strap)', mutate(19, (5, 34, 12, 40)), 'L13408'),
    ('gate end-cap shortened to 2 below the nMOS', mutate(11, (11, 9, 13, 66)), 'L13171'),
    ('poly contact moved down to touch the poly pad edge near ndiff', mutate(13, (7, 22, 11, 26)), 'L1340'),
    ('pMOS diffusion moved 1 closer to the n-well edge', mutate(4, (6, 42, 18, 62)), 'L131'),
    ('p-tie moved 1 closer to the nMOS', mutate(9, (6, 4, 10, 8)), 'L131'),
    ('VDD strap narrowed to 2', mutate(17, (6, 63, 8, 86)), 'L12979'),
]
allcaught = True
for name, rects, rule in cases:
    nf, fails, A = run(rects, name)
    hit = [f for f in fails if rule in f[4]]
    allcaught &= bool(hit)
    out.append(f"negative test '{name}': {nf} failure(s); expected rule {rule} flagged: {'YES' if hit else 'NO'}")
    for f in fails[:4]: out.append('   ' + ' | '.join(map(str, f)))
# pin-swap test: the comparison with cells_4f.sp must notice if the A and B labels are exchanged
# (A must drive the transistor next to the output in both gates)
swapcaught = True
for cell in ('nand2', 'nor2'):
    ns2 = {'__file__': os.path.join(HERE, f'../{cell}/plan/make_{cell}_plan.py'), '__name__': 'plan'}
    exec(open(ns2['__file__']).read(), ns2)
    lab = [(('b' if n == 'a' else 'a' if n == 'b' else n), *xy) for n, *xy in ns2['LABELS']]
    lab = sorted(lab, key=lambda l: ['a', 'b', 'y', 'vdd', 'gnd'].index(l[0]))
    A2 = pr.analyse(cell, ns2['RECTS'], lab, ns2['W'], ns2['H'], CELLS_SP, cell)
    caught = A2['nbad'] > 0
    swapcaught &= caught
    out.append(f"pin-swap test on the {cell.upper()} plan (labels a and b exchanged): mismatch reported = {'YES' if caught else 'NO'} ({A2['nbad']} failed device matches)")
out.append(f'RESULT: {"PASS" if ok_base and allcaught and swapcaught else "FAIL"}: accepted INV clean = {ok_base}, '
           f'all {len(cases)} broken copies caught = {allcaught}, A/B swaps caught = {swapcaught}')
print('\n'.join(out))
