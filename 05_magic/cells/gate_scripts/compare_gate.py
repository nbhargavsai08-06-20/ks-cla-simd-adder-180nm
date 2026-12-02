#!/usr/bin/env python3
"""Step 5D, decision D8: device-list checks independent of Netgen (Bhargav Sai N, 2025102032).
Compares the extracted netlists of <cell> with the reference (from cells_4f.sp) and the approved plan:
  1. subckt name and port order (a b y vdd gnd, the cells_4f.sp order)
  2. exactly one internal net (NAND2: n1 between the series nMOS; NOR2: p1 between the series pMOS)
  3. every device: type, gate, source/drain pair (either order), bulk, W, L
  4. bulk connections stated explicitly: every nfet bulk = gnd, every pfet bulk = vdd
  5. INNER-INPUT check (critical): in the series stack the device touching y has gate a,
     the device touching the rail has gate b (A nearest Y, as in 4B, 4F and the approved plan)
  6. junction geometry: for every diffusion node the AS/AD (and PS/PD) of all device terminals on it
     are added up and compared with the plan node area/perimeter (plan_tools/cellplan.extract, which
     counts the gate edge in the perimeter, as Magic did for the accepted INV). The per-device split
     is printed, because ext2spice may put a shared node's whole area on one terminal.
Usage: compare_gate.py <cell> <cell>_ref.spice <cell>_lvs.spice <cell>_pex.spice <cell>.ext"""
import sys, os
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spice_parse import read
import plan_table as pt
import cellplan as cp

cell = sys.argv[1]
ref, lvs, pex = (read(p) for p in sys.argv[2:5])
ext = sys.argv[5]
PORTS = ['a', 'b', 'y', 'vdd', 'gnd']
STACK = {'nand2': ('nfet', 'gnd'), 'nor2': ('pfet', 'vdd')}[cell]    # series-stack type and its rail
LAM_UM = cp.LAMBDA_UM
bad = []
def chk(ok, what, tag='PASS'):
    print((f'{tag} | ' if ok else 'FAIL | ') + what)
    if not ok: bad.append(what)
    return ok

print(f'Step 5D {cell.upper()} device-list comparison (independent of Netgen)')
for tag, n in (('reference', ref), ('extracted lvs', lvs), ('extracted pex', pex)):
    print(f'{tag:14s}: .subckt {n["subckt"]} {" ".join(n["ports"])} | {len(n["mos"])} MOSFETs | nodes {sorted(n["nodes"])} | .global {n["globals"]}')
chk(ref['ports'] == PORTS, f'reference port order is {PORTS} (cells_4f.sp)')
ref_int = sorted(ref['nodes'] - set(PORTS))
print(f'reference internal nets: {ref_int}')

def internal(n):
    return sorted(x for x in n['nodes'] if x.lower() not in PORTS)

maps = {}
for tag, n in (('lvs', lvs), ('pex', pex)):
    chk(n['subckt'] == cell, f'{tag}: extracted subckt name is {cell}')
    chk(n['ports'] == PORTS, f'{tag}: extracted port order {n["ports"]} == {PORTS} (E0-3)')
    it = internal(n)
    chk(len(it) == len(ref_int) == 1, f'{tag}: exactly one internal net (found {it}; reference {ref_int})')
    maps[tag] = {it[0]: ref_int[0]} if len(it) == 1 and len(ref_int) == 1 else {}
    print(f'{tag}: internal-net mapping extracted -> reference: {maps[tag]}')

def ren(tag, x): return maps[tag].get(x, x)
def key(tag, m):
    return (m['model'].lower(), ren(tag, m['g']), frozenset((ren(tag, m['d']), ren(tag, m['s']))), ren(tag, m['b']))

for tag, n in (('lvs', lvs), ('pex', pex)):
    chk(len(n['mos']) == len(ref['mos']), f'{tag}: device count {len(n["mos"])} == reference {len(ref["mos"])}')
    pool = list(ref['mos'])
    for m in n['mos']:
        hit = next((r for r in pool if (r['model'].lower(), r['g'], frozenset((r['d'], r['s'])), r['b']) == key(tag, m)), None)
        desc = f'{m["name"]} {m["model"]} d={m["d"]} g={m["g"]} s={m["s"]} b={m["b"]} w={m.get("w")} l={m.get("l")}'
        chk(hit is not None, f'{tag}: {desc} matches reference {hit["name"] if hit else "NONE"} (type, gate, source/drain pair, bulk)')
        if hit is None: continue
        pool.remove(hit)
        for p in ('w', 'l'):
            chk(abs(m[p] - hit[p]) <= 1e-3 * hit[p], f'{tag}: {m["name"]} {p} = {m[p]*1e6:.4f} um, reference {hit[p]*1e6:.4f} um')

print('\nBulk connections (explicit):')
for tag, n in (('lvs', lvs), ('pex', pex)):
    for m in n['mos']:
        want = 'gnd' if m['model'].lower() == 'nfet' else 'vdd'
        chk(m['b'].lower() == want, f'{tag}: {m["name"]} {m["model"]} bulk = {m["b"]} (expected {want}: '
            f'{"p-well tied by the psc to the GND rail" if want == "gnd" else "n-well tied by the nsc to the VDD rail"})')

