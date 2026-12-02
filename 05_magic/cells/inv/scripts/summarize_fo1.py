#!/usr/bin/env python3
"""Step 5C INV: collect the FO1 .meas results of every case into one Markdown table and draw the
pre/post-layout output waveforms as an SVG (Bhargav Sai N, 2025102032). Values are [Sim]; differences
are [Derived]. Usage: summarize_fo1.py simdir 04_spice/inverter/logs/inverter_tb.log > sim_summary.md"""
import sys, os, re

simdir, log4a = sys.argv[1], sys.argv[2]
CASES = ['a_pre_4a', 'c_post_devices', 'd_post_pex', 'e_post_pex_cw_p20', 'e_post_pex_cw_m20']
Q = [('tphl', 'ps', 1e12), ('tplh', 'ps', 1e12), ('tpd', 'ps', 1e12), ('trise', 'ps', 1e12), ('tfall', 'ps', 1e12),
     ('pavg', 'uW', 1e6), ('idd_avg', 'uA', 1e6), ('iddl_avg', 'uA', 1e6), ('vol', 'V', 1), ('voh', 'V', 1), ('tin_r', 'ps', 1e12)]

def meas(path):
    r, info = {}, {}
    if not os.path.exists(path): return r, {'missing': True}
    txt = open(path, errors='replace').read()
    for m in re.finditer(r'^\s*([a-z_]+)\s*=\s*([-+0-9.eE]+)', txt, re.M):
        r.setdefault(m.group(1), float(m.group(2)))
    info['errors'] = [l.strip() for l in txt.splitlines() if re.search(r'\berror\b', l, re.I)]
    info['warnings'] = sorted({l.strip() for l in txt.splitlines() if re.search(r'warning', l, re.I)})
    m = re.search(r'ngspice-(\d+)', txt); info['ver'] = m.group(0) if m else ''
    return r, info

res = {c: meas(os.path.join(simdir, c, 'tb.log')) for c in CASES}
ref, refinfo = meas(log4a)
print('# Step 5C INV FO1: pre-layout vs post-layout (Bhargav Sai N, 2025102032)\n')
print('Same stimulus, load, .tran and .meas as Step 4A (`04_spice/inverter/inverter_tb.sp`). All values [Sim]; % columns [Derived].\n')
hdr = ['quantity', 'Step 4A log (ngspice-42)'] + CASES + ['d vs a (%)']
print('| ' + ' | '.join(hdr) + ' |'); print('|' + '---|' * len(hdr))
for k, u, s in Q:
    row = [f'{k} ({u})', f'{ref[k]*s:.4g}' if k in ref else '']
    for c in CASES:
        v = res[c][0].get(k); row.append(f'{v*s:.4g}' if v is not None else 'n/a')
    a, d = res['a_pre_4a'][0].get(k), res['d_post_pex'][0].get(k)
    row.append(f'{(d-a)/a*100:+.2f}' if a and d is not None and k not in ('vol',) else '')
    print('| ' + ' | '.join(row) + ' |')
print('\n## Log checks\n')
for c in CASES:
    i = res[c][1]
    print(f'- **{c}**: error lines {len(i.get("errors", []))}; '
          f'warnings: {"; ".join(i.get("warnings", [])) or "none"}')
    for e in i.get('errors', [])[:5]: print(f'  - error line: `{e}`')

def waves(c):
    p = os.path.join(simdir, c, 'inverter_tb_waves.txt')
    if not os.path.exists(p): return None
    t, vi, vo = [], [], []
    for l in open(p):
        s = l.split()
        try: f = [float(x) for x in s]
        except ValueError: continue
        if len(f) >= 6: t.append(f[0]); vi.append(f[1]); vo.append(f[3])
        elif len(f) >= 3: t.append(f[0]); vi.append(f[1]); vo.append(f[2])
    return t, vi, vo

def svg(path):
    W, H, pad = 1100, 380, 50
    panels = [(8e-9, 14e-9, 'v(in), v(out), 8-14 ns'), (8.99e-9, 9.16e-9, 'falling output (tpHL), 3rd period'),
              (10.99e-9, 11.16e-9, 'rising output (tpLH), 3rd period')]
    pw = (W - pad * 4) / 3
    col = {'a_pre_4a': '#1f77b4', 'd_post_pex': '#d62728', 'in': '#7f7f7f'}
    o = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" font-family="sans-serif" font-size="12">',
         '<rect width="100%" height="100%" fill="white"/>',
         f'<text x="{W/2}" y="20" text-anchor="middle" font-size="15">Bhargav 2025102032: Step 5C INV FO1, pre-layout (blue) vs post-layout extracted (red), input grey</text>']
    data = {c: waves(c) for c in ('a_pre_4a', 'd_post_pex')}
    for j, (t0, t1, title) in enumerate(panels):
        x0 = pad + j * (pw + pad); y0, ph = 45, H - 100
        o.append(f'<rect x="{x0}" y="{y0}" width="{pw}" height="{ph}" fill="none" stroke="black"/>')
        o.append(f'<text x="{x0+pw/2}" y="{y0-6}" text-anchor="middle">{title}</text>')
        X = lambda t: x0 + (t - t0) / (t1 - t0) * pw
        Y = lambda v: y0 + ph - (v + 0.1) / 2.0 * ph
        for v in (0, 0.9, 1.8):
            o.append(f'<line x1="{x0}" x2="{x0+pw}" y1="{Y(v)}" y2="{Y(v)}" stroke="#ddd"/><text x="{x0-4}" y="{Y(v)+4}" text-anchor="end">{v}</text>')
        for k in range(5):
            t = t0 + (t1 - t0) * k / 4
            o.append(f'<text x="{X(t)}" y="{y0+ph+16}" text-anchor="middle">{t*1e9:.3f}</text>')
        o.append(f'<text x="{x0+pw/2}" y="{y0+ph+32}" text-anchor="middle">time (ns)</text>')
        for c, d in data.items():
            if not d: continue
            t, vi, vo = d
            for vec, colr in ((vo, col[c]), (vi, col['in'])):
                pts = ' '.join(f'{X(a):.1f},{Y(b):.1f}' for a, b in zip(t, vec) if t0 <= a <= t1)
                if pts: o.append(f'<polyline points="{pts}" fill="none" stroke="{colr}" stroke-width="1.4"/>')
    o.append('</svg>')
    open(path, 'w').write('\n'.join(o))

svg(os.path.join(simdir, 'fo1_pre_vs_post.svg'))
ok = all(res[c][0].get('tpd') is not None for c in CASES)
print(f'\nWaveform figure: `fo1_pre_vs_post.svg` (this folder).\n')
a, d = res['a_pre_4a'][0], res['d_post_pex'][0]
if ok:
    print(f'RESULT: OK, tpd pre {a["tpd"]*1e12:.2f} ps, post {d["tpd"]*1e12:.2f} ps; Pavg pre {a["pavg"]*1e6:.3f} uW, post {d["pavg"]*1e6:.3f} uW')
else:
    print('RESULT: INCOMPLETE, some case has no tpd (see the tb.log files)')
