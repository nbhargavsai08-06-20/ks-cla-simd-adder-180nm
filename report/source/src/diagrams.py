"""Hand-made SVG diagrams for the final report (Bhargav Sai N, 2025102032)."""
S = 'stroke="#111" stroke-width="1.6" fill="none"'
F = 'font-family="Bitstream Charter, serif"'

class D:
    def __init__(s, w, h): s.w, s.h, s.o = w, h, []
    def add(s, x): s.o.append(x)
    def line(s, *pts, dash=False, col="#111", w=1.6):
        p = " ".join(f"{x},{y}" for x, y in pts)
        s.add(f'<polyline points="{p}" stroke="{col}" stroke-width="{w}" fill="none"' + (' stroke-dasharray="5,4"' if dash else '') + '/>')
    def dot(s, x, y, r=3): s.add(f'<circle cx="{x}" cy="{y}" r="{r}" fill="#111"/>')
    def text(s, x, y, t, size=13, anchor="middle", bold=False, italic=False, col="#111"):
        s.add(f'<text x="{x}" y="{y}" font-size="{size}" text-anchor="{anchor}" {F} fill="{col}"'
              + (' font-weight="bold"' if bold else '') + (' font-style="italic"' if italic else '') + f'>{t}</text>')
    def box(s, x, y, w, h, label=None, sub=None, fill="#fff", size=13, rx=4):
        s.add(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}" stroke="#111" stroke-width="1.6"/>')
        L = label.split("\n") if label else []
        Sb = sub.split("\n") if sub else []
        tot = len(L)*16 + len(Sb)*14
        yy = y + h/2 - tot/2 + 12
        for ln in L:
            s.text(x + w/2, yy, ln, size=size, bold=True); yy += 16
        for ln in Sb:
            s.text(x + w/2, yy, ln, size=11); yy += 14
    def arrow(s, x1, y1, x2, y2):
        s.line((x1, y1), (x2, y2))
        import math
        a = math.atan2(y2-y1, x2-x1); L = 8
        p1 = (x2 - L*math.cos(a-0.4), y2 - L*math.sin(a-0.4)); p2 = (x2 - L*math.cos(a+0.4), y2 - L*math.sin(a+0.4))
        s.add(f'<polygon points="{x2},{y2} {p1[0]},{p1[1]} {p2[0]},{p2[1]}" fill="#111"/>')
    # gates: (x, y) = top-left; h = height; return output point
    def g_and(s, x, y, h=36, bubble=False, fill="#fff"):
        w = h*0.55
        s.add(f'<path d="M{x},{y} H{x+w} A{h/2},{h/2} 0 0 1 {x+w},{y+h} H{x} Z" fill="{fill}" {S.replace(chr(102)+"ill=\"none\"","")}/>')
        ox = x + w + h/2
        if bubble: s.add(f'<circle cx="{ox+4}" cy="{y+h/2}" r="4" fill="#fff" stroke="#111" stroke-width="1.6"/>'); ox += 8
        return (ox, y + h/2)
    def g_or(s, x, y, h=36, bubble=False, xor=False, fill="#fff"):
        w = h*1.05
        s.add(f'<path d="M{x},{y} Q{x+w*0.62},{y} {x+w},{y+h/2} Q{x+w*0.62},{y+h} {x},{y+h} Q{x+w*0.28},{y+h/2} {x},{y} Z" fill="{fill}" stroke="#111" stroke-width="1.6"/>')
        if xor: s.add(f'<path d="M{x-7},{y} Q{x+w*0.28-7},{y+h/2} {x-7},{y+h}" {S}/>')
        ox = x + w
        if bubble: s.add(f'<circle cx="{ox+4}" cy="{y+h/2}" r="4" fill="#fff" stroke="#111" stroke-width="1.6"/>'); ox += 8
        return (ox, y + h/2)
    def g_inv(s, x, y, h=26, fill="#fff"):
        s.add(f'<path d="M{x},{y} L{x+h*0.9},{y+h/2} L{x},{y+h} Z" fill="{fill}" stroke="#111" stroke-width="1.6"/>')
        s.add(f'<circle cx="{x+h*0.9+4}" cy="{y+h/2}" r="4" fill="#fff" stroke="#111" stroke-width="1.6"/>')
        return (x + h*0.9 + 8, y + h/2)
    def svg(s):
        return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {s.w} {s.h}" width="{s.w}" height="{s.h}">'
                f'<rect width="{s.w}" height="{s.h}" fill="#fff"/>' + "".join(s.o) + '</svg>')

