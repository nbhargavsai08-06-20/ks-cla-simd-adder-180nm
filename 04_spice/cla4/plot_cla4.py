"""plot_cla4.py - Step 4F plots (Bhargav 2025102032). Supplementary only: every number in
cla4_report.md comes from the ngspice logs. This script plots ngspice output files.
Run from 04_spice/cla4:  python3 plot_cla4.py
"""
import re, json, sys, numpy as np, matplotlib
matplotlib.use("Agg"); import matplotlib.pyplot as plt
sys.path.insert(0, ".")
from gen4f import perm512, expect, fields
from screen_func import read_raw
TITLE = "Bhargav 2025102032"; ns = 1e9
W = ["clk", "qa0", "qa1", "qa2", "qa3", "qb0", "qb1", "qb2", "qb3", "qcin", "s0", "s1", "s2", "s3", "c4",
     "q0", "q1", "q2", "q3", "qc", "cinb", "g10", "c2b", "c3b", "pb1", "pb3", "pb4", "gb1"]
def waves(fn):
    d = np.loadtxt(fn); return d[:, 0], {n: d[:, 2 * i + 1] for i, n in enumerate(W)}

# 1. functional excerpt (chunk 0, vectors 0-15) + supply currents
D = read_raw("cla4_func_c0_tb.raw"); t = D["time"]; per = 4e-9; seq = perm512()[:128]
m = t < 18 * per
fig, (ax, ax2) = plt.subplots(2, 1, figsize=(16, 10), gridspec_kw=dict(height_ratios=[3.3, 1]))
sig = [("v(clk)", "CLK")] + [(f"v(xdut.q{n})", f"Q {n}") for n in ("cin", "a0", "b0", "a3", "b3")] + \
      [(f"v(xdut.{o})", f"core {o} (= out-reg D)") for o in ("s0", "s3", "c4")] + [("v(q0)", "Sum0 Q"), ("v(q3)", "Sum3 Q"), ("v(qc)", "Cout Q")]
for i, (n, lab) in enumerate(sig):
    ax.plot(t[m] * ns, D[n][m] + 2.2 * i, lw=1, label=f"{lab} +{2.2*i:.1f} V")
for k in range(16):
    v = seq[k]; a, b, c = fields(v); s = a + b + c; tq = (k + 2.2) * per
    ax.text(tq * ns, 2.2 * len(sig) + 0.1, f"k={k}\n{a}+{b}+{c}\n={s}", fontsize=6.5)
    ax.axvline((k + 1.5) * per * ns, c="0.85", lw=0.5, ls="--")
ax.set_xlim(0, 18 * per * ns); ax.set_ylabel("V (offset)"); ax.legend(loc="upper left", bbox_to_anchor=(1, 1), fontsize=7)
ax.set_title(f"{TITLE} - Step 4F cla4_reg functional run, first 16 of 512 vectors (250 MHz). Text: vector k and A+B+Cin; "
             "its result is registered at the dashed edge (k+1.5)T", fontsize=9)
for s, lab in (("i(vddi)", "input regs"), ("i(vddc)", "core"), ("i(vddo)", "output regs"), ("i(vddl)", "loads")):
    ax2.plot(t[m] * ns, -D[s][m] * 1e3, lw=0.7, label=lab)
ax2.set_xlim(0, 18 * per * ns); ax2.set_xlabel("time (ns)"); ax2.set_ylabel("supply current (mA)"); ax2.legend(fontsize=7)
fig.tight_layout(); fig.savefig("plots/cla4_func_excerpt.png", dpi=150); plt.close(fig)

