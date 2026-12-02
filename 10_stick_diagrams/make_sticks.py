"""Clean stick diagrams for every project cell (Bhargav Sai N, 2025102032).
Colours follow Weste & Harris [B1]: green n-diff, yellow p-diff, red poly,
blue metal1, black X = contact, dashed = n-well.  Numbers = W in lambda (L = 2 lambda).
Each cell spec lists the diffusion strips left to right; a switch-level check
re-derives the logic function from the drawing before it is saved."""
import itertools, sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, Patch
from matplotlib.lines import Line2D
from matplotlib.backends.backend_pdf import PdfPages

C = dict(nd="#2e9e44", pd="#d9a400", poly="#d7263d", m1="#2f6fd0",
         ct="#111111", well="#9b7bd6", txt="#222222", grey="#6b6b6b")
NY, PY, GY, VY = 2.0, 8.0, 0.0, 10.0
RAILS = {"vdd": VY, "gnd": GY}
plt.rcParams["font.family"] = "DejaVu Sans"

def devices(cell):
    out = []
    for s in cell["strips"]:
        seq = s["seq"]
        for i in range(1, len(seq), 2):
            g, w = seq[i]
            out.append(("p" if s["r"] == "p" else "n", g, seq[i-1], seq[i+1], w))
    return out

def evaluate(devs, ins):
    val = dict(ins); val["vdd"] = 1; val["gnd"] = 0
    for _ in range(20):
        par = {}
        def f(a):
            par.setdefault(a, a)
            while par[a] != a:
                a = par[a]
            return a
        for t, g, a, b, _ in devs:
            f(a); f(b)
            v = val.get(g)
            if v is not None and ((t == "n" and v == 1) or (t == "p" and v == 0)):
                par[f(a)] = f(b)
        new = dict(val)
        nets = {a for d in devs for a in d[2:4]}
        for n in nets:
            if n in ("vdd", "gnd") or n in ins:
                continue
            up, dn = f(n) == f("vdd"), f(n) == f("gnd")
            if up and dn:
                raise SystemExit(f"short at {n} for {ins}")
            if up: new[n] = 1
            elif dn: new[n] = 0
        if new == val:
            break
        val = new
    return val

def check(cell):
    devs = devices(cell)
    if "func" not in cell:
        exp = sorted(cell["expect"])
        got = sorted((t, g, tuple(sorted((a, b))), w) for t, g, a, b, w in devs)
        assert got == exp, f"{cell['key']}: device list differs\n{got}\n{exp}"
        return f"{cell['key']}: {len(devs)} devices match the netlist"
    ins = cell["inputs"]
    for vec in itertools.product((0, 1), repeat=len(ins)):
        env = dict(zip(ins, vec))
        v = evaluate(devs, env)
        for o, fn in cell["func"].items():
            assert v.get(o) == fn(**env), f"{cell['key']}: {o} wrong for {env}"
    return f"{cell['key']}: {len(devs)} T, function PASS on {2**len(ins)} vectors"

