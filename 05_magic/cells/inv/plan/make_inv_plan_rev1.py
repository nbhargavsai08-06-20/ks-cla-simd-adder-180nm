#!/usr/bin/env python3
"""Step 5C INV plan, REVISION 1 (Bhargav Sai N, 2025102032).
New file; make_inv_plan.py (rev 0) is kept unchanged.
Rev-1 corrections (Bhargav's review, 2026-11-08):
  C1  diffusion drawn as ONE continuous rectangle per device; contacts painted on it
  C2  poly landing pad around the poly contact (real overlap, not edge abutment)
  C3  explicit metal1 input landing pad, with spacing to the output strap checked
Writes inv_stick_rev1.png, inv_plan_rev1_dimensioned.png, inv_plan_rev1_checks.txt.
These are PLAN geometry checks done by this script, not a Magic DRC run.
Units: lambda (1 lambda = 0.09 um).
"""
import os
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle

HERE = os.path.dirname(os.path.abspath(__file__))
TITLE = "Bhargav 2025102032"

# Drawing order = paint order in Magic (later layers paint over earlier ones).
RECTS = [  # (id, layer, x1, y1, x2, y2, purpose)
    (1,  "pwell",  0,  0, 24, 37, "p-well"),
    (2,  "nwell",  0, 37, 24, 94, "n-well"),
    (3,  "ndiff",  6, 11, 18, 21, "nMOS diffusion, one continuous rectangle (C1)"),
    (4,  "pdiff",  6, 43, 18, 63, "pMOS diffusion, one continuous rectangle (C1)"),
    (5,  "ndc",    6, 11, 10, 21, "nMOS source contact, painted on #3"),
    (6,  "ndc",   14, 11, 18, 21, "nMOS drain contact, painted on #3"),
    (7,  "pdc",    6, 43, 10, 63, "pMOS source contact, painted on #4"),
    (8,  "pdc",   14, 43, 18, 63, "pMOS drain contact, painted on #4"),
    (9,  "psc",    6,  3, 10,  7, "p-substrate tie"),
    (10, "nsc",    6, 87, 10, 91, "n-well tie"),
    (11, "poly",  11,  8, 13, 66, "common gate, L = 2"),
    (12, "poly",   6, 34, 13, 40, "input poly landing pad, joins the gate (C2)"),
    (13, "pc",     7, 35, 11, 39, "input poly contact, inside pad #12 (C2)"),
    (14, "m1",     0,  0, 24,  8, "GND rail"),
    (15, "m1",     0, 86, 24, 94, "VDD rail"),
    (16, "m1",     6,  8, 10, 11, "nMOS source to GND rail"),
    (17, "m1",     6, 63, 10, 86, "pMOS source to VDD rail"),
    (18, "m1",    14, 21, 18, 43, "output strap"),
    (19, "m1",     4, 34, 11, 40, "input metal1 landing pad over #13 (C3)"),
]
LABELS = [("in", 4, 34, 11, 40), ("out", 14, 28, 18, 32),
          ("vdd", 0, 86, 24, 94), ("gnd", 0, 0, 24, 8)]   # port order 1..4
R = {r[0]: r[2:6] for r in RECTS}

# Cut generation from the tech file: "squares 09 18 36" (L650, L654, L662),
# scalefactor 9 per lambda -> border 1, cut 2, separation 4 (lambda).
BORDER, CUT, SEP = 1, 2, 4

