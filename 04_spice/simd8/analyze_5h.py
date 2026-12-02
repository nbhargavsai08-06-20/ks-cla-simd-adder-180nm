#!/usr/bin/env python3
"""Part II analysis (Bhargav Sai N, 2025102032): reads ngspice logs + the .json written by gen5h_tb.py.
  analyze_5h.py check <tb.json> <tb.log>     -> CHECK_RESULT name checks=N failures=F (+ FAILCHK lines)
  analyze_5h.py tpd <tb.json> <tb.log>       -> per-transition table + WORST lines (also CHECK_RESULT)
  analyze_5h.py power <tb.json> <tb.log>     -> POWER line (uW) + CHECK_RESULT
Pass level: 10 % / 90 % of 1.8 V (Step 4F rule). Delay = launching registered input (Q of the input DFF) 50 % ->
core output (output-register D pin) 50 %, last crossing (Step 4F/5G definition)."""
import json, re, sys
sys.dont_write_bytecode = True
kind, J, LOG = sys.argv[1:4]
meta = json.load(open(J)); name = J.rsplit('/', 1)[-1].replace('_tb.json', '')
vals = {}
txt = open(LOG, errors='replace').read()
for m in re.finditer(r'^\s*([a-z_][a-z0-9_]*)\s*=\s*([-+]?[0-9.]+(?:e[-+]?[0-9]+)?)', txt, re.M | re.I):
    vals.setdefault(m.group(1).lower(), float(m.group(2)))
abort = 'timestep too small' in txt.lower() or 'simulation interrupted' in txt.lower()
def checks():
    nchk = nf = 0; fl = []
    for typ, k, c, e in meta['info']:
        key = f'{"k" if typ == "core" else "q"}_{k}_{c}'.lower(); v = vals.get(key)
        nchk += 1
        ok = v is not None and ((v > 1.62) if e else (v < 0.18))
        if not ok: nf += 1; fl.append(f'FAILCHK {name} {typ} k={k} {c} expect={e} got={v}')
    return nchk, nf, fl
n, f, fl = checks()
for l in fl[:40]: print(l)
if kind == 'tpd':
    rows = []
    for t in meta['meta']:
        k = t['k']; launch = [vals.get(f'l_{k}_{x}'.lower()) for x in t['launch']]
        launch = [x for x in launch if x is not None]
        if not launch: continue
        L0 = min(launch); clk = vals.get(f'c_{k}')
        for c in t['changed']:
            o = vals.get(f'o_{k}_{c}'.lower())
            if o is None: rows.append((None, k, t['name'], c, 'MISSING')); continue
            rows.append(((o - L0) * 1e12, k, t['name'], c, f'clk->D {(o - clk) * 1e12:.2f} ps' if clk else ''))
        gl = []
        for c in [c for c in ('sc0', 'sc1', 'sc2', 'sc3', 'sc4', 'sc5', 'sc6', 'sc7', 'cout0c', 'coutc') if c not in t['changed']]:
            gx, gn = vals.get(f'gx_{k}_{c}'), vals.get(f'gn_{k}_{c}')
            if gx is not None and gn is not None and (gx > 0.9 and gn < 0.9): gl.append(f'{c}({gn:.2f}-{gx:.2f} V)')
        print(f'TRANS k={k:3d} {t["name"]:12s} launch={",".join(t["launch"]):18s} changed={",".join(t["changed"]):40s} '
              f'max={max([r[0] for r in rows if r[1] == k and r[0] is not None], default=float("nan")):8.2f} ps'
              + (f'  GLITCH-CROSS(50%): {" ".join(gl)}' if gl else ''))
    good = [r for r in rows if r[0] is not None]
    good.sort(reverse=True)
    for r in good[:12]: print(f'TOP {r[0]:8.2f} ps k={r[1]} {r[2]} out={r[3]} {r[4]}')
    if good:
        w = good[0]; print(f'WORST_TPD {w[0]:.2f} ps k={w[1]} {w[2]} out={w[3]} {w[4]}')
    for nm in ('H_cin_rise', 'H_cin_fall'):
        hs = [r for r in good if r[2] == nm]
        for r in hs:
            if r[3] == 'sc7': print(f'HANDOUT {nm} cin0->S7 {r[0]:.2f} ps ({r[4]})')
        if hs: print(f'HANDOUT {nm} slowest output {hs[0][3]} {hs[0][0]:.2f} ps')
    miss = [r for r in rows if r[0] is None]
    if miss: print('MISSING_MEAS', len(miss), miss[:5])
if kind == 'power':
    p = {s: vals.get(f'p_{s}') for s in ('vddi', 'vddc', 'vddo', 'vddl', 'clk', 'dat', 'dut')}
    print('POWER ' + ' '.join(f'{s}={v * 1e6:.3f}uW' if v is not None else f'{s}=NA' for s, v in p.items()))
print(f'CHECK_RESULT {name} checks={n} failures={f}' + (' ABORTED' if abort else ''))
