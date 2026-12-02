#!/usr/bin/env python3
"""Part II summary plots (Bhargav Sai N, 2025102032): worst tpd bars and fmax sweeps (failures vs T).
Input: sims_status.log (SWEEP lines). Output: part2_tpd_bars.png, part2_fmax_sweep.png."""
import sys, re, collections, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt, numpy as np
LOG = sys.argv[1] if len(sys.argv) > 1 else '../sims_status.log'
# worst / handout tpd [Sim] from stage1 logs (ps)
cases = ['SIMD8 m0\nworst', 'SIMD8 m1\nworst', 'Baseline\nworst', 'SIMD8 m0\nCin0->S7', 'Baseline\nCin0->S7']
pre = [907.43, 539.40, 1002.61, 601.52, 690.68]; post = [1272.17, 739.70, 1377.95, 843.98, 940.79]
x = np.arange(len(cases)); w = 0.38
fig, ax = plt.subplots(figsize=(9, 4.6))
b1 = ax.bar(x - w/2, pre, w, label='pre-layout', color='#9ecae1'); b2 = ax.bar(x + w/2, post, w, label='post-layout (C-extracted)', color='#3182bd')
for b in list(b1) + list(b2): ax.text(b.get_x() + b.get_width()/2, b.get_height() + 12, f'{b.get_height():.0f}', ha='center', fontsize=8)
ax.set_xticks(x); ax.set_xticklabels(cases, fontsize=9); ax.set_ylabel('tpd (ps), Q(launch) 50% -> core output 50%'); ax.grid(axis='y', alpha=0.3); ax.legend(fontsize=8)
ax.set_title('Bhargav 2025102032 - Part II propagation delay (ngspice-45.2, TSMC 0.18 um, 1.8 V, 27 C)', fontsize=10)
fig.tight_layout(); fig.savefig('part2_tpd_bars.png', dpi=150); print('wrote part2_tpd_bars.png')
d = collections.defaultdict(dict)
for l in open(LOG):
    m = re.match(r'SWEEP (\w+) (pre|post) m(\d) CHECK_RESULT \S+_T(\d+) checks=(\d+) failures=(\d+)', l)
    if m: d[(m[1], m[2], m[3])][int(m[4])] = int(m[6])
fig, ax = plt.subplots(1, 2, figsize=(11, 4.4), sharey=True)
st = {('base8', '0'): ('Baseline 8-bit', '#d62728', 'o'), ('simd8', '0'): ('SIMD8 mode 0', '#1f77b4', 's'), ('simd8', '1'): ('SIMD8 mode 1', '#2ca02c', '^')}
for j, L in enumerate(('pre', 'post')):
    a = ax[j]
    for (D, M), (nm, c, mk) in st.items():
        r = d.get((D, L, M), {})
        if not r: continue
        T = sorted(r); a.plot(T, [r[t] for t in T], '-', marker=mk, ms=4, color=c, label=nm)
    a.set_title(f'{L}-layout', fontsize=10); a.set_xlabel('clock period T (ps)'); a.grid(alpha=0.3); a.set_yscale('symlog', linthresh=1)
ax[0].set_ylabel('failed output checks (of 740 per run)'); ax[0].legend(fontsize=8)
fig.suptitle('Bhargav 2025102032 - Part II fmax sweep: register-to-register failures vs clock period', fontsize=10)
fig.tight_layout(); fig.savefig('part2_fmax_sweep.png', dpi=150); print('wrote part2_fmax_sweep.png')
