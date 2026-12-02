"""plot_xnor2.py - Step 4D XNOR2 (T2) plots from NGSPICE wrdata output (Bhargav 2025102032).
Supplementary only: NGSPICE is the simulator; the .meas results are in logs/xnor2_tb.log and
logs/xnor2_simsw_tb.log. Run from 04_spice/gates/xnor2:  python3 plot_xnor2.py
Reads xnor2_tb_waves.txt and xnor2_simsw_tb_waves.txt (columns: t,v(a), t,v(b), t,v(xg.x), t,v(y), t,i(vdd)),
writes plots/xnor2_tb_transient.png, plots/xnor2_tb_edges.png, plots/xnor2_simsw.png, and prints the 50 %
delays and glitch extremes it re-measures from the same data, for comparison with the .meas values.
"""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

TITLE = "Bhargav 2025102032"
NAME, UNAME, EQ, NODE = "xnor2", "XNOR2", "Y = OAI21(A, B; x), x = NAND2(A, B)", "x"
NODEDESC = "internal NAND2 output"
F = (lambda a, b: 1 - (a ^ b)) if NAME == "xnor2" else (lambda a, b: a ^ b)
ns, ps = 1e9, 1e12
# cycle-2 edges copied from the netlist header: (k, t_ns, AB before, AB after)
EDGES = [(1, 9, "00", "10"), (2, 10, "10", "11"), (3, 11, "11", "01"), (4, 12, "01", "00"),
         (5, 13, "00", "01"), (6, 14, "01", "11"), (7, 15, "11", "10"), (8, 16, "10", "00")]
SIMSW = [(1, 7, "00", "11"), (2, 8, "11", "00"), (3, 9, "00", "01"), (4, 10, "01", "10"),
         (5, 11, "10", "01"), (6, 12, "01", "00")]


def cross(t, v, rising, after, lvl=0.9):
    i = np.searchsorted(t, after)
    for k in range(i, len(t) - 1):
        a, b = v[k] - lvl, v[k + 1] - lvl
        if (rising and a < 0 <= b) or (not rising and a > 0 >= b):
            return t[k] + (t[k + 1] - t[k]) * (-a) / (b - a)


def load(fn):
    d = np.loadtxt(fn)
    return d[:, 0], d[:, 1], d[:, 3], d[:, 5], d[:, 7], d[:, 9]


t, va, vb, vx, vy, idd = load(f"{NAME}_tb_waves.txt")
sig = {"a": va, "b": vb}

fig, (ax0, ax2) = plt.subplots(2, 1, figsize=(14, 9), gridspec_kw=dict(height_ratios=[3, 1.3]))
ax0.plot(t * ns, va + 6.6, label="v(a) + 6.6 V")
ax0.plot(t * ns, vb + 4.4, label="v(b) + 4.4 V")
ax0.plot(t * ns, vx + 2.2, label=f"v({NODE}) + 2.2 V  ({NODEDESC})")
ax0.plot(t * ns, vy, label="v(y)", lw=1.6)
for k, te, s0, s1 in EDGES:
    ax0.axvline(te, c="0.85", lw=0.6)
    ax0.text(te + 0.5, 8.75, f"{s1}\nY={F(int(s1[0]), int(s1[1]))}", ha="center", fontsize=8)
ax0.set_xlim(9, 17); ax0.set_ylim(-0.3, 9.6); ax0.set_ylabel("V (offset)")
ax0.legend(loc="lower left", fontsize=8, ncol=4)
ax0.set_title(f"{TITLE} - Step 4D {UNAME} (T2)  {EQ}: cycle 2 (labels = AB entered, expected Y), FO1, VDD = 1.8 V")
ax2.plot(t * ns, -idd * 1e6); ax2.axvspan(9, 25, color="0.92", zorder=0)
ax2.set_xlim(0, 25); ax2.set_xlabel("time (ns)"); ax2.set_ylabel("-i(VDD) (uA)")
ax2.set_title("gate supply current (load inverter on separate VDDL); average over 9-25 ns (shaded)", fontsize=10)
fig.tight_layout(); fig.savefig(f"plots/{NAME}_tb_transient.png", dpi=150); plt.close(fig)