def fig_block():
    d = D(900, 300)
    d.text(450, 22, "Bhargav-2025102032-Q1: registered 4-bit Kogge-Stone CLA (handout Fig. 1(i))", 14, bold=True)
    # inputs
    for i, (t, y) in enumerate([("a[3:0]", 90), ("b[3:0]", 140), ("cin", 190)]):
        d.text(30, y + 5, t, 13, anchor="start", italic=True); d.arrow(80, y, 120, y)
    d.box(120, 60, 90, 160, "9 × TSPC11", "input\nregister")
    d.arrow(210, 140, 255, 140); d.text(232, 130, "Q", 11)
    d.box(255, 80, 130, 120, "P/G block", "ḡ = NAND2(a,b)\np̄ = XNOR2(a,b)")
    d.arrow(385, 125, 430, 125); d.text(408, 117, "ḡ, p̄", 11)
    d.box(430, 80, 150, 120, "Carry block", "Kogge-Stone prefix\n3 levels (OAI/NOR,\nAOI/NAND, OAI)")
    d.arrow(580, 125, 620, 125); d.text(600, 117, "c1..c3", 11)
    d.line((320, 200), (320, 235), (605, 235), (605, 150)); d.arrow(605, 150, 620, 150); d.text(470, 250, "p̄1..p̄4 to the sum block", 11)
    d.box(620, 80, 110, 90, "Sum block", "s = p ⊕ c\nXNOR2 / XOR2")
    d.arrow(730, 140, 760, 140)
    d.box(760, 60, 90, 160, "5 × TSPC11", "output\nregister")
    d.arrow(850, 110, 885, 110); d.text(870, 102, "sum", 11)
    d.arrow(850, 185, 885, 185); d.text(870, 177, "cout", 11)
    d.arrow(580, 185, 760, 185); d.text(680, 198, "c4 = cout", 11)
    # clock
    d.line((60, 285), (805, 285)); d.text(30, 289, "clk", 13, anchor="start", italic=True)
    d.arrow(165, 285, 165, 220); d.arrow(805, 285, 805, 220)
    d.text(480, 278, "one clock edge launches the inputs, the next edge captures sum/cout (handout Fig. 1(iii))", 11, italic=True)
    return d.svg()

def fig_prefix():
    d = D(760, 360)
    d.text(380, 22, "Bhargav-2025102032-Q1: 5-element Kogge-Stone prefix graph (index 0 = cin)", 14, bold=True)
    xs = {4: 140, 3: 280, 2: 420, 1: 560, 0: 680}
    lv = [70, 150, 230, 310]
    for i, x in xs.items():
        d.text(x, 52, ("cin" if i == 0 else f"bit {i-1}"), 12, italic=True)
        d.line((x, 60), (x, 330), col="#999", w=1)
        d.add(f'<rect x="{x-9}" y="{lv[0]-9}" width="18" height="18" fill="#fff" stroke="#111" stroke-width="1.6"/>')
    d.text(40, lv[0]+5, "ḡ, p̄", 12, anchor="start")
    pairs = {1: [(1, 0), (2, 1), (3, 2), (4, 3)], 2: [(2, 0), (3, 1), (4, 2)], 3: [(4, 0)]}
    names = {1: "level 1", 2: "level 2", 3: "level 3"}
    for L, pr in pairs.items():
        y = lv[L]; d.text(40, y+5, names[L], 12, anchor="start")
        span = {1: 1, 2: 2, 3: 4}[L]
        for hi, lo in pr:
            src = max(hi - span, 0)
            d.line((xs[src], lv[L-1]), (xs[hi], y))
            d.add(f'<circle cx="{xs[hi]}" cy="{y}" r="9" fill="#111"/>')
        # buffers (pass-through) shown as open circles
        done = [hi for hi, _ in pr]
        for i in xs:
            if i not in done and i <= {1: 0, 2: 1, 3: 3}[L] and i > 0:
                d.add(f'<circle cx="{xs[i]}" cy="{y}" r="6" fill="#fff" stroke="#111" stroke-width="1.6"/>')
    outs = {1: "c1 = G1:0", 2: "c2 = G2:0", 3: "c3 = G3:0", 4: "c4 = G4:0"}
    for i, t in outs.items():
        d.text(xs[i], 352, t, 12)
    d.text(380, 342, "", 1)
    return d.svg()