print(f'\nInner-input assignment (series stack = {STACK[0]}, rail = {STACK[1]}; required: a next to y, b next to {STACK[1]}):')
for tag, n in (('lvs', lvs), ('pex', pex)):
    st = [m for m in n['mos'] if m['model'].lower() == STACK[0]]
    ok = len(st) == 2
    at_y = [m for m in st if 'y' in (m['d'].lower(), m['s'].lower())]
    at_r = [m for m in st if STACK[1] in (m['d'].lower(), m['s'].lower())]
    ok = ok and len(at_y) == 1 and len(at_r) == 1 and at_y[0] is not at_r[0]
    ok = ok and at_y[0]['g'].lower() == 'a' and at_r[0]['g'].lower() == 'b'
    s = (f'{tag}: device touching y = {at_y[0]["name"]} gate {at_y[0]["g"]}; device touching {STACK[1]} = '
         f'{at_r[0]["name"]} gate {at_r[0]["g"]}') if len(at_y) == 1 and len(at_r) == 1 else f'{tag}: stack not found ({len(st)} {STACK[0]})'
    print(('INNER | PASS | ' if ok else 'INNER | FAIL | ') + s + ' (A nearest Y)')
    if not ok: bad.append('inner ' + tag)

# ---- junction geometry vs the plan
W, H, RECTS, LABELS = pt.load(cell)
g, _ = cp.paint(RECTS, W, H)
pdevs, pnodes, probs = cp.extract(g, LABELS, W, H)
for p in probs: chk(False, f'plan extractor: {p}')
plan_int = sorted({nm for (nm, _k) in pnodes if nm not in PORTS})
print(f'\nJunction geometry, extracted (pex netlist) [Meas] vs plan node area/perimeter [Derived]; plan internal net {plan_int}')
pmap = {ref_int[0]: plan_int[0]} if len(plan_int) == 1 and len(ref_int) == 1 else {}
print(f'{"dev":7s} {"type":5s} {"term":4s} {"node":9s} {"area um2":>9s} {"perim um":>9s}')
tot = {}
for m in pex['mos']:
    k = 'n' if m['model'].lower() == 'nfet' else 'p'
    for term, a, pp in (('d', 'ad', 'pd'), ('s', 'as', 'ps')):
        node = pmap.get(ren('pex', m[term]), ren('pex', m[term])).lower()
        A, P = m.get(a, 0.0), m.get(pp, 0.0)
        print(f'{m["name"]:7s} {m["model"]:5s} {term:4s} {node:9s} {A*1e12:9.4f} {P*1e6:9.3f}')
        t = tot.setdefault((node, k), dict(a=0.0, p=0.0, terms=[]))
        t['a'] += A; t['p'] += P; t['terms'].append((A, P))
print(f'\n{"node":9s} {"type":4s} {"extr. sum A um2":>15s} {"plan A um2":>10s} {"extr. sum P um":>14s} {"plan P um":>9s}  (plan lambda units)')
for (nm, k), d in sorted(pnodes.items()):
    pa, pp = d['area'] * LAM_UM ** 2, d['perim'] * LAM_UM
    t = tot.get((nm, k))
    if t is None:
        chk(False, f'junction: plan node {nm} ({k}) has no device terminal in the extracted netlist'); continue
    print(f'{nm:9s} {k:4s} {t["a"]*1e12:15.4f} {pa:10.4f} {t["p"]*1e6:14.3f} {pp:9.3f}  ({d["area"]} lambda^2, {d["perim"]} lambda, '
          f'gate edge {d["gate_edge"]} lambda)')
    once = abs(t['a'] * 1e12 - pa) <= 5e-3 * pa and abs(t['p'] * 1e6 - pp) <= 5e-3 * pp
    nz = [(A, P) for A, P in t['terms'] if A > 0]
    every = len(nz) > 1 and all(abs(A * 1e12 - pa) <= 5e-3 * pa for A, P in nz)
    if once:
        chk(True, f'junction {nm} ({k}): sum of the device terminals = plan node ({len(t["terms"])} terminal(s), '
            f'{len(nz)} carrying area) [node counted once]')
    elif every:
        chk(False, f'junction {nm} ({k}): every terminal carries the full node area, so the node would be counted '
            f'{len(nz)} times in simulation')
    else:
        chk(False, f'junction {nm} ({k}): extracted sum A {t["a"]*1e12:.4f} um2 / P {t["p"]*1e6:.3f} um vs plan {pa:.4f} / {pp:.3f}')
extra = set(tot) - set(pnodes)
for e in sorted(extra): chk(False, f'junction: extracted node {e} not in the plan')

print('\nRaw device lines in the .ext (Magic internal units: lambda, lambda^2):')
for l in open(ext):
    if l.startswith('fet ') or l.startswith('device '): print('   ', l.rstrip())
print('Raw node lines in the .ext (R, C in aF, x, y, type, then area/perimeter per resistance class, lambda units):')
for l in open(ext):
    if l.startswith('node '): print('   ', l.rstrip())
print(f'RESULT: {"PASS" if not bad else "FAIL"}, {len(bad)} failed check(s); inner input A nearest Y: '
      f'{"PASS" if not any(b.startswith("inner") for b in bad) else "FAIL"}')
