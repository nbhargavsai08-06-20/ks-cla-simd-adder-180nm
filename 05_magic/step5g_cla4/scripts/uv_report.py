"""Merge undervolt phase 1 (1.8-1.2 V) + phase 2 (1.0-0.6 V) from the status logs, write CSV + plots (Bhargav 2025102032)."""
import re, os, csv
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
S = os.path.abspath(os.path.join(os.path.dirname(__file__), '..')); OUT = os.path.join(S, 'undervolt_report')
R = {}
def parse(path, keep):
    for l in open(path):
        m = re.search(r'FMAX V=([\d.]+) T=(\d+) ps', l)
        if m and keep(float(m.group(1))): R.setdefault(float(m.group(1)), {})['T'] = int(m.group(2))
        m = re.search(r'POWER V=([\d.]+) (P[12]) (fmax|250M) T=\d+ ps P_dut=([\d.eE+-]+) uW \| FUNC_RESULT .*registered_failures=(\d+)', l)
        if m and keep(float(m.group(1))):
            assert m.group(5) == '0', l
            R.setdefault(float(m.group(1)), {})[f'{m.group(2)}_{m.group(3)}'] = float(m.group(4))
parse(os.path.join(S, 'undervolt', 'uv_status_phase1.log'), lambda v: v >= 1.2)
parse(os.path.join(S, 'undervolt_p2', 'uv_status.log'), lambda v: v <= 1.0)
rows = []
for V in sorted(R, reverse=True):
    r = R[V]; T = r['T']; f = 1e3 / T
    E = r['P1_fmax'] * T * 1e-3            # uW * ps = 1e-18 J -> fJ: uW*ps*1e-3 = fJ
    rows.append(dict(VDD=V, T_ps=T, fmax_MHz=round(f * 1e3, 2), P1_fmax_uW=round(r['P1_fmax'], 2), P2_fmax_uW=round(r['P2_fmax'], 2),
        P1_250M_uW=round(r.get('P1_250M', float('nan')), 2), P2_250M_uW=round(r.get('P2_250M', float('nan')), 2),
        E1_fJ_per_cycle=round(E, 1), E1_250M_fJ=round(r.get('P1_250M', float('nan')) * 4.0, 1), EDP1_fJ_ns=round(E * T * 1e-3, 1)))
with open(os.path.join(OUT, 'uv_merged.csv'), 'w', newline='') as fo:
    w = csv.DictWriter(fo, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
for r in rows: print(r)
V = [r['VDD'] for r in rows]; TT = 'Bhargav 2025102032'
def fmt(y): return f'{y:.0f}' if y >= 100 else f'{y:.3g}'
def fig(name, title, ylab, series, logy=False, note=None, label_n=9):
    plt.figure(figsize=(7, 4.6))
    for si, (lab, ys, st) in enumerate(series):
        pts = [(v, y) for v, y in zip(V, ys) if y == y]
        plt.plot([p[0] for p in pts], [p[1] for p in pts], st, label=lab)
        for x, y in (pts if si < label_n else []): plt.annotate(fmt(y), (x, y), textcoords='offset points', xytext=(4, 5), fontsize=7)
    if logy: plt.yscale('log')
    plt.xlabel('VDD (V)'); plt.ylabel(ylab); plt.title(f'{TT}\n{title}', fontsize=10); plt.grid(alpha=.3)
    if note: plt.figtext(0.01, 0.01, note, fontsize=7)
    plt.legend(fontsize=8); plt.tight_layout(rect=(0, 0.05, 1, 1)); plt.savefig(os.path.join(OUT, name), dpi=150); plt.close()
note = 'Post-layout CLA4 (C-extracted), 180 nm BSIM3, 27 C, 512-vector confirmed fmax, registered outputs. [Sim]'
fig('uv_fmax_vs_vdd.png', 'fmax vs VDD (post-layout registered CLA4)', 'fmax (MHz)', [('fmax', [r['fmax_MHz'] for r in rows], 'o-')], True, note)
fig('uv_power_vs_vdd.png', 'Average DUT power vs VDD', 'P (uW)', [('P1 handout pattern @ own fmax', [r['P1_fmax_uW'] for r in rows], 'o-'),
    ('P2 random @ own fmax', [r['P2_fmax_uW'] for r in rows], 's--'), ('P1 @ 250 MHz', [r['P1_250M_uW'] for r in rows], '^-'),
    ('P2 @ 250 MHz', [r['P2_250M_uW'] for r in rows], 'v--')], True, note + '\n250 MHz points only where fmax >= 250 MHz (1.8-0.9 V). Labels: P1 series.', label_n=1)
fig('uv_energy_vs_vdd.png', 'Energy per cycle (P1 x T) and EDP at own fmax', 'fJ  /  fJ*ns', [('energy per cycle @ fmax (fJ)', [r['E1_fJ_per_cycle'] for r in rows], 'o-'),
    ('EDP = E x T (fJ*ns)', [r['EDP1_fJ_ns'] for r in rows], 's--')], True, note)
