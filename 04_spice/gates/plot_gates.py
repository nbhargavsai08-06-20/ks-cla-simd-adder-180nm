"""plot_gates.py - Step 4B plots from the NGSPICE wrdata files (Bhargav 2025102032).
Supplementary only: NGSPICE is the simulator and logs/*.log hold the .meas results.
Run from 04_spice/gates:  python3 plot_gates.py
The script re-measures the 50 % delays from the same data (linear interpolation)
and prints them so they can be cross-checked against the .meas values.
"""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

TITLE = "Bhargav 2025102032"
ps, ns = 1e12, 1e9
# 8 ns pattern, cycle 2 starts at 9 ns; state after each edge (A,B)
STATES = [(9, "10"), (10, "11"), (11, "10"), (12, "00"), (13, "01"), (14, "11"), (15, "01"), (16, "00")]
GATES = {
    "nand2": dict(label="NAND2  Y = not(A.B)", f=lambda a, b: 1 - (a & b),
                  edges=[("b", True, 10), ("b", False, 11), ("a", True, 14), ("a", False, 15)]),
    "nor2": dict(label="NOR2  Y = not(A+B)", f=lambda a, b: 1 - (a | b),
                 edges=[("a", True, 9), ("a", False, 12), ("b", True, 13), ("b", False, 16)]),
}

def cross(t, v, rising, after):
    i = np.where(t >= after)[0][0]
    for k in range(i, len(t) - 1):
        a, b = v[k] - 0.9, v[k + 1] - 0.9
        if (rising and a < 0 <= b) or (not rising and a > 0 >= b):
            return t[k] + (t[k + 1] - t[k]) * (-a) / (b - a)

for name, g in GATES.items():
    d = np.loadtxt(f"{name}/{name}_tb_waves.txt")
    t, va, vb, vy, idd = d[:, 0], d[:, 1], d[:, 3], d[:, 5], d[:, 7]
    sig = {"a": va, "b": vb}
    fig = plt.figure(figsize=(12, 11))
    ax0 = fig.add_subplot(3, 1, 1)
    ax0.plot(t * ns, va + 4.4, label="v(a) + 4.4 V")
    ax0.plot(t * ns, vb + 2.2, label="v(b) + 2.2 V")
    ax0.plot(t * ns, vy, label="v(y)")
    for t0, ab in STATES:
        y = g["f"](int(ab[0]), int(ab[1]))
        ax0.text(t0 + 0.5, 6.5, f"AB={ab}\nY={y}", ha="center", fontsize=8)
        ax0.axvline(t0, c="0.8", lw=0.6)
    ax0.set_xlim(9, 17); ax0.set_ylim(-0.3, 7.3); ax0.set_xlabel("time (ns)"); ax0.set_ylabel("V (offset)")
    ax0.legend(loc="lower left", fontsize=8, ncol=3)
    ax0.set_title(f"{TITLE} - Step 4B {g['label']}: cycle 2 of the input pattern, FO1 load, VDD = 1.8 V")
    for k, (inp, rising, te) in enumerate(g["edges"]):
        ax = fig.add_subplot(3, 4, 5 + k)
        tin = cross(t, sig[inp], rising, (te - 0.1) / ns); tout = cross(t, vy, not rising, (te - 0.1) / ns)
        print(f"{name}: {inp} {'rise' if rising else 'fall'} at {te} ns -> y {'fall' if rising else 'rise'}: {(tout-tin)*ps:.2f} ps")
        ax.plot(t * ns, sig[inp], label=f"v({inp})"); ax.plot(t * ns, vy, label="v(y)")
        ax.axhline(0.9, ls=":", c="k", lw=0.7)
        ax.set_xlim(te - 0.03, te + 0.17); ax.set_xlabel("time (ns)")
        ax.set_title(f"{inp.upper()}{'↑' if rising else '↓'} → Y{'↓' if rising else '↑'}: {(tout-tin)*ps:.1f} ps", fontsize=10)
        ax.legend(fontsize=7, loc="center right")
    ax2 = fig.add_subplot(3, 1, 3)
    ax2.plot(t * ns, -idd * 1e6); ax2.axvspan(9, 25, color="0.92", zorder=0)
    ax2.set_xlim(0, 25); ax2.set_xlabel("time (ns)"); ax2.set_ylabel("-i(VDD) (uA)")
    ax2.set_title("gate supply current (load inverter on separate VDDL); average taken over 9-25 ns (shaded)", fontsize=10)
    fig.tight_layout(); fig.savefig(f"{name}/plots/{name}_tb_transient.png", dpi=150); plt.close(fig)
