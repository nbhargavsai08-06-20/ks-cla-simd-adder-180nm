#!/usr/bin/env python3
# Tool-native renders for the report (Bhargav Sai N, 2025102032).
# Magic: its own `plot pnm` of each layout. ngspice: its own `hardcopy` (SVG) of saved raw files, titled with name + roll no.
import os, subprocess, sys
R = "/mnt/c/Sem 3/vlsi_pro"; AG = R + "/tools/screenshot_scripts"; OUT = R + "/08_report_screens"
TECH = R + "/given_by_prof/SCN6M_DEEP.09.tech27"
from PIL import Image
def magic(d, cell, out, w=1600):
    dd = R + "/" + d; t = os.path.relpath(TECH, dd); o = OUT + "/" + out; os.makedirs(os.path.dirname(o), exist_ok=True)
    tmp = "/tmp/plt_%s" % cell
    for f in (tmp + ".pnm", tmp + ".pnm.pnm"):
        if os.path.exists(f): os.remove(f)
    env = dict(os.environ, CELL=cell, OUT=tmp + ".pnm", PW=str(w))
    subprocess.run(["timeout", "300", "magic", "-d", "XR", "-noconsole", "-T", t, AG + "/plot_magic.tcl"], cwd=dd, env=env,
                   stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    f = tmp + ".pnm.pnm" if os.path.exists(tmp + ".pnm.pnm") else tmp + ".pnm"
    try:
        im = Image.open(f); im.save(o); print("MAGIC", cell, im.size, "->", out)
    except Exception as e: print("MAGICFAIL", cell, e)
def spice(loads, cmd, out, extra=""):
    o = OUT + "/" + out; os.makedirs(os.path.dirname(o), exist_ok=True)
    lines = ["* hardcopy for report", ".control"]
    for l in loads: lines.append("load '%s'" % (R + "/" + l))
    lines += ["set hcopydevtype=svg", "set color0=white", "set color1=black", "set color2=blue", "set color3=red",
              "set color4=green", "set color5=magenta", "set color6=darkorange", "set color7=darkcyan", "set color8=brown", "set color9=purple", "set color10=olive", "set color11=navy", "set color12=gray", "set color13=crimson", "set color14=teal", "set color15=black", extra,
              "hardcopy '/tmp/hc.svg' " + qfix(cmd, out), "quit", ".endc", ".end"]
    open("/tmp/hc.cir", "w").write("\n".join(lines) + "\n")
    if os.path.exists("/tmp/hc.svg"): os.remove("/tmp/hc.svg")
    r = subprocess.run(["ngspice", "-b", "/tmp/hc.cir"], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if os.path.exists("/tmp/hc.svg"):
        open(o, "w").write(open("/tmp/hc.svg").read()); print("SPICE ->", out)
    else: print("SPICEFAIL", out, r.stdout[-600:])

QMAP = [("spice_prelayout/07_", "Q4"), ("spice_prelayout/08_", "Q6"), ("spice_prelayout/", "Q3"),
        ("spice_postlayout/05_", "Q8"), ("spice_postlayout/06_", "Q9"), ("spice_postlayout/07_", "Q9"), ("part1/spice_postlayout/", "Q5"),
        ("spice_blocks/", "Q5"), ("spice_rca_baseline/", "extra-RCA"), ("part2/", "PartII-Q3-Q4")]
def qfix(cmd, out):
    q = next((t for k, t in QMAP if k in out), "")
    return cmd.replace("title 'Bhargav 2025102032 - ", "title 'Bhargav-2025102032-%s: " % q)
T = "Bhargav 2025102032 - "
what = sys.argv[1] if len(sys.argv) > 1 else "all"
if what in ("all", "magic"):
    C = "05_magic/cells"
    for d, c, o, w in [(C+"/inv/run1_draw/magic","inv","01_inv",1200),(C+"/nand2/run1_draw/magic","nand2","02_nand2",1200),
        (C+"/nor2/run1_draw/magic","nor2","03_nor2",1200),(C+"/aoi21/run3_pm12c/magic","aoi21","04_aoi21_pm12c",1400),
        (C+"/oai21/run3_pm12c/magic","oai21","05_oai21_pm12c",1400),(C+"/tspc11/run2_draw/magic","tspc11","06_tspc11",1800),
        (C+"/tspc11/run2_draw/magic","tspc9","06b_tspc9",1600),("05_magic/step5g_cla4/run2/magic","cla4_top","07_cla4_top",3000),
        ("05_magic/step5i_blocks/run1/magic","pg_top","08_block_pg",3000),("05_magic/step5i_blocks/run1/magic","carry_top","09_block_carry",3000),
        ("05_magic/step5i_blocks/run1/magic","sum_top","10_block_sum",3000)]:
        magic(d, c, "part1/magic_render/%s_magic_plot.png" % o, w)
    for c, o in [("simd8_top","01_simd8_top"),("base8_top","02_base8_top"),("carry_gate","03_carry_gate")]:
        magic("05_magic/step5h_simd8/run2/magic", c, "part2/magic_render/%s_magic_plot.png" % o, 3600 if c != "carry_gate" else 1400)
if what in ("all", "spice"):
    S4 = "04_spice"; P = "part1/spice_prelayout/"
    spice([S4+"/inverter/inverter_tb.raw"], "v(in) v(out) xlimit 0.8n 3.8n title '%sINV FO1 pre-layout'" % T, P+"01_inv_fo1.svg")
    spice([S4+"/inverter/fo4_tb.raw"], "v(a2) v(y) title '%sINV FO4 pre-layout (a2 -> y)'" % T, P+"02_inv_fo4.svg")
    for g, ins in [("nand2","a b"),("nor2","a b"),("aoi21","a b c"),("oai21","a b c")]:
        sub = "gates/%s/%s_tb.raw" % (g, g); n = ins.split(); k = len(n)
        expr = " ".join("v(%s)+%d" % (x, 2*(k-i)) for i, x in enumerate(n)) + " v(y)"
        spice([S4+"/"+sub], "%s title '%s%s pre-layout truth table (inputs offset by 2 V)'" % (expr, T, g.upper()), P+"03_%s_tt.svg" % g)
    for g in ("xor2","xnor2"):
        spice([S4+"/gates/%s/%s_tb.raw" % (g,g)], "v(a)+4 v(b)+2 v(y) title '%s%s pre-layout (inputs offset by 2 V)'" % (T, g.upper()), P+"04_%s_tt.svg" % g)
    spice([S4+"/gates/xor2/xor2_simsw_tb.raw"], "v(a)+4 v(b)+2 v(y) title '%sXOR2 simultaneous input switching'" % T, P+"05_xor2_simsw.svg")
    spice([S4+"/flipflop/tspc/tspc_func_tb.raw"], "v(clk)+4 v(d)+2 v(q) title '%sTSPC11 functional (clk +4 V, d +2 V)'" % T, P+"06_tspc_func.svg")
    spice([S4+"/flipflop/tspc/tspc_tcq_tb.raw"], "v(clk) v(d) v(q) title '%sTSPC11 clk-to-Q' " % T, P+"07_tspc_tcq.svg")
    PL = "part1/spice_postlayout/"; CE = "05_magic/cells"
    spice([S4+"/inverter/inverter_tb.raw", CE+"/inv/run1_draw/sim/d_post_pex/inverter_tb.raw"],
          "tran1.v(in) tran1.v(out) tran2.v(out) xlimit 0.9n 1.6n title '%sINV FO1 pre (tran1) vs post-layout (tran2)'" % T, PL+"01_inv_pre_vs_post.svg")
    for g, s in [("nand2","run1_draw"),("nor2","run1_draw"),("aoi21","run3_pm12c"),("oai21","run3_pm12c")]:
        spice([CE+"/%s/%s/sim/a_pre_4%s/%s_tb.raw" % (g, s, "b" if g in ("nand2","nor2") else "c", g), CE+"/%s/%s/sim/d_post_pex/%s_tb.raw" % (g, s, g)],
              "tran1.v(y) tran2.v(y) title '%s%s output: pre (tran1) vs post-layout (tran2)'" % (T, g.upper()), PL+"02_%s_pre_vs_post.svg" % g)
    TS = CE+"/tspc11/run2_draw/sim/"
    spice([TS+"a_pre_4e/tcq/tspc_tcq_tb.raw", TS+"f_post_rc/tcq/tspc_tcq_tb.raw"],
          "tran1.v(clk) tran1.v(q) tran2.v(q) title '%sTSPC11 clk-to-Q: pre (tran1) vs post-layout RC (tran2)'" % T, PL+"03_tspc_tcq_pre_vs_post.svg")
    spice([TS+"f_post_rc/func/tspc_func_tb.raw"], "v(clk)+4 v(d)+2 v(q) title '%sTSPC11 post-layout RC functional'" % T, PL+"04_tspc_func_post.svg")
    G = "05_magic/step5g_cla4/run2/sim/post/cla4_func_c0_tb.raw"
    spice([G], "v(clk)+12 v(q0)+10 v(q1)+8 v(q2)+6 v(q3)+4 v(qc)+2 v(xdut.c4) xlimit 0 20n title '%sCLA4 post-layout functional, first 20 ns (offset 2 V each)'" % T, PL+"05_cla4_post_func.svg")
    spice(["06_rca_baseline/rca4_func_c0_tb.raw"], "v(clk)+12 v(q0)+10 v(q1)+8 v(q2)+6 v(q3)+4 v(qc)+2 v(xdut.c4) xlimit 0 20n title '%sRCA4 baseline schematic functional, first 20 ns'" % T, "part1/spice_rca_baseline/01_rca4_func.svg")

if what in ("all", "more"):
    def spl(loads, cmd, out): spice(["../../../../tmp/shots/" + l for l in loads], cmd, out)
    spice2 = lambda loads, cmd, out: spice(loads, cmd, out)
    import shutil
    L = lambda n: "/tmp/shots/%s.raw" % n
    def sp(loads, cmd, out):
        o = OUT + "/" + out; os.makedirs(os.path.dirname(o), exist_ok=True)
        lines = ["* hardcopy", ".control"] + ["load '%s'" % l for l in loads] + ["set hcopydevtype=svg", "set color0=white", "set color1=black", "set color2=blue", "set color3=red", "set color4=green", "set color5=magenta", "set color6=darkorange", "set color7=darkcyan", "set color8=brown", "set color9=purple", "set color10=olive", "set color11=navy", "set color12=gray", "set color13=crimson", "set color14=teal", "set color15=black", "hardcopy '/tmp/hc.svg' " + qfix(cmd, out), "quit", ".endc", ".end"]
        open("/tmp/hc.cir", "w").write("\n".join(lines) + "\n")
        if os.path.exists("/tmp/hc.svg"): os.remove("/tmp/hc.svg")
        r = subprocess.run(["ngspice", "-b", "/tmp/hc.cir"], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if os.path.exists("/tmp/hc.svg"): shutil.copy("/tmp/hc.svg", o); print("SPICE ->", out)
        else: print("SPICEFAIL", out, r.stdout[-500:])
    PL = "part1/spice_postlayout/"
    sp([L("cla4_pre_scr"), L("cla4_post_scr")], "tran1.v(clk) tran1.v(xdut.qb0) tran1.v(xdut.s2) tran2.v(xdut.qb0) tran2.v(xdut.s2) xlimit 21.9n 23.0n title '%sCLA4 critical path k=5 1101/0001/1 -> 1001/0110/1, b0 -> s2 HL: schematic tran1 vs post-layout tran2'" % T, PL+"06_cla4_critical_pre_vs_post.svg")
    sp([L("cla4_pre_tpd"), L("cla4_post_tpd")], "tran2.v(xdut.qcin) tran2.v(xdut.s0) tran2.v(xdut.s1) tran2.v(xdut.s2) tran2.v(xdut.s3) tran2.v(xdut.c4) tran1.v(xdut.s3) xlimit 9.9n 10.9n title '%sCLA4 handout vector A=1111 B=0000 C0 0->1, post-layout tran2 (tran1.s3 = schematic)'" % T, PL+"07_cla4_handout_vector_post.svg")
    sp([L("cla4_pre_tpd")], "v(clk)+10 v(xdut.qb0)+8 v(xdut.s0)+6 v(xdut.s1)+4 v(xdut.s2)+2 v(xdut.s3) v(xdut.c4) title '%sCLA4 schematic targeted delay vectors V1-V5 (offset 2 V)'" % T, "part1/spice_prelayout/08_cla4_tpd_vectors.svg")
    B = "part1/spice_blocks/"
    for blk, k, sig in [("pg", 437, "v(qa3) v(qb3) v(pb3) v(gb3)"), ("carry", 350, "v(qcin) v(gb1) v(c4)"), ("sum", 154, "v(c2b) v(pb3) v(s2)")]:
        t0, t1 = k - 0.2, k + 0.8
        sig1 = " ".join("tran1." + x for x in sig.split()); sig2 = " ".join("tran2." + x for x in sig.split()[-1:])
        sp([L(blk + "_pre"), L(blk + "_post")], "%s %s xlimit %.1fn %.1fn title '%s%s block worst vector %d: pre tran1 vs post-layout tran2'" % (sig1, sig2, t0, t1, T, blk.upper(), k), B + "%s_worst_pre_vs_post.svg" % blk)
    P2 = "part2/spice_postlayout/"
    for d, nm in [("simd8", "SIMD8 (mode 0)"), ("base8", "baseline 8-bit")]:
        sig = "v(clk)+20 v(xdut.qcin0)+18 " + " ".join("v(s%d)+%d" % (i, 2 * (8 - i)) for i in range(8)) + " v(co)"
        sp([L(d + "_post_wave")], "%s title '%s%s post-layout, handout vector A=FF B=00 Cin 0-1-0 (offset 2 V)'" % (sig, T, nm), P2 + "%s_handout_wave.svg" % d)
print("RENDER DONE")
