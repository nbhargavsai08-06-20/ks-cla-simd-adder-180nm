#!/usr/bin/env python3
"""Step 5C INV, decision D8: device-list comparison independent of Netgen (Bhargav Sai N, 2025102032).
Checks the extracted netlists against the reference (from cells_4f.sp) and the plan hand calculations:
port order, device count and type, gate/source/drain/bulk nets (source and drain may swap), W, L,
and AS/AD/PS/PD. Usage: compare_devices.py inv_ref.spice inv_lvs.spice inv_pex.spice inv.ext"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spice_parse import read
from inv_rev1_table import HAND

ref, lvs, pex = (read(p) for p in sys.argv[1:4])
ext = sys.argv[4]
bad = []
def chk(ok, what):
    print(('PASS | ' if ok else 'FAIL | ') + what)
    if not ok: bad.append(what)

print('Step 5C INV device-list comparison')
for tag, n in (('reference', ref), ('extracted lvs', lvs), ('extracted pex', pex)):
    print(f'{tag:14s}: .subckt {n["subckt"]} {" ".join(n["ports"])} | {len(n["mos"])} MOSFETs | nodes {sorted(n["nodes"])} | .global {n["globals"]}')
want_ports = ['in', 'out', 'vdd', 'gnd']
chk(ref['ports'] == want_ports, f'reference port order is {want_ports} (cells_4f.sp)')
for tag, n in (('lvs', lvs), ('pex', pex)):
    chk(n['subckt'] == 'inv', f'{tag}: extracted subckt name is inv')
    chk(n['ports'] == want_ports, f'{tag}: extracted port order {n["ports"]} == {want_ports} (E0-3)')
    extra = sorted(n['nodes'] - set(want_ports))
    chk(not extra, f'{tag}: no internal or floating nodes besides the 4 ports (found {extra})')

def key(m):
    return (m['model'].lower(), m['g'], frozenset((m['d'], m['s'])), m['b'])

for tag, n in (('lvs', lvs), ('pex', pex)):
    chk(len(n['mos']) == len(ref['mos']), f'{tag}: device count {len(n["mos"])} == reference {len(ref["mos"])}')
    pool = list(ref['mos'])
    for m in n['mos']:
        hit = next((r for r in pool if key(r) == key(m)), None)
        desc = f'{m["name"]} {m["model"]} d={m["d"]} g={m["g"]} s={m["s"]} b={m["b"]} w={m.get("w")} l={m.get("l")}'
        chk(hit is not None, f'{tag}: {desc} has a reference device with the same type, gate, source/drain pair and bulk')
        if hit is None: continue
        pool.remove(hit)
        for p in ('w', 'l'):
            chk(abs(m[p] - hit[p]) <= 1e-3 * hit[p], f'{tag}: {m["name"]} {p} = {m[p]*1e6:.4f} um, reference {hit[p]*1e6:.4f} um')

print('\nJunction geometry, extracted (pex netlist) vs plan hand calculation [Meas vs Derived]:')
print(f'{"device":8s} {"type":5s} {"W um":>7s} {"AS um2":>8s} {"AD um2":>8s} {"PS um":>7s} {"PD um":>7s} | hand AS=AD, PS=PD')
for m in pex['mos']:
    t = m['model'].lower(); h = HAND.get(t)
    print(f'{m["name"]:8s} {t:5s} {m["w"]*1e6:7.3f} {m.get("as",0)*1e12:8.4f} {m.get("ad",0)*1e12:8.4f} '
          f'{m.get("ps",0)*1e6:7.3f} {m.get("pd",0)*1e6:7.3f} | {h["a"]*1e12:.4f} um2, {h["p"]*1e6:.3f} um')
    for p, hv in (('as', h['a']), ('ad', h['a']), ('ps', h['p']), ('pd', h['p'])):
        v = m.get(p)
        chk(v is not None and abs(v - hv) <= 5e-3 * hv, f'pex: {m["name"]} {p} = {v} vs hand {hv:.4g} (0.5 % tolerance)')

print('\nRaw fet lines in inv.ext (Magic internal units: lambda, lambda^2):')
for l in open(ext):
    if l.startswith('fet ') or l.startswith('device '): print('   ', l.rstrip())
print(f'RESULT: {"PASS" if not bad else "FAIL"}, {len(bad)} failed check(s)')
