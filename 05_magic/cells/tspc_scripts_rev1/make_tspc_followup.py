#!/usr/bin/env python3
"""Step 5F-T: generate the 1 ps fine sweep and the boundary-waveform run of one setup/hold case from the results
of the coarse 10 ps sweep, with exactly the Step 4E per-point block (Bhargav Sai N, 2025102032). NEW file.
The template is the coarse testbench itself (same DUT, same NOMINAL run, same per-point .meas and pass rule);
only the swept values change, and the boundary run adds the 4E wrdata line after each point.
Boundary definition (as 4E): scan from the safest value (largest tsu or th) downward;
  E5 last pass  = last point before the first point with pass = 0; E5 first fail = that point;
  functional last pass / first fail = the same with fcap (correct capture and retention).
Fine sweep = every 1 ps value from 5 ps above the coarse last pass to 5 ps below the coarse first fail, for the E5 and
the functional boundary (the 4E fine sweeps also extended past both coarse points).
Usage: make_tspc_followup.py fine     <coarse tb.sp> <coarse tb.log> <out tb.sp>
       make_tspc_followup.py boundary <coarse tb.sp> <out tb.sp> <log> [<log> ...]
       make_tspc_followup.py report   <log> [<log> ...]       (prints the boundaries)"""
import sys, re

def parse(logs):
    pts, nom = {}, None
    for lg in logs:
        for l in open(lg, errors='replace'):
            if l.startswith('NOMINAL'): nom = l.strip()
            if l.startswith('RES '):
                kv = dict(re.findall(r'(\w+)=(\S+)', l))
                key = 'tsu' if 'tsu' in kv else 'th'
                v = round(float(kv[key]) * 1e12, 3)   # ps
                pts[v] = dict(kv, val=v, cond=l.split()[1], par=key)
    return pts, nom

def bound(pts, field):
    vs = sorted(pts, reverse=True)
    for a, b in zip(vs, vs[1:]):
        if float(pts[a][field]) > 0.5 and float(pts[b][field]) < 0.5: return a, b
    if vs and float(pts[vs[0]][field]) < 0.5: return None, vs[0]
    return (vs[-1] if vs else None), None

def template(tb):
    t = open(tb).read()
    i = t.index('\nalterparam ') + 1
    j = t.index('\nalterparam ', i) + 1
    pre, blk = t[:i], t[i:j]
    k = t.rindex('.endc')
    return pre, blk, t[k:]

def block(blk, par, v_ps, wr=None):
    v = f'{v_ps * 1e-12:.4e}'
    b = re.sub(rf'alterparam {par}=\S+', f'alterparam {par}={v}', blk)
    b = re.sub(rf'let {par}v = \S+', f'let {par}v = {v}', b)
    if wr:
        b = b.rstrip('\n') + '\n' + f'wrdata {wr} v(clk) v(d) v(xdut.x) v(xdut.y) v(qb9) v(q)\n'
    return b

mode = sys.argv[1]
if mode == 'fine':
    tb, log, out = sys.argv[2:5]
    pts, nom = parse([log])
    any_ = next(iter(pts.values())); par, cond = any_['par'], any_['cond']
    vals = set()
    for f in ('pass', 'fcap'):
        a, b = bound(pts, f)
        print(f'coarse {f}: last pass {a} ps, first fail {b} ps')
        if a is not None and b is not None:
            vals |= {round(a + 5 - k, 3) for k in range(int(round(a - b)) + 11)}
    pre, blk, suf = template(tb)
    vals = sorted(vals, reverse=True)
    open(out, 'w').write(pre.replace('_sweep', '_sweep_fine', 1) + ''.join(block(blk, par, v) for v in vals) + suf)
    print(f'RESULT: OK, fine sweep {cond}: {len(vals)} points at 1 ps from {vals[0] if vals else None} to {vals[-1] if vals else None} ps')
elif mode == 'boundary':
    tb, out, logs = sys.argv[2], sys.argv[3], sys.argv[4:]
    pts, nom = parse(logs)
    any_ = next(iter(pts.values())); par, cond = any_['par'], any_['cond']
    e5, fn = bound(pts, 'pass'), bound(pts, 'fcap')
    want = [('e5_lastpass', e5[0]), ('e5_firstfail', e5[1])]
    if fn != e5: want += [('func_lastpass', fn[0]), ('func_firstfail', fn[1])]
    pre, blk, suf = template(tb)
    body = ''.join(block(blk, par, v, f'tspc_{cond}_boundary_{nm}_waves.txt') for nm, v in want if v is not None)
    open(out, 'w').write(pre + body + suf)
    print(f'RESULT: OK, boundary run {cond}: ' + ', '.join(f'{nm} {v} ps' for nm, v in want))
elif mode == 'report':
    pts, nom = parse(sys.argv[2:])
    e5, fn = bound(pts, 'pass'), bound(pts, 'fcap')
    print(f'{nom}\nE5 last pass / first fail: {e5[0]} / {e5[1]} ps; functional last pass / first fail: {fn[0]} / {fn[1]} ps; {len(pts)} points')