def fig_xor():
    d = D(860, 230)
    d.text(430, 20, "Bhargav-2025102032-Q2: gate-level XNOR2 and XOR2 (10 transistors each)", 14, bold=True)
    for k, (name, first, second) in enumerate([("XNOR2", "nand", "oai"), ("XOR2", "nor", "aoi")]):
        ox = 20 + k*430
        d.text(ox + 200, 50, f"{name}: Y = " + ("(A⊕B)'" if k == 0 else "A⊕B"), 13, bold=True)
        # inputs
        d.text(ox, 89, "A", 13, anchor="start", bold=True); d.text(ox, 105, "B", 13, anchor="start", bold=True)
        if second == "oai": o2 = d.g_or(ox+130, 75, 34)
        else: o2 = d.g_and(ox+130, 75, 34)
        d.line((ox+15, 84), (ox+134, 84)); d.line((ox+15, 100), (ox+134, 100))
        d.dot(ox+40, 84); d.dot(ox+55, 100)
        if first == "nand": o1 = d.g_and(ox+90, 175, 34, bubble=True)
        else: o1 = d.g_or(ox+90, 175, 34, bubble=True)
        d.line((ox+40, 84), (ox+40, 184), (ox+94, 184)); d.line((ox+55, 100), (ox+55, 200), (ox+94, 200))
        # output gate
        if second == "oai": o3 = d.g_and(ox+240, 100, 40, bubble=True)
        else: o3 = d.g_or(ox+240, 100, 40, bubble=True)
        d.line(o2, (o2[0]+20, o2[1]), (o2[0]+20, 110), (ox+244, 110))
        d.line(o1, (o1[0]+30, o1[1]), (o1[0]+30, 130), (ox+244, 130))
        d.text(o1[0]+40, o1[1]+4, "c", 12, anchor="start", italic=True)
        d.line(o3, (o3[0]+35, o3[1])); d.text(o3[0]+40, o3[1]+5, "Y", 13, anchor="start", bold=True)
        d.add(f'<rect x="{ox+120}" y="66" width="{o3[0]-ox-112}" height="80" fill="none" stroke="#888" stroke-dasharray="4,3"/>')
        d.text(ox+190, 160, "OAI21 (one CMOS gate)" if second == "oai" else "AOI21 (one CMOS gate)", 11, italic=True)
        d.text(ox+110, 225, ("NAND2 → c = (AB)'" if first == "nand" else "NOR2 → c = (A+B)'"), 11, italic=True)
    return d.svg()

def fig_simd():
    d = D(900, 330)
    d.text(450, 22, "Bhargav-2025102032-PartII-Q1: SIMD-reconfigurable 8-bit adder", 14, bold=True)
    d.box(40, 60, 100, 220, "18 × TSPC11", "A[7:0], B[7:0],\nCin0, SIMD_MODE")
    d.box(230, 60, 150, 90, "CLA0", "bits 3:0 (4-bit KS CLA)")
    d.box(230, 200, 150, 90, "CLA1", "bits 7:4 (4-bit KS CLA)")
    d.arrow(140, 95, 230, 95); d.text(185, 88, "A,B[3:0], Cin0", 10)
    d.arrow(140, 255, 230, 255); d.text(185, 248, "A,B[7:4]", 10)
    # carry gate
    d.add('<rect x="430" y="140" width="190" height="80" rx="4" fill="#fff" stroke="#111" stroke-width="1.6" stroke-dasharray="6,3"/>')
    d.text(525, 135, "carry-gating cell", 12, bold=True)
    o = d.g_and(470, 158, 32, bubble=True)
    d.line((305, 150), (305, 166), (472, 166)); d.text(312, 162, "cout0", 11, anchor="start", italic=True)
    d.line((140, 182), (472, 182)); d.text(150, 176, "mode_b", 10, anchor="start", italic=True)
    o2 = d.g_inv(545, 161, 26)
    d.line(o, (547, o[1])); d.text(528, 166, "cin1b", 10, italic=True)
    d.line(o2, (640, o2[1]), (640, 245)); d.arrow(640, 245, 380, 245)
    d.text(510, 240, "cin1 (and cin1b) → CLA1 carry-in", 10, italic=True)
    d.box(700, 60, 100, 220, "10 × TSPC11", "S[7:0],\nCout0, Cout")
    d.arrow(380, 85, 700, 85); d.text(540, 78, "S[3:0]", 10)
    d.arrow(380, 115, 700, 115); d.text(540, 110, "cout0", 10)
    d.arrow(380, 265, 700, 265); d.text(540, 260, "S[7:4], Cout", 10)
    d.text(450, 325, "SIMD_MODE = 0: cin1 = cout0 (one 8-bit add).   SIMD_MODE = 1: cin1 = 0 (two 4-bit adds).", 11, italic=True)
    return d.svg()

