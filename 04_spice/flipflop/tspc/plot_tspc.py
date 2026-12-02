"""plot_tspc.py - Step 4E TSPC flip-flop plots from NGSPICE output (Bhargav 2025102032).
Supplementary only: NGSPICE is the simulator; every number quoted in tspc_report.md comes from
the logs in logs/. This script only plots the wrdata waveform files and the RES lines that the
sweep netlists printed, and it re-measures clock-to-Q from the waveform files as a cross-check.
Run from 04_spice/flipflop/tspc:  python3 plot_tspc.py
"""
import re
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

TITLE = "Bhargav 2025102032"
ns, ps = 1e9, 1e12


def load(fn, n):
    d = np.loadtxt(fn)
    return d[:, 0], [d[:, 2 * i + 1] for i in range(n)]


def cross(t, v, rising, after, lvl=0.9):
    i = np.searchsorted(t, after)
    for k in range(i, len(t) - 1):
        a, b = v[k] - lvl, v[k + 1] - lvl
        if (rising and a < 0 <= b) or (not rising and a > 0 >= b):
            return t[k] + (t[k + 1] - t[k]) * (-a) / (b - a)
    return None


# ------------------------------------------------------------------ A. functional
t, (clk, d, x, y, qb, q, idd) = load("tspc_func_tb_waves.txt", 7)
fig, (ax, ax2) = plt.subplots(2, 1, figsize=(15, 9.5), gridspec_kw=dict(height_ratios=[3.2, 1]))
for k, (v, lab) in enumerate([(q, "Q (buffered, true)"), (qb, "qb9 (9T output = Dbar)"), (y, "y (stage-2 dynamic node)"),
                               (x, "x (stage-1 node)"), (d, "D"), (clk, "CLK")]):
    ax.plot(t * ns, v + 2.4 * k, label=f"{lab} + {2.4 * k:.1f} V", lw=1.2)
EXP = [(2, 1), (6, 1), (10, 0), (14, 0), (18, 1), (22, 0), (26, 1), (30, 1)]
for te, qv in EXP:
    ax.axvline(te, c="0.8", lw=0.6, ls="--")
    ax.text(te + 0.1, 14.6, f"↑{te} ns\nQ={qv}", fontsize=7.5)
ax.axvspan(0, 2, color="#fde2e2", zorder=0)
ax.text(0.1, 13.3, "before 1st edge:\nstate unknown\n(no reset, no .ic)", fontsize=7.5)
ax.set_xlim(0, 34); ax.set_ylim(-0.4, 15.6); ax.set_ylabel("V (offset)")
ax.legend(loc="upper left", bbox_to_anchor=(1.0, 1.0), fontsize=8)
ax.set_title(f"{TITLE} - Step 4E TSPC 11T DFF: functional test (250 MHz, 50 ps clock edges, FO1); "
             "D pulses at 2.8-3.4 and 15.0-15.5 ns occur while CLK is high")
ax2.plot(t * ns, -idd * 1e6, lw=0.8); ax2.set_xlim(0, 34)
ax2.set_xlabel("time (ns)"); ax2.set_ylabel("-i(VDD) (uA)"); ax2.set_title("DUT supply current", fontsize=9)
fig.tight_layout(); fig.savefig("plots/tspc_func.png", dpi=150); plt.close(fig)

# ------------------------------------------------------------------ B. clock-to-Q
runs = [("tspc_tcq_tb_waves.txt", "50 ps clock, FO1"), ("tspc_tcq_slew200_tb_waves.txt", "200 ps clock, FO1"),
        ("tspc_tcq_load140_tb_waves.txt", "50 ps clock, 140λ load")]
