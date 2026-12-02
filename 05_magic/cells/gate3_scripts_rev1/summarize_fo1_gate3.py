#!/usr/bin/env python3
"""Step 5E: collect the FO1 .meas results of every case of <cell> (aoi21 | oai21) into Markdown tables and draw
the pre/post-layout waveforms as an SVG (pure Python, no matplotlib) (Bhargav Sai N, 2025102032).
Derived from gate_scripts/summarize_fo1_gate.py (Step 5D, approved; unchanged). The edge list is read from the
Step 4C log itself (every tp_eNN_<in><r|f>_y<r|f> measurement; edge NN of cycle 2 is at 17 + (NN-1) ns).
Values are [Sim]; worst-case, average and % columns are [Derived].
Usage: summarize_fo1_gate3.py <cell> simdir 04_spice/gates/<cell>/logs/<cell>_tb.log > sim_summary.md"""
import sys, os, re

cell, simdir, log4c = sys.argv[1], sys.argv[2], sys.argv[3]
CASES = ['a_pre_4c', 'c_post_devices', 'd_post_pex', 'e_post_pex_cw_p20', 'e_post_pex_cw_m20']

def meas(path):
    r, info = {}, {}
    if not os.path.exists(path): return r, {'missing': True}
    txt = open(path, errors='replace').read()
    for m in re.finditer(r'^\s*([a-z0-9_]+)\s*=\s*([-+0-9.eE]+)', txt, re.M):
        r.setdefault(m.group(1), float(m.group(2)))
    info['truth'] = next((l.strip() for l in txt.splitlines() if 'TRUTH TABLE' in l), 'no truth-table line')
    info['abc'] = [l.strip() for l in txt.splitlines() if re.match(r'\s*ABC=\d\d\d:', l)]
    info['errors'] = [l.strip() for l in txt.splitlines() if re.search(r'\berror\b', l, re.I)]
    info['warnings'] = sorted({l.strip() for l in txt.splitlines() if re.search(r'warning', l, re.I)})
    m = re.search(r'ngspice-(\d+)', txt); info['ver'] = m.group(0) if m else ''
    return r, info

ref, refinfo = meas(log4c)
TP = sorted(k for k in ref if re.match(r'tp_e\d\d_[abc][rf]_y[rf]$', k))
assert TP, 'no tp_e.. measurements found in the Step 4C log'
TT = ['tt' + k[2:] for k in TP]
R2 = ['td' + k[2:] for k in TP]
EDGES = [(k, k[7], k[8], 17.0 + int(k[4:6]) - 1) for k in TP]     # (name, input, r|f, time ns)

def derived(r):
    hl = [r[k] for k in TP if k.endswith('yf') and k in r]
    lh = [r[k] for k in TP if k.endswith('yr') and k in r]
    if hl and lh and len(hl) + len(lh) == len(TP):
        r['tphl_worst'], r['tplh_worst'] = max(hl), max(lh)
        r['tpd_worst_avg'] = (max(hl) + max(lh)) / 2
        r['tp_worst'] = max(hl + lh)
    return r

res = {c: meas(os.path.join(simdir, c, 'tb.log')) for c in CASES}
for c in CASES: derived(res[c][0])
derived(ref)
print(f'# Step 5E {cell.upper()} FO1: pre-layout vs post-layout (Bhargav Sai N, 2025102032)\n')
print(f'Same stimulus, FO1 load, .tran and Run 1 .meas as Step 4C (`04_spice/gates/{cell}/{cell}_tb.sp`). '
      'All measured values [Sim]; worst/average rows and % columns [Derived]. Cases c/d/e run Run 1 only.\n')