fig, axs = plt.subplots(2, 4, figsize=(16, 7))
for ax, (k, te, s0, s1) in zip(axs.flat, EDGES):
    inp = "a" if s0[0] != s1[0] else "b"
    r = (s1[0] if inp == "a" else s1[1]) == "1"
    other = "B" if inp == "a" else "A"
    oval = s1[1] if inp == "a" else s1[0]
    y1 = F(int(s1[0]), int(s1[1]))
    tin = cross(t, sig[inp], r, (te - 0.1) / ns); tout = cross(t, vy, bool(y1), (te - 0.1) / ns)
    dly = (tout - tin) * ps
    print(f"{NAME}: edge {k} at {te} ns  {inp.upper()}{'rise' if r else 'fall'} ({other}={oval}) AB {s0}->{s1}  ->  Y {'rise' if y1 else 'fall'}: {dly:.2f} ps")
    ax.plot(t * ns, sig[inp], label=f"v({inp})"); ax.plot(t * ns, vx, label=f"v({NODE})", ls="--")
    ax.plot(t * ns, vy, label="v(y)", lw=1.5)
    ax.axhline(0.9, ls=":", c="k", lw=0.7); ax.set_xlim(te - 0.03, te + 0.25)
    ax.set_title(f"e{k}: {inp.upper()}{'↑' if r else '↓'} ({other}={oval}), AB {s0}→{s1}, Y{'↑' if y1 else '↓'}\n{dly:.1f} ps", fontsize=9)
    ax.set_xlabel("time (ns)", fontsize=8); ax.tick_params(labelsize=7); ax.legend(fontsize=6, loc="center right")
fig.suptitle(f"{TITLE} - Step 4D {UNAME}: all 8 single-input edges of cycle 2 (50 %-50 % delay, Run 1, FO1)")
fig.tight_layout(); fig.savefig(f"plots/{NAME}_tb_edges.png", dpi=150); plt.close(fig)

t, va, vb, vx, vy, idd = load(f"{NAME}_simsw_tb_waves.txt")
dbl = [e for e in SIMSW if e[2][0] != e[3][0] and e[2][1] != e[3][1]]
fig, axs = plt.subplots(1, 4, figsize=(16, 4.6))
for ax, (k, te, s0, s1) in zip(axs.flat, dbl):
    y0 = F(int(s0[0]), int(s0[1]))
    m = (t >= (te - 0.05) / ns) & (t <= (te + 0.6) / ns)
    ext = vy[m].min() if y0 else vy[m].max()
    print(f"{NAME} simsw: edge {k} at {te} ns AB {s0}->{s1}: y should stay {y0}; extreme v(y) = {ext:.4f} V")
    ax.plot(t * ns, va, label="v(a)"); ax.plot(t * ns, vb, label="v(b)", ls=(0, (4, 3)))
    ax.plot(t * ns, vx, label=f"v({NODE})", ls="--"); ax.plot(t * ns, vy, label="v(y)", lw=1.6)
    for lv in (0.18, 0.9, 1.62):
        ax.axhline(lv, ls=":", c="0.6", lw=0.6)
    ax.set_xlim(te - 0.03, te + 0.3); ax.set_ylim(-0.45, 2.15)
    ax.set_title(f"e{k}: AB {s0}→{s1} (A, B together)\nY stays {y0}; extreme {ext:.3f} V", fontsize=9)
    ax.set_xlabel("time (ns)", fontsize=8); ax.tick_params(labelsize=7); ax.legend(fontsize=6, loc="center right")
fig.suptitle(f"{TITLE} - Step 4D {UNAME}: simultaneous A/B switching, cycle 2 (Run 1, FO1); dotted = 10 / 50 / 90 % of VDD")
fig.tight_layout(); fig.savefig(f"plots/{NAME}_simsw.png", dpi=150); plt.close(fig)