def fig_carry_gate():
    d = D(660, 150)
    d.text(330, 20, "Bhargav-2025102032-PartII-Q2: carry-gating cell (INV + NAND2 = 6 T) and CLA1 carry-rail INV", 13, bold=True)
    d.text(20, 69, "cout0", 12, anchor="start", italic=True); d.line((65, 65), (150, 65))
    d.text(20, 119, "SIMD_MODE", 12, anchor="start", italic=True)
    oi = d.g_inv(100, 102, 24)
    d.line((92, 114), (100, 114)); d.line(oi, (130, oi[1]), (130, 83), (150, 83)); d.text(132, 107, "mode_b", 10, anchor="start", italic=True)
    o = d.g_and(150, 55, 36, bubble=True)
    d.line(o, (300, o[1])); d.dot(270, o[1]); d.text(250, o[1]-8, "cin1b", 11, italic=True)
    o2 = d.g_inv(300, o[1]-13, 26)
    d.line(o2, (420, o2[1])); d.text(425, o2[1]+4, "cin1 = cout0 · SIMD_MODE'", 11, anchor="start", italic=True)
    d.line((270, o[1]), (270, 125), (420, 125)); d.text(425, 129, "cin1b (dual-rail to CLA1)", 11, anchor="start", italic=True)
    d.text(110, 140, "gating cell = INV(SIMD_MODE) + NAND2; the last INV is CLA1's own carry-rail inverter (also in the baseline)", 9, anchor="start", italic=True)
    return d.svg()

def fig_fpga():
    d = D(900, 300)
    d.text(450, 22, "Bhargav-2025102032-PartIII-Q2: on-board test system (Boolean board, XC7S50)", 14, bold=True)
    d.box(20, 60, 130, 90, "Switches,\nbuttons", "BTN3 mode, BTN2 speed,\nBTN1 SIMD, BTN0 Cin", size=12)
    d.box(20, 190, 130, 70, "100 MHz clk", "÷ to 1 MHz / 3 Hz", size=12)
    d.box(200, 60, 160, 90, "Stimulus", "manual / directed ROM /\nexhaustive counter", size=12)
    d.box(410, 60, 150, 90, "DUT", "cla4_reg or\nsimd_adder8_reg\n(unchanged RTL)", size=12)
    d.box(410, 190, 150, 70, "Golden adder", "A+B+Cin, delayed 2 clk", size=12)
    d.box(620, 120, 110, 70, "Compare", "mismatch → ERR", size=12)
    d.box(780, 40, 110, 70, "7-seg + LEDs", "A B | Cout Sum", size=12)
    d.box(780, 170, 110, 90, "HDMI 640×480", "rolling timing\ndiagram + OK/ERR", size=12)
    d.arrow(150, 105, 200, 105); d.arrow(360, 105, 410, 105)
    d.line((380, 105), (380, 225)); d.arrow(380, 225, 410, 225)
    d.arrow(560, 105, 620, 140); d.arrow(560, 225, 620, 170)
    d.arrow(560, 90, 780, 75); d.arrow(730, 155, 780, 200)
    d.line((85, 190), (85, 160), (280, 160), (280, 150)); d.text(200, 175, "clk_adder", 10, italic=True)
    return d.svg()

def tr(d, x, y, pmos, name, gate=None, glabel=None):
    """transistor, channel at x, from y to y+40; gate on the left at y+20"""
    d.line((x, y), (x, y+10), (x-12, y+10)); d.line((x-12, y+30), (x, y+30), (x, y+40))
    d.line((x-12, y+8), (x-12, y+32), w=2.2); d.line((x-18, y+8), (x-18, y+32), w=2.2)
    if pmos:
        d.add(f'<circle cx="{x-22}" cy="{y+20}" r="4" fill="#fff" stroke="#111" stroke-width="1.6"/>'); d.line((x-26, y+20), (x-40, y+20))
    else:
        d.line((x-18, y+20), (x-40, y+20))
    d.text(x+6, y+18, name, 11, anchor="start"); d.text(x+6, y+32, gate, 10, anchor="start", italic=True)
    if glabel: d.text(x-42, y+16, glabel, 11, anchor="end", italic=True)

