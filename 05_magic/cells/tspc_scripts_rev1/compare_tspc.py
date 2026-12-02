#!/usr/bin/env python3
"""Step 5F-T, decision D8: device-list checks independent of Netgen for tspc9 and the flattened TSPC11
(Bhargav Sai N, 2025102032). NEW file, derived from gate3_scripts_rev1/compare_gate3.py (unchanged).
  1. subckt name and port order (tspc11: d clk q qb9 vdd gnd = cells_4f.sp; tspc9: d clk qb9 vdd gnd)
  2. exactly five internal nets; the extracted names are mapped to the reference names s1 s2 s3 x y by trying
     all 120 assignments and keeping the one under which every device matches (must be unique)
  3. every device: type, gate, source/drain pair (either order), bulk, W, L
  4. bulks explicit: every nfet bulk = gnd, every pfet bulk = vdd
  5. STACK ORDER (Step 4E order; listed one by one because Netgen permutes series devices):
     MP1A d at VDD {vdd,s1}; MP1B clk next to x {s1,x}; MN2A x next to y {y,s2}; MN2B clk at GND {s2,gnd};
     MN3A clk next to qb9 {qb9,s3}; MN3B y at GND {s3,gnd}; (tspc11) MPO {q,vdd}, MNO {q,gnd}
  6. junction geometry: per diffusion node, the AS/AD and PS/PD of all terminals on it are added and compared
     with the plan node area/perimeter (cellplan.extract; perimeter includes the gate edge, as Magic does)
Writes <mapout> (JSON: extracted internal net -> reference name), used by map_netlist_tspc.py.
Usage: compare_tspc.py tspc9|tspc11 <ref.spice> <lvs.spice> <pex.spice> <file.ext> <mapout.json>"""
import sys, os, itertools, json
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spice_parse import read
import plan_table_tspc as pt
import cellplan as cp

cell = sys.argv[1]
ref, lvs, pex = (read(p) for p in sys.argv[2:5])
ext, mapout = sys.argv[5], sys.argv[6]
PORTS = {'tspc11': ['d', 'clk', 'q', 'qb9', 'vdd', 'gnd'], 'tspc9': ['d', 'clk', 'qb9', 'vdd', 'gnd']}[cell]
SUBCKT = {'tspc11': 'tspc11_flat', 'tspc9': 'tspc9'}[cell]
INT = ['s1', 's2', 's3', 'x', 'y']
STACK = [('MP1A', 'pfet', 'd', {'vdd', 's1'}, 'stage 1: d gate at VDD'),
         ('MP1B', 'pfet', 'clk', {'s1', 'x'}, 'stage 1: clk gate next to x'),
         ('MN1', 'nfet', 'd', {'x', 'gnd'}, 'stage 1 nMOS'),
         ('MP2', 'pfet', 'clk', {'vdd', 'y'}, 'stage 2 precharge'),
         ('MN2A', 'nfet', 'x', {'y', 's2'}, 'stage 2: x gate next to y'),
         ('MN2B', 'nfet', 'clk', {'s2', 'gnd'}, 'stage 2: clk gate at GND'),
         ('MP3', 'pfet', 'y', {'qb9', 'vdd'}, 'stage 3 pMOS'),
         ('MN3A', 'nfet', 'clk', {'qb9', 's3'}, 'stage 3: clk gate next to qb9'),
         ('MN3B', 'nfet', 'y', {'s3', 'gnd'}, 'stage 3: y gate at GND')]
if cell == 'tspc11':
    STACK += [('MPO', 'pfet', 'qb9', {'q', 'vdd'}, 'output INV pMOS (accepted cell)'),
              ('MNO', 'nfet', 'qb9', {'q', 'gnd'}, 'output INV nMOS (accepted cell)')]
bad = []
def chk(ok, what):
    print(('PASS | ' if ok else 'FAIL | ') + what)
    if not ok: bad.append(what)
    return ok

print(f'Step 5F-T {cell} device-list comparison (independent of Netgen)')
for tag, n in (('reference', ref), ('extracted lvs', lvs), ('extracted pex', pex)):
    print(f'{tag:14s}: .subckt {n["subckt"]} {" ".join(n["ports"])} | {len(n["mos"])} MOSFETs | nodes {sorted(n["nodes"])} | .global {n["globals"]}')
chk(ref['ports'] == PORTS, f'reference port order is {PORTS}')
chk(sorted(ref['nodes'] - set(PORTS)) == INT, f'reference internal nets are {INT}')
rkeys = sorted((r['model'].lower(), r['g'], tuple(sorted((r['d'], r['s']))), r['b']) for r in ref['mos'])
def internal(n): return sorted(x for x in n['nodes'] if x.lower() not in PORTS)
def keyed(n, mp):
    f = lambda x: mp.get(x, x.lower())
    return sorted((m['model'].lower(), f(m['g']), tuple(sorted((f(m['d']), f(m['s'])))), f(m['b'])) for m in n['mos'])
maps = {}
for tag, n in (('lvs', lvs), ('pex', pex)):
    chk(n['subckt'] == SUBCKT, f'{tag}: extracted subckt name is {SUBCKT} (found {n["subckt"]})')
    chk(n['ports'] == PORTS, f'{tag}: extracted port order {n["ports"]} == {PORTS}')
    it = internal(n)
    chk(len(it) == 5, f'{tag}: exactly five internal nets (found {it})')
    maps[tag] = {}
    if len(it) == 5:
        good = [dict(zip(it, p)) for p in itertools.permutations(INT) if keyed(n, dict(zip(it, p))) == rkeys]
        chk(len(good) == 1, f'{tag}: exactly one internal-net assignment makes every device match ({len(good)} found)')
        if good: maps[tag] = good[0]
    print(f'{tag}: internal-net mapping extracted -> reference: {maps[tag]}')
