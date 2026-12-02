"""plot_l0_shared.py - Step 4D L0 shared-NAND / realistic-load plots (Bhargav 2025102032).
Supplementary only: NGSPICE is the simulator; the .meas results are in logs/l0_shared_tb.log.
Run from 04_spice/gates/xnor2:  python3 plot_l0_shared.py
Reads l0_shared_tb_waves.txt (t,v pairs for: a b pb0 xs0.x pb1 gb1 pb2 gb2 gb3 pb4 gb4 g10 p21 s0),
writes plots/l0_shared_transient.png, plots/l0_shared_edges.png, plots/l0_shared_simsw.png, and prints
the p_bar delays and glitch extremes it re-measures from the same data.
"""
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

TITLE = "Bhargav 2025102032"
ns, ps = 1e9, 1e12
NAMES = ["a", "b", "pb0", "x0", "pb1", "gb1", "pb2", "gb2", "gb3", "pb4", "gb4", "g10", "p21", "s0"]
d = np.loadtxt("l0_shared_tb_waves.txt")
t = d[:, 0]; V = {n: d[:, 2 * i + 1] for i, n in enumerate(NAMES)}
CIRC = [("pb0", "x0", "C0 standalone, FO1"), ("pb1", "gb1", "C1 shared g_bar, FO1"),
        ("pb2", "gb2", "C2 shared, realistic load"), ("pb4", "gb4", "C4 bit-2 full load (suppl.)")]
STATES = ["10", "11", "01", "00", "01", "11", "10", "00", "11", "00", "01", "10", "01", "00"]
EDGES = []
prev = "00"
for k, s in enumerate(STATES, 1):
    EDGES.append((k, 15 + k - 1, prev, s)); prev = s
xn = lambda s: 1 - (int(s[0]) ^ int(s[1]))


def cross(v, rising, after, lvl=0.9):
    i = np.searchsorted(t, after)
    for k in range(i, len(t) - 1):
        a, b = v[k] - lvl, v[k + 1] - lvl
        if (rising and a < 0 <= b) or (not rising and a > 0 >= b):
            return t[k] + (t[k + 1] - t[k]) * (-a) / (b - a)


fig, ax = plt.subplots(figsize=(15, 8))
off = 0
for n, lab in [("s0", "s0 (sum load, follows pb2)"), ("p21", "P2:1 (NOR load)"), ("g10", "G1:0 (L1 OAI21 load)"),
               ("gb2", "g_bar (C2)"), ("pb2", "p_bar (C2 realistic)"), ("pb1", "p_bar (C1 shared, FO1)"),
               ("pb0", "p_bar (C0 standalone)"), ("b", "b"), ("a", "a")]:
    ax.plot(t * ns, V[n] + off, label=f"{lab} + {off:.1f} V"); off += 2.2
for k, te, s0, s1 in EDGES:
    ax.axvline(te, c="0.85", lw=0.6); ax.text(te + 0.5, off + 0.1, s1, ha="center", fontsize=8)
ax.set_xlim(15, 29); ax.set_xlabel("time (ns)"); ax.set_ylabel("V (offset)")
ax.legend(loc="upper left", bbox_to_anchor=(1.0, 1.0), fontsize=8)
ax.set_title(f"{TITLE} - Step 4D L0 XNOR sharing the g_bar NAND2: cycle 2 (labels = AB entered)")
fig.tight_layout(); fig.savefig("plots/l0_shared_transient.png", dpi=150); plt.close(fig)

single = EDGES[:8]
fig, axs = plt.subplots(2, 4, figsize=(16, 7))
for ax, (k, te, s0, s1) in zip(axs.flat, single):
    inp = "a" if s0[0] != s1[0] else "b"; r = (s1[0] if inp == "a" else s1[1]) == "1"
    p1 = xn(s1)
    tin = cross(V[inp], r, (te - 0.1) / ns)
    ax.plot(t * ns, V[inp], c="k", lw=0.8, label=f"v({inp})")
    txt = []
    for pb, gb, lab in CIRC:
        dl = (cross(V[pb], bool(p1), (te - 0.1) / ns) - tin) * ps
        txt.append(f"{pb[-1]}:{dl:.0f}")
        print(f"L0 edge {k} at {te} ns AB {s0}->{s1}: {lab:30s} p_bar delay {dl:.2f} ps")
        ax.plot(t * ns, V[pb], label=lab.split(",")[0])
    ax.axhline(0.9, ls=":", c="k", lw=0.7); ax.set_xlim(te - 0.03, te + 0.45)
    ax.set_title(f"e{k}: {inp.upper()}{'↑' if r else '↓'}, AB {s0}→{s1}, p̄{'↑' if p1 else '↓'}\nps  C" + " C".join(txt), fontsize=9)
    ax.set_xlabel("time (ns)", fontsize=8); ax.tick_params(labelsize=7); ax.legend(fontsize=6, loc="center right")
fig.suptitle(f"{TITLE} - Step 4D L0 XNOR: p_bar for the 8 single-input edges, four load cases (Run 1)")
fig.tight_layout(); fig.savefig("plots/l0_shared_edges.png", dpi=150); plt.close(fig)

dbl = [e for e in EDGES if e[2][0] != e[3][0] and e[2][1] != e[3][1]]
fig, axs = plt.subplots(1, 4, figsize=(16, 4.8))
for ax, (k, te, s0, s1) in zip(axs.flat, dbl):
    m = (t >= (te - 0.05) / ns) & (t <= (te + 0.6) / ns)
    p0 = xn(s0)
    ax.plot(t * ns, V["a"], c="k", lw=0.8, label="v(a)"); ax.plot(t * ns, V["b"], c="0.5", lw=0.8, ls="--", label="v(b)")
    ex = []
    for pb, gb, lab in CIRC:
        e = V[pb][m].min() if p0 else V[pb][m].max(); ex.append(f"{e:.2f}")
        print(f"L0 simsw edge {k} at {te} ns AB {s0}->{s1}: {lab:30s} extreme p_bar {e:.4f} V")
        ax.plot(t * ns, V[pb], label=lab.split(",")[0])
    ax.plot(t * ns, V["gb1"], ls=":", label="g_bar (C1)")
    for lv in (0.18, 0.9, 1.62):
        ax.axhline(lv, ls=":", c="0.6", lw=0.6)
    ax.set_xlim(te - 0.03, te + 0.35); ax.set_ylim(-0.45, 2.15)
    ax.set_title(f"e{k}: AB {s0}→{s1}, p̄ stays {p0}\nextreme V: C0 {ex[0]}, C1 {ex[1]}, C2 {ex[2]}, C4 {ex[3]}", fontsize=9)
    ax.set_xlabel("time (ns)", fontsize=8); ax.tick_params(labelsize=7); ax.legend(fontsize=6, loc="center right")
fig.suptitle(f"{TITLE} - Step 4D L0 XNOR: simultaneous A/B switching, four load cases (Run 1)")
fig.tight_layout(); fig.savefig("plots/l0_shared_simsw.png", dpi=150); plt.close(fig)
