* simd8_lib.sp - Part II (Step 4G) schematic netlists of the SIMD-reconfigurable 8-bit adder and the
* baseline direct 8-bit adder (Bhargav Sai N, 2025102032).
* Built ONLY from the Step 4F cells (../../cla4/lib/cells_4f.sp, included by the testbench, read in place) and the
* Step 4F CLA4 core topology (../../cla4/lib/cla4_core.sp). Frozen Step 2 decisions kept:
*   gating G-B (dual-rail carry-in, NAND2), registered SIMD_MODE (18 input DFFs), cout0 extra output, no DFF reset,
*   separate baseline core. Verilog equivalent: 02_verilog/rtl/{carry_gate,simd_adder8_core,baseline_adder8_core,
*   simd_adder8_reg}.v.
* G-B (step2_architecture_review.md Sec. 3): the CLA4 block takes BOTH carry rails (cin, cin_b). For CLA0 the
* Cin_bar inverter sits right after the Cin DFF (as in Step 4F). For CLA1:
*   SIMD:     cin1_b = NAND2(cout0, SIMD_MODE_bar), cin1 = INV(cin1_b)      (SIMD_MODE_bar = INV(SIMD_MODE), static)
*   baseline: cin1   = cout0 (wire),               cin1_b = INV(cout0)
* Pin a of every NAND2 is the inner (output-side) input; the late signal cout0 goes on pin a (Step 4D rule D-late).

* ---- CLA4 core with a dual-rail carry-in port: identical to cla4_core (Step 4F) with XCI removed
.subckt cla4_core_dr qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin cinb s0 s1 s2 s3 c4 vdd gnd
XG1 qa0 qb0 gb1 vdd gnd nand2
XP1 qa0 qb0 gb1 pb1 vdd gnd oai21
XG2 qa1 qb1 gb2 vdd gnd nand2
XP2 qa1 qb1 gb2 pb2 vdd gnd oai21
XG3 qa2 qb2 gb3 vdd gnd nand2
XP3 qa2 qb2 gb3 pb3 vdd gnd oai21
XG4 qa3 qb3 gb4 vdd gnd nand2
XP4 qa3 qb3 gb4 pb4 vdd gnd oai21
XG10 pb1 cinb gb1 g10 vdd gnd oai21
XG21 pb2 gb1  gb2 g21 vdd gnd oai21
XP21 pb2 pb1  p21 vdd gnd nor2
XG32 pb3 gb2  gb3 g32 vdd gnd oai21
XP32 pb3 pb2  p32 vdd gnd nor2
XG43 pb4 gb3  gb4 g43 vdd gnd oai21
XP43 pb4 pb3  p43 vdd gnd nor2
XG20 p21 qcin g21 c2b  vdd gnd aoi21
XG30 g10 p32  g32 c3b  vdd gnd aoi21
XG41 g21 p43  g43 g41b vdd gnd aoi21
XP41 p43 p21  p41b vdd gnd nand2
XG40 p41b cinb g41b c4 vdd gnd oai21
XS0 qcin pb1 s0 vdd gnd xnor2c
XS1 g10  pb2 s1 vdd gnd xnor2c
XS2 c2b  pb3 s2 vdd gnd xor2c
XS3 c3b  pb4 s3 vdd gnd xor2c
.ends cla4_core_dr

* ---- carry-gating cell (G-B): cin1b = NAND2(cout0, modeb), modeb = INV(mode). 6 transistors.
.subckt carry_gate mode cout0 cin1b vdd gnd
XIM mode  modeb vdd gnd inv
XNG cout0 modeb cin1b vdd gnd nand2
.ends carry_gate

* ---- SIMD-reconfigurable 8-bit core: CLA0 + carry_gate + CLA1-carry-rail inverter + CLA1
.subckt simd8_core qa0 qa1 qa2 qa3 qa4 qa5 qa6 qa7 qb0 qb1 qb2 qb3 qb4 qb5 qb6 qb7 qcin qmode
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout vdd gnd
XCI0 qcin cinb0 vdd gnd inv
XC0 qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin cinb0 s0 s1 s2 s3 cout0 vdd gnd cla4_core_dr
XGATE qmode cout0 cin1b vdd gnd carry_gate
XCI1 cin1b cin1 vdd gnd inv
XC1 qa4 qa5 qa6 qa7 qb4 qb5 qb6 qb7 cin1 cin1b s4 s5 s6 s7 cout vdd gnd cla4_core_dr
.ends simd8_core

* ---- baseline direct 8-bit core: cout0 wired straight to CLA1's cin; its Cin_bar inverter is the same INV as CLA0's
.subckt base8_core qa0 qa1 qa2 qa3 qa4 qa5 qa6 qa7 qb0 qb1 qb2 qb3 qb4 qb5 qb6 qb7 qcin
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout vdd gnd
XCI0 qcin cinb0 vdd gnd inv
XC0 qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin cinb0 s0 s1 s2 s3 cout0 vdd gnd cla4_core_dr
XCI1 cout0 cin1b vdd gnd inv
XC1 qa4 qa5 qa6 qa7 qb4 qb5 qb6 qb7 cout0 cin1b s4 s5 s6 s7 cout vdd gnd cla4_core_dr
.ends base8_core

