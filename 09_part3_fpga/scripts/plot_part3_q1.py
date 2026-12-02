"""plot_part3_q1.py -- Part III Q1 result plots from tb_part3_q1.v CSV output.
Bhargav Sai N, 2025102032.   usage: python plot_part3_q1.py <csv_dir> <out_dir>
"""
import csv, sys, os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

TITLE = "Bhargav 2025102032"
src, out = (sys.argv[1], sys.argv[2]) if len(sys.argv) > 2 else (".", ".")
os.makedirs(out, exist_ok=True)

def rd(name):
    with open(os.path.join(src, name)) as f:
        return [{k: float(v) for k, v in r.items()} for r in csv.DictReader(f)]

COL = dict(A="#3b7dd8", B="#3a9a5b", Cin="#c0392b", S="#b07d2b", Cout="#7d3cbd",
           mode="#2c7fb8", cout0="#e67e22", cin1="#27ae60", clk="#2c3e50")

def bus(ax, t, v, w, col, ndig):
    """draw a bus row: hexagon segments with the hex value inside"""
    i = 0
    while i < len(t):
        j = i
        while j + 1 < len(t) and v[j + 1] == v[i]:
            j += 1
        t0, t1 = t[i], t[j] + w
        e = min(0.6, (t1 - t0) * 0.15)
        xs = [t0, t0 + e, t1 - e, t1, t1 - e, t0 + e, t0]
        ys = [0.5, 0.95, 0.95, 0.5, 0.05, 0.05, 0.5]
        ax.fill(xs, ys, color=col, alpha=0.18, lw=0)
        ax.plot(xs, ys, color=col, lw=1.2)
        ax.text((t0 + t1) / 2, 0.5, f"{int(v[i]):0{ndig}X}", ha="center", va="center", fontsize=9)
        i = j + 1

def bit(ax, t, v, w, col):
    xs, ys = [], []
    for k in range(len(t)):
        xs += [t[k], t[k] + w]; ys += [0.15 + 0.7 * v[k]] * 2
    ax.plot(xs, ys, color=col, lw=1.8)

def rows(n, h=0.62, extra=0.0):
    fig, axs = plt.subplots(n, 1, figsize=(12, h * n + 1.4 + extra), sharex=True,
                            gridspec_kw=dict(hspace=0.25))
    for a in axs:
        a.set_ylim(-0.05, 1.05); a.set_yticks([])
        for s in ("top", "right", "left"):
            a.spines[s].set_visible(False)
    return fig, axs

def vec_axis(ax, n, w):
    ax.set_xlim(0, n * w)
    ax.set_xticks([k * w for k in range(0, n + 1, 2)])
    ax.set_xlabel("time (ns), one vector every 10 ns")

# ---------------- 3.1 CLA4 directed -----------------------------------------------
PURP1 = ["sync / reset", "Cin ripples to Cout", "Cin falls, Cout falls", "Cin rises again",
         "generate at bit 3", "all propagate, no carry", "all propagate + Cin", "carry into bit 3",
         "Part I worst path, start", "Part I worst path, end", "all generate", "Cin only",
         "alternating propagate", "no carry", "carry out", "all propagate + Cin"]
d = rd("q1_cla4_directed.csv"); t = [r["t"] for r in d]; W = 10
fig, axs = rows(5, extra=2.6)
for ax, (lab, key, kind) in zip(axs, [("A", "A", 1), ("B", "B", 1), ("Cin", "Cin", 0), ("S", "S", 1), ("Cout", "Cout", 0)]):
    v = [r[key] for r in d]
    bus(ax, t, v, W, COL[key], 1) if kind else bit(ax, t, v, W, COL[key])
    ax.set_ylabel(lab, rotation=0, ha="right", va="center", fontsize=11)
    for k in range(17): ax.axvline(k * W, color="#dddddd", lw=0.6, zorder=0)
for k in range(16): axs[0].text(k * W + W / 2, 1.25, str(k), ha="center", fontsize=9, fontweight="bold")
vec_axis(axs[-1], 16, W)
fig.suptitle(f"{TITLE}: 3.1 CLA4 behavioural simulation, directed vectors (cla4_core)", fontsize=12)
lines = [f"{int(r['idx']):2d}. {int(r['A']):X}+{int(r['B']):X}+{int(r['Cin'])} -> Cout={int(r['Cout'])} S={int(r['S']):04b}"
         f" ({int(r['A'])}+{int(r['B'])}+{int(r['Cin'])}={int(r['A'] + r['B'] + r['Cin'])})  {PURP1[int(r['idx'])]}" for r in d]
fig.text(0.06, 0.01, "\n".join(lines[:8]), family="monospace", fontsize=8, va="bottom")
fig.text(0.53, 0.01, "\n".join(lines[8:]), family="monospace", fontsize=8, va="bottom")
fig.subplots_adjust(left=0.06, right=0.98, top=0.9, bottom=0.30)
fig.savefig(os.path.join(out, "3.1_cla4_directed_vectors.png"), dpi=150); plt.close(fig)