Q = ([(k, 'ps', 1e12) for k in TP] + [('tphl_worst', 'ps', 1e12), ('tplh_worst', 'ps', 1e12), ('tpd_worst_avg', 'ps', 1e12),
      ('tp_worst', 'ps', 1e12)] + [(k, 'ps', 1e12) for k in TT] +
     [('pavg', 'uW', 1e6), ('idd_avg', 'uA', 1e6), ('iddl_avg', 'uA', 1e6), ('voh', 'V', 1), ('vol', 'V', 1)] +
     [(k, 'V', 1) for k in sorted(ref) if k.startswith('vy_') or k.startswith('g_')] + [(k, 'ps', 1e12) for k in R2])
hdr = ['quantity', f'Step 4C log ({refinfo.get("ver") or "ngspice-42"})'] + CASES + ['d vs a (%)', 'd vs 4C log (%)']
print('| ' + ' | '.join(hdr) + ' |'); print('|' + '---|' * len(hdr))
for k, u, s in Q:
    row = [f'{k} ({u})', f'{ref[k]*s:.4g}' if k in ref else '']
    for c in CASES:
        v = res[c][0].get(k); row.append(f'{v*s:.4g}' if v is not None else 'n/a')
    a, d = res['a_pre_4c'][0].get(k), res['d_post_pex'][0].get(k)
    pct = u in ('ps', 'uW', 'uA') and not k.startswith('td_')
    row.append(f'{(d-a)/a*100:+.2f}' if pct and a and d is not None else '')
    row.append(f'{(d-ref[k])/ref[k]*100:+.2f}' if pct and ref.get(k) and d is not None else '')
    print('| ' + ' | '.join(row) + ' |')
print('\nInput edges in cycle 2 (ns): ' + ', '.join(f'{i.upper()}{"↑" if e == "r" else "↓"} {t:g}' for _, i, e, t in EDGES))
print('\n## Truth table and log checks\n')
print(f'- **Step 4C log**: {refinfo.get("truth")}')
for c in CASES:
    i = res[c][1]
    if i.get('missing'): print(f'- **{c}**: tb.log missing'); continue
    print(f'- **{c}**: {i["truth"]} ({"; ".join(i["abc"])}); error lines {len(i["errors"])}; '
          f'warnings: {"; ".join(i["warnings"]) or "none"}')
    for e in i['errors'][:5]: print(f'  - error line: `{e}`')

def waves(c):
    p = os.path.join(simdir, c, f'{cell}_tb_waves.txt')
    if not os.path.exists(p): return None
    t, va, vb, vc, vy = [], [], [], [], []
    for l in open(p):
        try: f = [float(x) for x in l.split()]
        except ValueError: continue
        if len(f) >= 10: t.append(f[0]); va.append(f[1]); vb.append(f[3]); vc.append(f[5]); vy.append(f[7])
    return t, va, vb, vc, vy

