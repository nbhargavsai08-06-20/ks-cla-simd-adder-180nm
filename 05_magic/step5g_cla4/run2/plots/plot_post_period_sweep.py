# Q10 post-layout period sweep plot, from the SWEEP / confirm lines of ../status.log (fmax4 run).
import re, os, matplotlib
matplotlib.use('Agg'); import matplotlib.pyplot as plt
here = os.path.dirname(os.path.abspath(__file__))
log = open(os.path.join(here, '..', 'status.log')).read()
blk = log[log.index('=== fmax4'):log.index('=== power4')]
sw = sorted({float(p): int(f) for p, f in re.findall(r'SWEEP per_ps=([\d.]+) failures=(\d+)', blk)}.items(), reverse=True)
conf = sum(int(x) for x in re.findall(r'confirm T=910 c\d: .*?registered_failures=(\d+)', blk))
T, F = zip(*sw)
fig, ax = plt.subplots(figsize=(12, 4.6))
ax.plot(T, F, 'o-', label='targeted worst-transition set (41 cycles), 50 ps then 10 ps steps')
ax.plot([910], [conf], 's', mfc='none', mec='tab:green', ms=11, label=f'all 512 vectors at 910 ps: {conf} registered failures')
for x, c, n in [(766.6, 'tab:green', 'handout formula tpd+tsetup+thold = 766.6 ps'), (918.7, 'tab:orange', 'tCQ + tpd + tsetup bound = 918.7 ps'), (910, 'tab:red', 'T_min_pass = 910 ps (1.099 GHz)')]:
    ax.axvline(x, ls='--', color=c, lw=1.2, label=n)
ax.set_xlim(1110, 750); ax.set_ylim(-0.5, 6)
ax.set_xlabel('clock period T (ps)'); ax.set_ylabel('failed registered-output checks')
ax.set_title('Bhargav 2025102032 - Q10 post-layout period sweep (extracted CLA4, registered outputs checked every vector)', fontsize=11)
ax.grid(alpha=0.3); ax.legend(loc='upper left', fontsize=9)
fig.tight_layout(); fig.savefig(os.path.join(here, 'cla4_post_period_sweep.png'), dpi=150)
print(sw, conf)
