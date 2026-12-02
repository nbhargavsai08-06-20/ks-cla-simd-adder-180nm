#!/usr/bin/env python3
"""Step 5F-T: collect the TSPC11 characterisation results of every case into Markdown tables and a JSON file
(Bhargav Sai N, 2025102032). NEW file. All values are [Sim] (ngspice logs); boundaries, apertures, min tDQ,
percentages and the internal-node margins are [Derived] from them with the Step 4E definitions.
Case a is also compared with the Step 4E logs line by line (every .meas value, RES/NOMINAL line and PASS/FAIL line).
Usage: summarize_tspc.py <simdir> <04_spice/flipflop/tspc/logs> <summary.json>   (Markdown on stdout)"""
import sys, os, re, json, glob

simdir, log4e, jout = sys.argv[1:4]
CASES = ['a_pre_4e', 'c_post_devices', 'd_post_pex', 'e_pex_cw_p20', 'e_pex_cw_m20', 'f_post_rc', 'f_hand_clkR']
DESC = {'a_pre_4e': 'a: 4E schematic (no diffusion), regression', 'c_post_devices': 'c: extracted devices only',
        'd_post_pex': 'd: devices + all extracted C, ideal clock wire', 'e_pex_cw_p20': 'e: d, wiring C x 1.2',
        'e_pex_cw_m20': 'e: d, wiring C x 0.8', 'f_post_rc': 'f: Magic RC extraction (extresist), clock R included',
        'f_hand_clkR': 'f_hand: d + hand clk poly R (cross-check)'}
COND = ['setup1', 'setup0', 'hold0', 'hold1']
EXP_Y = {'setup1': 1, 'setup0': 0, 'hold0': 0, 'hold1': 1}
LOG4E = {'func': 'tspc_func_tb.log', 'tcq': 'tspc_tcq_tb.log', 'slew200': 'tspc_tcq_slew200_tb.log', 'load140': 'tspc_tcq_load140_tb.log'}
for c in COND:
    LOG4E[f'{c}_coarse'] = f'tspc_{c}_sweep.log'; LOG4E[f'{c}_fine'] = f'tspc_{c}_sweep_fine.log'; LOG4E[f'{c}_boundary'] = f'tspc_{c}_sweep_boundary.log'

def lg(case, test): return os.path.join(simdir, case, test, 'tb.log')
def meas(path):
    r = {}
    if not os.path.exists(path): return None
    for m in re.finditer(r'^\s*([a-z0-9_]+)\s*=\s*([-+0-9.eE]+)', open(path, errors='replace').read(), re.M):
        r.setdefault(m.group(1), float(m.group(2)))
    return r
def res(paths):
    pts, nom = {}, None
    for p in paths:
        if not os.path.exists(p): continue
        for l in open(p, errors='replace'):
            if l.startswith('NOMINAL'): nom = dict(re.findall(r'(\w+)=(\S+)', l))
            if l.startswith('RES '):
                kv = dict(re.findall(r'(\w+)=(\S+)', l)); key = 'tsu' if 'tsu' in kv else 'th'
                kv = {k: float(v) for k, v in kv.items()}
                pts[round(kv[key] * 1e12, 3)] = kv
    return pts, nom
def bound(pts, f):
    vs = sorted(pts, reverse=True)
    for a, b in zip(vs, vs[1:]):
        if pts[a][f] > 0.5 and pts[b][f] < 0.5: return a, b
    return None, None
def keylines(path):
    out = []
    for l in open(path, errors='replace'):
        s = l.strip()
        if re.match(r'^[a-z0-9_]+\s*=\s*[-+0-9.eE]+', s) or s.startswith(('RES ', 'NOMINAL')) or re.search(r'\b(PASS|FAIL)\b', s):
            out.append(re.sub(r'\s+', ' ', s))
    return out

S = {}
for case in CASES:
    if not os.path.isdir(os.path.join(simdir, case)): continue
    c = S[case] = {}
    f = lg(case, 'func')
    if os.path.exists(f):
        c['func'] = next((l.strip() for l in open(f, errors='replace') if l.startswith('FUNCTIONAL TSPC')), 'no FUNCTIONAL line')
    for t in ('tcq', 'slew200', 'load140', 'load100', 'load190'):
        m = meas(lg(case, t))
        if m: c[t] = {k: m.get(k) for k in ('tcq_22_qr', 'tcq_26_qf', 'tcqb_22_qbf', 'tcqb_26_qbr', 'tr_22', 'tf_26', 'p_dut', 'p_dut_d0', 'p_dut_d1', 'p_clksrc', 'voh', 'vol')}
    for cond in COND:
        pts, nom = res([lg(case, f'{cond}_coarse'), lg(case, f'{cond}_fine')])
        if not pts: continue
        e5, fn = bound(pts, 'pass'), bound(pts, 'fcap')
        d = dict(e5_lastpass=e5[0], e5_firstfail=e5[1], func_lastpass=fn[0], func_firstfail=fn[1],
                 tcq_nom=float(nom['tcq_nom']) if nom else None, npts=len(pts))
        if e5[0] is not None: d['tcq_at_e5'] = pts[e5[0]]['tcq']
        ok = [(v, p) for v, p in pts.items() if p['fcap'] > 0.5 and p['tcq'] > 0]
        if ok:
            v, p = min(ok, key=lambda q: q[0] * 1e-12 + q[1]['tcq']); d['min_tdq'] = (v * 1e-12 + p['tcq']); d['min_tdq_at'] = v
        if e5[0] is not None:
            d['y_at_e5'] = pts[e5[0]]['yhi']; d['qb9_at_e5'] = pts[e5[0]]['qb9hi']
        vs = sorted((v for v in pts if round(v) % 10 == 0), reverse=True)    # the 10 ps grid, as 4E section 6
        good = lambda v: abs(pts[v]['yhi'] - 1.8 * EXP_Y[cond]) <= 0.18
        last = None
        for v in vs:
            if good(v): last = v
            else: break
        d['y_within10_until'] = last
        c[cond] = d
    if c.get('setup1') and c.get('hold0') and c['setup1']['e5_lastpass'] is not None and c['hold0']['e5_lastpass'] is not None:
        c['t_ar'] = c['setup1']['e5_lastpass'] + c['hold0']['e5_lastpass']
    if c.get('setup0') and c.get('hold1') and c['setup0']['e5_lastpass'] is not None and c['hold1']['e5_lastpass'] is not None:
        c['t_af'] = c['setup0']['e5_lastpass'] + c['hold1']['e5_lastpass']
