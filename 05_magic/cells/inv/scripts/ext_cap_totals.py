#!/usr/bin/env python3
"""Step 5C INV, decision E0-2: capacitance per net from inv.ext (aF resolution) next to the rounded
ext2spice values in inv_pex.spice (0.01 fF) (Bhargav Sai N, 2025102032).
.ext 'node' lines carry the node's capacitance to substrate (field 3, aF); 'cap' lines carry coupling
capacitance between two nodes (aF). Usage: ext_cap_totals.py inv.ext inv_pex.spice"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spice_parse import read

ext, pexp = sys.argv[1], sys.argv[2]
nodes, caps, subcap = {}, [], {}
for l in open(ext):
    s = l.split()
    if not s: continue
    if s[0] == 'node': nodes[s[1].strip('"')] = float(s[3])
    elif s[0] == 'cap': caps.append((s[1].strip('"'), s[2].strip('"'), float(s[3])))
    elif s[0] == 'subcap': subcap[s[1].strip('"')] = float(s[2])
pex = read(pexp)
print('Step 5C INV capacitance totals [Meas, Magic extraction, style TSMC0.18um(tsmc18)from:t11b]')
print('\nCoupling capacitors (.ext aF | ext2spice fF as printed):')
pc = {frozenset((a.lower(), b.lower())): c for a, b, c in pex['caps']}
for a, b, c in caps:
    p = pc.get(frozenset((a.lower(), b.lower())))
    print(f'   {a:4s} - {b:4s}: {c:9.3f} aF | {"%.2f fF" % (p*1e15) if p is not None else "not in netlist"}')
print('\nNode capacitance to substrate (.ext node field), and subcap lines:')
for n, c in nodes.items(): print(f'   {n:4s}: {c:12.4g} aF')
for n, c in subcap.items(): print(f'   subcap {n}: {c} aF')
print('\nCoupling capacitance attached to each net (.ext aF vs the rounded netlist), plus substrate capacitance:')
print(f'   {"net":4s} {".ext coupling aF":>17s} {"netlist fF":>11s} {"rounding diff aF":>17s} {"substrate aF (.ext)":>20s}')
for n in nodes:
    t_ext = sum(c for a, b, c in caps if n in (a, b))
    t_net = sum(c for a, b, c in pex['caps'] if n.lower() in (a.lower(), b.lower()))
    print(f'   {n:4s} {t_ext:17.3f} {t_net*1e15:11.3f} {t_net*1e18 - t_ext:17.3f} {nodes[n]:20.4g}')
lump = sum(c for a, b, c in caps if 'out' in (a, b)) + nodes.get('out', 0)
print(f'\nOutput net wiring load seen by the DUT (all caps on "out", .ext): {lump:.3f} aF = {lump/1000:.4f} fF')
print(f'RESULT: OK, {len(caps)} coupling caps in .ext, {len(pex["caps"])} capacitors in the netlist; out total {lump/1000:.4f} fF')