# 2./3. V1 (handout) and the worst screened transition
def trans_plot(fn, edge, title, out, nodes):
    t, V = waves(fn)
    fig, ax = plt.subplots(figsize=(13, 6.5))
    for n in nodes: ax.plot(t * ns, V[n], lw=1.7 if n in ("s3", "s2", "c4") else 1, label=n)
    ax.axhline(0.9, c="0.6", lw=0.6, ls=":"); ax.axvline(edge * ns, c="k", lw=0.6, ls="--")
    ax.set_xlim(edge * ns - 0.1, edge * ns + 0.9); ax.set_ylim(-0.2, 2.0); ax.set_xlabel("time (ns)"); ax.set_ylabel("V")
    ax.set_title(f"{TITLE} - {title}", fontsize=9); ax.legend(fontsize=7, ncol=2, loc="center right")
    fig.tight_layout(); fig.savefig(out, dpi=150); plt.close(fig)
tab = json.load(open("logs/cla4_tpd_tb_table.json"))
v1 = [r for r in tab if r["name"] == "V1_fwd"]; s3 = [r for r in v1 if r["out"] == "s3"][0]
trans_plot("cla4_tpd_tb_waves.txt", 10e-9, f"Step 4F handout vector V1: A=1111, B=0000, Cin 0->1 at the 10 ns edge. "
           f"tpd(C0 -> s3) = {s3['tpd']:.1f} ps, CLK -> s3 = {s3['clk_to_core']:.1f} ps (NGSPICE .meas)",
           "plots/cla4_V1_handout.png", ["clk", "qcin", "cinb", "g10", "c2b", "c3b", "s0", "s1", "s2", "s3", "c4"])
ts = json.load(open("logs/cla4_tpdscreen_tb_table.json")); w = max(ts, key=lambda r: r["tpd"])
trans_plot("cla4_tpdscreen_tb_waves.txt", (w["k"] + 0.5) * 4e-9,
           f"Step 4F slowest transition found: {fields(w['frm'])} -> {fields(w['to'])} (A,B,Cin), "
           f"tpd({w['launch']} Q -> {w['out']}) = {w['tpd']:.1f} ps, CLK -> {w['out']} = {w['clk_to_core']:.1f} ps",
           "plots/cla4_worst_transition.png", ["clk", "qa0", "qa1", "qa2", "qa3", "qb0", "qb1", "qb2", "qb3", "pb3", "pb4", "c3b", "s2", "s3", "c4"])

# 4. period sweep
pts = []
for fn in ("logs/cla4_sweep_coarse_tb.log", "logs/cla4_sweep_fine_tb.log"):
    try:
        for l in open(fn):
            mm = re.match(r"SWEEP per_ps=([\d.]+) failures=([\d.]+)", l)
            if mm: pts.append((float(mm.group(1)), float(mm.group(2))))
    except FileNotFoundError: pass
pts = sorted(set(pts))
fig, ax = plt.subplots(figsize=(12, 4.8))
x = np.array([p for p, _ in pts]); y = np.array([f for _, f in pts])
ax.plot(x, y, "o-", ms=3, label="targeted worst-transition set (41 cycles), 1 ps step")
R = json.load(open("results_summary.json"))
for tg, a in R["confirm"].items():
    P = 558.0 if tg == "handout" else float(tg[1:])
    ax.plot([P], [a["reg_fail"]], "s", ms=8, mfc="none", c="tab:red" if a["reg_fail"] else "tab:green")
ax.plot([], [], "s", mfc="none", c="tab:green", label="all 512 vectors: 0 registered failures")
ax.plot([], [], "s", mfc="none", c="tab:red", label="all 512 vectors: registered failures (count)")
ax.set_xlabel("clock period T (ps)"); ax.set_ylabel("failed registered-output checks")
lim = json.load(open("clock_limits.json")) if __import__("os").path.exists("clock_limits.json") else {}
for k, c in (("T_handout_ps", "tab:green"), ("T_conv_ps", "tab:orange"), ("T_min_pass_ps", "tab:red")):
    if k in lim: ax.axvline(lim[k], c=c, ls="--", lw=1, label=f"{k} = {lim[k]:.1f}")
ax.legend(fontsize=8); ax.invert_xaxis()
ax.set_title(f"{TITLE} - Step 4F operational period sweep (registered outputs checked for every vector)", fontsize=9)
fig.tight_layout(); fig.savefig("plots/cla4_period_sweep.png", dpi=150); plt.close(fig)
print("plots written")