def ren(tag, x): return maps[tag].get(x, x.lower())
def key(tag, m): return (m['model'].lower(), ren(tag, m['g']), frozenset((ren(tag, m['d']), ren(tag, m['s']))), ren(tag, m['b']))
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
        chk(m['b'].lower() == want, f'{tag}: {m["name"]} {m["model"]} bulk = {m["b"]} (expected {want})')
print('\nStack order (Step 4E), terminal set of each named device in reference net names:')
for tag, n in (('lvs', lvs), ('pex', pex)):
    for name, typ, gate, want, why in STACK:
        ds = [m for m in n['mos'] if m['model'].lower() == typ and ren(tag, m['g']) == gate and {ren(tag, m['d']), ren(tag, m['s'])} == want]
        ok = len(ds) == 1
        print(('STACK | PASS | ' if ok else 'STACK | FAIL | ') + f'{tag}: {name} {typ} gate {gate} terminals {sorted(want)}: '
              f'{"found " + ds[0]["name"] if ok else str(len(ds)) + " device(s) found"} ({why})')
        if not ok: bad.append(f'stack {tag} {name}')
json.dump(maps.get('pex', {}), open(mapout, 'w'), indent=1)
# ---- junction geometry vs the plan
W, H, RECTS, LABELS = pt.load('tspc9' if cell == 'tspc9' else 'tspc11')
g, _ = cp.paint(RECTS, W, H)
pdevs, pnodes, probs = cp.extract(g, LABELS, W, H)
for p in probs: chk(False, f'plan extractor: {p}')
pint = sorted({nm for (nm, k) in pnodes if nm not in PORTS} | {x for d in pdevs for x in d['sd'] + [d['gate']] if x not in PORTS})
pkeys = lambda mp: sorted(('nfet' if d['kind'] == 'nfet' else 'pfet', mp.get(d['gate'], d['gate']),
                           tuple(sorted(mp.get(x, x) for x in d['sd'])), 'gnd' if d['kind'] == 'nfet' else 'vdd') for d in pdevs)
pgood = [dict(zip(pint, p)) for p in itertools.permutations(INT) if len(pint) == 5 and pkeys(dict(zip(pint, p))) == rkeys]
chk(len(pgood) == 1, f'plan internal nets {pint} map uniquely to {INT} ({len(pgood)} found)')
pmap = pgood[0] if pgood else {}
print(f'plan internal-net mapping: {pmap}')
print(f'\nJunction geometry, extracted (pex netlist) [Meas] vs plan node area/perimeter [Derived]')
print(f'{"dev":8s} {"type":5s} {"term":4s} {"node":6s} {"area um2":>9s} {"perim um":>9s}')
tot = {}
for m in pex['mos']:
    k = 'n' if m['model'].lower() == 'nfet' else 'p'
    for term, a, pp in (('d', 'ad', 'pd'), ('s', 'as', 'ps')):
        node = ren('pex', m[term])
        A, P = m.get(a, 0.0), m.get(pp, 0.0)
        print(f'{m["name"]:8s} {m["model"]:5s} {term:4s} {node:6s} {A*1e12:9.4f} {P*1e6:9.3f}')
        t = tot.setdefault((node, k), dict(a=0.0, p=0.0, terms=[]))
        t['a'] += A; t['p'] += P; t['terms'].append((A, P))
print(f'\n{"node":6s} {"type":4s} {"extr. sum A um2":>15s} {"plan A um2":>10s} {"extr. sum P um":>14s} {"plan P um":>9s}')
seen = set()
for (nm0, k), d in sorted(pnodes.items()):
    nm = pmap.get(nm0, nm0); seen.add((nm, k))
    pa, pp = d['area'] * cp.LAMBDA_UM ** 2, d['perim'] * cp.LAMBDA_UM
    t = tot.get((nm, k))
    if t is None: chk(False, f'junction: plan node {nm} ({k}) has no device terminal in the extracted netlist'); continue
    print(f'{nm:6s} {k:4s} {t["a"]*1e12:15.4f} {pa:10.4f} {t["p"]*1e6:14.3f} {pp:9.3f}  ({d["area"]} lambda^2, {d["perim"]} lambda, gate edge {d["gate_edge"]} lambda)')
    once = abs(t['a'] * 1e12 - pa) <= 5e-3 * pa and abs(t['p'] * 1e6 - pp) <= 5e-3 * pp
    nz = [(A, P) for A, P in t['terms'] if A > 0]
    if once: chk(True, f'junction {nm} ({k}): sum of the device terminals = plan node ({len(t["terms"])} terminal(s), {len(nz)} carrying area)')
    elif len(nz) > 1 and all(abs(A * 1e12 - pa) <= 5e-3 * pa for A, P in nz):
        chk(False, f'junction {nm} ({k}): every terminal carries the full node area (node counted {len(nz)} times)')
    else: chk(False, f'junction {nm} ({k}): extracted A {t["a"]*1e12:.4f} um2 / P {t["p"]*1e6:.3f} um vs plan {pa:.4f} / {pp:.3f}')
for e in sorted(set(tot) - seen): chk(False, f'junction: extracted node {e} not in the plan')
print('\nRaw device lines in the .ext:')
for l in open(ext):
    if l.startswith('fet ') or l.startswith('device '): print('   ', l.rstrip())
print('Raw node lines in the .ext:')
for l in open(ext):
    if l.startswith('node '): print('   ', l.rstrip())
print(f'RESULT: {"PASS" if not bad else "FAIL"}, {len(bad)} failed check(s); stack order: '
      f'{"PASS" if not any(b.startswith("stack") for b in bad) else "FAIL"}')