# case a regression against the 4E logs
reg = []
if 'a_pre_4e' in S:
    for t, f4 in LOG4E.items():
        p4, pa = os.path.join(log4e, f4), lg('a_pre_4e', t)
        if not (os.path.exists(p4) and os.path.exists(pa)): reg.append((t, 'missing', 0, 0)); continue
        k4, ka = keylines(p4), keylines(pa)
        same = sum(1 for x, y in zip(k4, ka) if x == y)
        reg.append((t, 'IDENTICAL' if k4 == ka else 'DIFFERENT', same, len(k4)))
    S['a_pre_4e']['regression'] = reg
json.dump(S, open(jout, 'w'), indent=1)

ps = lambda v: '—' if v is None else f'{v*1e12:.2f}'
pv = lambda v: '—' if v is None else f'{v}'
uw = lambda v: '—' if v is None else f'{v*1e6:.3f}'
def pct(v, r): return '' if v is None or r is None or r == 0 else f' ({(v/r-1)*100:+.1f} %)'
print('# Step 5F-T TSPC11 characterisation summary [Sim; boundaries and % Derived]\n')
print('Cases: ' + '; '.join(f'**{k}** = {DESC[k]}' for k in S) + '\n')
if reg:
    print('## Case a regression against the Step 4E logs\n\n| test | result | identical key lines |\n|---|---|---|')
    for t, r, s, n in reg: print(f'| {t} | {r} | {s} / {n} |')
    print()
print('## Functional (4E pattern, 32 checks)\n\n| case | result |\n|---|---|')
for k, c in S.items(): print(f'| {k} | {c.get("func", "not run")} |')
for t, title in (('tcq', 'nominal: 50 ps clock, FO1'), ('slew200', '200 ps clock, FO1'), ('load140', '140 lambda load (4E estimate)'),
                 ('load100', 'real A/B register load 100 lambda'), ('load190', 'real Cin register load 190 lambda')):
    rows = [(k, c[t]) for k, c in S.items() if t in c]
    if not rows: continue
    ref = S.get('a_pre_4e', {}).get(t, {})
    print(f'\n## Clock-to-Q, {title}\n\n| case | tCQ Q↑ ps | tCQ Q↓ ps | CLK→qb9 ↓ / ↑ ps | t_r / t_f Q ps | P DUT µW | P DUT D=0 / D=1 µW |\n|---|---|---|---|---|---|---|')
    for k, m in rows:
        print(f'| {k} | {ps(m["tcq_22_qr"])}{pct(m["tcq_22_qr"], ref.get("tcq_22_qr"))} | {ps(m["tcq_26_qf"])}{pct(m["tcq_26_qf"], ref.get("tcq_26_qf"))} | '
              f'{ps(m["tcqb_22_qbf"])} / {ps(m["tcqb_26_qbr"])} | {ps(m["tr_22"])} / {ps(m["tf_26"])} | {uw(m["p_dut"])}{pct(m["p_dut"], ref.get("p_dut"))} | {uw(m["p_dut_d0"])} / {uw(m["p_dut_d1"])} |')
print('\n## Setup and hold (E5: correct capture and tCQ ≤ 1.10 × tCQ,nom; 1 ps resolution)\n')
print('| case | cond | tCQ,nom ps | **E5 last pass / first fail ps** | functional last pass / first fail ps | tCQ at E5 boundary ps | min tDQ ps (at) | y at E5 boundary V | y within 10 % of rail down to (10 ps grid) |\n|---|---|---|---|---|---|---|---|---|')
for k, c in S.items():
    for cond in COND:
        d = c.get(cond)
        if not d: continue
        print(f'| {k} | {cond} | {ps(d["tcq_nom"])} | **{pv(d["e5_lastpass"])} / {pv(d["e5_firstfail"])}** | {pv(d["func_lastpass"])} / {pv(d["func_firstfail"])} | '
              f'{ps(d.get("tcq_at_e5"))} | {ps(d.get("min_tdq"))} ({pv(d.get("min_tdq_at"))}) | {d.get("y_at_e5", 0):.3f} | {pv(d["y_within10_until"])} |')
print('\n## Apertures [Derived]: t_ar = t_setup1 + t_hold0, t_af = t_setup0 + t_hold1 (E5 values)\n\n| case | t_setup1 | t_setup0 | t_hold0 | t_hold1 | t_ar | t_af |\n|---|---|---|---|---|---|---|')
for k, c in S.items():
    if 'setup1' in c:
        g = lambda q: pv(c.get(q, {}).get('e5_lastpass'))
        print(f'| {k} | {g("setup1")} | {g("setup0")} | {g("hold0")} | {g("hold1")} | {pv(c.get("t_ar"))} | {pv(c.get("t_af"))} |')
print(f'\nRESULT: summary of {len(S)} case(s): ' + ', '.join(f'{k} func {"PASS" if "PASS (32/32" in c.get("func", "") else "n/a" if "func" not in c else "FAIL"}' for k, c in S.items()))