def svg(path):
    W, H = 1200, 760
    col = {'a_pre_4c': '#1f77b4', 'd_post_pex': '#d62728', 'a': '#2ca02c', 'b': '#9467bd', 'c': '#8c564b'}
    o = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" font-family="sans-serif" font-size="12">',
         '<rect width="100%" height="100%" fill="white"/>',
         f'<text x="{W/2}" y="20" text-anchor="middle" font-size="15">Bhargav 2025102032: Step 5E {cell.upper()} FO1, '
         'v(y) pre-layout (blue) vs post-layout extracted (red); inputs A green, B purple, C brown</text>']
    data = {c: waves(c) for c in ('a_pre_4c', 'd_post_pex')}
    panels = [(55, 60, W - 110, 290, 17e-9, 33e-9, 'cycle 2, 17-33 ns (inputs offset: A +6 V, B +4 V, C +2 V)', True)]
    pre = res['a_pre_4c'][0] or ref
    worst4 = sorted(EDGES, key=lambda e: -pre.get(e[0], 0))[:4]
    worst4 = sorted(worst4, key=lambda e: e[3])
    pw = (W - 110 - 3 * 40) / 4
    for j, (k, i, e, t) in enumerate(worst4):
        t0 = t * 1e-9 - 0.02e-9
        panels.append((55 + j * (pw + 40), 440, pw, 250, t0, t0 + 0.17e-9,
                       f'{i.upper()}{"↑" if e == "r" else "↓"} at {t:g} ns, y {"falls" if k.endswith("yf") else "rises"}', False))
    for x0, y0, pw_, ph, t0, t1, title, over in panels:
        vmax = 8.0 if over else 1.9
        o.append(f'<rect x="{x0}" y="{y0}" width="{pw_}" height="{ph}" fill="none" stroke="black"/>')
        o.append(f'<text x="{x0+pw_/2}" y="{y0-6}" text-anchor="middle">{title}</text>')
        X = lambda t, x0=x0, pw_=pw_, t0=t0, t1=t1: x0 + (t - t0) / (t1 - t0) * pw_
        Y = lambda v, y0=y0, ph=ph, vmax=vmax: y0 + ph - (v + 0.1) / (vmax + 0.1) * ph
        for v in (0, 0.9, 1.8):
            o.append(f'<line x1="{x0}" x2="{x0+pw_}" y1="{Y(v):.1f}" y2="{Y(v):.1f}" stroke="#e5e5e5"/>'
                     f'<text x="{x0-4}" y="{Y(v)+4:.1f}" text-anchor="end">{v}</text>')
        if over:
            o.append(f'<text x="{x0-4}" y="{Y(2.9)+4:.1f}" text-anchor="end" fill="{col["c"]}">C</text>'
                     f'<text x="{x0-4}" y="{Y(4.9)+4:.1f}" text-anchor="end" fill="{col["b"]}">B</text>'
                     f'<text x="{x0-4}" y="{Y(6.9)+4:.1f}" text-anchor="end" fill="{col["a"]}">A</text>'
                     f'<text x="{x0-4}" y="{Y(0.9)-12:.1f}" text-anchor="end">V</text>')
        for k in range(5):
            t = t0 + (t1 - t0) * k / 4
            o.append(f'<text x="{X(t):.1f}" y="{y0+ph+16}" text-anchor="middle">{t*1e9:.3f}</text>')
        o.append(f'<text x="{x0+pw_/2}" y="{y0+ph+32}" text-anchor="middle">time (ns)</text>')
        for c, d in data.items():
            if not d: continue
            t, va, vb, vc, vy = d
            tr = [(vy, col[c], 0.0)]
            if c == 'a_pre_4c':
                tr += [(va, col['a'], 6.0 if over else 0.0), (vb, col['b'], 4.0 if over else 0.0), (vc, col['c'], 2.0 if over else 0.0)]
            for vec, colr, off in tr:
                pts = ' '.join(f'{X(a):.1f},{Y(b + off):.1f}' for a, b in zip(t, vec) if t0 <= a <= t1)
                if pts: o.append(f'<polyline points="{pts}" fill="none" stroke="{colr}" stroke-width="1.4"/>')
    o.append('</svg>')
    open(path, 'w').write('\n'.join(o))

svg(os.path.join(simdir, f'fo1_pre_vs_post_{cell}.svg'))
print(f'\nWaveform figure: `fo1_pre_vs_post_{cell}.svg` (this folder); lower panels = the four slowest pre-layout edges.\n')
a, d = res['a_pre_4c'][0], res['d_post_pex'][0]
if all('tp_worst' in res[c][0] for c in CASES) and 'pavg' in a and 'pavg' in d:
    print(f'RESULT: OK, worst tp pre {a["tp_worst"]*1e12:.2f} ps, post {d["tp_worst"]*1e12:.2f} ps '
          f'({(d["tp_worst"]-a["tp_worst"])/a["tp_worst"]*100:+.1f} %); Pavg pre {a["pavg"]*1e6:.3f} uW, post {d["pavg"]*1e6:.3f} uW')
else:
    print('RESULT: INCOMPLETE, some case has no delay or power result (see the tb.log files)')
