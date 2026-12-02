"""Annotated GTKWave-style plots of tb_behav_vs_struct.vcd (Bhargav Sai N, 2025102032)."""
import re, sys
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt

def parse(path):
    ids, val, t = {}, {}, 0
    scope = []
    for line in open(path):
        w = line.split()
        if not w: continue
        if w[0] == "$scope": scope.append(w[2])
        elif w[0] == "$upscope": scope.pop()
        elif w[0] == "$var":
            name = ".".join(scope[1:] + [w[4]])
            ids.setdefault(w[3], []).append(name); val[name] = []
        elif w[0].startswith("#"): t = int(w[0][1:]) / 1000.0     # ps -> ns
        elif w[0][0] in "01xz" and len(w) == 1:
            for n in ids.get(w[0][1:], []): val[n].append((t, w[0][0]))
        elif w[0][0] == "b":
            for n in ids.get(w[1], []): val[n].append((t, w[0][1:]))
    return val

def at(ch, t):
    v = None
    for tt, x in ch:
        if tt <= t: v = x
        else: break
    return v

def hexv(b, width):
    if "x" in b or "z" in b: return "x"
    return format(int(b, 2), "0%dX" % ((width + 3) // 4))

def plot(val, rows, t1, title, out, notes):
    fig, ax = plt.subplots(figsize=(15, 0.62 * len(rows) + 2.6))
    H = 0.6
    for i, (label, name, width, color) in enumerate(rows):
        y = -i
        ch = [(t, v) for t, v in val[name]] + [(t1, None)]
        ax.text(-1.0, y + H / 2, label, ha="right", va="center", fontsize=10, weight="bold")
        for (ta, va), (tb, _) in zip(ch, ch[1:]):
            if ta >= t1: break
            tb = min(tb, t1)
            if width == 1:
                lvl = y + (H if va == "1" else 0)
                if va in "xz":
                    ax.fill_between([ta, tb], y, y + H, color="#f6b2b2", lw=0)
                else:
                    ax.plot([ta, tb], [lvl, lvl], color=color, lw=1.8)
                    ax.plot([ta, ta], [y, y + H], color=color, lw=0.6, alpha=0.5)
            else:
                d = min(0.25, (tb - ta) / 4)
                xs = [ta, ta + d, tb - d, tb, tb - d, ta + d, ta]
                ys = [y + H/2, y + H, y + H, y + H/2, y, y, y + H/2]
                txt = hexv(va, width)
                ax.fill(xs, ys, fc="#fbe3e3" if txt == "x" else "#eef4fc", ec=color, lw=1.2)
                if tb - ta > 3:
                    ax.text((ta + tb) / 2, y + H/2, txt, ha="center", va="center", fontsize=9,
                            family="monospace")
    for x, txt in notes:
        ax.axvline(x, color="#999", ls=":", lw=0.8)
        ax.text(x, 1.05, txt, rotation=0, fontsize=7.5, ha="center", va="bottom", color="#444")
    for k in range(len(notes)):
        a = 45 + 10 * k
        ax.axvspan(a, a + 10, ymin=0, ymax=0.02, color="#2e9e44", alpha=0.0)
        ax.annotate("", xy=(a + 0.3, -len(rows) + 0.45), xytext=(a + 9.7, -len(rows) + 0.45),
                    arrowprops=dict(arrowstyle="<->", color="#2e9e44", lw=1))
        ax.text(a + 5, -len(rows) + 0.25, f"result v{k}", ha="center", va="top", fontsize=7.5, color="#2e9e44")
    ax.set_xlim(-0.5, t1); ax.set_ylim(-len(rows) - 0.1, 1.9)
    ax.set_yticks([]); ax.set_xlabel("time (ns)")
    for s in ("left", "right", "top"): ax.spines[s].set_visible(False)
    ax.set_title(title, fontsize=12, weight="bold", loc="left", x=-0.06)
    fig.tight_layout(); fig.savefig(out, dpi=170, facecolor="white"); plt.close(fig)

v = parse("tb_behav_vs_struct.vcd")
T = ""
# vector k applied at negedge  t = 30 + 10k ns; its result is valid after rising edge 45 + 10k
t1 = 150
n4 = ["0+0+0", "F+0+0", "F+0+1\nfull carry", "D+1+1\nown worst 1/2", "9+6+1\nown worst 2/2",
      "F+F+1\nmax", "A+5+0\nall p=1", "8+8+0\nMSB gen", "7+1+0\nripple", "0+0+1\nCin only"]
plot(v, [("clk", T+"clk", 1, "#333"), ("A", T+"a4", 4, "#2f6fd0"), ("B", T+"b4", 4, "#2f6fd0"),
         ("Cin", T+"c4in", 1, "#2f6fd0"),
         ("Sum (behav)", T+"s4_beh", 4, "#2e9e44"), ("Cout (behav)", T+"co4_beh", 1, "#2e9e44"),
         ("Sum (struct)", T+"s4_str", 4, "#d7263d"), ("Cout (struct)", T+"co4_str", 1, "#d7263d")],
     t1, "Bhargav-2025102032-PartIII-Q1: 4-bit CLA, behavioural vs structural (directed vectors; result appears 2 rising edges after the inputs)",
     "partIII_q1_cla4_behav_vs_struct.png", [(30 + 10*k, f"v{k}\n{n}") for k, n in enumerate(n4)])
n8 = ["m0 00+00+0", "m0 FF+00+0", "m0 FF+00+1\nhandout worst", "m1 FF+00+1\ncarry blocked",
      "m0 FF+01", "m1 FF+01\nlanes", "m0 0F+01\ncrosses", "m1 0F+01\nblocked", "m0 FF+FF+1\nmax", "m1 FF+FF+1\nmax"]
plot(v, [("clk", T+"clk", 1, "#333"), ("SIMD_MODE", T+"mode", 1, "#2f6fd0"), ("A", T+"a8", 8, "#2f6fd0"),
         ("B", T+"b8", 8, "#2f6fd0"), ("Cin", T+"c8in", 1, "#2f6fd0"),
         ("Sum (behav)", T+"s8_beh", 8, "#2e9e44"), ("cout0 (behav)", T+"c0_beh", 1, "#2e9e44"),
         ("Cout (behav)", T+"co8_beh", 1, "#2e9e44"),
         ("Sum (struct)", T+"s8_str", 8, "#d7263d"), ("cout0 (struct)", T+"c0_str", 1, "#d7263d"),
         ("Cout (struct)", T+"co8_str", 1, "#d7263d")],
     t1, "Bhargav-2025102032-PartIII-Q1: SIMD 8-bit adder, behavioural vs structural, both modes (result 2 rising edges after the inputs)",
     "partIII_q1_simd8_behav_vs_struct.png", [(30 + 10*k, f"v{k}\n{n}") for k, n in enumerate(n8)])
print("ok")
