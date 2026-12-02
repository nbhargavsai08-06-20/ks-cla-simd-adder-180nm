"""plot_oai21.py - Step 4C OAI21 plots from NGSPICE wrdata output (Bhargav 2025102032).
Supplementary only: NGSPICE is the simulator; the .meas results are in logs/oai21_tb.log.
Run from 04_spice/gates/oai21:  python3 plot_oai21.py
Reads oai21_tb_waves.txt (columns: t,v(a), t,v(b), t,v(c), t,v(y), t,i(vdd)), writes
plots/oai21_tb_transient.png and plots/oai21_tb_edges.png, and prints the 50 % delays it
re-measures from the same data so they can be compared with the .meas values.
"""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

TITLE = "Bhargav 2025102032"
NAME, UNAME, EQ = "oai21", "OAI21", "Y = not((A + B) . C)"
T0, T1, TP0, TP1 = 17, 33, 17, 49          # cycle 2 (ns) and power interval (ns)
# cycle-2 edges copied from the netlist header: (k, t_ns, input, input_rising, ABC_before, y_before, y_after)
EDGES = [
    (1, 17, 'c', False, '111', 0, 1),
    (2, 18, 'c', True, '110', 1, 0),
    (3, 19, 'b', False, '111', 0, 0),
    (4, 20, 'c', False, '101', 0, 1),
    (5, 21, 'c', True, '100', 1, 0),
    (6, 22, 'a', False, '101', 0, 1),
    (7, 23, 'a', True, '001', 1, 0),
    (8, 24, 'b', True, '101', 0, 0),
    (9, 25, 'a', False, '111', 0, 0),
    (10, 26, 'c', False, '011', 0, 1),
    (11, 27, 'c', True, '010', 1, 0),
    (12, 28, 'b', False, '011', 0, 1),
    (13, 29, 'c', False, '001', 1, 1),
    (14, 30, 'c', True, '000', 1, 1),
    (15, 31, 'b', True, '001', 1, 0),
    (16, 32, 'a', True, '011', 0, 0)]
ns, ps = 1e9, 1e12

def cross(t, v, rising, after):
    i = np.searchsorted(t, after)
    for k in range(i, len(t) - 1):
        a, b = v[k] - 0.9, v[k + 1] - 0.9
        if (rising and a < 0 <= b) or (not rising and a > 0 >= b):
            return t[k] + (t[k + 1] - t[k]) * (-a) / (b - a)

d = np.loadtxt(f"{NAME}_tb_waves.txt")
t = d[:, 0]; sig = {"a": d[:, 1], "b": d[:, 3], "c": d[:, 5]}; vy = d[:, 7]; idd = d[:, 9]

fig, (ax0, ax2) = plt.subplots(2, 1, figsize=(14, 9), gridspec_kw=dict(height_ratios=[3, 1.3]))
ax0.plot(t * ns, sig["a"] + 6.6, label="v(a) + 6.6 V")
ax0.plot(t * ns, sig["b"] + 4.4, label="v(b) + 4.4 V")
ax0.plot(t * ns, sig["c"] + 2.2, label="v(c) + 2.2 V")
ax0.plot(t * ns, vy, label="v(y)", lw=1.6)
for k, te, inp, r, abc, y0, y1 in EDGES:
    ax0.axvline(te, c="0.85", lw=0.6)
for k, te, inp, r, abc, y0, y1 in EDGES:          # label the state that each edge enters
    after = list(abc); after["abc".index(inp)] = "1" if r else "0"
    ax0.text(te + 0.5, 8.75, "".join(after) + f"\nY={y1}", ha="center", fontsize=7)
ax0.set_xlim(T0, T1); ax0.set_ylim(-0.3, 9.6); ax0.set_ylabel("V (offset)")
ax0.legend(loc="lower left", fontsize=8, ncol=4)
ax0.set_title(f"{TITLE} - Step 4C {UNAME}  {EQ}: cycle 2 (labels = ABC entered, expected Y), FO1, VDD = 1.8 V")
ax2.plot(t * ns, -idd * 1e6); ax2.axvspan(TP0, TP1, color="0.92", zorder=0)
ax2.set_xlim(0, TP1); ax2.set_xlabel("time (ns)"); ax2.set_ylabel("-i(VDD) (uA)")
ax2.set_title(f"gate supply current (load inverter on separate VDDL); average over {TP0}-{TP1} ns (shaded)", fontsize=10)
fig.tight_layout(); fig.savefig(f"plots/{NAME}_tb_transient.png", dpi=150); plt.close(fig)

sw = [e for e in EDGES if e[5] != e[6]]
fig, axs = plt.subplots(2, 5, figsize=(16, 7))
for ax, (k, te, inp, r, abc, y0, y1) in zip(axs.flat, sw):
    tin = cross(t, sig[inp], r, (te - 0.1) / ns); tout = cross(t, vy, bool(y1), (te - 0.1) / ns)
    dly = (tout - tin) * ps
    print(f"{NAME}: edge {k:2d} at {te} ns  {inp.upper()}{'rise' if r else 'fall'} from ABC={abc}  ->  Y {'rise' if y1 else 'fall'}: {dly:.2f} ps")
    ax.plot(t * ns, sig[inp], label=f"v({inp})"); ax.plot(t * ns, vy, label="v(y)")
    ax.axhline(0.9, ls=":", c="k", lw=0.7); ax.set_xlim(te - 0.03, te + 0.2)
    ax.set_title(f"e{k}: {inp.upper()}{'↑' if r else '↓'} (ABC {abc}) → Y{'↑' if y1 else '↓'}\n{dly:.1f} ps", fontsize=9)
    ax.set_xlabel("time (ns)", fontsize=8); ax.tick_params(labelsize=7); ax.legend(fontsize=6, loc="center right")
fig.suptitle(f"{TITLE} - Step 4C {UNAME}: every output-changing edge of cycle 2 (50 %-50 % delay, Run 1)")
fig.tight_layout(); fig.savefig(f"plots/{NAME}_tb_edges.png", dpi=150); plt.close(fig)