def draw(cell, ax):
    pts = {}                     # net -> list of (x, y) contact points
    xs = []
    for s in cell["strips"]:
        y = PY if s["r"] == "p" else NY
        x0 = s["x0"]; seq = s["seq"]
        xa, xb = x0 - 0.35, x0 + len(seq) - 1 + 0.35
        xs += [xa, xb]
        ax.plot([xa, xb], [y, y], color=C["pd" if s["r"] == "p" else "nd"],
                lw=16, solid_capstyle="butt", zorder=2)
        for i, tok in enumerate(seq):
            x = x0 + i
            if i % 2:            # gate
                g, w = tok
                ax.text(x + 0.12, y + (0.62 if s["r"] == "p" else -0.62), str(w),
                        ha="left", va="center", fontsize=8, color=C["grey"], zorder=6)
                cell["_g"].setdefault(x, {"net": g, "r": set()})["r"].add(s["r"])
            else:
                if tok in cell.get("internal", ()):
                    ax.text(x, y + (0.62 if s["r"] == "p" else -0.62), tok, ha="center",
                            va="center", fontsize=8, style="italic", color=C["grey"], zorder=6)
                    continue
                pts.setdefault(tok, []).append((x, y))
    xmin, xmax = min(xs) - 0.9, max(xs) + 0.9
    # n-well
    ax.add_patch(FancyBboxPatch((xmin + 0.2, PY - 1.35), xmax - xmin - 0.4, VY - PY + 1.6,
                 boxstyle="round,pad=0,rounding_size=0.25", fill=True, fc="#f3eefc",
                 ec=C["well"], ls="--", lw=1.3, zorder=0))
    ax.text(xmin + 0.35, PY - 1.15, "n-well", fontsize=8, color=C["well"], va="bottom", zorder=1)
    # rails
    for net, y in RAILS.items():
        ax.plot([xmin, xmax], [y, y], color=C["m1"], lw=9, solid_capstyle="butt", zorder=3)
        ax.text(xmax + 0.25, y, net.upper(), fontsize=12, weight="bold", va="center", color=C["txt"])
        tx = xmin + 0.45
        ax.plot(tx, y, marker="x", ms=10, mew=2.4, color="white", zorder=8)
        ax.text(tx, y + (0.75 if net == "vdd" else -0.6), 
                "n+ tie" if net == "vdd" else "p+ tie", fontsize=7, color=C["grey"], va="center", ha="center")
    # polys
    tracks = cell.get("tracks", {})
    for x, g in cell["_g"].items():
        net, regs = g["net"], g["r"]
        lo = NY - 0.85 if "n" in regs else PY - 0.85
        hi = PY + 0.85 if "p" in regs else NY + 0.85
        if net in tracks:                       # internally driven gate: poly contact
            ty = tracks[net]
            lo, hi = min(lo, ty), max(hi, ty)
            pts.setdefault(net, []).append((x, ty))
        else:
            ly = cell.get("label_y", {}).get(x)
            if ly is None:
                ly = 5.0 if regs == {"n", "p"} else (PY - 1.0 if regs == {"p"} else NY + 1.0)
            lo, hi = min(lo, ly), max(hi, ly)
            ax.text(x, ly, net, ha="center", va="center", fontsize=11, weight="bold",
                    color=C["poly"], zorder=7,
                    bbox=dict(boxstyle="round,pad=0.22", fc="white", ec=C["poly"], lw=1.2))
        ax.plot([x, x], [lo, hi], color=C["poly"], lw=4.5, solid_capstyle="round", zorder=4)
    # metal routing + contacts
    for net, P in pts.items():
        if net in RAILS:
            for x, y in P:
                ax.plot([x, x], [y, RAILS[net]], color=C["m1"], lw=4, zorder=5)
        else:
            ty = tracks[net]
            for x, y in P:
                ax.plot([x, x], [y, ty], color=C["m1"], lw=4, zorder=5, solid_capstyle="round")
            ex = [x for x, _ in P]
            a, b = min(ex), max(ex)
            o = cell.get("outputs", {}).get(net)
            if o is not None:
                a, b = min(a, o), max(b, o)
            ax.plot([a, b], [ty, ty], color=C["m1"], lw=4, zorder=5, solid_capstyle="round")
            if o is not None:
                ax.text(o + (0.25 if o >= b else -0.25), ty, net, fontsize=12, weight="bold",
                        color=C["m1"], va="center", ha="left" if o >= b else "right")
            elif net in cell.get("show", ()):
                ax.text((a + b) / 2, ty - 0.38, net, fontsize=9, color=C["m1"], ha="center",
                        style="italic", zorder=6)
        for x, y in P:
            ax.plot(x, y, marker="x", ms=10, mew=2.4, color=C["ct"], zorder=9)
    for x, txt in cell.get("stage_labels", []):
        ax.text(x, VY + 0.9, txt, ha="center", fontsize=9, color=C["grey"])
    ax.set_xlim(xmin - 0.3, xmax + 1.6)
    ax.set_ylim(GY - 1.6, VY + 1.6)
    ax.set_aspect("equal"); ax.axis("off")
    return xmin, xmax

def render(cell, pdf):
    cell["_g"] = {}
    ncol = max(s["x0"] + len(s["seq"]) for s in cell["strips"])
    w = max(7.0, 0.72 * ncol + 3.2)
    fig = plt.figure(figsize=(w, 8.6))
    ax = fig.add_axes([0.02, 0.13, 0.96, 0.74])
    draw(cell, ax)
    fig.text(0.5, 0.955, f"Bhargav-2025102032 - Stick diagram: {cell['name']}",
             ha="center", fontsize=15, weight="bold", color=C["txt"])
    fig.text(0.5, 0.915, cell["sub"], ha="center", fontsize=11, color=C["grey"])
    h = [Line2D([], [], color=C["nd"], lw=9, label="n-diffusion"),
         Line2D([], [], color=C["pd"], lw=9, label="p-diffusion"),
         Line2D([], [], color=C["poly"], lw=4, label="polysilicon"),
         Line2D([], [], color=C["m1"], lw=4, label="metal1"),
         Line2D([], [], color=C["ct"], marker="x", ls="", ms=9, mew=2.2, label="contact"),
         Patch(fc="#f3eefc", ec=C["well"], ls="--", label="n-well")]
    fig.legend(handles=h, loc="lower center", ncol=6, frameon=False, fontsize=9,
               bbox_to_anchor=(0.5, 0.045), handlelength=1.8, columnspacing=1.2)
    fig.text(0.5, 0.02, "Numbers next to each gate = transistor width W in λ (L = 2λ, λ = 0.09 µm). "
             + cell.get("note", ""), ha="center", fontsize=8.5, color=C["grey"])
    out = f"{cell['key']}_stick.png"
    fig.savefig(out, dpi=220, facecolor="white")
    pdf.savefig(fig, facecolor="white")
    plt.close(fig)
    return out

