"""plot_waves.py - Step 4 plots from the NGSPICE wrdata files (Bhargav 2025102032).
Run from 04_spice/inverter:  python3 plot_waves.py
Reads inverter_tb_waves.txt and fo4_tb_waves.txt written by the netlists;
the delay values printed on the plots are re-measured here from the same data
with linear interpolation at 50 % VDD and are cross-checked against the .meas
results in logs/*.log.
"""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

VDD = 1.8
TITLE = "Bhargav 2025102032"

def load(fn, n):
    d = np.loadtxt(fn)
    t = d[:, 0]
    return t, [d[:, 2 * k + 1] for k in range(n)]

def cross(t, v, level, rising, after):
    s = np.where(t >= after)[0][0]
    for i in range(s, len(t) - 1):
        a, b = v[i] - level, v[i + 1] - level
        if (rising and a < 0 <= b) or (not rising and a > 0 >= b):
            return t[i] + (t[i + 1] - t[i]) * (-a) / (b - a)
    return None

ps = 1e12; ns = 1e9

# ---------- inverter_tb ----------
t, (vin, vout, idd) = load("inverter_tb_waves.txt", 3)
tin_r = cross(t, vin, 0.9, True, 9e-9);  tout_f = cross(t, vout, 0.9, False, 9e-9)
tin_f = cross(t, vin, 0.9, False, 10.9e-9); tout_r = cross(t, vout, 0.9, True, 10.9e-9)
tphl, tplh = tout_f - tin_r, tout_r - tin_f
print(f"inverter: tphl={tphl*ps:.2f} ps  tplh={tplh*ps:.2f} ps")

fig, ax = plt.subplots(3, 1, figsize=(11, 10))
ax[0].plot(t * ns, vin, label="v(in)"); ax[0].plot(t * ns, vout, label="v(out)")
ax[0].axvspan(5, 21, color="0.9", zorder=0, label="power interval 5-21 ns")
ax[0].set_xlim(0, 21); ax[0].set_ylabel("V"); ax[0].legend(loc="upper right")
ax[0].set_title(f"{TITLE} - Step 4 inverter_tb: Wn/Wp = 10/20 lambda, L = 2 lambda, VDD = 1.8 V, FO1 load")
for a, (lo, hi, ttl) in zip(ax[1:], [(8.95, 9.25, f"output falling: tpHL = {tphl*ps:.1f} ps"),
                                     (10.95, 11.25, f"output rising: tpLH = {tplh*ps:.1f} ps")]):
    a.plot(t * ns, vin, "o-", ms=0, label="v(in)"); a.plot(t * ns, vout, label="v(out)")
    for y in (0.18, 0.9, 1.62):
        a.axhline(y, ls=":", c="k", lw=0.7)
    a.set_xlim(lo, hi); a.set_ylabel("V"); a.set_xlabel("time (ns)"); a.set_title(ttl); a.legend(loc="center right")
fig.tight_layout(); fig.savefig("plots/inverter_tb_transient.png", dpi=150); plt.close(fig)

fig, ax = plt.subplots(figsize=(11, 4))
ax.plot(t * ns, -idd * 1e6); ax.axvspan(5, 21, color="0.9", zorder=0)
ax.set_xlim(0, 21); ax.set_xlabel("time (ns)"); ax.set_ylabel("-i(VDD)  (uA)")
ax.set_title(f"{TITLE} - Step 4 inverter_tb: DUT supply current (average taken over 5-21 ns)")
fig.tight_layout(); fig.savefig("plots/inverter_tb_supply_current.png", dpi=150); plt.close(fig)

# ---------- fo4_tb ----------
t, (vin, a1, a2, y, z1) = load("fo4_tb_waves.txt", 5)
ta_r = cross(t, a2, 0.9, True, 9e-9); ty_f = cross(t, y, 0.9, False, 9e-9)
ta_f = cross(t, a2, 0.9, False, 10.9e-9); ty_r = cross(t, y, 0.9, True, 10.9e-9)
tpdf, tpdr = ty_f - ta_r, ty_r - ta_f
print(f"fo4: tpdf={tpdf*ps:.2f} ps  tpdr={tpdr*ps:.2f} ps  FO4={(tpdf+tpdr)/2*ps:.2f} ps")
fig, ax = plt.subplots(3, 1, figsize=(11, 10))
for v, lab in ((vin, "v(vin) source"), (a1, "v(a1) S1 out"), (a2, "v(a2) DUT in"), (y, "v(y) DUT out"), (z1, "v(z1) L1 out")):
    ax[0].plot(t * ns, v, label=lab)
ax[0].set_xlim(8.5, 13.5); ax[0].set_ylabel("V"); ax[0].legend(loc="upper right", fontsize=8)
ax[0].set_title(f"{TITLE} - Step 4 fo4_tb: unit inverter driving four unit inverters, VDD = 1.8 V")
for a, (lo, hi, ttl) in zip(ax[1:], [(9.05, 9.5, f"DUT output falling: tpdf = {tpdf*ps:.1f} ps"),
                                     (11.05, 11.5, f"DUT output rising: tpdr = {tpdr*ps:.1f} ps")]):
    a.plot(t * ns, a2, label="v(a2) DUT in"); a.plot(t * ns, y, label="v(y) DUT out")
    a.axhline(0.9, ls=":", c="k", lw=0.7)
    a.set_xlim(lo, hi); a.set_ylabel("V"); a.set_xlabel("time (ns)"); a.set_title(ttl); a.legend(loc="center right")
fig.tight_layout(); fig.savefig("plots/fo4_tb_transient.png", dpi=150); plt.close(fig)
