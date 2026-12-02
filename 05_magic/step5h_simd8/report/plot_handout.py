#!/usr/bin/env python3
"""Part II handout-vector waveforms (Bhargav Sai N, 2025102032): A=FF, B=00, mode 0, Cin0 0->1 (k=3) and 1->0 (k=6).
Input: run2/plots_data/<design>_<pre|post>_handout.txt (windowed copies of the wrdata output). Output: PNGs here."""
import sys, numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
D = sys.argv[1] if len(sys.argv) > 1 else '../run2/plots_data'
def load(k):
    f = f'{D}/{k}_handout_wide.txt'; names = open(f).readline().lstrip('# ').split(); a = np.loadtxt(f)
    return {n: a[:, i] for i, n in enumerate(names)}
for L in ('post', 'pre'):
    s, b = load(f'simd8_{L}'), load(f'base8_{L}')
    fig, ax = plt.subplots(2, 1, figsize=(10, 6.4), sharey=True)
    for j, (t0, t1, ttl) in enumerate([(13.85, 15.4, 'Cin0 0 -> 1'), (25.85, 27.4, 'Cin0 1 -> 0')]):
        a = ax[j]
        for d, nm, ls in ((s, 'SIMD8 (mode 0)', '-'), (b, 'baseline 8-bit', '--')):
            m = (d['t'] * 1e9 > t0) & (d['t'] * 1e9 < t1); t = d['t'][m] * 1e9
            a.plot(t, d['xdut.qcin0'][m], ls, color='#1f77b4', lw=1.2, label=f'Q(Cin0) {nm}' if j == 0 else None)
            a.plot(t, d['xdut.sc7'][m], ls, color='#d62728', lw=1.4, label=f'S7 core {nm}' if j == 0 else None)
            a.plot(t, d['xdut.cout0c'][m], ls, color='#7f7f7f', lw=1.0, label=f'Cout0 {nm}' if j == 0 else None)
        m = (s['t'] * 1e9 > t0) & (s['t'] * 1e9 < t1)
        a.plot(s['t'][m] * 1e9, s['xdut.cin1b'][m], ':', color='#2ca02c', lw=1.2, label='cin1b (gating NAND2 out)' if j == 0 else None)
        a.axhline(0.9, color='k', lw=0.5, alpha=0.4); a.set_ylabel('V'); a.set_title(ttl, fontsize=10); a.grid(alpha=0.3)
    ax[1].set_xlabel('time (ns)'); ax[0].legend(fontsize=7.5, ncol=2, loc='center right')
    fig.suptitle(f'Bhargav 2025102032 - Part II handout vector A=FF B=00, {L}-layout (ngspice-45.2, TSMC 0.18 um, 1.8 V, 27 C)', fontsize=10)
    fig.tight_layout(); fig.savefig(f'part2_handout_{L}.png', dpi=150); print('wrote', f'part2_handout_{L}.png')
