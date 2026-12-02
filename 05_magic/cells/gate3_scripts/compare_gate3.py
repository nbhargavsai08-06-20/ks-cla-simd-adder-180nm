#!/usr/bin/env python3
"""Step 5E, decision D8: device-list checks independent of Netgen, for the 3-input cells AOI21 / OAI21
(Bhargav Sai N, 2025102032). Derived from gate_scripts/compare_gate.py (Step 5D, approved; that file is unchanged).
Compares the extracted netlists of <cell> with the reference (from cells_4f.sp) and the approved plan:
  1. subckt name and port order (a b c y vdd gnd, the cells_4f.sp order)
  2. exactly two internal nets (n1 on the nMOS side, p1 on the pMOS side); the extracted names are mapped to
     the reference names by trying every assignment and keeping the one under which every device matches
  3. every device: type, gate, source/drain pair (either order), bulk, W, L
  4. bulk connections stated explicitly: every nfet bulk = gnd, every pfet bulk = vdd
  5. INNER-INPUT checks (critical; Netgen cannot see an A/B swap because a and b are interchangeable in the
     topology only if the stack order is ignored): the terminal set of each named device must equal the
     approved plan (A nearest Y in the series pair, B nearest the rail, C next to Y in its series position)
  6. junction geometry: for every diffusion node the AS/AD (and PS/PD) of all device terminals on it are
     added up and compared with the plan node area/perimeter (plan_tools/cellplan.extract; perimeter counts
     the gate edge, as Magic does). The per-terminal split is printed (ext2spice puts a node's whole area on
     the first terminal it meets).
Usage: compare_gate3.py <cell> <cell>_ref.spice <cell>_lvs.spice <cell>_pex.spice <cell>.ext"""
import sys, os, itertools
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spice_parse import read
import plan_table as pt
import cellplan as cp

cell = sys.argv[1]
ref, lvs, pex = (read(p) for p in sys.argv[2:5])
ext = sys.argv[5]
PORTS = ['a', 'b', 'c', 'y', 'vdd', 'gnd']
# (type, gate) -> required terminal set (reference net names), from cells_4f.sp and the approved plan
INNER = {'aoi21': [('nfet', 'a', {'y', 'n1'}, 'nMOS series pair: A next to Y'),
                   ('nfet', 'b', {'n1', 'gnd'}, 'nMOS series pair: B next to GND'),
                   ('pfet', 'c', {'p1', 'y'}, 'pMOS series C next to Y')],
         'oai21': [('pfet', 'a', {'y', 'p1'}, 'pMOS series pair: A next to Y'),
                   ('pfet', 'b', {'p1', 'vdd'}, 'pMOS series pair: B next to VDD'),
                   ('nfet', 'c', {'n1', 'y'}, 'nMOS series C next to Y')]}[cell]
LAM_UM = cp.LAMBDA_UM
bad = []
def chk(ok, what, tag='PASS'):
    print((f'{tag} | ' if ok else 'FAIL | ') + what)
    if not ok: bad.append(what)
    return ok

print(f'Step 5E {cell.upper()} device-list comparison (independent of Netgen)')
for tag, n in (('reference', ref), ('extracted lvs', lvs), ('extracted pex', pex)):
    print(f'{tag:14s}: .subckt {n["subckt"]} {" ".join(n["ports"])} | {len(n["mos"])} MOSFETs | nodes {sorted(n["nodes"])} | .global {n["globals"]}')
chk(ref['ports'] == PORTS, f'reference port order is {PORTS} (cells_4f.sp)')
ref_int = sorted(ref['nodes'] - set(PORTS))
print(f'reference internal nets: {ref_int}')
chk(ref_int == ['n1', 'p1'], 'reference has internal nets n1 and p1')
rkeys = sorted((r['model'].lower(), r['g'], tuple(sorted((r['d'], r['s']))), r['b']) for r in ref['mos'])

def internal(n):
    return sorted(x for x in n['nodes'] if x.lower() not in PORTS)

def keyed(n, mp):
    return sorted((m['model'].lower(), mp.get(m['g'], m['g'].lower()),
                   tuple(sorted((mp.get(m['d'], m['d'].lower()), mp.get(m['s'], m['s'].lower())))),
                   mp.get(m['b'], m['b'].lower())) for m in n['mos'])

maps = {}
for tag, n in (('lvs', lvs), ('pex', pex)):
    chk(n['subckt'] == cell, f'{tag}: extracted subckt name is {cell}')
    chk(n['ports'] == PORTS, f'{tag}: extracted port order {n["ports"]} == {PORTS} (E0-3)')
    it = internal(n)
    chk(len(it) == len(ref_int) == 2, f'{tag}: exactly two internal nets (found {it}; reference {ref_int})')
    maps[tag] = {}
    if len(it) == 2:
        good = [dict(zip(it, perm)) for perm in itertools.permutations(ref_int) if keyed(n, dict(zip(it, perm))) == rkeys]
        chk(len(good) == 1, f'{tag}: exactly one internal-net assignment makes every device match ({len(good)} found)')
        if good: maps[tag] = good[0]
    print(f'{tag}: internal-net mapping extracted -> reference: {maps[tag]}')

def ren(tag, x): return maps[tag].get(x, x.lower())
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

print('\nInner-input assignment (terminal set of each device, reference net names):')
for tag, n in (('lvs', lvs), ('pex', pex)):
    for typ, gate, want, why in INNER:
        ds = [m for m in n['mos'] if m['model'].lower() == typ and m['g'].lower() == gate]
        got = {ren(tag, ds[0]['d']), ren(tag, ds[0]['s'])} if len(ds) == 1 else None
        ok = got == want
        print(('INNER | PASS | ' if ok else 'INNER | FAIL | ') +
              f'{tag}: {typ} gate {gate}: terminals {sorted(got) if got else ds} (required {sorted(want)}: {why})')
        if not ok: bad.append(f'inner {tag} {typ} {gate}')

# ---- junction geometry vs the plan
W, H, RECTS, LABELS = pt.load(cell)
g, _ = cp.paint(RECTS, W, H)
pdevs, pnodes, probs = cp.extract(g, LABELS, W, H)
for p in probs: chk(False, f'plan extractor: {p}')
plan_int = {k: nm for (nm, k) in pnodes if nm not in PORTS}          # diffusion type -> plan internal name
print(f'\nJunction geometry, extracted (pex netlist) [Meas] vs plan node area/perimeter [Derived]; plan internal nets {plan_int}')
pmap = {'n1': plan_int.get('n'), 'p1': plan_int.get('p')}             # n1 is on the nMOS side, p1 on the pMOS side
chk(len(plan_int) == 2 and None not in pmap.values(), f'plan has one n-type and one p-type internal node: {pmap}')
print(f'{"dev":7s} {"type":5s} {"term":4s} {"node":9s} {"area um2":>9s} {"perim um":>9s}')
tot = {}
for m in pex['mos']:
    k = 'n' if m['model'].lower() == 'nfet' else 'p'
    for term, a, pp in (('d', 'ad', 'pd'), ('s', 'as', 'ps')):
        r = ren('pex', m[term])
        node = (pmap.get(r) or r).lower()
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
print(f'RESULT: {"PASS" if not bad else "FAIL"}, {len(bad)} failed check(s); inner inputs: '
      f'{"PASS" if not any(b.startswith("inner") for b in bad) else "FAIL"}')
