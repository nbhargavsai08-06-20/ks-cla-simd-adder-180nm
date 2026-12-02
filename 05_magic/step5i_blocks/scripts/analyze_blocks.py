#!/usr/bin/env python3
"""Step 5I analysis (Bhargav Sai N, 2025102032): functional check of every block output at the end of every vector
(valid level < 0.18 V or > 1.62 V of the model value), per-vector delay = last 50 % output crossing after the input
edge midpoint (k*T + 125 ps), worst delay and its vector/output, average power from VDDC. Usage: analyze_blocks.py <run>"""
import json, os, sys, re
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__))); import blockmodel as M
RUN = sys.argv[1]; S = os.path.join(RUN, 'sim'); INFO = json.load(open(os.path.join(RUN, 'gen', 'blocks.json')))
TB = json.load(open(os.path.join(S, 'tb_info.json'))); T, T0, TR = TB['T'], TB['T0'], TB['TR']; V = [tuple(v) for v in TB['vectors']]
vals = [M.nets(*v) for v in V]; R = {}; bad = 0
for blk, inf in INFO.items():
    for kind in ('pre', 'post'):
        f = os.path.join(S, f'{blk}_{kind}_waves.txt')
        if not os.path.exists(f): R[f'{blk}_{kind}'] = 'NO WAVES'; bad += 1; continue
        h = open(f).readline().split(); d = np.loadtxt(f, skiprows=1); t = d[:, 0]; col = {x: i for i, x in enumerate(h)}
        fails = []; worst = (0, None, None); dl = []
        for k in range(len(V)):
            ts = (k + 1) * T - 50e-12
            for o in inf['outputs']:
                y = np.interp(ts, t, d[:, col[f'v({o})']]); e = vals[k][o]
                if not ((e and y > 1.62) or (not e and y < 0.18)): fails.append((k, o, e, round(float(y), 3)))
            if k == 0: continue
            te = k * T + T0 + TR / 2; lo = np.searchsorted(t, te); hi = np.searchsorted(t, (k + 1) * T)
            for o in inf['outputs']:
                if vals[k][o] == vals[k - 1][o]: continue
                y = d[lo:hi, col[f'v({o})']] - 0.9; s = np.where(np.diff(np.sign(y)) != 0)[0]
                if len(s) == 0: continue
                j = s[-1]; tc = t[lo + j] + (t[lo + j + 1] - t[lo + j]) * (-y[j]) / (y[j + 1] - y[j])
                dd = tc - te; dl.append(dd)
                if dd > worst[0]: worst = (dd, k, o)
        log = open(os.path.join(S, f'{blk}_{kind}_tb.log'), errors='replace').read()
        pm = re.search(r'pavg\s*=\s*([-\d.eE+]+)', log)
        R[f'{blk}_{kind}'] = dict(checks=len(V) * len(inf['outputs']), failures=len(fails), first_fails=fails[:5],
            worst_ps=round(worst[0] * 1e12, 2), worst_vector=worst[1], worst_from=(V[worst[1] - 1] if worst[1] else None),
            worst_to=(V[worst[1]] if worst[1] else None), worst_output=worst[2],
            mean_ps=round(float(np.mean(dl)) * 1e12, 2) if dl else None, P_uW=round(float(pm.group(1)) * 1e6, 3) if pm else None)
        bad += len(fails) > 0
        print(blk, kind, R[f'{blk}_{kind}'])
json.dump(R, open(os.path.join(S, 'block_results.json'), 'w'), indent=1)
print('RESULT:', 'PASS' if bad == 0 else f'FAIL ({bad})')