fig, axs = plt.subplots(2, 3, figsize=(16, 8))
for col, (fn, lab) in enumerate(runs):
    t, (clk, d, x, y, qb, q, idd) = load(fn, 7)
    for row, (te, qr) in enumerate(((22, True), (26, False))):
        ax = axs[row, col]
        tc = cross(t, clk, True, (te - 0.5) / ns); tq = cross(t, q, qr, (te - 0.5) / ns); tqb = cross(t, qb, not qr, (te - 0.5) / ns)
        dq, dqb = (tq - tc) * ps, (tqb - tc) * ps
        print(f"{fn}: edge {te} ns Q{'rise' if qr else 'fall'}: tcq = {dq:.2f} ps, clk->qb9 = {dqb:.2f} ps")
        ax.plot(t * ns, clk, label="CLK", c="k", lw=1); ax.plot(t * ns, y, label="y", ls=":")
        ax.plot(t * ns, qb, label="qb9", ls="--"); ax.plot(t * ns, q, label="Q", lw=1.6)
        ax.axhline(0.9, c="0.5", lw=0.6, ls=":")
        ax.set_xlim(te - 0.25, te + 0.35); ax.set_ylim(-0.3, 2.2)
        ax.set_title(f"{lab}\nedge {te} ns, Q{'↑' if qr else '↓'}: tCQ = {dq:.1f} ps (CLK 50 % → Q 50 %)", fontsize=9)
        ax.set_xlabel("time (ns)", fontsize=8); ax.tick_params(labelsize=7); ax.legend(fontsize=7, loc="center right")
fig.suptitle(f"{TITLE} - Step 4E TSPC: clock-to-Q, nominal and sensitivity runs (D changes 2 ns before the edge)")
fig.tight_layout(); fig.savefig("plots/tspc_tcq.png", dpi=150); plt.close(fig)

# ------------------------------------------------------------------ C/D. sweeps
pat = re.compile(r"^RES (\w+) (tsu|th)=(\S+) qend=(\S+) qb9end=(\S+) tcq=(\S+) fcap=(\S+) pass=(\S+) qmin=(\S+) qmax=(\S+)")


def res(case):
    pts = {}
    for fn in (f"logs/tspc_{case}_sweep.log", f"logs/tspc_{case}_sweep_fine.log"):
        for line in open(fn):
            m = pat.match(line)
            if m:
                v = float(m.group(3))
                pts[round(v * 1e12, 3)] = dict(qend=float(m.group(4)), tcq=float(m.group(6)), fcap=float(m.group(7)),
                                               ok=float(m.group(8)), qmin=float(m.group(9)), qmax=float(m.group(10)))
    nom = [l for l in open(f"logs/tspc_{case}_sweep.log") if l.startswith("NOMINAL")][0]
    lim = float(re.search(r"limit=(\S+)", nom).group(1)); tn = float(re.search(r"tcq_nom=(\S+)", nom).group(1))
    return dict(sorted(pts.items())), tn, lim


fig, axs = plt.subplots(2, 2, figsize=(15, 9))
for ax, case in zip(axs.flat, ["setup1", "setup0", "hold0", "hold1"]):
    pts, tn, lim = res(case)
    xs = np.array(list(pts)); tcq = np.array([p["tcq"] for p in pts.values()])
    ok = np.array([p["ok"] for p in pts.values()]); fc = np.array([p["fcap"] for p in pts.values()])
    cap = fc > 0.5
    ax.plot(xs[cap], tcq[cap] * ps, "o-", ms=2.5, lw=0.8, label="tCQ (functional capture)")
    ax.plot(xs[ok > 0.5], tcq[ok > 0.5] * ps, "o", ms=3, c="tab:green", label="pass (E5: tCQ ≤ 1.10 tCQ,nom)")
    ax.plot(xs[(cap) & (ok < 0.5)], tcq[(cap) & (ok < 0.5)] * ps, "o", ms=3, c="tab:orange", label="captured, but tCQ > limit")
    for xv in xs[~cap]:
        ax.axvline(xv, c="tab:red", alpha=0.12, lw=2)
    ax.axhline(lim * ps, c="tab:red", ls="--", lw=0.8, label=f"limit {lim * ps:.1f} ps")
    ax.axhline(tn * ps, c="0.4", ls=":", lw=0.8, label=f"tCQ,nom {tn * ps:.1f} ps")
    if case.startswith("setup"):
        tdq = xs[cap] + tcq[cap] * ps
        ax.plot(xs[cap], tdq, "s-", ms=2, lw=0.6, c="tab:purple", label="tDQ = tsu + tCQ [Derived]")
        i = int(np.argmin(tdq)); ax.annotate(f"min tDQ {tdq[i]:.1f} ps\n@ tsu {xs[cap][i]:g} ps", (xs[cap][i], tdq[i]),
                                             xytext=(xs[cap][i] + 60, tdq[i] + 60), fontsize=8, arrowprops=dict(arrowstyle="->"))
        ax.set_xlim(-60, 260); ax.set_xlabel("tsu = D 50 % before CLK 50 % (ps)")
    else:
        ax.set_xlim(-120, 160); ax.set_xlabel("th = D 50 % after CLK 50 % (ps)")
    ax.set_ylim(0, 400); ax.set_ylabel("delay (ps)")
    ax.set_title(f"{case}: red bands = wrong or invalid Q (no capture); 1 ps steps near the boundary, 10 ps elsewhere", fontsize=9)
    ax.legend(fontsize=7)
