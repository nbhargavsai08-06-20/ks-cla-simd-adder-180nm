#!/usr/bin/env python3
"""Step 5F-T: capacitance per net from <cell>.ext (aF) next to the rounded ext2spice values (0.01 fF), and the
resistors of the RC netlist (Bhargav Sai N, 2025102032). NEW file; same method as gate3_scripts_rev1/ext_cap_totals_gate3.py.
Every value is [Meas] from Magic extraction, style TSMC0.18um(tsmc18)from:t11b (models are run T64H: an uncertainty).
Usage: ext_cap_totals_tspc.py <file.ext> <pex.spice> [map.json] [rc.spice]"""
import sys, os, json
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spice_parse import read

ext, pexp = sys.argv[1], sys.argv[2]
mp = json.load(open(sys.argv[3])) if len(sys.argv) > 3 else {}
rcp = sys.argv[4] if len(sys.argv) > 4 else None
nm = lambda n: mp.get(n, n)
nodes, caps, style = {}, [], ''
for l in open(ext):
    s = l.split()
    if not s: continue
    if s[0] == 'node': nodes[s[1].strip('"')] = float(s[3])
    elif s[0] == 'cap': caps.append((s[1].strip('"'), s[2].strip('"'), float(s[3])))
    elif s[0] == 'style': style = ' '.join(s[1:])
pex = read(pexp)
print(f'Capacitance from {os.path.basename(ext)} [Meas, Magic extraction, style {style}]; internal names mapped {mp}')
print('\nCoupling capacitors (.ext aF):')
for a, b, c in sorted(caps, key=lambda q: -q[2]): print(f'   {nm(a):10s} - {nm(b):10s}: {c:9.3f} aF')
print('\nPer net: coupling total (.ext aF), netlist total (fF), substrate (.ext node field, aF):')
tot = {}
for n in nodes:
    t_ext = sum(c for a, b, c in caps if n in (a, b))
    t_net = sum(c for a, b, c in pex['caps'] if n.lower() in (a.lower(), b.lower()))
    tot[nm(n)] = t_ext + nodes[n]
    print(f'   {nm(n):10s} {t_ext:10.3f} aF  {t_net*1e15:8.3f} fF  substrate {nodes[n]:10.4g} aF')
if rcp and os.path.exists(rcp):
    rc = read(rcp)
    print(f'\nResistors in {os.path.basename(rcp)}: {len(rc["res"])}')
    for name, a, b, v in rc['res']: print(f'   {name:8s} {a:16s} {b:16s} {v:10.3f} ohm')
    clk = [r for r in rc['res'] if 'clk' in r[1].lower() or 'clk' in r[2].lower()]
    print(f'clk-net resistors: {len(clk)}, total of their values {sum(r[3] for r in clk):.2f} ohm')
print('RESULT: OK, ' + ', '.join(f'{k} {v/1000:.3f} fF' for k, v in tot.items() if k in ('clk', 'x', 'y', 'qb9', 'q', 'd', 's1', 's2', 's3')))