# ---------------- 3.2 SIMD8 directed ----------------------------------------------
PURP2 = ["sync", "Cin ripples through both CLAs (8-bit)", "Cin falls", "same operands, SIMD: carry stops at lane",
         "", "carry crosses lanes (8-bit)", "same, SIMD: blocked", "generate at MSB", "both lanes overflow (SIMD)",
         "same operands, 8-bit", "all 8 bits propagate", "same, SIMD", "", "", "all ones + Cin (8-bit)", "same, SIMD"]
d = rd("q1_simd8_directed.csv"); t = [r["t"] for r in d]
for r in d: r["cin1"] = float(int(r["cout0"]) & (1 - int(r["mode"])))
fig, axs = rows(8, extra=2.6)
spec = [("mode", "mode", 0), ("A", "A", 2), ("B", "B", 2), ("Cin", "Cin", 0), ("S", "S", 2),
        ("cout0", "cout0", 0), ("cin1 (carry\ninto CLA1)", "cin1", 0), ("Cout", "Cout", 0)]
for ax, (lab, key, kind) in zip(axs, spec):
    v = [r[key] for r in d]
    bus(ax, t, v, W, COL.get(key, "#555"), 2) if kind else bit(ax, t, v, W, COL.get(key, "#555"))
    ax.set_ylabel(lab, rotation=0, ha="right", va="center", fontsize=10)
    for k in range(17): ax.axvline(k * W, color="#dddddd", lw=0.6, zorder=0)
for k in range(16): axs[0].text(k * W + W / 2, 1.25, str(k), ha="center", fontsize=9, fontweight="bold")
vec_axis(axs[-1], 16, W)
fig.suptitle(f"{TITLE}: 3.2 SIMD 8-bit adder behavioural simulation, directed vectors (simd_adder8_core)", fontsize=12)
def eq(r):
    a, b, c, m = int(r["A"]), int(r["B"]), int(r["Cin"]), int(r["mode"])
    if m == 0:
        return f"8-bit: {a:02X}+{b:02X}+{c} = {int(r['Cout'])}{int(r['S']):02X}"
    return f"2x4:  {a>>4:X}+{b>>4:X} = {int(r['Cout'])}{int(r['S'])>>4:X} | {a&15:X}+{b&15:X}+{c} = {int(r['cout0'])}{int(r['S'])&15:X}"
lines = [f"{int(r['idx']):2d}. m={int(r['mode'])} {eq(r):30s} {PURP2[int(r['idx'])]}" for r in d]
fig.text(0.04, 0.01, "\n".join(lines[:8]), family="monospace", fontsize=7.5, va="bottom")
fig.text(0.52, 0.01, "\n".join(lines[8:]), family="monospace", fontsize=7.5, va="bottom")
fig.subplots_adjust(left=0.09, right=0.98, top=0.92, bottom=0.25)
fig.savefig(os.path.join(out, "3.2_simd8_directed_vectors.png"), dpi=150); plt.close(fig)

# ---------------- 3.3 registered latency ------------------------------------------
d = [r for r in rd("q1_registered.csv") if r["t"] >= 1.0]; t = [r["t"] for r in d]; dt = t[1] - t[0]
fig, axs = rows(8, extra=0.8)
for r in d: r["A4"] = float(int(r["A"]) & 15); r["B4"] = float(int(r["B"]) & 15)
spec = [("clk 100 MHz", "clk", 0, "clk"), ("A (8-bit)", "A", 2, "A"), ("B (8-bit)", "B", 2, "B"), ("Cin", "Cin", 0, "Cin"),
        ("mode", "mode", 0, "mode"), ("cla4_reg S", "S4", 1, "S"), ("simd8_reg S", "S8", 2, "S"), ("simd8_reg Cout", "Cout8", 0, "Cout")]
for ax, (lab, key, kind, c) in zip(axs, spec):
    v = [r[key] for r in d]
    bus(ax, t, v, dt, COL[c], kind) if kind else bit(ax, t, v, dt, COL[c])
    ax.set_ylabel(lab, rotation=0, ha="right", va="center", fontsize=10)
    for e in range(5, int(t[-1]) + 1, 10): ax.axvline(e, color="#dddddd", lw=0.6, zorder=0)
axs[-1].set_xlim(t[0], t[-1]); axs[-1].set_xlabel("time (ns)")
axs[-1].annotate("edge 1 (15 ns): A=24 B=81 Cin=1 captured\nby the input DFFs",
                 xy=(15, 0), xytext=(15, -1.6), ha="center", fontsize=8, arrowprops=dict(arrowstyle="->"),
                 annotation_clip=False)
axs[-1].annotate("edge 2 (25 ns): output DFFs register\nCLA4 S = 4+1+1 = 6, SIMD8 S = 24+81+1 = A6",
                 xy=(25, 0), xytext=(42, -1.6), ha="center", fontsize=8, arrowprops=dict(arrowstyle="->"),
                 annotation_clip=False)
fig.suptitle(f"{TITLE}: 3.3 registered adders (cla4_reg, simd_adder8_reg): 2-clock latency", fontsize=12)
fig.subplots_adjust(left=0.12, right=0.98, top=0.92, bottom=0.2)
fig.savefig(os.path.join(out, "3.3_registered_latency.png"), dpi=150); plt.close(fig)
print("wrote 3 plots to", out)