# ---------------------------------------------------------------- cells
NAND = lambda A, B: 1 - (A & B)
CELLS = [
 dict(key="inv", name="INV", sub="Y = A'   ·   2 transistors",
      strips=[dict(r="p", x0=0, seq=["vdd", ("A", 20), "Y"]),
              dict(r="n", x0=0, seq=["gnd", ("A", 10), "Y"])],
      tracks={"Y": 5.0}, outputs={"Y": 3.4}, label_y={1: 5.0},
      inputs=["A"], func={"Y": lambda A: 1 - A}),
 dict(key="nand2", name="NAND2", sub="Y = (A·B)'   ·   4 transistors   ·   pMOS in parallel, nMOS in series (A next to Y)",
      strips=[dict(r="p", x0=0, seq=["vdd", ("B", 20), "Y", ("A", 20), "vdd"]),
              dict(r="n", x0=0, seq=["gnd", ("B", 20), "n1", ("A", 20), "Y"])],
      internal={"n1"}, tracks={"Y": 5.6}, outputs={"Y": 5.4}, label_y={1: 4.3, 3: 4.3},
      inputs=["A", "B"], func={"Y": lambda A, B: NAND(A, B)}),
 dict(key="nor2", name="NOR2", sub="Y = (A+B)'   ·   4 transistors   ·   nMOS in parallel, pMOS in series (A next to Y)",
      strips=[dict(r="p", x0=0, seq=["vdd", ("B", 40), "p1", ("A", 40), "Y"]),
              dict(r="n", x0=0, seq=["gnd", ("B", 10), "Y", ("A", 10), "gnd"])],
      internal={"p1"}, tracks={"Y": 4.4}, outputs={"Y": 5.4}, label_y={1: 5.7, 3: 5.7},
      inputs=["A", "B"], func={"Y": lambda A, B: 1 - (A | B)}),
 dict(key="aoi21", name="AOI21", sub="Y = (A·B + C)'   ·   6 transistors",
      strips=[dict(r="p", x0=0, seq=["p1", ("B", 40), "vdd", ("A", 40), "p1", ("C", 40), "Y"]),
              dict(r="n", x0=0, seq=["gnd", ("B", 20), "n1", ("A", 20), "Y", ("C", 10), "gnd"])],
      internal={"n1"}, tracks={"Y": 4.2, "p1": 6.25}, show={"p1"}, outputs={"Y": 7.4},
      label_y={1: 5.2, 3: 5.2, 5: 5.2},
      inputs=["A", "B", "C"], func={"Y": lambda A, B, C: 1 - ((A & B) | C)}),
 dict(key="oai21", name="OAI21", sub="Y = ((A+B)·C)'   ·   6 transistors",
      strips=[dict(r="p", x0=0, seq=["vdd", ("B", 40), "p1", ("A", 40), "Y", ("C", 20), "vdd"]),
              dict(r="n", x0=0, seq=["n1", ("B", 20), "gnd", ("A", 20), "n1", ("C", 20), "Y"])],
      internal={"p1"}, tracks={"Y": 5.8, "n1": 3.4}, show={"n1"}, outputs={"Y": 7.4},
      label_y={1: 4.6, 3: 4.6, 5: 4.6},
      inputs=["A", "B", "C"], func={"Y": lambda A, B, C: 1 - ((A | B) & C)}),
 dict(key="xnor2", name="XNOR2", sub="Y = (A⊕B)' = OAI21(A, B; C = NAND2(A,B))   ·   10 transistors",
      strips=[dict(r="p", x0=0, seq=["vdd", ("B", 20), "c", ("A", 20), "vdd"]),
              dict(r="n", x0=0, seq=["gnd", ("B", 20), "n1", ("A", 20), "c"]),
              dict(r="p", x0=6, seq=["vdd", ("c", 20), "Y", ("A", 40), "p1", ("B", 40), "vdd"]),
              dict(r="n", x0=6, seq=["Y", ("c", 20), "m", ("A", 20), "gnd", ("B", 20), "m"])],
      internal={"n1", "p1"}, tracks={"c": 5.0, "Y": 3.75, "m": 3.0}, show={"c", "m"},
      outputs={"Y": 13.4}, label_y={1: 6.2, 3: 6.2, 9: 6.2, 11: 6.2},
      stage_labels=[(2, "NAND2 → c = (A·B)'"), (9, "OAI21 (C input = c)")],
      note="Inputs with the same name are one net.",
      inputs=["A", "B"], func={"Y": lambda A, B: 1 - (A ^ B), "c": lambda A, B: NAND(A, B)}),
 dict(key="xor2", name="XOR2", sub="Y = A⊕B = AOI21(A, B; C = NOR2(A,B))   ·   10 transistors",
      strips=[dict(r="p", x0=0, seq=["vdd", ("B", 40), "p2", ("A", 40), "c"]),
              dict(r="n", x0=0, seq=["gnd", ("B", 10), "c", ("A", 10), "gnd"]),
              dict(r="p", x0=6, seq=["Y", ("c", 40), "p1", ("A", 40), "vdd", ("B", 40), "p1"]),
              dict(r="n", x0=6, seq=["gnd", ("c", 10), "Y", ("A", 20), "n1", ("B", 20), "gnd"])],
      internal={"p2", "n1"}, tracks={"c": 4.3, "Y": 5.6, "p1": 6.5}, show={"c", "p1"},
      outputs={"Y": 13.4}, label_y={1: 3.3, 3: 3.3, 9: 3.3, 11: 3.3},
      stage_labels=[(2, "NOR2 → c = (A+B)'"), (9, "AOI21 (C input = c)")],
      note="Inputs with the same name are one net.",
      inputs=["A", "B"], func={"Y": lambda A, B: A ^ B, "c": lambda A, B: 1 - (A | B)}),
 dict(key="tspc11", name="TSPC11 flip-flop", sub="Positive-edge TSPC D flip-flop (Yuan-Svensson 9T [P18] + output INV) · 11 transistors",
      strips=[dict(r="p", x0=0, seq=["vdd", ("d", 40), "s1", ("clk", 40), "x"]),
              dict(r="n", x0=0, seq=["gnd", ("d", 10), "x"]),
              dict(r="p", x0=6, seq=["vdd", ("clk", 20), "y"]),
              dict(r="n", x0=6, seq=["gnd", ("clk", 20), "s2", ("x", 20), "y"]),
              dict(r="p", x0=12, seq=["vdd", ("y", 20), "qb9"]),
              dict(r="n", x0=12, seq=["gnd", ("y", 20), "s3", ("clk", 20), "qb9"]),
              dict(r="p", x0=18, seq=["vdd", ("qb9", 20), "q"]),
              dict(r="n", x0=18, seq=["gnd", ("qb9", 10), "q"])],
      internal={"s1", "s2", "s3"}, tracks={"x": 4.0, "y": 5.3, "qb9": 4.0, "q": 4.6},
      show={"x", "y", "qb9"}, outputs={"q": 21.2},
      label_y={1: 5.0, 3: 6.6, 7: 5.0, 15: 3.3},
      stage_labels=[(2, "stage 1: d → x"), (8, "stage 2: x → y"), (14, "stage 3: y → qb9"), (19, "INV: qb9 → q")],
      note="All clk labels are one net.",
      expect=[("p", "d", ("s1", "vdd"), 40), ("p", "clk", ("s1", "x"), 40), ("n", "d", ("gnd", "x"), 10),
              ("p", "clk", ("vdd", "y"), 20), ("n", "x", ("s2", "y"), 20), ("n", "clk", ("gnd", "s2"), 20),
              ("p", "y", ("qb9", "vdd"), 20), ("n", "clk", ("qb9", "s3"), 20), ("n", "y", ("gnd", "s3"), 20),
              ("p", "qb9", ("q", "vdd"), 20), ("n", "qb9", ("gnd", "q"), 10)]),
 dict(key="carry_gate", name="Carry-gating cell (Part II)",
      sub="cin1b = NAND2(cout0, mode_b),  cin1 = INV(cin1b)   ·   6 transistors",
      strips=[dict(r="p", x0=0, seq=["vdd", ("mode_b", 20), "cin1b", ("cout0", 20), "vdd"]),
              dict(r="n", x0=0, seq=["gnd", ("mode_b", 20), "n1", ("cout0", 20), "cin1b"]),
              dict(r="p", x0=6, seq=["vdd", ("cin1b", 20), "cin1"]),
              dict(r="n", x0=6, seq=["gnd", ("cin1b", 10), "cin1"])],
      internal={"n1"}, tracks={"cin1b": 5.6, "cin1": 4.4}, outputs={"cin1": 9.4},
      show={"cin1b"}, label_y={1: 4.3, 3: 4.3},
      note="cin1b also goes to CLA1 (dual-rail carry-in).",
      inputs=["cout0", "mode_b"],
      func={"cin1": lambda cout0, mode_b: cout0 & mode_b, "cin1b": lambda cout0, mode_b: NAND(cout0, mode_b)}),
]

if __name__ == "__main__":
    keys = sys.argv[1:]
    with PdfPages("stick_diagrams_all.pdf") as pdf:
        for c in CELLS:
            if keys and c["key"] not in keys:
                continue
            print(check(c)); print("  ->", render(c, pdf))