* ---- registered SIMD adder (handout Fig. 1(i) style): 18 input tspc11 + core + 10 output tspc11
.subckt simd8_reg a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin mode clk
+ q0 q1 q2 q3 q4 q5 q6 q7 qc0 qc vddi vddc vddo gnd
XRA0 a0 clk qa0 nqa0 vddi gnd tspc11
XRA1 a1 clk qa1 nqa1 vddi gnd tspc11
XRA2 a2 clk qa2 nqa2 vddi gnd tspc11
XRA3 a3 clk qa3 nqa3 vddi gnd tspc11
XRA4 a4 clk qa4 nqa4 vddi gnd tspc11
XRA5 a5 clk qa5 nqa5 vddi gnd tspc11
XRA6 a6 clk qa6 nqa6 vddi gnd tspc11
XRA7 a7 clk qa7 nqa7 vddi gnd tspc11
XRB0 b0 clk qb0 nqb0 vddi gnd tspc11
XRB1 b1 clk qb1 nqb1 vddi gnd tspc11
XRB2 b2 clk qb2 nqb2 vddi gnd tspc11
XRB3 b3 clk qb3 nqb3 vddi gnd tspc11
XRB4 b4 clk qb4 nqb4 vddi gnd tspc11
XRB5 b5 clk qb5 nqb5 vddi gnd tspc11
XRB6 b6 clk qb6 nqb6 vddi gnd tspc11
XRB7 b7 clk qb7 nqb7 vddi gnd tspc11
XRCI cin clk qcin nqcin vddi gnd tspc11
XRM mode clk qmode nqmode vddi gnd tspc11
XCORE qa0 qa1 qa2 qa3 qa4 qa5 qa6 qa7 qb0 qb1 qb2 qb3 qb4 qb5 qb6 qb7 qcin qmode
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout vddc gnd simd8_core
XRS0 s0 clk q0 nq0 vddo gnd tspc11
XRS1 s1 clk q1 nq1 vddo gnd tspc11
XRS2 s2 clk q2 nq2 vddo gnd tspc11
XRS3 s3 clk q3 nq3 vddo gnd tspc11
XRS4 s4 clk q4 nq4 vddo gnd tspc11
XRS5 s5 clk q5 nq5 vddo gnd tspc11
XRS6 s6 clk q6 nq6 vddo gnd tspc11
XRS7 s7 clk q7 nq7 vddo gnd tspc11
XRC0 cout0 clk qc0 nqc0 vddo gnd tspc11
XRCO cout clk qc nqc vddo gnd tspc11
.ends simd8_reg

* ---- registered baseline adder: 17 input tspc11 (no mode register) + core + 10 output tspc11
.subckt base8_reg a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin clk
+ q0 q1 q2 q3 q4 q5 q6 q7 qc0 qc vddi vddc vddo gnd
XRA0 a0 clk qa0 nqa0 vddi gnd tspc11
XRA1 a1 clk qa1 nqa1 vddi gnd tspc11
XRA2 a2 clk qa2 nqa2 vddi gnd tspc11
XRA3 a3 clk qa3 nqa3 vddi gnd tspc11
XRA4 a4 clk qa4 nqa4 vddi gnd tspc11
XRA5 a5 clk qa5 nqa5 vddi gnd tspc11
XRA6 a6 clk qa6 nqa6 vddi gnd tspc11
XRA7 a7 clk qa7 nqa7 vddi gnd tspc11
XRB0 b0 clk qb0 nqb0 vddi gnd tspc11
XRB1 b1 clk qb1 nqb1 vddi gnd tspc11
XRB2 b2 clk qb2 nqb2 vddi gnd tspc11
XRB3 b3 clk qb3 nqb3 vddi gnd tspc11
XRB4 b4 clk qb4 nqb4 vddi gnd tspc11
XRB5 b5 clk qb5 nqb5 vddi gnd tspc11
XRB6 b6 clk qb6 nqb6 vddi gnd tspc11
XRB7 b7 clk qb7 nqb7 vddi gnd tspc11
XRCI cin clk qcin nqcin vddi gnd tspc11
XCORE qa0 qa1 qa2 qa3 qa4 qa5 qa6 qa7 qb0 qb1 qb2 qb3 qb4 qb5 qb6 qb7 qcin
+ s0 s1 s2 s3 s4 s5 s6 s7 cout0 cout vddc gnd base8_core
XRS0 s0 clk q0 nq0 vddo gnd tspc11
XRS1 s1 clk q1 nq1 vddo gnd tspc11
XRS2 s2 clk q2 nq2 vddo gnd tspc11
XRS3 s3 clk q3 nq3 vddo gnd tspc11
XRS4 s4 clk q4 nq4 vddo gnd tspc11
XRS5 s5 clk q5 nq5 vddo gnd tspc11
XRS6 s6 clk q6 nq6 vddo gnd tspc11
XRS7 s7 clk q7 nq7 vddo gnd tspc11
XRC0 cout0 clk qc0 nqc0 vddo gnd tspc11
XRCO cout clk qc nqc vddo gnd tspc11
.ends base8_reg