def cuts(r):
    x1, y1, x2, y2 = r
    def axis(a, b):
        span = b - a - 2 * BORDER
        n = max(0, (span + SEP) // (CUT + SEP))
        used = n * CUT + (n - 1) * SEP
        start = a + BORDER + (span - used) / 2
        return [(start + i * (CUT + SEP), start + i * (CUT + SEP) + CUT) for i in range(n)]
    return [(cx[0], cy[0], cx[1], cy[1]) for cx in axis(x1, x2) for cy in axis(y1, y2)]

def gap(a, b):
    """Chebyshev edge-to-edge gap (0 if touching/overlapping); conservative
    versus Magic's square corner-extension spacing check."""
    dx = max(b[0] - a[2], a[0] - b[2], 0)
    dy = max(b[1] - a[3], a[1] - b[3], 0)
    return max(dx, dy)

def encl(inner, outer):
    """Minimum enclosure of inner by outer (negative = sticks out)."""
    return min(inner[0] - outer[0], inner[1] - outer[1], outer[2] - inner[2], outer[3] - inner[3])

def inside(inner, outer):
    return encl(inner, outer) >= 0

def checks():
    rows = []
    def chk(name, val, mn, rule, op=">="):
        ok = val >= mn if op == ">=" else val == mn
        rows.append((name, val, f"{op} {mn}", rule, "OK" if ok else "FAIL"))
    # C1 diffusion continuity and cut enclosure
    for d, cs in ((3, (5, 6)), (4, (7, 8))):
        for c in cs:
            chk(f"contact #{c} lies inside continuous diffusion #{d}", int(inside(R[c], R[d])), 1,
                "CAA = union of diff and ndc/pdc (L641)", "==")
    for c in (5, 6, 7, 8, 9, 10):
        cl = cuts(R[c])
        chk(f"contact #{c}: number of 2x2 cuts generated", len(cl), 1, "squares 09 18 36 (L650/L654)")
        chk(f"contact #{c}: diffusion enclosure of every cut", min(encl(q, R[c]) for q in cl), 1,
            "squares border 1 lambda (L650/L654); MOSIS #6.2 analogue L13291-13292")
        chk(f"contact #{c}: metal1 enclosure of every cut", min(encl(q, R[c]) for q in cl), 1,
            "contact tile carries metal1 (contact section L151-L152)")
    chk("ndc tile width", R[5][2] - R[5][0], 4, "L12946-12947")
    chk("pdc tile width", R[7][2] - R[7][0], 4, "L12946-12947 (pdc entries)")
    # C2 poly contact
    chk("pc #13 fully overlaps poly (inside pad #12)", int(inside(R[13], R[12])), 1, "pc = poly+metal1 (L148); connect L492", "==")
    chk("poly pad #12 enclosure of pc #13", encl(R[13], R[12]), 1, "design margin (>= cut border)")
    pcuts = cuts(R[13])
    poly_union_encl = min(min(q[0] - R[12][0], q[1] - R[12][1], R[11][2] - q[2], R[12][3] - q[3]) for q in pcuts)
    chk("poly enclosure of the pc cut (pad + gate)", poly_union_encl, 1, "CCP squares 09 18 36 (L661-662)")
    chk("pad #12 overlaps the gate column #11 (x 11..13)", min(R[12][2], R[11][2]) - max(R[12][0], R[11][0]), 2,
        "pad is the same poly net, merged (touching_ok, L13318)")
    chk("pc tile size", R[13][2] - R[13][0], 4, "Poly contact width >= 4 (L12925-12926)")
    for d in (3, 4, 5, 6, 7, 8):
        chk(f"pc #13 to diffusion/contact #{d}", gap(R[13], R[d]), 2 if d >= 5 else 1,
            "pc to diff contact >= 2 (L13405-13406); pc to diffusion >= 1 (L13399-13400)")
    for d in (3, 4, 5, 6, 7, 8, 9, 10):
        chk(f"poly pad #12 to diffusion #{d}", gap(R[12], R[d]), 1, "Poly spacing to Diffusion >= 1 (L13177-13178)")
    # C3 input metal
    chk("m1 pad #19 covers pc #13 metal", int(inside(R[13], R[19])), 1, "metal1 landing pad", "==")
    chk("m1 pad #19 enclosure of pc cut", min(encl(q, R[19]) for q in pcuts), 1, "Metal1 overlap of contact >= 1 (pc tile)")
    chk("m1 pad #19 width (min side)", min(R[19][2] - R[19][0], R[19][3] - R[19][1]), 3, "Metal1 width >= 3 (L12980)")
    for m in (18, 7, 8, 5, 6, 16, 17, 14, 15):
        chk(f"m1 pad #19 to metal1 #{m}", gap(R[19], R[m]), 3, "Metal1 spacing >= 3 (L13409)")
    # gate / transistor rules (unchanged from rev 0, re-checked)
    chk("gate end-cap below nMOS", R[3][1] - R[11][1], 3, "Poly overhang of transistor >= 3 (L13172)")
    chk("gate end-cap above pMOS", R[11][3] - R[4][3], 3, "L13172")
    chk("S/D extension left of gate", R[11][0] - R[3][0], 4, "Diffusion overhang of transistor >= 4 (L13175)")
    chk("S/D extension right of gate", R[3][2] - R[11][2], 4, "L13175")
    for c in (5, 6, 7, 8):
        chk(f"gate #11 to contact #{c}", gap(R[11], R[c]), 1, "Transistor to diffusion contact >= 1 (L13393-13394)")
    chk("Wn", R[3][3] - R[3][1], 10, "approved size", "==")
    chk("Wp", R[4][3] - R[4][1], 20, "approved size", "==")
    chk("L", R[11][2] - R[11][0], 2, "approved size", "==")
    chk("output strap #18 width", R[18][2] - R[18][0], 3, "L12980")
    chk("psc tie to ndiff", gap(R[9], R[3]), 4, "Diffusion to diffusion contact >= 4 (L13402-13403)")
    chk("nsc tie to pdiff", gap(R[10], R[4]), 4, "L13402-13403; P-diff to N-ohmic >= 4 (L13157)")
    return rows

COL = {"pwell": ("#f3e6c8", 1), "nwell": ("#d9ead3", 1), "m1": ("#6fa8dc", 0.5),
       "ndiff": ("#38a845", 0.75), "ndc": ("#38a845", 0.95), "pdiff": ("#b45f06", 0.75),
       "pdc": ("#b45f06", 0.95), "psc": ("#b45f06", 0.95), "nsc": ("#38a845", 0.95),
       "poly": ("#e06666", 0.85), "pc": ("#e06666", 1)}

def plan():
    fig, ax = plt.subplots(figsize=(8.5, 13.5))
    order = ["pwell", "nwell", "ndiff", "pdiff", "ndc", "pdc", "psc", "nsc", "poly", "pc", "m1"]
    for layer in order:
        for (i, l, x1, y1, x2, y2, _) in RECTS:
            if l != layer:
                continue
            c, a = COL[l]
            ax.add_patch(Rectangle((x1, y1), x2 - x1, y2 - y1, facecolor=c, alpha=a,
                                   edgecolor="k", lw=0.6))
            if l in ("ndc", "pdc", "psc", "nsc", "pc"):
                for q in cuts((x1, y1, x2, y2)):
                    ax.add_patch(Rectangle((q[0], q[1]), CUT, CUT, facecolor="k", alpha=0.85))
            if l not in ("pwell", "nwell"):
                ax.text(x2 - 0.2, y2 - 0.3, f"#{i}", fontsize=5, ha="right", va="top")
    for (t, x1, y1, x2, y2) in LABELS:
        ax.text((x1 + x2) / 2, (y1 + y2) / 2, t, ha="center", va="center", fontsize=9,
                weight="bold", color="navy")
    def vdim(x, y1, y2, txt, side=1):
        ax.annotate("", (x, y1), (x, y2), arrowprops=dict(arrowstyle="<->", lw=0.7))
        ax.text(x + 0.6 * side, (y1 + y2) / 2, txt, fontsize=7,
                ha="left" if side > 0 else "right", va="center")
    def hdim(y, x1, x2, txt, dy=0.8):
        ax.annotate("", (x1, y), (x2, y), arrowprops=dict(arrowstyle="<->", lw=0.7))
        ax.text((x1 + x2) / 2, y + dy, txt, fontsize=7, ha="center")
    vdim(27, 0, 94, "cell height H = 94", 1)
    vdim(20, 11, 21, "Wn = 10", 1)
    vdim(20, 43, 63, "Wp = 20", 1)
    vdim(-2, 0, 8, "rail 8", -1)
    vdim(-2, 86, 94, "rail 8", -1)
    vdim(-2, 34, 40, "in pad y 34-40", -1)
    vdim(-8, 21, 43, "n-p diff gap 22", -1)
    vdim(23, 40, 43, "3 (m1 pad to pdc)", 1)
    hdim(-4, 0, 24, "cell width = 24")
    hdim(68, 11, 13, "L = 2")
    hdim(25, 6, 11, "S/D 5")
    hdim(25, 13, 18, "5")
    hdim(41.2, 11, 14, "3", dy=0.3)
    ax.text(12.5, 46.5, "", fontsize=6)
    ax.set_xlim(-16, 42); ax.set_ylim(-7, 97); ax.set_aspect("equal")
    ax.set_xlabel("x (lambda, 1 lambda = 0.09 um)"); ax.set_ylabel("y (lambda)")
    ax.set_title(f"{TITLE} - Step 5C INV plan REV 1 (to scale, PLAN ONLY)\n"
                 "black squares = 2x2 cuts generated by 'squares 09 18 36'", fontsize=9)
    ax.grid(True, lw=0.2)
    fig.tight_layout()
    fig.savefig(os.path.join(HERE, "inv_plan_rev1_dimensioned.png"), dpi=200)

def stick():
    fig, ax = plt.subplots(figsize=(5.2, 6.8))
    ax.plot([0, 10], [0, 0], color="#6fa8dc", lw=6)
    ax.plot([0, 10], [10, 10], color="#6fa8dc", lw=6)
    ax.text(10.3, 0, "GND", va="center"); ax.text(10.3, 10, "VDD", va="center")
    ax.plot([3, 7], [2.5, 2.5], color="#38a845", lw=4)
    ax.plot([3, 7], [7.5, 7.5], color="#b45f06", lw=4)
    ax.plot([5, 5], [1.6, 8.4], color="#e06666", lw=2)
    ax.plot([5, 3.4], [5, 5], color="#e06666", lw=2)            # poly pad to contact
    ax.plot([3.4, 1.6], [5, 5], color="#6fa8dc", lw=2.5)        # metal1 input pad
    for (x, y) in [(3, 2.5), (7, 2.5), (3, 7.5), (7, 7.5), (3.4, 5), (2, 0.6), (2, 9.4)]:
        ax.plot(x, y, "kx", ms=9, mew=1.6)
    ax.plot([3, 3], [0, 2.5], color="#6fa8dc", lw=2.5)
    ax.plot([3, 3], [7.5, 10], color="#6fa8dc", lw=2.5)
    ax.plot([7, 7], [2.5, 7.5], color="#6fa8dc", lw=2.5)
    ax.plot([7, 9], [5, 5], color="#6fa8dc", lw=2.5)
    ax.plot([2, 2], [0, 0.6], color="#6fa8dc", lw=2.5)
    ax.plot([2, 2], [9.4, 10], color="#6fa8dc", lw=2.5)
    ax.text(1.4, 5, "in (m1)", ha="right", va="center"); ax.text(9.1, 5, "out (m1)", va="center")
    ax.text(1.7, 0.9, "p-tie", ha="right", fontsize=7); ax.text(1.7, 9.0, "n-tie", ha="right", fontsize=7)
    ax.plot([-1.5, 10.5], [5.9, 5.9], "k--", lw=0.8)
    ax.text(10.5, 6.15, "n-well", fontsize=7, ha="right"); ax.text(10.5, 5.45, "p-well", fontsize=7, ha="right")
    ax.text(5.3, 2.9, "N  W=10", fontsize=7); ax.text(5.3, 7.9, "P  W=20", fontsize=7)
    ax.text(5, -0.9, "green n-diff, brown p-diff, red poly, blue metal1, X contact", fontsize=6, ha="center")
    ax.set_xlim(-3, 12.5); ax.set_ylim(-1.3, 11); ax.axis("off")
    ax.set_title(f"{TITLE} - Step 5C INV stick diagram REV 1", fontsize=10)
    fig.tight_layout()
    fig.savefig(os.path.join(HERE, "inv_stick_rev1.png"), dpi=200)

if __name__ == "__main__":
    rows = checks()
    with open(os.path.join(HERE, "inv_plan_rev1_checks.txt"), "w") as f:
        f.write("INV plan rev 1: geometry self-check of the PLAN (not a Magic DRC run)\n")
        f.write("Chebyshev edge gap is used for spacing (conservative).\n\n")
        for r in rows:
            f.write(f"{r[4]:4} | {r[0]} | value {r[1]} | need {r[2]} | {r[3]}\n")
        nf = sum(r[4] == "FAIL" for r in rows)
        f.write(f"\n{len(rows)} checks, {nf} FAIL\n")
        f.write("\nGenerated cuts (lambda):\n")
        for (i, l, x1, y1, x2, y2, _) in RECTS:
            if l in ("ndc", "pdc", "psc", "nsc", "pc"):
                f.write(f"  #{i} {l}: {cuts((x1, y1, x2, y2))}\n")
    plan(); stick()
    print(f"{len(rows)} checks, {sum(r[4]=='FAIL' for r in rows)} FAIL")