fig.suptitle(f"{TITLE} - Step 4E TSPC: setup / hold sweeps (NGSPICE RES lines, 50 ps clock, FO1)")
fig.tight_layout(); fig.savefig("plots/tspc_setup_hold_sweeps.png", dpi=150); plt.close(fig)

# ------------------------------------------------------------------ boundary close-ups
BND = {"setup1": [("e5_lastpass", 5), ("e5_firstfail", 4), ("func_lastpass", -3), ("func_firstfail", -4)],
       "setup0": [("e5_lastpass", 46), ("e5_firstfail", 45), ("func_lastpass", 27), ("func_firstfail", 26)],
       "hold0": [("e5_lastpass", 22), ("e5_firstfail", 21), ("func_lastpass", 12), ("func_firstfail", 11)],
       "hold1": [("e5_lastpass", -27), ("e5_firstfail", -28)]}
for case, items in BND.items():
    fig, axs = plt.subplots(1, len(items), figsize=(4.2 * len(items), 4.6), squeeze=False)
    var = "tsu" if case.startswith("setup") else "th"
    qr = case in ("setup1", "hold1")
    for ax, (lab, val) in zip(axs[0], items):
        t, (clk, d, x, y, qb, q) = load(f"tspc_{case}_boundary_{lab}_waves.txt", 6)
        tc = cross(t, clk, True, 5.5e-9); tq = cross(t, q, qr, 5.5e-9)
        qend = q[(t >= 9.0e-9) & (t <= 9.8e-9)].mean()
        txt = f"tCQ {(tq - tc) * ps:.1f} ps" if tq is not None and ((qr and qend > 1.62) or (not qr and qend < 0.18)) else "no valid capture"
        print(f"{case} {lab} ({var} = {val} ps): {txt}, Q(9.0-9.8 ns) = {qend:.4f} V")
        ax.plot(t * ns, clk, c="k", lw=1, label="CLK"); ax.plot(t * ns, d, c="0.5", lw=1, label="D")
        ax.plot(t * ns, x, ls=":", label="x"); ax.plot(t * ns, y, ls=":", label="y")
        ax.plot(t * ns, qb, ls="--", label="qb9"); ax.plot(t * ns, q, lw=1.7, label="Q")
        ax.axhline(0.9, c="0.6", lw=0.5, ls=":")
        far = "func" in lab and case != "hold1"
        ax.set_xlim(5.85, 8.6 if far else 6.35); ax.set_ylim(-0.3, 2.2)
        nice = lab.replace("e5_", "E5 ").replace("func_", "functional ").replace("lastpass", "last pass").replace("firstfail", "first fail")
        if case == "hold1":
            nice = nice.replace("E5", "E5 = functional")
        ax.set_title(f"{case}, {nice}\n{var} = {val} ps: {txt}", fontsize=9)
        ax.set_xlabel("time (ns)", fontsize=8); ax.tick_params(labelsize=7); ax.legend(fontsize=6, loc="center right")
    fig.suptitle(f"{TITLE} - Step 4E TSPC {case}: boundary close-ups (1 ps sweep resolution)", fontsize=11)
    fig.tight_layout(); fig.savefig(f"plots/tspc_{case}_boundary.png", dpi=150); plt.close(fig)
