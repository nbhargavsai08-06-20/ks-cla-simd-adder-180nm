#!/usr/bin/env python3
"""Step 5F-T case f_hand: clock poly resistance inserted by hand into the mapped C-extracted TSPC11 netlist
(Bhargav Sai N, 2025102032). NEW file. Cross-check for (or, if Magic extresist gives no clk resistance, stand-in
for) the extracted RC case f. The geometry comes from the approved plan, which mag_vs_plan proved equal to the
drawn cell; the poly sheet resistance and the poly-contact resistance are read from the tech file IN PLACE.
Model: the clk port (metal1 pad) - pc cut - poly node at the pc centre (46,54); poly segments along the centre
lines of column 4 (x 46), the bridge (y 4) and column 2 (x 20) to the channel centres of the four clk gates:
  MP2 (46,73), MN3A (46,21), MN2B (20,21), MP1B (20,63); R = Rsheet x length / width (width 2 lambda).
Each clk gate is moved to its own node; all capacitors stay where extraction put them (lumped on clk) [Assump].
Usage: clk_rc_hand.py <tech file> <mapped pex netlist> <out netlist>"""
import sys, re, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spice_parse import read

tech, src, dst = sys.argv[1:4]
rs = rc = None
for i, l in enumerate(open(tech, errors='replace'), 1):
    s = l.split()
    if len(s) >= 3 and s[0] == 'resist' and s[1].startswith('(poly,') and s[1].endswith('/active') and rs is None:
        rs = (float(s[2]) / 1000.0, i)
    if len(s) >= 4 and s[0] == 'contact' and s[1] == 'pc' and rc is None:
        rc = (float(s[3]) / 1000.0, i)
assert rs and rc, 'poly sheet / pc contact resistance not found in the tech file'
print(f'tech (read in place): poly sheet {rs[0]} ohm/sq (line {rs[1]}), pc contact {rc[0]} ohm per cut (line {rc[1]})')
Wp = 2.0
P = {'pc': (46, 54), 'mp2': (46, 73), 'mn3a': (46, 21), 'br4': (46, 4), 'br2': (20, 4), 'mn2b': (20, 21), 'mp1b': (20, 63)}
SEG = [('clkp', 'mp2'), ('clkp', 'mn3a'), ('mn3a', 'br4'), ('br4', 'br2'), ('br2', 'mn2b'), ('mn2b', 'mp1b')]
def L(a, b):
    pa, pb = P['pc' if a == 'clkp' else a], P[b]
    return abs(pa[0] - pb[0]) + abs(pa[1] - pb[1])
R = [('Rpc', 'clk', 'clk_pc', rc[0], 'pc cut, metal1 pad -> poly')]
node = {'clkp': 'clk_pc', 'mp2': 'clk_mp2', 'mn3a': 'clk_mn3a', 'br4': 'clk_br4', 'br2': 'clk_br2', 'mn2b': 'clk_mn2b', 'mp1b': 'clk_mp1b'}
for a, b in SEG:
    R.append((f'Rp_{b}', node[a], node[b], rs[0] * L(a, b) / Wp, f'poly {L(a, b)} lambda / {Wp:g} = {L(a, b)/Wp:g} sq'))
n = read(src)
IDENT = {('pfet', frozenset({'vdd', 'y'})): 'clk_mp2', ('nfet', frozenset({'qb9', 's3'})): 'clk_mn3a',
         ('nfet', frozenset({'s2', 'gnd'})): 'clk_mn2b', ('pfet', frozenset({'s1', 'x'})): 'clk_mp1b'}
out, moved = [], {}
lines = open(src).read().splitlines()
for l in lines:
    s = l.split()
    if s and s[0][0] in 'Mm' and len(s) >= 6 and s[2] == 'clk':
        typ = 'nfet' if s[5] == 'CMOSN' else 'pfet'
        k = (typ, frozenset({s[1], s[3]}))
        assert k in IDENT, f'unexpected clk device {l}'
        s[2] = IDENT[k]; moved[IDENT[k]] = s[0]; l = ' '.join(s)
    if s and s[0].lower() == '.ends':
        out.append('* ---- hand-inserted clk poly resistance (clk_rc_hand.py) ----')
        for name, a, b, v, why in R: out.append(f'{name} {a} {b} {v:.4g}')
    out.append(l)
assert len(moved) == 4, f'expected 4 clk gates, moved {moved}'
open(dst, 'w').write('\n'.join(out) + '\n')
tot = {}
acc = {'clk_pc': rc[0]}
for name, a, b, v, why in R[1:]: acc[b] = acc[a] + v
for name, a, b, v, why in R: print(f'{name:9s} {a:9s} -> {b:9s} {v:8.2f} ohm   {why}')
print('series R from the clk pin to each clk gate: ' + ', '.join(f'{k} {acc[k]:.1f} ohm' for k in ('clk_mp2', 'clk_mn3a', 'clk_mn2b', 'clk_mp1b')))
print(f'gates moved: {moved}')
print(f'RESULT: OK, {len(R)} resistors; clk pin -> MP1B gate {acc["clk_mp1b"]:.1f} ohm, -> MN2B gate {acc["clk_mn2b"]:.1f} ohm')