def fig_tspc():
    d = D(760, 450)
    d.text(380, 20, "Bhargav-2025102032-Q2: TSPC11 positive-edge D flip-flop ([P18] 9T + output inverter)", 14, bold=True)
    VDD, GND = 50, 420
    d.line((40, VDD), (720, VDD)); d.text(30, VDD+4, "VDD", 11, anchor="end"); d.line((40, GND), (720, GND)); d.text(30, GND+4, "GND", 11, anchor="end")
    # stage 1
    X = 140
    tr(d, X, 60, True, "MP1A", "W 40λ", None); tr(d, X, 110, True, "MP1B", "W 40λ", "clk")
    tr(d, X, 330, False, "MN1", "W 10λ", None)
    d.line((X, VDD), (X, 60)); d.line((X, 100), (X, 110)); d.line((X, 150), (X, 330)); d.line((X, 370), (X, GND))
    d.line((60, 80), (100, 80)); d.line((60, 350), (100, 350)); d.line((60, 80), (60, 350)); d.line((30, 215), (60, 215)); d.dot(60, 215)
    d.text(26, 219, "D", 13, anchor="end", bold=True)
    # stage 2
    X2 = 320
    tr(d, X2, 60, True, "MP2", "W 20λ", "clk"); tr(d, X2, 260, False, "MN2A", "W 20λ"); tr(d, X2, 310, False, "MN2B", "W 20λ", "clk")
    d.line((X2, VDD), (X2, 60)); d.line((X2, 100), (X2, 260)); d.line((X2, 300), (X2, 310)); d.line((X2, 350), (X2, GND))
    d.line((X, 280), (X2-40, 280)); d.dot(X, 280); d.text(X+30, 274, "x", 12, italic=True, bold=True)
    # stage 3
    X3 = 500
    tr(d, X3, 60, True, "MP3", "W 20λ"); tr(d, X3, 260, False, "MN3A", "W 20λ", "clk"); tr(d, X3, 310, False, "MN3B", "W 20λ")
    d.line((X3, VDD), (X3, 60)); d.line((X3, 100), (X3, 260)); d.line((X3, 300), (X3, 310)); d.line((X3, 350), (X3, GND))
    d.line((X2, 190), (440, 190)); d.dot(X2, 190); d.text(X2+30, 184, "y", 12, italic=True, bold=True)
    d.line((440, 80), (440, 330)); d.dot(440, 190); d.line((440, 80), (X3-40, 80)); d.line((440, 330), (X3-40, 330))
    # output inverter
    X4 = 680
    tr(d, X4, 60, True, "MPO", "W 20λ"); tr(d, X4, 330, False, "MNO", "W 10λ")
    d.line((X4, VDD), (X4, 60)); d.line((X4, 100), (X4, 330)); d.line((X4, 370), (X4, GND))
    d.line((X3, 215), (620, 215)); d.dot(X3, 215); d.text(X3+26, 209, "qb9", 11, italic=True)
    d.line((620, 80), (620, 350)); d.dot(620, 215); d.line((620, 80), (X4-40, 80)); d.line((620, 350), (X4-40, 350))
    d.line((X4, 215), (740, 215)); d.dot(X4, 215); d.text(744, 219, "Q", 13, anchor="start", bold=True)
    d.text(380, 442, "clk low: x = D' (stage 1 transparent), y precharged high.  clk rising: y = x' = D, qb9 = D', Q = D.  L = 2λ for every device.", 11, italic=True)
    return d.svg()

if __name__ == "__main__":
    import os
    os.makedirs("fig", exist_ok=True)
    for n, f in [("block", fig_block), ("prefix", fig_prefix), ("xor", fig_xor), ("simd", fig_simd),
                 ("carrygate", fig_carry_gate), ("fpga", fig_fpga), ("tspc", fig_tspc)]:
        open(f"fig/{n}.svg", "w").write(f())
    print("ok")
