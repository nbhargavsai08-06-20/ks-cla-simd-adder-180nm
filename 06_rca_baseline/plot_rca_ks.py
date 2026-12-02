"""plot_rca_ks.py - RCA vs Kogge-Stone figures from saved ngspice wrdata files (no new simulation).
Bhargav Sai N, 2025102032. usage: plot_rca_ks.py rca_waves ks_waves outdir"""
import sys, numpy as np
import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
rw, kw, out = sys.argv[1:4]
COLS = ["clk","qa0","qa1","qa2","qa3","qb0","qb1","qb2","qb3","qcin","s0","s1","s2","s3","c4","q0","q1","q2","q3","qc",
        "cinb","c1","c2b","c3","pb1","pb3","pb4","gb1"]
def load(fn):
    d = np.loadtxt(fn, usecols=[0] + [2*i+1 for i in range(len(COLS))])
    t = d[:, 0]; return t, {n: d[:, i+1] for i, n in enumerate(COLS)}
tr, R = load(rw); tk, K = load(kw)
INK, CU, GR, SL = "#1E252B", "#B4632A", "#3F6E5A", "#8A99A1"
plt.rcParams.update({"font.size": 10, "axes.spines.top": False, "axes.spines.right": False})
fig, ax = plt.subplots(2, 1, figsize=(10, 6.2), sharex=True)
t0 = 9.95e-9; t1 = 10.75e-9
def pl(a, t, v, lab, c, lw=1.6, ls="-"):
    m = (t >= t0) & (t <= t1); a.plot((t[m]-10e-9)*1e12, v[m], color=c, lw=lw, ls=ls, label=lab)
a = ax[0]
pl(a, tr, R["qcin"], "Cin (register Q)", SL, 1.2, "--")
for n, c, lab in [("c1", "#d9a066", "c1"), ("c2b", "#c4834a", "c2 (bar)"), ("c3", "#a0582a", "c3"), ("c4", INK, "c4 (out)")]:
    pl(a, tr, R[n], lab, c, 2.2 if n == "c4" else 1.4)
a.set_title("Bhargav 2025102032 - ripple-carry baseline, handout vector A=1111, B=0000, Cin 0->1: carry ripples c1 -> c2 -> c3 -> c4", fontsize=9.5)
a.annotate("c4: tpd = 521.3 ps", xy=(96.2+521.34, 0.9), xytext=(420, 1.45), arrowprops=dict(arrowstyle="->", color=INK), fontsize=10, color=INK)
a.set_ylabel("V"); a.legend(loc="center right", fontsize=8.5, frameon=False)
a = ax[1]
pl(a, tk, K["qcin"], "Cin (register Q)", SL, 1.2, "--")
pl(a, tk, K["c4"], "c4 (out)", CU, 2.2); pl(a, tk, K["s3"], "s3", GR, 1.6)
a.set_title("Kogge-Stone (this design), same vector, same cells, registers and loads", fontsize=9.5)
a.annotate("c4: tpd = 178.3 ps", xy=(122.69+178.25, 0.9), xytext=(360, 1.25), arrowprops=dict(arrowstyle="->", color=CU), fontsize=10, color=CU)
a.set_ylabel("V"); a.set_xlabel("time after the launching clock edge (ps)"); a.legend(loc="center right", fontsize=8.5, frameon=False)
for a in ax: a.axhline(0.9, color="#cccccc", lw=0.8, zorder=0); a.set_ylim(-0.15, 1.95)
plt.tight_layout(); plt.savefig(f"{out}/rca_vs_ks_V1_waves.png", dpi=200)

# bar chart of the headline numbers
fig, ax = plt.subplots(figsize=(8.6, 4.2))
labels = ["tpd, handout\nvector (V1)", "tpd, worst\nfound", "CLK -> D,\nworst", "Clock period\n(all 512 pass)"]
rca = [521.34, 566.59, 675.31, 710]; ks = [422.57, 490.02, 622.19, 660]
x = np.arange(4); w = 0.36
b1 = ax.bar(x - w/2, rca, w, color=SL, label="Ripple-carry (baseline)")
b2 = ax.bar(x + w/2, ks, w, color=CU, label="Kogge-Stone (this design)")
for b, v in list(zip(b1, rca)) + list(zip(b2, ks)):
    ax.text(b.get_x() + b.get_width()/2, v + 8, f"{v:.0f}", ha="center", fontsize=9, color=INK)
for i in range(4):
    ax.text(x[i], max(rca[i], ks[i]) + 55, f"-{100*(rca[i]-ks[i])/rca[i]:.1f} %", ha="center", fontsize=10, color=CU, weight="bold")
ax.set_xticks(x); ax.set_xticklabels(labels); ax.set_ylabel("ps"); ax.set_ylim(0, 820)
ax.set_title("Bhargav 2025102032 - schematic NGSPICE, TT 1.8 V 27 C, same cells, TSPC registers and 20/10 lambda loads", fontsize=9)
ax.legend(frameon=False, loc="upper left", fontsize=9)
plt.tight_layout(); plt.savefig(f"{out}/rca_vs_ks_bars.png", dpi=200)
print("ok")
