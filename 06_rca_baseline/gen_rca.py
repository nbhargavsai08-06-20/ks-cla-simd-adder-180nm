"""gen_rca.py - 4-bit RIPPLE-CARRY baseline for the mid-eval speed comparison (Bhargav Sai N, 2025102032).
Writes lib/rca4_core.sp, lib/rca4_reg.sp and testbenches that are IDENTICAL to the Step 4F
Kogge-Stone ones (same generator gen4f.py, same TSPC11 registers, same 20/10 lambda loads,
same vectors, clock, ramps, checks). Only the combinational core is different.
The Step 4F files are only READ (imported / .include'd in place); nothing in 04_spice is written.
Run from 06_rca_baseline:  python3 gen_rca.py <mode> [args]   (modes as gen4f.py, plus 'kscheck')
"""
import sys, os, importlib.util
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("gen4f", os.path.join(HERE, "..", "04_spice", "cla4", "gen4f.py"))
g = importlib.util.module_from_spec(spec); spec.loader.exec_module(g)   # __main__ blocks do not run

RCA_CORE = """* rca4_core.sp - 4-bit static-CMOS RIPPLE-CARRY core, baseline for the Kogge-Stone comparison
* (Bhargav Sai N, 2025102032). Same cells and sizes as Step 4F (cells_4f.sp), same port list as cla4_core.
* Carry chain of inverting gates with alternating polarity [B1, Sec. 11.2.2.1]:
*   c1  = OAI21(c0_bar, p0_bar; g0_bar)      (true)
*   c2b = AOI21(c1, p1; g1)                    (complement)
*   c3  = OAI21(c2b, p2_bar; g2_bar)           (true)
*   c4b = AOI21(c3, p3; g3), c4 = INV(c4b)     (complement, then true)
* The AOI21 stages need true p, g of bits 1 and 3: one INV each (off the carry path).
* The late-arriving carry is on pin a (inner transistor of the series stack), as in Step 4F.
.subckt rca4_core qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin s0 s1 s2 s3 c4 vdd gnd
* ---- L0: identical to cla4_core (shared NAND2 g_bar + OAI21 XNOR p_bar)
XG1 qa0 qb0 gb1 vdd gnd nand2
XP1 qa0 qb0 gb1 pb1 vdd gnd oai21
XG2 qa1 qb1 gb2 vdd gnd nand2
XP2 qa1 qb1 gb2 pb2 vdd gnd oai21
XG3 qa2 qb2 gb3 vdd gnd nand2
XP3 qa2 qb2 gb3 pb3 vdd gnd oai21
XG4 qa3 qb3 gb4 vdd gnd nand2
XP4 qa3 qb3 gb4 pb4 vdd gnd oai21
XCI qcin cinb vdd gnd inv
* ---- true p, g for bits 1 and 3 (inputs of the AOI21 stages)
XIP2 pb2 p2t vdd gnd inv
XIG2 gb2 g2t vdd gnd inv
XIP4 pb4 p4t vdd gnd inv
XIG4 gb4 g4t vdd gnd inv
* ---- ripple carry chain
XC1 cinb pb1 gb1 c1  vdd gnd oai21
XC2 c1   p2t g2t c2b vdd gnd aoi21
XC3 c2b  pb3 gb3 c3  vdd gnd oai21
XC4 c3   p4t g4t c4b vdd gnd aoi21
XCO c4b c4 vdd gnd inv
* ---- sums (late carry on pin a, p_bar on pin b), polarity as in cla4_core
XS0 qcin pb1 s0 vdd gnd xnor2c
XS1 c1   pb2 s1 vdd gnd xnor2c
XS2 c2b  pb3 s2 vdd gnd xor2c
XS3 c3   pb4 s3 vdd gnd xnor2c
.ends rca4_core
"""
RCA_REG = g.REG.replace("cla4_core", "rca4_core").replace("cla4_reg", "rca4_reg") \
    .replace("Step 4F registered 4-bit CLA", "registered 4-bit RIPPLE-CARRY baseline").replace("cla4_reg.sp", "rca4_reg.sp")

KS = len(sys.argv) > 1 and sys.argv[1] == "kscheck"
if KS:   # Kogge-Stone re-run on THIS simulator, to show the two adders are compared like for like
    g.HDR = g.HDR.replace(".include ../../given_by_prof/TSMC_180nm.txt", ".include ../../given_by_prof/TSMC_180nm.txt") \
        .replace("lib/", "../../04_spice/cla4/lib/")
else:
    g.HDR = (g.HDR.replace(".include ../../given_by_prof/TSMC_180nm.txt", ".include ../given_by_prof/TSMC_180nm.txt")
             .replace(".include lib/cells_4f.sp", ".include ../04_spice/cla4/lib/cells_4f.sp")
             .replace("lib/cla4_core.sp", "lib/rca4_core.sp").replace("lib/cla4_reg.sp", "lib/rca4_reg.sp"))
_write = g.write
def write(fn, txt):
    if KS:
        os.makedirs("ks_check", exist_ok=True)
        _write(os.path.join("ks_check", fn), txt); return
    if fn.startswith("lib/"): return
    txt = (txt.replace("cla4_reg", "rca4_reg").replace("cla4_core", "rca4_core")
              .replace("v(xdut.xcore.g10)", "v(xdut.xcore.c1)").replace("v(xdut.xcore.c3b)", "v(xdut.xcore.c3)")
              .replace("Step 4F", "RCA baseline").replace("Step4F", "RCAbase").replace("cla4_", "rca4_"))
    _write(fn.replace("cla4_", "rca4_"), txt)
g.write = write

if __name__ == "__main__":
    mode = sys.argv[1]
    os.makedirs("lib", exist_ok=True)
    if mode == "lib":
        _write("lib/rca4_core.sp", RCA_CORE); _write("lib/rca4_reg.sp", RCA_REG); sys.exit()
    if mode == "kscheck":
        seq, info = g.seq_targets()
        g.reg_tb("tpd", seq, 4e-9, 1e-12, "Kogge-Stone tpd re-run (V1-V5) for the RCA comparison"); sys.exit()
    # re-dispatch: run the unchanged gen4f.py mode code, with only write() and HDR swapped in
    src = open(spec.origin).read()
    w0 = 'def write(fn, txt):\n    open(fn, "w").write(txt); print("wrote", fn)'
    assert w0 in src and src.count('.temp 27\n"""') == 1
    src = src.replace(w0, "def write(fn, txt):\n    __W(fn, txt)").replace('.temp 27\n"""', '.temp 27\n"""\nHDR = __HDR', 1)
    exec(compile(src, spec.origin, "exec"), {"__name__": "__main__", "__W": write, "__HDR": g.HDR})
