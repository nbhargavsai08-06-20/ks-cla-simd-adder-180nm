* l0_shared_tb.sp  --  Step 4D: L0 XNOR sharing the existing g_bar NAND2, and realistic L0 load
* Bhargav Sai N, 2025102032
*
* Technology : TSMC 180 nm BSIM3v3.2 (LEVEL 8), models CMOSN / CMOSP, used in place.
*              Run from 04_spice/gates/xnor2/, the include ../../../given_by_prof/TSMC_180nm.txt
*              resolves to C:\Sem 3\vlsi_pro\given_by_prof\TSMC_180nm.txt
*              (= "/mnt/c/Sem 3/vlsi_pro/given_by_prof/TSMC_180nm.txt" in WSL). The MAGIC tech file
*              SCN6M_DEEP.09.tech27 is NOT an NGSPICE model and is not included.
* Supply     : VDD = 1.8 V, TEMP = TNOM = 27 C (NGSPICE default), as Steps 4A-4C.
* lambda     : 0.09 um, all L = 2 lambda = 0.18 um.
* Topology   : T2 of 04_spice/docs/step4d_xor_xnor_proposal.md (approved), W&H Fig. 11.59(b)
*              without its output inverter [B1]. Sizes exactly as proposal Sec. 3.3 / 4.3.
* Diffusion  : Run 1 ldiff = 0 (no junction cap, primary). Run 2 ldiff = 5 lambda,
*              AS=AD=W*5 lambda, PS=PD=2W+10 lambda (W&H Fig. 8.10) = ESTIMATED diffusion
*              sensitivity, NOT MAGIC-extracted parasitics.
* Circuits   : all five share the same a, b sources; each has its own gate supply so its
*              power is measured separately; every load gate and load inverter is on VDDL.
*   C0 STANDALONE : xnor2c (own NAND2) -> pb0, FO1.  Repeat of xnor2_tb, reference.
*   C1 SHARE_FO1  : NAND2(a,b) = gb1 drives the existing L1 OAI21 C pin AND the L0 OAI21 C pin;
*                   pb1 = OAI21(a, b; gb1) -> FO1.  No duplicated NAND2.  (proposal Sec. 3.4)
*   C2 SHARE_REAL : as C1, but pb2 drives the realistic L0 load of the approved proposal
*                   (Sec. 7 D5 / polarity-plan row 2), i.e. bit 1 (p_bar1):
*                     L1 OAI21 G1:0 = OAI21(A=Cin_bar, B=pb2; C=gb2)   (same cell as C1's L1 load)
*                     L1 NOR2  P2:1 = NOR2(A=p_bar2, B=pb2)
*                     sum s0 XNOR2 (T2) = xnor2c(A=Cin, B=pb2): its NAND2 B pin + OAI21 B pin
*                   static ties: Cin = 1 (Cin_bar = 0), p_bar2 = 0, so every load gate output follows pb2/gb2.
*                   Each load gate output drives one reference inverter (FO1).
*   C3 NAND_ONLY  : NAND2(a,b) = gb3 driving only the L1 OAI21 C pin (g_bar fanout 1, no XNOR sharing):
*                   baseline for the cost of sharing on g_bar.
*   C4 BIT2_FULL  : SUPPLEMENTARY (not in the proposal): the full bit-2 load from the Step 2 polarity table,
*                   g_bar2 -> G2:1 C pin + G3:2 parallel pin + L0 OAI21 C pin;
*                   p_bar2 -> G2:1 parallel pin + NOR2 P2:1 + NOR2 P3:2 + sum s1 XNOR2 (NAND2 + OAI21 B pins).
* Inputs     : ideal PWL, 50 ps edges. 14 ns pattern (1 edge/ns), repeated 3x, cycles start at 1, 15, 29 ns.
*                 edge k   :   1    2    3    4    5    6    7    8    9   10   11   12   13   14
*                 AB after :  10   11   01   00   01   11   10   00   11   00   01   10   01   00
*              edges 1-8 = the 8 single-input transitions; edges 9, 10, 12, 13 = simultaneous A/B switching.
*              Measurements: cycle 2 (15-29 ns). Power: cycles 2-3 (15-43 ns).
* Run        : ngspice -b l0_shared_tb.sp -o logs/l0_shared_tb.log   (from 04_spice/gates/xnor2)

.include ../../../given_by_prof/TSMC_180nm.txt

.param lambda=0.09u
.param lch={2*lambda}
.param supply=1.8
.param ldiff=0

* MOSFET wrappers: add AD/AS/PD/PS from ldiff (all zero when ldiff = 0), same as Steps 4B/4C
.subckt nfet d g s b W=1u
MN d g s b CMOSN W={W} L={lch} AD={W*ldiff} AS={W*ldiff} PD={(ldiff>0)*2*(W+ldiff)} PS={(ldiff>0)*2*(W+ldiff)}
.ends nfet
.subckt pfet d g s b W=1u
MP d g s b CMOSP W={W} L={lch} AD={W*ldiff} AS={W*ldiff} PD={(ldiff>0)*2*(W+ldiff)} PS={(ldiff>0)*2*(W+ldiff)}
.ends pfet

* reference inverter (Step 4A unit inverter, Wn/Wp = 10/20 lambda), used only as a load
.subckt inv in out vdd gnd
XP out in vdd vdd pfet W={20*lambda}
XN out in gnd gnd nfet W={10*lambda}
.ends inv

* XNOR2 (T2) = OAI21(A, B; C = x), x = NAND2(A, B)   -- proposal Sec. 3.3
* proposal device name -> instance:  MNX1->XNX1  MNX2->XNX2  MPX1->XPX1  MPX2->XPX2
*                                    MNC->XNC  MNA->XNA  MNB->XNB  MPA->XPA  MPB->XPB  MPC->XPC
.subckt xnor2c a b y vdd gnd
* internal NAND2 (Step 4B cell): series NMOS 20 lambda (A inner, next to x), parallel PMOS 20 lambda
XNX1 x  a n0  gnd nfet W={20*lambda}
XNX2 n0 b gnd gnd nfet W={20*lambda}
XPX1 x  a vdd vdd pfet W={20*lambda}
XPX2 x  b vdd vdd pfet W={20*lambda}
* OAI21 (Step 4C cell): pull-down MNC (gate x, next to Y) in series with MNA || MNB
XNC  y  x n1  gnd nfet W={20*lambda}
XNA  n1 a gnd gnd nfet W={20*lambda}
XNB  n1 b gnd gnd nfet W={20*lambda}
* pull-up: MPA (inner, next to Y) series MPB (outer, at VDD) 40 lambda, parallel MPC (gate x) 20 lambda
XPA  y  a p1  vdd pfet W={40*lambda}
XPB  p1 b vdd vdd pfet W={40*lambda}
XPC  y  x vdd vdd pfet W={20*lambda}
.ends xnor2c

* ---- Step 4B / 4C cells used for the L0 experiment and its load (sizes unchanged) ----
.subckt nand2 a b y vdd gnd
XN1 y  a n0  gnd nfet W={20*lambda}
XN2 n0 b gnd gnd nfet W={20*lambda}
XP1 y  a vdd vdd pfet W={20*lambda}
XP2 y  b vdd vdd pfet W={20*lambda}
.ends nand2
.subckt nor2 a b y vdd gnd
XN1 y  a gnd gnd nfet W={10*lambda}
XN2 y  b gnd gnd nfet W={10*lambda}
XP1 y  a q0  vdd pfet W={40*lambda}
XP2 q0 b vdd vdd pfet W={40*lambda}
.ends nor2
* OAI21(A, B; C) = not((A + B) . C), Step 4C cell
.subckt oai21 a b c y vdd gnd
XNC y  c n1  gnd nfet W={20*lambda}
XNA n1 a gnd gnd nfet W={20*lambda}
XNB n1 b gnd gnd nfet W={20*lambda}
XPA y  a p1  vdd pfet W={40*lambda}
XPB p1 b vdd vdd pfet W={40*lambda}
XPC y  c vdd vdd pfet W={20*lambda}
.ends oai21

VDD0 vdd0 0 {supply}
VDD1 vdd1 0 {supply}
VDD2 vdd2 0 {supply}
VDD3 vdd3 0 {supply}
VDD4 vdd4 0 {supply}
VDDL vddl 0 {supply}
VLO lo 0 0
VHI hi 0 {supply}
VA a 0 PWL(
+ 0.000n 0 1.000n 0 1.050n {supply} 3.000n {supply}
+ 3.050n 0 6.000n 0 6.050n {supply} 8.000n {supply}
+ 8.050n 0 9.000n 0 9.050n {supply} 10.000n {supply}
+ 10.050n 0 12.000n 0 12.050n {supply} 13.000n {supply}
+ 13.050n 0 15.000n 0 15.050n {supply} 17.000n {supply}
+ 17.050n 0 20.000n 0 20.050n {supply} 22.000n {supply}
+ 22.050n 0 23.000n 0 23.050n {supply} 24.000n {supply}
+ 24.050n 0 26.000n 0 26.050n {supply} 27.000n {supply}
+ 27.050n 0 29.000n 0 29.050n {supply} 31.000n {supply}
+ 31.050n 0 34.000n 0 34.050n {supply} 36.000n {supply}
+ 36.050n 0 37.000n 0 37.050n {supply} 38.000n {supply}
+ 38.050n 0 40.000n 0 40.050n {supply} 41.000n {supply}
+ 41.050n 0 43.000n 0 )
VB b 0 PWL(
+ 0.000n 0 2.000n 0 2.050n {supply} 4.000n {supply}
+ 4.050n 0 5.000n 0 5.050n {supply} 7.000n {supply}
+ 7.050n 0 9.000n 0 9.050n {supply} 10.000n {supply}
+ 10.050n 0 11.000n 0 11.050n {supply} 12.000n {supply}
+ 12.050n 0 13.000n 0 13.050n {supply} 14.000n {supply}
+ 14.050n 0 16.000n 0 16.050n {supply} 18.000n {supply}
+ 18.050n 0 19.000n 0 19.050n {supply} 21.000n {supply}
+ 21.050n 0 23.000n 0 23.050n {supply} 24.000n {supply}
+ 24.050n 0 25.000n 0 25.050n {supply} 26.000n {supply}
+ 26.050n 0 27.000n 0 27.050n {supply} 28.000n {supply}
+ 28.050n 0 30.000n 0 30.050n {supply} 32.000n {supply}
+ 32.050n 0 33.000n 0 33.050n {supply} 35.000n {supply}
+ 35.050n 0 37.000n 0 37.050n {supply} 38.000n {supply}
+ 38.050n 0 39.000n 0 39.050n {supply} 40.000n {supply}
+ 40.050n 0 41.000n 0 41.050n {supply} 42.000n {supply}
+ 42.050n 0 43.000n 0 )

* C0 STANDALONE
XS0  a b pb0 vdd0 0 xnor2c
XF0  pb0 f0 vddl 0 inv

* C1 SHARE_FO1: L0 pair on VDD1
XN1  a b gb1 vdd1 0 nand2
XO1  a b gb1 pb1 vdd1 0 oai21
XF1  pb1 f1 vddl 0 inv
* existing L1 OAI21 load on gb1 (C pin); its A/B pins tied static (p_bar not modelled in C1)
XL1  lo lo gb1 g1o vddl 0 oai21
XF1g g1o f1g vddl 0 inv

* C2 SHARE_REAL: L0 pair on VDD2
XN2  a b gb2 vdd2 0 nand2
XO2  a b gb2 pb2 vdd2 0 oai21
* L1 G1:0 = OAI21(A = Cin_bar = 0, B = pb2; C = gb2)
XL2G lo pb2 gb2 g10 vddl 0 oai21
XF2g g10 f2g vddl 0 inv
* L1 P2:1 = NOR2(A = p_bar2 = 0, B = pb2)
XL2P lo pb2 p21 vddl 0 nor2
XF2p p21 f2p vddl 0 inv
* sum s0 = XNOR2(A = Cin = 1, B = pb2)
XL2S hi pb2 s0 vddl 0 xnor2c
XF2s s0 f2s vddl 0 inv

* C3 NAND_ONLY: g_bar fanout 1 baseline on VDD3
XN3  a b gb3 vdd3 0 nand2
XL3  lo lo gb3 g3o vddl 0 oai21
XF3g g3o f3g vddl 0 inv

* C4 BIT2_FULL (supplementary): L0 pair on VDD4
XN4  a b gb4 vdd4 0 nand2
XO4  a b gb4 pb4 vdd4 0 oai21
* G2:1 = OAI21(A = g_bar1 = 0 (tied), B = pb4; C = gb4)
XL4A lo pb4 gb4 g21 vddl 0 oai21
XF4a g21 f4a vddl 0 inv
* G3:2 = OAI21(A = p_bar3 = 0, B = gb4 (g_bar2 on a parallel pin); C = g_bar3 = 1)
XL4B lo gb4 hi g32 vddl 0 oai21
XF4b g32 f4b vddl 0 inv
* P2:1 = NOR2(A = pb4, B = p_bar1 = 0), P3:2 = NOR2(A = p_bar3 = 0, B = pb4)
XL4C pb4 lo p21b vddl 0 nor2
XF4c p21b f4c vddl 0 inv
XL4D lo pb4 p32 vddl 0 nor2
XF4d p32 f4d vddl 0 inv
* sum s1 = XNOR2(A = c1 = 1, B = pb4)
XL4S hi pb4 s1 vddl 0 xnor2c
XF4s s1 f4s vddl 0 inv

.tran 1p 43n

.control
echo "==== RUN 1: ldiff = 0 (primary) ===="
run
set curplottitle="Bhargav-2025102032-Step4D-l0-shared"
echo "---- final values of p_bar and g_bar in every circuit, 0.5-0.9 ns after each edge of cycle 2 ----"
let pass = 1
meas tran v_c0_e1 AVG v(pb0) FROM=15.5n TO=15.9n
meas tran vg_c0_e1 AVG v(xs0.x) FROM=15.5n TO=15.9n
meas tran v_c1_e1 AVG v(pb1) FROM=15.5n TO=15.9n
meas tran vg_c1_e1 AVG v(gb1) FROM=15.5n TO=15.9n
meas tran v_c2_e1 AVG v(pb2) FROM=15.5n TO=15.9n
meas tran vg_c2_e1 AVG v(gb2) FROM=15.5n TO=15.9n
meas tran vg_c3_e1 AVG v(gb3) FROM=15.5n TO=15.9n
meas tran v_c4_e1 AVG v(pb4) FROM=15.5n TO=15.9n
meas tran vg_c4_e1 AVG v(gb4) FROM=15.5n TO=15.9n
meas tran v_c0_e2 AVG v(pb0) FROM=16.5n TO=16.9n
meas tran vg_c0_e2 AVG v(xs0.x) FROM=16.5n TO=16.9n
meas tran v_c1_e2 AVG v(pb1) FROM=16.5n TO=16.9n
meas tran vg_c1_e2 AVG v(gb1) FROM=16.5n TO=16.9n
meas tran v_c2_e2 AVG v(pb2) FROM=16.5n TO=16.9n
meas tran vg_c2_e2 AVG v(gb2) FROM=16.5n TO=16.9n
meas tran vg_c3_e2 AVG v(gb3) FROM=16.5n TO=16.9n
meas tran v_c4_e2 AVG v(pb4) FROM=16.5n TO=16.9n
meas tran vg_c4_e2 AVG v(gb4) FROM=16.5n TO=16.9n
meas tran v_c0_e3 AVG v(pb0) FROM=17.5n TO=17.9n
meas tran vg_c0_e3 AVG v(xs0.x) FROM=17.5n TO=17.9n
meas tran v_c1_e3 AVG v(pb1) FROM=17.5n TO=17.9n
meas tran vg_c1_e3 AVG v(gb1) FROM=17.5n TO=17.9n
meas tran v_c2_e3 AVG v(pb2) FROM=17.5n TO=17.9n
meas tran vg_c2_e3 AVG v(gb2) FROM=17.5n TO=17.9n
meas tran vg_c3_e3 AVG v(gb3) FROM=17.5n TO=17.9n
meas tran v_c4_e3 AVG v(pb4) FROM=17.5n TO=17.9n
meas tran vg_c4_e3 AVG v(gb4) FROM=17.5n TO=17.9n
meas tran v_c0_e4 AVG v(pb0) FROM=18.5n TO=18.9n
meas tran vg_c0_e4 AVG v(xs0.x) FROM=18.5n TO=18.9n
meas tran v_c1_e4 AVG v(pb1) FROM=18.5n TO=18.9n
meas tran vg_c1_e4 AVG v(gb1) FROM=18.5n TO=18.9n
meas tran v_c2_e4 AVG v(pb2) FROM=18.5n TO=18.9n
meas tran vg_c2_e4 AVG v(gb2) FROM=18.5n TO=18.9n
meas tran vg_c3_e4 AVG v(gb3) FROM=18.5n TO=18.9n
meas tran v_c4_e4 AVG v(pb4) FROM=18.5n TO=18.9n
meas tran vg_c4_e4 AVG v(gb4) FROM=18.5n TO=18.9n
meas tran v_c0_e5 AVG v(pb0) FROM=19.5n TO=19.9n
meas tran vg_c0_e5 AVG v(xs0.x) FROM=19.5n TO=19.9n
meas tran v_c1_e5 AVG v(pb1) FROM=19.5n TO=19.9n
meas tran vg_c1_e5 AVG v(gb1) FROM=19.5n TO=19.9n
meas tran v_c2_e5 AVG v(pb2) FROM=19.5n TO=19.9n
meas tran vg_c2_e5 AVG v(gb2) FROM=19.5n TO=19.9n
meas tran vg_c3_e5 AVG v(gb3) FROM=19.5n TO=19.9n
meas tran v_c4_e5 AVG v(pb4) FROM=19.5n TO=19.9n
meas tran vg_c4_e5 AVG v(gb4) FROM=19.5n TO=19.9n
meas tran v_c0_e6 AVG v(pb0) FROM=20.5n TO=20.9n
meas tran vg_c0_e6 AVG v(xs0.x) FROM=20.5n TO=20.9n
meas tran v_c1_e6 AVG v(pb1) FROM=20.5n TO=20.9n
meas tran vg_c1_e6 AVG v(gb1) FROM=20.5n TO=20.9n
meas tran v_c2_e6 AVG v(pb2) FROM=20.5n TO=20.9n
meas tran vg_c2_e6 AVG v(gb2) FROM=20.5n TO=20.9n
meas tran vg_c3_e6 AVG v(gb3) FROM=20.5n TO=20.9n
meas tran v_c4_e6 AVG v(pb4) FROM=20.5n TO=20.9n
meas tran vg_c4_e6 AVG v(gb4) FROM=20.5n TO=20.9n
meas tran v_c0_e7 AVG v(pb0) FROM=21.5n TO=21.9n
meas tran vg_c0_e7 AVG v(xs0.x) FROM=21.5n TO=21.9n
meas tran v_c1_e7 AVG v(pb1) FROM=21.5n TO=21.9n
meas tran vg_c1_e7 AVG v(gb1) FROM=21.5n TO=21.9n
meas tran v_c2_e7 AVG v(pb2) FROM=21.5n TO=21.9n
meas tran vg_c2_e7 AVG v(gb2) FROM=21.5n TO=21.9n
meas tran vg_c3_e7 AVG v(gb3) FROM=21.5n TO=21.9n
meas tran v_c4_e7 AVG v(pb4) FROM=21.5n TO=21.9n
meas tran vg_c4_e7 AVG v(gb4) FROM=21.5n TO=21.9n
meas tran v_c0_e8 AVG v(pb0) FROM=22.5n TO=22.9n
meas tran vg_c0_e8 AVG v(xs0.x) FROM=22.5n TO=22.9n
meas tran v_c1_e8 AVG v(pb1) FROM=22.5n TO=22.9n
meas tran vg_c1_e8 AVG v(gb1) FROM=22.5n TO=22.9n
meas tran v_c2_e8 AVG v(pb2) FROM=22.5n TO=22.9n
meas tran vg_c2_e8 AVG v(gb2) FROM=22.5n TO=22.9n
meas tran vg_c3_e8 AVG v(gb3) FROM=22.5n TO=22.9n
meas tran v_c4_e8 AVG v(pb4) FROM=22.5n TO=22.9n
meas tran vg_c4_e8 AVG v(gb4) FROM=22.5n TO=22.9n
meas tran v_c0_e9 AVG v(pb0) FROM=23.5n TO=23.9n
meas tran vg_c0_e9 AVG v(xs0.x) FROM=23.5n TO=23.9n
meas tran v_c1_e9 AVG v(pb1) FROM=23.5n TO=23.9n
meas tran vg_c1_e9 AVG v(gb1) FROM=23.5n TO=23.9n
meas tran v_c2_e9 AVG v(pb2) FROM=23.5n TO=23.9n
meas tran vg_c2_e9 AVG v(gb2) FROM=23.5n TO=23.9n
meas tran vg_c3_e9 AVG v(gb3) FROM=23.5n TO=23.9n
meas tran v_c4_e9 AVG v(pb4) FROM=23.5n TO=23.9n
meas tran vg_c4_e9 AVG v(gb4) FROM=23.5n TO=23.9n
meas tran v_c0_e10 AVG v(pb0) FROM=24.5n TO=24.9n
meas tran vg_c0_e10 AVG v(xs0.x) FROM=24.5n TO=24.9n
meas tran v_c1_e10 AVG v(pb1) FROM=24.5n TO=24.9n
meas tran vg_c1_e10 AVG v(gb1) FROM=24.5n TO=24.9n
meas tran v_c2_e10 AVG v(pb2) FROM=24.5n TO=24.9n
meas tran vg_c2_e10 AVG v(gb2) FROM=24.5n TO=24.9n
meas tran vg_c3_e10 AVG v(gb3) FROM=24.5n TO=24.9n
meas tran v_c4_e10 AVG v(pb4) FROM=24.5n TO=24.9n
meas tran vg_c4_e10 AVG v(gb4) FROM=24.5n TO=24.9n
meas tran v_c0_e11 AVG v(pb0) FROM=25.5n TO=25.9n
meas tran vg_c0_e11 AVG v(xs0.x) FROM=25.5n TO=25.9n
meas tran v_c1_e11 AVG v(pb1) FROM=25.5n TO=25.9n
meas tran vg_c1_e11 AVG v(gb1) FROM=25.5n TO=25.9n
meas tran v_c2_e11 AVG v(pb2) FROM=25.5n TO=25.9n
meas tran vg_c2_e11 AVG v(gb2) FROM=25.5n TO=25.9n
meas tran vg_c3_e11 AVG v(gb3) FROM=25.5n TO=25.9n
meas tran v_c4_e11 AVG v(pb4) FROM=25.5n TO=25.9n
meas tran vg_c4_e11 AVG v(gb4) FROM=25.5n TO=25.9n
meas tran v_c0_e12 AVG v(pb0) FROM=26.5n TO=26.9n
meas tran vg_c0_e12 AVG v(xs0.x) FROM=26.5n TO=26.9n
meas tran v_c1_e12 AVG v(pb1) FROM=26.5n TO=26.9n
meas tran vg_c1_e12 AVG v(gb1) FROM=26.5n TO=26.9n
meas tran v_c2_e12 AVG v(pb2) FROM=26.5n TO=26.9n
meas tran vg_c2_e12 AVG v(gb2) FROM=26.5n TO=26.9n
meas tran vg_c3_e12 AVG v(gb3) FROM=26.5n TO=26.9n
meas tran v_c4_e12 AVG v(pb4) FROM=26.5n TO=26.9n
meas tran vg_c4_e12 AVG v(gb4) FROM=26.5n TO=26.9n
meas tran v_c0_e13 AVG v(pb0) FROM=27.5n TO=27.9n
meas tran vg_c0_e13 AVG v(xs0.x) FROM=27.5n TO=27.9n
meas tran v_c1_e13 AVG v(pb1) FROM=27.5n TO=27.9n
meas tran vg_c1_e13 AVG v(gb1) FROM=27.5n TO=27.9n
meas tran v_c2_e13 AVG v(pb2) FROM=27.5n TO=27.9n
meas tran vg_c2_e13 AVG v(gb2) FROM=27.5n TO=27.9n
meas tran vg_c3_e13 AVG v(gb3) FROM=27.5n TO=27.9n
meas tran v_c4_e13 AVG v(pb4) FROM=27.5n TO=27.9n
meas tran vg_c4_e13 AVG v(gb4) FROM=27.5n TO=27.9n
meas tran v_c0_e14 AVG v(pb0) FROM=28.5n TO=28.9n
meas tran vg_c0_e14 AVG v(xs0.x) FROM=28.5n TO=28.9n
meas tran v_c1_e14 AVG v(pb1) FROM=28.5n TO=28.9n
meas tran vg_c1_e14 AVG v(gb1) FROM=28.5n TO=28.9n
meas tran v_c2_e14 AVG v(pb2) FROM=28.5n TO=28.9n
meas tran vg_c2_e14 AVG v(gb2) FROM=28.5n TO=28.9n
meas tran vg_c3_e14 AVG v(gb3) FROM=28.5n TO=28.9n
meas tran v_c4_e14 AVG v(pb4) FROM=28.5n TO=28.9n
meas tran vg_c4_e14 AVG v(gb4) FROM=28.5n TO=28.9n
if v_c0_e1 < 0.18
  echo "C0 edge 1 AB=10 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 1 AB=10 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_c0_e1 > 1.62
  echo "C0 edge 1 AB=10 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 1 AB=10 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e1 < 0.18
  echo "C1 edge 1 AB=10 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 1 AB=10 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_c1_e1 > 1.62
  echo "C1 edge 1 AB=10 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 1 AB=10 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e1 < 0.18
  echo "C2 edge 1 AB=10 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 1 AB=10 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_c2_e1 > 1.62
  echo "C2 edge 1 AB=10 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 1 AB=10 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e1 > 1.62
  echo "C3 edge 1 AB=10 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 1 AB=10 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e1 < 0.18
  echo "C4 edge 1 AB=10 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 1 AB=10 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_c4_e1 > 1.62
  echo "C4 edge 1 AB=10 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 1 AB=10 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e2 > 1.62
  echo "C0 edge 2 AB=11 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 2 AB=11 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_c0_e2 < 0.18
  echo "C0 edge 2 AB=11 gbar: expected xs0.x=0  PASS"
else
  echo "C0 edge 2 AB=11 gbar: expected xs0.x=0  FAIL"
  let pass = 0
end
if v_c1_e2 > 1.62
  echo "C1 edge 2 AB=11 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 2 AB=11 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_c1_e2 < 0.18
  echo "C1 edge 2 AB=11 gbar: expected gb1=0  PASS"
else
  echo "C1 edge 2 AB=11 gbar: expected gb1=0  FAIL"
  let pass = 0
end
if v_c2_e2 > 1.62
  echo "C2 edge 2 AB=11 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 2 AB=11 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_c2_e2 < 0.18
  echo "C2 edge 2 AB=11 gbar: expected gb2=0  PASS"
else
  echo "C2 edge 2 AB=11 gbar: expected gb2=0  FAIL"
  let pass = 0
end
if vg_c3_e2 < 0.18
  echo "C3 edge 2 AB=11 gbar: expected gb3=0  PASS"
else
  echo "C3 edge 2 AB=11 gbar: expected gb3=0  FAIL"
  let pass = 0
end
if v_c4_e2 > 1.62
  echo "C4 edge 2 AB=11 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 2 AB=11 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_c4_e2 < 0.18
  echo "C4 edge 2 AB=11 gbar: expected gb4=0  PASS"
else
  echo "C4 edge 2 AB=11 gbar: expected gb4=0  FAIL"
  let pass = 0
end
if v_c0_e3 < 0.18
  echo "C0 edge 3 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 3 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_c0_e3 > 1.62
  echo "C0 edge 3 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 3 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e3 < 0.18
  echo "C1 edge 3 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 3 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_c1_e3 > 1.62
  echo "C1 edge 3 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 3 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e3 < 0.18
  echo "C2 edge 3 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 3 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_c2_e3 > 1.62
  echo "C2 edge 3 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 3 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e3 > 1.62
  echo "C3 edge 3 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 3 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e3 < 0.18
  echo "C4 edge 3 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 3 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_c4_e3 > 1.62
  echo "C4 edge 3 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 3 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e4 > 1.62
  echo "C0 edge 4 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 4 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_c0_e4 > 1.62
  echo "C0 edge 4 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 4 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e4 > 1.62
  echo "C1 edge 4 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 4 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_c1_e4 > 1.62
  echo "C1 edge 4 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 4 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e4 > 1.62
  echo "C2 edge 4 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 4 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_c2_e4 > 1.62
  echo "C2 edge 4 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 4 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e4 > 1.62
  echo "C3 edge 4 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 4 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e4 > 1.62
  echo "C4 edge 4 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 4 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_c4_e4 > 1.62
  echo "C4 edge 4 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 4 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e5 < 0.18
  echo "C0 edge 5 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 5 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_c0_e5 > 1.62
  echo "C0 edge 5 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 5 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e5 < 0.18
  echo "C1 edge 5 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 5 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_c1_e5 > 1.62
  echo "C1 edge 5 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 5 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e5 < 0.18
  echo "C2 edge 5 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 5 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_c2_e5 > 1.62
  echo "C2 edge 5 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 5 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e5 > 1.62
  echo "C3 edge 5 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 5 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e5 < 0.18
  echo "C4 edge 5 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 5 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_c4_e5 > 1.62
  echo "C4 edge 5 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 5 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e6 > 1.62
  echo "C0 edge 6 AB=11 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 6 AB=11 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_c0_e6 < 0.18
  echo "C0 edge 6 AB=11 gbar: expected xs0.x=0  PASS"
else
  echo "C0 edge 6 AB=11 gbar: expected xs0.x=0  FAIL"
  let pass = 0
end
if v_c1_e6 > 1.62
  echo "C1 edge 6 AB=11 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 6 AB=11 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_c1_e6 < 0.18
  echo "C1 edge 6 AB=11 gbar: expected gb1=0  PASS"
else
  echo "C1 edge 6 AB=11 gbar: expected gb1=0  FAIL"
  let pass = 0
end
if v_c2_e6 > 1.62
  echo "C2 edge 6 AB=11 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 6 AB=11 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_c2_e6 < 0.18
  echo "C2 edge 6 AB=11 gbar: expected gb2=0  PASS"
else
  echo "C2 edge 6 AB=11 gbar: expected gb2=0  FAIL"
  let pass = 0
end
if vg_c3_e6 < 0.18
  echo "C3 edge 6 AB=11 gbar: expected gb3=0  PASS"
else
  echo "C3 edge 6 AB=11 gbar: expected gb3=0  FAIL"
  let pass = 0
end
if v_c4_e6 > 1.62
  echo "C4 edge 6 AB=11 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 6 AB=11 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_c4_e6 < 0.18
  echo "C4 edge 6 AB=11 gbar: expected gb4=0  PASS"
else
  echo "C4 edge 6 AB=11 gbar: expected gb4=0  FAIL"
  let pass = 0
end
if v_c0_e7 < 0.18
  echo "C0 edge 7 AB=10 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 7 AB=10 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_c0_e7 > 1.62
  echo "C0 edge 7 AB=10 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 7 AB=10 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e7 < 0.18
  echo "C1 edge 7 AB=10 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 7 AB=10 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_c1_e7 > 1.62
  echo "C1 edge 7 AB=10 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 7 AB=10 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e7 < 0.18
  echo "C2 edge 7 AB=10 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 7 AB=10 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_c2_e7 > 1.62
  echo "C2 edge 7 AB=10 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 7 AB=10 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e7 > 1.62
  echo "C3 edge 7 AB=10 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 7 AB=10 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e7 < 0.18
  echo "C4 edge 7 AB=10 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 7 AB=10 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_c4_e7 > 1.62
  echo "C4 edge 7 AB=10 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 7 AB=10 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e8 > 1.62
  echo "C0 edge 8 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 8 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_c0_e8 > 1.62
  echo "C0 edge 8 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 8 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e8 > 1.62
  echo "C1 edge 8 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 8 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_c1_e8 > 1.62
  echo "C1 edge 8 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 8 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e8 > 1.62
  echo "C2 edge 8 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 8 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_c2_e8 > 1.62
  echo "C2 edge 8 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 8 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e8 > 1.62
  echo "C3 edge 8 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 8 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e8 > 1.62
  echo "C4 edge 8 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 8 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_c4_e8 > 1.62
  echo "C4 edge 8 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 8 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e9 > 1.62
  echo "C0 edge 9 AB=11 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 9 AB=11 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_c0_e9 < 0.18
  echo "C0 edge 9 AB=11 gbar: expected xs0.x=0  PASS"
else
  echo "C0 edge 9 AB=11 gbar: expected xs0.x=0  FAIL"
  let pass = 0
end
if v_c1_e9 > 1.62
  echo "C1 edge 9 AB=11 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 9 AB=11 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_c1_e9 < 0.18
  echo "C1 edge 9 AB=11 gbar: expected gb1=0  PASS"
else
  echo "C1 edge 9 AB=11 gbar: expected gb1=0  FAIL"
  let pass = 0
end
if v_c2_e9 > 1.62
  echo "C2 edge 9 AB=11 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 9 AB=11 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_c2_e9 < 0.18
  echo "C2 edge 9 AB=11 gbar: expected gb2=0  PASS"
else
  echo "C2 edge 9 AB=11 gbar: expected gb2=0  FAIL"
  let pass = 0
end
if vg_c3_e9 < 0.18
  echo "C3 edge 9 AB=11 gbar: expected gb3=0  PASS"
else
  echo "C3 edge 9 AB=11 gbar: expected gb3=0  FAIL"
  let pass = 0
end
if v_c4_e9 > 1.62
  echo "C4 edge 9 AB=11 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 9 AB=11 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_c4_e9 < 0.18
  echo "C4 edge 9 AB=11 gbar: expected gb4=0  PASS"
else
  echo "C4 edge 9 AB=11 gbar: expected gb4=0  FAIL"
  let pass = 0
end
if v_c0_e10 > 1.62
  echo "C0 edge 10 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 10 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_c0_e10 > 1.62
  echo "C0 edge 10 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 10 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e10 > 1.62
  echo "C1 edge 10 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 10 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_c1_e10 > 1.62
  echo "C1 edge 10 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 10 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e10 > 1.62
  echo "C2 edge 10 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 10 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_c2_e10 > 1.62
  echo "C2 edge 10 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 10 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e10 > 1.62
  echo "C3 edge 10 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 10 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e10 > 1.62
  echo "C4 edge 10 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 10 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_c4_e10 > 1.62
  echo "C4 edge 10 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 10 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e11 < 0.18
  echo "C0 edge 11 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 11 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_c0_e11 > 1.62
  echo "C0 edge 11 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 11 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e11 < 0.18
  echo "C1 edge 11 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 11 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_c1_e11 > 1.62
  echo "C1 edge 11 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 11 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e11 < 0.18
  echo "C2 edge 11 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 11 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_c2_e11 > 1.62
  echo "C2 edge 11 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 11 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e11 > 1.62
  echo "C3 edge 11 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 11 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e11 < 0.18
  echo "C4 edge 11 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 11 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_c4_e11 > 1.62
  echo "C4 edge 11 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 11 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e12 < 0.18
  echo "C0 edge 12 AB=10 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 12 AB=10 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_c0_e12 > 1.62
  echo "C0 edge 12 AB=10 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 12 AB=10 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e12 < 0.18
  echo "C1 edge 12 AB=10 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 12 AB=10 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_c1_e12 > 1.62
  echo "C1 edge 12 AB=10 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 12 AB=10 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e12 < 0.18
  echo "C2 edge 12 AB=10 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 12 AB=10 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_c2_e12 > 1.62
  echo "C2 edge 12 AB=10 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 12 AB=10 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e12 > 1.62
  echo "C3 edge 12 AB=10 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 12 AB=10 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e12 < 0.18
  echo "C4 edge 12 AB=10 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 12 AB=10 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_c4_e12 > 1.62
  echo "C4 edge 12 AB=10 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 12 AB=10 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e13 < 0.18
  echo "C0 edge 13 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 13 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_c0_e13 > 1.62
  echo "C0 edge 13 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 13 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e13 < 0.18
  echo "C1 edge 13 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 13 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_c1_e13 > 1.62
  echo "C1 edge 13 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 13 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e13 < 0.18
  echo "C2 edge 13 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 13 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_c2_e13 > 1.62
  echo "C2 edge 13 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 13 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e13 > 1.62
  echo "C3 edge 13 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 13 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e13 < 0.18
  echo "C4 edge 13 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 13 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_c4_e13 > 1.62
  echo "C4 edge 13 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 13 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_c0_e14 > 1.62
  echo "C0 edge 14 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 14 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_c0_e14 > 1.62
  echo "C0 edge 14 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 14 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_c1_e14 > 1.62
  echo "C1 edge 14 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 14 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_c1_e14 > 1.62
  echo "C1 edge 14 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 14 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_c2_e14 > 1.62
  echo "C2 edge 14 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 14 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_c2_e14 > 1.62
  echo "C2 edge 14 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 14 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_c3_e14 > 1.62
  echo "C3 edge 14 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 14 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_c4_e14 > 1.62
  echo "C4 edge 14 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 14 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_c4_e14 > 1.62
  echo "C4 edge 14 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 14 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "L0 FINAL VALUES: PASS (126/126)"
else
  echo "L0 FINAL VALUES: FAIL"
end
echo "---- 50 % delays: p_bar (single-input edges 1-8) and g_bar (every edge that changes it) ----"
* edge 1 at 15 ns: AB 00 -> 10
meas tran tp_c0_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb0) VAL=0.9 TD=14.5n FALL=1
meas tran tt_c0_e1_pbf TRIG v(pb0) VAL=1.62 TD=14.5n FALL=1 TARG v(pb0) VAL=0.18 TD=14.5n FALL=1
meas tran tp_c1_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb1) VAL=0.9 TD=14.5n FALL=1
meas tran tt_c1_e1_pbf TRIG v(pb1) VAL=1.62 TD=14.5n FALL=1 TARG v(pb1) VAL=0.18 TD=14.5n FALL=1
meas tran tp_c2_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb2) VAL=0.9 TD=14.5n FALL=1
meas tran tt_c2_e1_pbf TRIG v(pb2) VAL=1.62 TD=14.5n FALL=1 TARG v(pb2) VAL=0.18 TD=14.5n FALL=1
meas tran tp_c4_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb4) VAL=0.9 TD=14.5n FALL=1
meas tran tt_c4_e1_pbf TRIG v(pb4) VAL=1.62 TD=14.5n FALL=1 TARG v(pb4) VAL=0.18 TD=14.5n FALL=1
* edge 2 at 16 ns: AB 10 -> 11
meas tran tp_c0_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb0) VAL=0.9 TD=15.5n RISE=1
meas tran tt_c0_e2_pbr TRIG v(pb0) VAL=0.18 TD=15.5n RISE=1 TARG v(pb0) VAL=1.62 TD=15.5n RISE=1
meas tran tg_c0_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(xs0.x) VAL=0.9 TD=15.5n FALL=1
meas tran tp_c1_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb1) VAL=0.9 TD=15.5n RISE=1
meas tran tt_c1_e2_pbr TRIG v(pb1) VAL=0.18 TD=15.5n RISE=1 TARG v(pb1) VAL=1.62 TD=15.5n RISE=1
meas tran tg_c1_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb1) VAL=0.9 TD=15.5n FALL=1
meas tran tp_c2_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb2) VAL=0.9 TD=15.5n RISE=1
meas tran tt_c2_e2_pbr TRIG v(pb2) VAL=0.18 TD=15.5n RISE=1 TARG v(pb2) VAL=1.62 TD=15.5n RISE=1
meas tran tg_c2_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb2) VAL=0.9 TD=15.5n FALL=1
meas tran tg_c3_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb3) VAL=0.9 TD=15.5n FALL=1
meas tran tp_c4_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb4) VAL=0.9 TD=15.5n RISE=1
meas tran tt_c4_e2_pbr TRIG v(pb4) VAL=0.18 TD=15.5n RISE=1 TARG v(pb4) VAL=1.62 TD=15.5n RISE=1
meas tran tg_c4_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb4) VAL=0.9 TD=15.5n FALL=1
* edge 3 at 17 ns: AB 11 -> 01
meas tran tp_c0_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb0) VAL=0.9 TD=16.5n FALL=1
meas tran tt_c0_e3_pbf TRIG v(pb0) VAL=1.62 TD=16.5n FALL=1 TARG v(pb0) VAL=0.18 TD=16.5n FALL=1
meas tran tg_c0_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(xs0.x) VAL=0.9 TD=16.5n RISE=1
meas tran tp_c1_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb1) VAL=0.9 TD=16.5n FALL=1
meas tran tt_c1_e3_pbf TRIG v(pb1) VAL=1.62 TD=16.5n FALL=1 TARG v(pb1) VAL=0.18 TD=16.5n FALL=1
meas tran tg_c1_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb1) VAL=0.9 TD=16.5n RISE=1
meas tran tp_c2_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb2) VAL=0.9 TD=16.5n FALL=1
meas tran tt_c2_e3_pbf TRIG v(pb2) VAL=1.62 TD=16.5n FALL=1 TARG v(pb2) VAL=0.18 TD=16.5n FALL=1
meas tran tg_c2_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb2) VAL=0.9 TD=16.5n RISE=1
meas tran tg_c3_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb3) VAL=0.9 TD=16.5n RISE=1
meas tran tp_c4_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb4) VAL=0.9 TD=16.5n FALL=1
meas tran tt_c4_e3_pbf TRIG v(pb4) VAL=1.62 TD=16.5n FALL=1 TARG v(pb4) VAL=0.18 TD=16.5n FALL=1
meas tran tg_c4_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb4) VAL=0.9 TD=16.5n RISE=1
* edge 4 at 18 ns: AB 01 -> 00
meas tran tp_c0_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb0) VAL=0.9 TD=17.5n RISE=1
meas tran tt_c0_e4_pbr TRIG v(pb0) VAL=0.18 TD=17.5n RISE=1 TARG v(pb0) VAL=1.62 TD=17.5n RISE=1
meas tran tp_c1_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb1) VAL=0.9 TD=17.5n RISE=1
meas tran tt_c1_e4_pbr TRIG v(pb1) VAL=0.18 TD=17.5n RISE=1 TARG v(pb1) VAL=1.62 TD=17.5n RISE=1
meas tran tp_c2_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb2) VAL=0.9 TD=17.5n RISE=1
meas tran tt_c2_e4_pbr TRIG v(pb2) VAL=0.18 TD=17.5n RISE=1 TARG v(pb2) VAL=1.62 TD=17.5n RISE=1
meas tran tp_c4_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb4) VAL=0.9 TD=17.5n RISE=1
meas tran tt_c4_e4_pbr TRIG v(pb4) VAL=0.18 TD=17.5n RISE=1 TARG v(pb4) VAL=1.62 TD=17.5n RISE=1
* edge 5 at 19 ns: AB 00 -> 01
meas tran tp_c0_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb0) VAL=0.9 TD=18.5n FALL=1
meas tran tt_c0_e5_pbf TRIG v(pb0) VAL=1.62 TD=18.5n FALL=1 TARG v(pb0) VAL=0.18 TD=18.5n FALL=1
meas tran tp_c1_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb1) VAL=0.9 TD=18.5n FALL=1
meas tran tt_c1_e5_pbf TRIG v(pb1) VAL=1.62 TD=18.5n FALL=1 TARG v(pb1) VAL=0.18 TD=18.5n FALL=1
meas tran tp_c2_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb2) VAL=0.9 TD=18.5n FALL=1
meas tran tt_c2_e5_pbf TRIG v(pb2) VAL=1.62 TD=18.5n FALL=1 TARG v(pb2) VAL=0.18 TD=18.5n FALL=1
meas tran tp_c4_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb4) VAL=0.9 TD=18.5n FALL=1
meas tran tt_c4_e5_pbf TRIG v(pb4) VAL=1.62 TD=18.5n FALL=1 TARG v(pb4) VAL=0.18 TD=18.5n FALL=1
* edge 6 at 20 ns: AB 01 -> 11
meas tran tp_c0_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb0) VAL=0.9 TD=19.5n RISE=1
meas tran tt_c0_e6_pbr TRIG v(pb0) VAL=0.18 TD=19.5n RISE=1 TARG v(pb0) VAL=1.62 TD=19.5n RISE=1
meas tran tg_c0_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(xs0.x) VAL=0.9 TD=19.5n FALL=1
meas tran tp_c1_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb1) VAL=0.9 TD=19.5n RISE=1
meas tran tt_c1_e6_pbr TRIG v(pb1) VAL=0.18 TD=19.5n RISE=1 TARG v(pb1) VAL=1.62 TD=19.5n RISE=1
meas tran tg_c1_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb1) VAL=0.9 TD=19.5n FALL=1
meas tran tp_c2_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb2) VAL=0.9 TD=19.5n RISE=1
meas tran tt_c2_e6_pbr TRIG v(pb2) VAL=0.18 TD=19.5n RISE=1 TARG v(pb2) VAL=1.62 TD=19.5n RISE=1
meas tran tg_c2_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb2) VAL=0.9 TD=19.5n FALL=1
meas tran tg_c3_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb3) VAL=0.9 TD=19.5n FALL=1
meas tran tp_c4_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb4) VAL=0.9 TD=19.5n RISE=1
meas tran tt_c4_e6_pbr TRIG v(pb4) VAL=0.18 TD=19.5n RISE=1 TARG v(pb4) VAL=1.62 TD=19.5n RISE=1
meas tran tg_c4_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb4) VAL=0.9 TD=19.5n FALL=1
* edge 7 at 21 ns: AB 11 -> 10
meas tran tp_c0_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb0) VAL=0.9 TD=20.5n FALL=1
meas tran tt_c0_e7_pbf TRIG v(pb0) VAL=1.62 TD=20.5n FALL=1 TARG v(pb0) VAL=0.18 TD=20.5n FALL=1
meas tran tg_c0_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(xs0.x) VAL=0.9 TD=20.5n RISE=1
meas tran tp_c1_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb1) VAL=0.9 TD=20.5n FALL=1
meas tran tt_c1_e7_pbf TRIG v(pb1) VAL=1.62 TD=20.5n FALL=1 TARG v(pb1) VAL=0.18 TD=20.5n FALL=1
meas tran tg_c1_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb1) VAL=0.9 TD=20.5n RISE=1
meas tran tp_c2_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb2) VAL=0.9 TD=20.5n FALL=1
meas tran tt_c2_e7_pbf TRIG v(pb2) VAL=1.62 TD=20.5n FALL=1 TARG v(pb2) VAL=0.18 TD=20.5n FALL=1
meas tran tg_c2_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb2) VAL=0.9 TD=20.5n RISE=1
meas tran tg_c3_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb3) VAL=0.9 TD=20.5n RISE=1
meas tran tp_c4_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb4) VAL=0.9 TD=20.5n FALL=1
meas tran tt_c4_e7_pbf TRIG v(pb4) VAL=1.62 TD=20.5n FALL=1 TARG v(pb4) VAL=0.18 TD=20.5n FALL=1
meas tran tg_c4_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb4) VAL=0.9 TD=20.5n RISE=1
* edge 8 at 22 ns: AB 10 -> 00
meas tran tp_c0_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb0) VAL=0.9 TD=21.5n RISE=1
meas tran tt_c0_e8_pbr TRIG v(pb0) VAL=0.18 TD=21.5n RISE=1 TARG v(pb0) VAL=1.62 TD=21.5n RISE=1
meas tran tp_c1_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb1) VAL=0.9 TD=21.5n RISE=1
meas tran tt_c1_e8_pbr TRIG v(pb1) VAL=0.18 TD=21.5n RISE=1 TARG v(pb1) VAL=1.62 TD=21.5n RISE=1
meas tran tp_c2_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb2) VAL=0.9 TD=21.5n RISE=1
meas tran tt_c2_e8_pbr TRIG v(pb2) VAL=0.18 TD=21.5n RISE=1 TARG v(pb2) VAL=1.62 TD=21.5n RISE=1
meas tran tp_c4_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb4) VAL=0.9 TD=21.5n RISE=1
meas tran tt_c4_e8_pbr TRIG v(pb4) VAL=0.18 TD=21.5n RISE=1 TARG v(pb4) VAL=1.62 TD=21.5n RISE=1
* edge 9 at 23 ns: AB 00 -> 11
meas tran tg_c0_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(xs0.x) VAL=0.9 TD=22.5n FALL=1
meas tran tg_c1_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb1) VAL=0.9 TD=22.5n FALL=1
meas tran tg_c2_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb2) VAL=0.9 TD=22.5n FALL=1
meas tran tg_c3_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb3) VAL=0.9 TD=22.5n FALL=1
meas tran tg_c4_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb4) VAL=0.9 TD=22.5n FALL=1
* edge 10 at 24 ns: AB 11 -> 00
meas tran tg_c0_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(xs0.x) VAL=0.9 TD=23.5n RISE=1
meas tran tg_c1_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb1) VAL=0.9 TD=23.5n RISE=1
meas tran tg_c2_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb2) VAL=0.9 TD=23.5n RISE=1
meas tran tg_c3_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb3) VAL=0.9 TD=23.5n RISE=1
meas tran tg_c4_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb4) VAL=0.9 TD=23.5n RISE=1
* edge 11 at 25 ns: AB 00 -> 01
meas tran tp_c0_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb0) VAL=0.9 TD=24.5n FALL=1
meas tran tt_c0_e11_pbf TRIG v(pb0) VAL=1.62 TD=24.5n FALL=1 TARG v(pb0) VAL=0.18 TD=24.5n FALL=1
meas tran tp_c1_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb1) VAL=0.9 TD=24.5n FALL=1
meas tran tt_c1_e11_pbf TRIG v(pb1) VAL=1.62 TD=24.5n FALL=1 TARG v(pb1) VAL=0.18 TD=24.5n FALL=1
meas tran tp_c2_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb2) VAL=0.9 TD=24.5n FALL=1
meas tran tt_c2_e11_pbf TRIG v(pb2) VAL=1.62 TD=24.5n FALL=1 TARG v(pb2) VAL=0.18 TD=24.5n FALL=1
meas tran tp_c4_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb4) VAL=0.9 TD=24.5n FALL=1
meas tran tt_c4_e11_pbf TRIG v(pb4) VAL=1.62 TD=24.5n FALL=1 TARG v(pb4) VAL=0.18 TD=24.5n FALL=1
* edge 12 at 26 ns: AB 01 -> 10
* edge 13 at 27 ns: AB 10 -> 01
* edge 14 at 28 ns: AB 01 -> 00
meas tran tp_c0_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb0) VAL=0.9 TD=27.5n RISE=1
meas tran tt_c0_e14_pbr TRIG v(pb0) VAL=0.18 TD=27.5n RISE=1 TARG v(pb0) VAL=1.62 TD=27.5n RISE=1
meas tran tp_c1_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb1) VAL=0.9 TD=27.5n RISE=1
meas tran tt_c1_e14_pbr TRIG v(pb1) VAL=0.18 TD=27.5n RISE=1 TARG v(pb1) VAL=1.62 TD=27.5n RISE=1
meas tran tp_c2_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb2) VAL=0.9 TD=27.5n RISE=1
meas tran tt_c2_e14_pbr TRIG v(pb2) VAL=0.18 TD=27.5n RISE=1 TARG v(pb2) VAL=1.62 TD=27.5n RISE=1
meas tran tp_c4_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb4) VAL=0.9 TD=27.5n RISE=1
meas tran tt_c4_e14_pbr TRIG v(pb4) VAL=0.18 TD=27.5n RISE=1 TARG v(pb4) VAL=1.62 TD=27.5n RISE=1
echo "---- simultaneous edges: p_bar extremes (should stay constant) and propagation into L1 / sum (C2) ----"
meas tran gp_c0_e9 MIN v(pb0) FROM=22.95n TO=23.6n
meas tran gw_c0_e9_w90 TRIG v(pb0) VAL=1.62 TD=22.95n FALL=1 TARG v(pb0) VAL=1.62 TD=22.95n RISE=1
meas tran gp_c1_e9 MIN v(pb1) FROM=22.95n TO=23.6n
meas tran gw_c1_e9_w90 TRIG v(pb1) VAL=1.62 TD=22.95n FALL=1 TARG v(pb1) VAL=1.62 TD=22.95n RISE=1
meas tran gw_c1_e9_w50 TRIG v(pb1) VAL=0.9 TD=22.95n FALL=1 TARG v(pb1) VAL=0.9 TD=22.95n RISE=1
meas tran gp_c2_e9 MIN v(pb2) FROM=22.95n TO=23.6n
meas tran gw_c2_e9_w90 TRIG v(pb2) VAL=1.62 TD=22.95n FALL=1 TARG v(pb2) VAL=1.62 TD=22.95n RISE=1
meas tran gp_c4_e9 MIN v(pb4) FROM=22.95n TO=23.6n
meas tran gw_c4_e9_w90 TRIG v(pb4) VAL=1.62 TD=22.95n FALL=1 TARG v(pb4) VAL=1.62 TD=22.95n RISE=1
meas tran dmin_g10_e9 MIN v(g10) FROM=22.95n TO=23.8n
meas tran dmax_g10_e9 MAX v(g10) FROM=22.95n TO=23.8n
meas tran dmin_p21_e9 MIN v(p21) FROM=22.95n TO=23.8n
meas tran dmax_p21_e9 MAX v(p21) FROM=22.95n TO=23.8n
meas tran dmin_s0_e9 MIN v(s0) FROM=22.95n TO=23.8n
meas tran dmax_s0_e9 MAX v(s0) FROM=22.95n TO=23.8n
meas tran gp_c0_e10 MIN v(pb0) FROM=23.95n TO=24.6n
meas tran gw_c0_e10_w90 TRIG v(pb0) VAL=1.62 TD=23.95n FALL=1 TARG v(pb0) VAL=1.62 TD=23.95n RISE=1
meas tran gp_c1_e10 MIN v(pb1) FROM=23.95n TO=24.6n
meas tran gw_c1_e10_w90 TRIG v(pb1) VAL=1.62 TD=23.95n FALL=1 TARG v(pb1) VAL=1.62 TD=23.95n RISE=1
meas tran gp_c2_e10 MIN v(pb2) FROM=23.95n TO=24.6n
meas tran gp_c4_e10 MIN v(pb4) FROM=23.95n TO=24.6n
meas tran dmin_g10_e10 MIN v(g10) FROM=23.95n TO=24.8n
meas tran dmax_g10_e10 MAX v(g10) FROM=23.95n TO=24.8n
meas tran dmin_p21_e10 MIN v(p21) FROM=23.95n TO=24.8n
meas tran dmax_p21_e10 MAX v(p21) FROM=23.95n TO=24.8n
meas tran dmin_s0_e10 MIN v(s0) FROM=23.95n TO=24.8n
meas tran dmax_s0_e10 MAX v(s0) FROM=23.95n TO=24.8n
meas tran gp_c0_e12 MAX v(pb0) FROM=25.95n TO=26.6n
meas tran gp_c1_e12 MAX v(pb1) FROM=25.95n TO=26.6n
meas tran gp_c2_e12 MAX v(pb2) FROM=25.95n TO=26.6n
meas tran gp_c4_e12 MAX v(pb4) FROM=25.95n TO=26.6n
meas tran dmin_g10_e12 MIN v(g10) FROM=25.95n TO=26.8n
meas tran dmax_g10_e12 MAX v(g10) FROM=25.95n TO=26.8n
meas tran dmin_p21_e12 MIN v(p21) FROM=25.95n TO=26.8n
meas tran dmax_p21_e12 MAX v(p21) FROM=25.95n TO=26.8n
meas tran dmin_s0_e12 MIN v(s0) FROM=25.95n TO=26.8n
meas tran dmax_s0_e12 MAX v(s0) FROM=25.95n TO=26.8n
meas tran gp_c0_e13 MAX v(pb0) FROM=26.95n TO=27.6n
meas tran gp_c1_e13 MAX v(pb1) FROM=26.95n TO=27.6n
meas tran gp_c2_e13 MAX v(pb2) FROM=26.95n TO=27.6n
meas tran gp_c4_e13 MAX v(pb4) FROM=26.95n TO=27.6n
meas tran dmin_g10_e13 MIN v(g10) FROM=26.95n TO=27.8n
meas tran dmax_g10_e13 MAX v(g10) FROM=26.95n TO=27.8n
meas tran dmin_p21_e13 MIN v(p21) FROM=26.95n TO=27.8n
meas tran dmax_p21_e13 MAX v(p21) FROM=26.95n TO=27.8n
meas tran dmin_s0_e13 MIN v(s0) FROM=26.95n TO=27.8n
meas tran dmax_s0_e13 MAX v(s0) FROM=26.95n TO=27.8n
echo "---- average power per circuit (own gate supply only), 15-43 ns = 2 whole 14 ns patterns ----"
meas tran idd_c0 AVG i(vdd0) FROM=15n TO=43n
let p_c0 = -idd_c0*1.8
print p_c0
meas tran idd_c1 AVG i(vdd1) FROM=15n TO=43n
let p_c1 = -idd_c1*1.8
print p_c1
meas tran idd_c2 AVG i(vdd2) FROM=15n TO=43n
let p_c2 = -idd_c2*1.8
print p_c2
meas tran idd_c3 AVG i(vdd3) FROM=15n TO=43n
let p_c3 = -idd_c3*1.8
print p_c3
meas tran idd_c4 AVG i(vdd4) FROM=15n TO=43n
let p_c4 = -idd_c4*1.8
print p_c4
wrdata l0_shared_tb_waves.txt v(a) v(b) v(pb0) v(xs0.x) v(pb1) v(gb1) v(pb2) v(gb2) v(gb3) v(pb4) v(gb4) v(g10) v(p21) v(s0)
write l0_shared_tb.raw v(a) v(b) v(pb0) v(xs0.x) v(pb1) v(gb1) v(pb2) v(gb2) v(gb3) v(pb4) v(gb4) v(g10) v(p21) v(s0) i(vdd0) i(vdd1) i(vdd2) i(vdd3) i(vdd4)
echo "==== RUN 2: ldiff = 5 lambda = 0.45u (ESTIMATED diffusion sensitivity, not MAGIC-extracted) ===="
alterparam ldiff=0.45u
reset
run
echo "---- final values of p_bar and g_bar in every circuit, 0.5-0.9 ns after each edge of cycle 2 ----"
let pass = 1
meas tran v_d_c0_e1 AVG v(pb0) FROM=15.5n TO=15.9n
meas tran vg_d_c0_e1 AVG v(xs0.x) FROM=15.5n TO=15.9n
meas tran v_d_c1_e1 AVG v(pb1) FROM=15.5n TO=15.9n
meas tran vg_d_c1_e1 AVG v(gb1) FROM=15.5n TO=15.9n
meas tran v_d_c2_e1 AVG v(pb2) FROM=15.5n TO=15.9n
meas tran vg_d_c2_e1 AVG v(gb2) FROM=15.5n TO=15.9n
meas tran vg_d_c3_e1 AVG v(gb3) FROM=15.5n TO=15.9n
meas tran v_d_c4_e1 AVG v(pb4) FROM=15.5n TO=15.9n
meas tran vg_d_c4_e1 AVG v(gb4) FROM=15.5n TO=15.9n
meas tran v_d_c0_e2 AVG v(pb0) FROM=16.5n TO=16.9n
meas tran vg_d_c0_e2 AVG v(xs0.x) FROM=16.5n TO=16.9n
meas tran v_d_c1_e2 AVG v(pb1) FROM=16.5n TO=16.9n
meas tran vg_d_c1_e2 AVG v(gb1) FROM=16.5n TO=16.9n
meas tran v_d_c2_e2 AVG v(pb2) FROM=16.5n TO=16.9n
meas tran vg_d_c2_e2 AVG v(gb2) FROM=16.5n TO=16.9n
meas tran vg_d_c3_e2 AVG v(gb3) FROM=16.5n TO=16.9n
meas tran v_d_c4_e2 AVG v(pb4) FROM=16.5n TO=16.9n
meas tran vg_d_c4_e2 AVG v(gb4) FROM=16.5n TO=16.9n
meas tran v_d_c0_e3 AVG v(pb0) FROM=17.5n TO=17.9n
meas tran vg_d_c0_e3 AVG v(xs0.x) FROM=17.5n TO=17.9n
meas tran v_d_c1_e3 AVG v(pb1) FROM=17.5n TO=17.9n
meas tran vg_d_c1_e3 AVG v(gb1) FROM=17.5n TO=17.9n
meas tran v_d_c2_e3 AVG v(pb2) FROM=17.5n TO=17.9n
meas tran vg_d_c2_e3 AVG v(gb2) FROM=17.5n TO=17.9n
meas tran vg_d_c3_e3 AVG v(gb3) FROM=17.5n TO=17.9n
meas tran v_d_c4_e3 AVG v(pb4) FROM=17.5n TO=17.9n
meas tran vg_d_c4_e3 AVG v(gb4) FROM=17.5n TO=17.9n
meas tran v_d_c0_e4 AVG v(pb0) FROM=18.5n TO=18.9n
meas tran vg_d_c0_e4 AVG v(xs0.x) FROM=18.5n TO=18.9n
meas tran v_d_c1_e4 AVG v(pb1) FROM=18.5n TO=18.9n
meas tran vg_d_c1_e4 AVG v(gb1) FROM=18.5n TO=18.9n
meas tran v_d_c2_e4 AVG v(pb2) FROM=18.5n TO=18.9n
meas tran vg_d_c2_e4 AVG v(gb2) FROM=18.5n TO=18.9n
meas tran vg_d_c3_e4 AVG v(gb3) FROM=18.5n TO=18.9n
meas tran v_d_c4_e4 AVG v(pb4) FROM=18.5n TO=18.9n
meas tran vg_d_c4_e4 AVG v(gb4) FROM=18.5n TO=18.9n
meas tran v_d_c0_e5 AVG v(pb0) FROM=19.5n TO=19.9n
meas tran vg_d_c0_e5 AVG v(xs0.x) FROM=19.5n TO=19.9n
meas tran v_d_c1_e5 AVG v(pb1) FROM=19.5n TO=19.9n
meas tran vg_d_c1_e5 AVG v(gb1) FROM=19.5n TO=19.9n
meas tran v_d_c2_e5 AVG v(pb2) FROM=19.5n TO=19.9n
meas tran vg_d_c2_e5 AVG v(gb2) FROM=19.5n TO=19.9n
meas tran vg_d_c3_e5 AVG v(gb3) FROM=19.5n TO=19.9n
meas tran v_d_c4_e5 AVG v(pb4) FROM=19.5n TO=19.9n
meas tran vg_d_c4_e5 AVG v(gb4) FROM=19.5n TO=19.9n
meas tran v_d_c0_e6 AVG v(pb0) FROM=20.5n TO=20.9n
meas tran vg_d_c0_e6 AVG v(xs0.x) FROM=20.5n TO=20.9n
meas tran v_d_c1_e6 AVG v(pb1) FROM=20.5n TO=20.9n
meas tran vg_d_c1_e6 AVG v(gb1) FROM=20.5n TO=20.9n
meas tran v_d_c2_e6 AVG v(pb2) FROM=20.5n TO=20.9n
meas tran vg_d_c2_e6 AVG v(gb2) FROM=20.5n TO=20.9n
meas tran vg_d_c3_e6 AVG v(gb3) FROM=20.5n TO=20.9n
meas tran v_d_c4_e6 AVG v(pb4) FROM=20.5n TO=20.9n
meas tran vg_d_c4_e6 AVG v(gb4) FROM=20.5n TO=20.9n
meas tran v_d_c0_e7 AVG v(pb0) FROM=21.5n TO=21.9n
meas tran vg_d_c0_e7 AVG v(xs0.x) FROM=21.5n TO=21.9n
meas tran v_d_c1_e7 AVG v(pb1) FROM=21.5n TO=21.9n
meas tran vg_d_c1_e7 AVG v(gb1) FROM=21.5n TO=21.9n
meas tran v_d_c2_e7 AVG v(pb2) FROM=21.5n TO=21.9n
meas tran vg_d_c2_e7 AVG v(gb2) FROM=21.5n TO=21.9n
meas tran vg_d_c3_e7 AVG v(gb3) FROM=21.5n TO=21.9n
meas tran v_d_c4_e7 AVG v(pb4) FROM=21.5n TO=21.9n
meas tran vg_d_c4_e7 AVG v(gb4) FROM=21.5n TO=21.9n
meas tran v_d_c0_e8 AVG v(pb0) FROM=22.5n TO=22.9n
meas tran vg_d_c0_e8 AVG v(xs0.x) FROM=22.5n TO=22.9n
meas tran v_d_c1_e8 AVG v(pb1) FROM=22.5n TO=22.9n
meas tran vg_d_c1_e8 AVG v(gb1) FROM=22.5n TO=22.9n
meas tran v_d_c2_e8 AVG v(pb2) FROM=22.5n TO=22.9n
meas tran vg_d_c2_e8 AVG v(gb2) FROM=22.5n TO=22.9n
meas tran vg_d_c3_e8 AVG v(gb3) FROM=22.5n TO=22.9n
meas tran v_d_c4_e8 AVG v(pb4) FROM=22.5n TO=22.9n
meas tran vg_d_c4_e8 AVG v(gb4) FROM=22.5n TO=22.9n
meas tran v_d_c0_e9 AVG v(pb0) FROM=23.5n TO=23.9n
meas tran vg_d_c0_e9 AVG v(xs0.x) FROM=23.5n TO=23.9n
meas tran v_d_c1_e9 AVG v(pb1) FROM=23.5n TO=23.9n
meas tran vg_d_c1_e9 AVG v(gb1) FROM=23.5n TO=23.9n
meas tran v_d_c2_e9 AVG v(pb2) FROM=23.5n TO=23.9n
meas tran vg_d_c2_e9 AVG v(gb2) FROM=23.5n TO=23.9n
meas tran vg_d_c3_e9 AVG v(gb3) FROM=23.5n TO=23.9n
meas tran v_d_c4_e9 AVG v(pb4) FROM=23.5n TO=23.9n
meas tran vg_d_c4_e9 AVG v(gb4) FROM=23.5n TO=23.9n
meas tran v_d_c0_e10 AVG v(pb0) FROM=24.5n TO=24.9n
meas tran vg_d_c0_e10 AVG v(xs0.x) FROM=24.5n TO=24.9n
meas tran v_d_c1_e10 AVG v(pb1) FROM=24.5n TO=24.9n
meas tran vg_d_c1_e10 AVG v(gb1) FROM=24.5n TO=24.9n
meas tran v_d_c2_e10 AVG v(pb2) FROM=24.5n TO=24.9n
meas tran vg_d_c2_e10 AVG v(gb2) FROM=24.5n TO=24.9n
meas tran vg_d_c3_e10 AVG v(gb3) FROM=24.5n TO=24.9n
meas tran v_d_c4_e10 AVG v(pb4) FROM=24.5n TO=24.9n
meas tran vg_d_c4_e10 AVG v(gb4) FROM=24.5n TO=24.9n
meas tran v_d_c0_e11 AVG v(pb0) FROM=25.5n TO=25.9n
meas tran vg_d_c0_e11 AVG v(xs0.x) FROM=25.5n TO=25.9n
meas tran v_d_c1_e11 AVG v(pb1) FROM=25.5n TO=25.9n
meas tran vg_d_c1_e11 AVG v(gb1) FROM=25.5n TO=25.9n
meas tran v_d_c2_e11 AVG v(pb2) FROM=25.5n TO=25.9n
meas tran vg_d_c2_e11 AVG v(gb2) FROM=25.5n TO=25.9n
meas tran vg_d_c3_e11 AVG v(gb3) FROM=25.5n TO=25.9n
meas tran v_d_c4_e11 AVG v(pb4) FROM=25.5n TO=25.9n
meas tran vg_d_c4_e11 AVG v(gb4) FROM=25.5n TO=25.9n
meas tran v_d_c0_e12 AVG v(pb0) FROM=26.5n TO=26.9n
meas tran vg_d_c0_e12 AVG v(xs0.x) FROM=26.5n TO=26.9n
meas tran v_d_c1_e12 AVG v(pb1) FROM=26.5n TO=26.9n
meas tran vg_d_c1_e12 AVG v(gb1) FROM=26.5n TO=26.9n
meas tran v_d_c2_e12 AVG v(pb2) FROM=26.5n TO=26.9n
meas tran vg_d_c2_e12 AVG v(gb2) FROM=26.5n TO=26.9n
meas tran vg_d_c3_e12 AVG v(gb3) FROM=26.5n TO=26.9n
meas tran v_d_c4_e12 AVG v(pb4) FROM=26.5n TO=26.9n
meas tran vg_d_c4_e12 AVG v(gb4) FROM=26.5n TO=26.9n
meas tran v_d_c0_e13 AVG v(pb0) FROM=27.5n TO=27.9n
meas tran vg_d_c0_e13 AVG v(xs0.x) FROM=27.5n TO=27.9n
meas tran v_d_c1_e13 AVG v(pb1) FROM=27.5n TO=27.9n
meas tran vg_d_c1_e13 AVG v(gb1) FROM=27.5n TO=27.9n
meas tran v_d_c2_e13 AVG v(pb2) FROM=27.5n TO=27.9n
meas tran vg_d_c2_e13 AVG v(gb2) FROM=27.5n TO=27.9n
meas tran vg_d_c3_e13 AVG v(gb3) FROM=27.5n TO=27.9n
meas tran v_d_c4_e13 AVG v(pb4) FROM=27.5n TO=27.9n
meas tran vg_d_c4_e13 AVG v(gb4) FROM=27.5n TO=27.9n
meas tran v_d_c0_e14 AVG v(pb0) FROM=28.5n TO=28.9n
meas tran vg_d_c0_e14 AVG v(xs0.x) FROM=28.5n TO=28.9n
meas tran v_d_c1_e14 AVG v(pb1) FROM=28.5n TO=28.9n
meas tran vg_d_c1_e14 AVG v(gb1) FROM=28.5n TO=28.9n
meas tran v_d_c2_e14 AVG v(pb2) FROM=28.5n TO=28.9n
meas tran vg_d_c2_e14 AVG v(gb2) FROM=28.5n TO=28.9n
meas tran vg_d_c3_e14 AVG v(gb3) FROM=28.5n TO=28.9n
meas tran v_d_c4_e14 AVG v(pb4) FROM=28.5n TO=28.9n
meas tran vg_d_c4_e14 AVG v(gb4) FROM=28.5n TO=28.9n
if v_d_c0_e1 < 0.18
  echo "C0 edge 1 AB=10 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 1 AB=10 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_d_c0_e1 > 1.62
  echo "C0 edge 1 AB=10 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 1 AB=10 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e1 < 0.18
  echo "C1 edge 1 AB=10 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 1 AB=10 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_d_c1_e1 > 1.62
  echo "C1 edge 1 AB=10 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 1 AB=10 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e1 < 0.18
  echo "C2 edge 1 AB=10 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 1 AB=10 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_d_c2_e1 > 1.62
  echo "C2 edge 1 AB=10 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 1 AB=10 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e1 > 1.62
  echo "C3 edge 1 AB=10 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 1 AB=10 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e1 < 0.18
  echo "C4 edge 1 AB=10 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 1 AB=10 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_d_c4_e1 > 1.62
  echo "C4 edge 1 AB=10 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 1 AB=10 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e2 > 1.62
  echo "C0 edge 2 AB=11 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 2 AB=11 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_d_c0_e2 < 0.18
  echo "C0 edge 2 AB=11 gbar: expected xs0.x=0  PASS"
else
  echo "C0 edge 2 AB=11 gbar: expected xs0.x=0  FAIL"
  let pass = 0
end
if v_d_c1_e2 > 1.62
  echo "C1 edge 2 AB=11 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 2 AB=11 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_d_c1_e2 < 0.18
  echo "C1 edge 2 AB=11 gbar: expected gb1=0  PASS"
else
  echo "C1 edge 2 AB=11 gbar: expected gb1=0  FAIL"
  let pass = 0
end
if v_d_c2_e2 > 1.62
  echo "C2 edge 2 AB=11 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 2 AB=11 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_d_c2_e2 < 0.18
  echo "C2 edge 2 AB=11 gbar: expected gb2=0  PASS"
else
  echo "C2 edge 2 AB=11 gbar: expected gb2=0  FAIL"
  let pass = 0
end
if vg_d_c3_e2 < 0.18
  echo "C3 edge 2 AB=11 gbar: expected gb3=0  PASS"
else
  echo "C3 edge 2 AB=11 gbar: expected gb3=0  FAIL"
  let pass = 0
end
if v_d_c4_e2 > 1.62
  echo "C4 edge 2 AB=11 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 2 AB=11 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_d_c4_e2 < 0.18
  echo "C4 edge 2 AB=11 gbar: expected gb4=0  PASS"
else
  echo "C4 edge 2 AB=11 gbar: expected gb4=0  FAIL"
  let pass = 0
end
if v_d_c0_e3 < 0.18
  echo "C0 edge 3 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 3 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_d_c0_e3 > 1.62
  echo "C0 edge 3 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 3 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e3 < 0.18
  echo "C1 edge 3 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 3 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_d_c1_e3 > 1.62
  echo "C1 edge 3 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 3 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e3 < 0.18
  echo "C2 edge 3 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 3 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_d_c2_e3 > 1.62
  echo "C2 edge 3 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 3 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e3 > 1.62
  echo "C3 edge 3 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 3 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e3 < 0.18
  echo "C4 edge 3 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 3 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_d_c4_e3 > 1.62
  echo "C4 edge 3 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 3 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e4 > 1.62
  echo "C0 edge 4 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 4 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_d_c0_e4 > 1.62
  echo "C0 edge 4 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 4 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e4 > 1.62
  echo "C1 edge 4 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 4 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_d_c1_e4 > 1.62
  echo "C1 edge 4 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 4 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e4 > 1.62
  echo "C2 edge 4 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 4 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_d_c2_e4 > 1.62
  echo "C2 edge 4 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 4 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e4 > 1.62
  echo "C3 edge 4 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 4 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e4 > 1.62
  echo "C4 edge 4 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 4 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_d_c4_e4 > 1.62
  echo "C4 edge 4 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 4 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e5 < 0.18
  echo "C0 edge 5 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 5 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_d_c0_e5 > 1.62
  echo "C0 edge 5 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 5 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e5 < 0.18
  echo "C1 edge 5 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 5 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_d_c1_e5 > 1.62
  echo "C1 edge 5 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 5 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e5 < 0.18
  echo "C2 edge 5 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 5 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_d_c2_e5 > 1.62
  echo "C2 edge 5 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 5 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e5 > 1.62
  echo "C3 edge 5 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 5 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e5 < 0.18
  echo "C4 edge 5 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 5 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_d_c4_e5 > 1.62
  echo "C4 edge 5 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 5 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e6 > 1.62
  echo "C0 edge 6 AB=11 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 6 AB=11 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_d_c0_e6 < 0.18
  echo "C0 edge 6 AB=11 gbar: expected xs0.x=0  PASS"
else
  echo "C0 edge 6 AB=11 gbar: expected xs0.x=0  FAIL"
  let pass = 0
end
if v_d_c1_e6 > 1.62
  echo "C1 edge 6 AB=11 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 6 AB=11 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_d_c1_e6 < 0.18
  echo "C1 edge 6 AB=11 gbar: expected gb1=0  PASS"
else
  echo "C1 edge 6 AB=11 gbar: expected gb1=0  FAIL"
  let pass = 0
end
if v_d_c2_e6 > 1.62
  echo "C2 edge 6 AB=11 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 6 AB=11 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_d_c2_e6 < 0.18
  echo "C2 edge 6 AB=11 gbar: expected gb2=0  PASS"
else
  echo "C2 edge 6 AB=11 gbar: expected gb2=0  FAIL"
  let pass = 0
end
if vg_d_c3_e6 < 0.18
  echo "C3 edge 6 AB=11 gbar: expected gb3=0  PASS"
else
  echo "C3 edge 6 AB=11 gbar: expected gb3=0  FAIL"
  let pass = 0
end
if v_d_c4_e6 > 1.62
  echo "C4 edge 6 AB=11 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 6 AB=11 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_d_c4_e6 < 0.18
  echo "C4 edge 6 AB=11 gbar: expected gb4=0  PASS"
else
  echo "C4 edge 6 AB=11 gbar: expected gb4=0  FAIL"
  let pass = 0
end
if v_d_c0_e7 < 0.18
  echo "C0 edge 7 AB=10 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 7 AB=10 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_d_c0_e7 > 1.62
  echo "C0 edge 7 AB=10 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 7 AB=10 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e7 < 0.18
  echo "C1 edge 7 AB=10 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 7 AB=10 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_d_c1_e7 > 1.62
  echo "C1 edge 7 AB=10 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 7 AB=10 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e7 < 0.18
  echo "C2 edge 7 AB=10 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 7 AB=10 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_d_c2_e7 > 1.62
  echo "C2 edge 7 AB=10 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 7 AB=10 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e7 > 1.62
  echo "C3 edge 7 AB=10 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 7 AB=10 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e7 < 0.18
  echo "C4 edge 7 AB=10 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 7 AB=10 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_d_c4_e7 > 1.62
  echo "C4 edge 7 AB=10 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 7 AB=10 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e8 > 1.62
  echo "C0 edge 8 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 8 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_d_c0_e8 > 1.62
  echo "C0 edge 8 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 8 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e8 > 1.62
  echo "C1 edge 8 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 8 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_d_c1_e8 > 1.62
  echo "C1 edge 8 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 8 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e8 > 1.62
  echo "C2 edge 8 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 8 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_d_c2_e8 > 1.62
  echo "C2 edge 8 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 8 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e8 > 1.62
  echo "C3 edge 8 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 8 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e8 > 1.62
  echo "C4 edge 8 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 8 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_d_c4_e8 > 1.62
  echo "C4 edge 8 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 8 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e9 > 1.62
  echo "C0 edge 9 AB=11 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 9 AB=11 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_d_c0_e9 < 0.18
  echo "C0 edge 9 AB=11 gbar: expected xs0.x=0  PASS"
else
  echo "C0 edge 9 AB=11 gbar: expected xs0.x=0  FAIL"
  let pass = 0
end
if v_d_c1_e9 > 1.62
  echo "C1 edge 9 AB=11 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 9 AB=11 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_d_c1_e9 < 0.18
  echo "C1 edge 9 AB=11 gbar: expected gb1=0  PASS"
else
  echo "C1 edge 9 AB=11 gbar: expected gb1=0  FAIL"
  let pass = 0
end
if v_d_c2_e9 > 1.62
  echo "C2 edge 9 AB=11 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 9 AB=11 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_d_c2_e9 < 0.18
  echo "C2 edge 9 AB=11 gbar: expected gb2=0  PASS"
else
  echo "C2 edge 9 AB=11 gbar: expected gb2=0  FAIL"
  let pass = 0
end
if vg_d_c3_e9 < 0.18
  echo "C3 edge 9 AB=11 gbar: expected gb3=0  PASS"
else
  echo "C3 edge 9 AB=11 gbar: expected gb3=0  FAIL"
  let pass = 0
end
if v_d_c4_e9 > 1.62
  echo "C4 edge 9 AB=11 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 9 AB=11 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_d_c4_e9 < 0.18
  echo "C4 edge 9 AB=11 gbar: expected gb4=0  PASS"
else
  echo "C4 edge 9 AB=11 gbar: expected gb4=0  FAIL"
  let pass = 0
end
if v_d_c0_e10 > 1.62
  echo "C0 edge 10 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 10 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_d_c0_e10 > 1.62
  echo "C0 edge 10 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 10 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e10 > 1.62
  echo "C1 edge 10 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 10 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_d_c1_e10 > 1.62
  echo "C1 edge 10 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 10 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e10 > 1.62
  echo "C2 edge 10 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 10 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_d_c2_e10 > 1.62
  echo "C2 edge 10 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 10 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e10 > 1.62
  echo "C3 edge 10 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 10 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e10 > 1.62
  echo "C4 edge 10 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 10 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_d_c4_e10 > 1.62
  echo "C4 edge 10 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 10 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e11 < 0.18
  echo "C0 edge 11 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 11 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_d_c0_e11 > 1.62
  echo "C0 edge 11 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 11 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e11 < 0.18
  echo "C1 edge 11 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 11 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_d_c1_e11 > 1.62
  echo "C1 edge 11 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 11 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e11 < 0.18
  echo "C2 edge 11 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 11 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_d_c2_e11 > 1.62
  echo "C2 edge 11 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 11 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e11 > 1.62
  echo "C3 edge 11 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 11 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e11 < 0.18
  echo "C4 edge 11 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 11 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_d_c4_e11 > 1.62
  echo "C4 edge 11 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 11 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e12 < 0.18
  echo "C0 edge 12 AB=10 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 12 AB=10 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_d_c0_e12 > 1.62
  echo "C0 edge 12 AB=10 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 12 AB=10 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e12 < 0.18
  echo "C1 edge 12 AB=10 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 12 AB=10 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_d_c1_e12 > 1.62
  echo "C1 edge 12 AB=10 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 12 AB=10 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e12 < 0.18
  echo "C2 edge 12 AB=10 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 12 AB=10 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_d_c2_e12 > 1.62
  echo "C2 edge 12 AB=10 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 12 AB=10 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e12 > 1.62
  echo "C3 edge 12 AB=10 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 12 AB=10 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e12 < 0.18
  echo "C4 edge 12 AB=10 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 12 AB=10 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_d_c4_e12 > 1.62
  echo "C4 edge 12 AB=10 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 12 AB=10 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e13 < 0.18
  echo "C0 edge 13 AB=01 pbar: expected pb0=0  PASS"
else
  echo "C0 edge 13 AB=01 pbar: expected pb0=0  FAIL"
  let pass = 0
end
if vg_d_c0_e13 > 1.62
  echo "C0 edge 13 AB=01 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 13 AB=01 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e13 < 0.18
  echo "C1 edge 13 AB=01 pbar: expected pb1=0  PASS"
else
  echo "C1 edge 13 AB=01 pbar: expected pb1=0  FAIL"
  let pass = 0
end
if vg_d_c1_e13 > 1.62
  echo "C1 edge 13 AB=01 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 13 AB=01 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e13 < 0.18
  echo "C2 edge 13 AB=01 pbar: expected pb2=0  PASS"
else
  echo "C2 edge 13 AB=01 pbar: expected pb2=0  FAIL"
  let pass = 0
end
if vg_d_c2_e13 > 1.62
  echo "C2 edge 13 AB=01 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 13 AB=01 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e13 > 1.62
  echo "C3 edge 13 AB=01 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 13 AB=01 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e13 < 0.18
  echo "C4 edge 13 AB=01 pbar: expected pb4=0  PASS"
else
  echo "C4 edge 13 AB=01 pbar: expected pb4=0  FAIL"
  let pass = 0
end
if vg_d_c4_e13 > 1.62
  echo "C4 edge 13 AB=01 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 13 AB=01 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if v_d_c0_e14 > 1.62
  echo "C0 edge 14 AB=00 pbar: expected pb0=1  PASS"
else
  echo "C0 edge 14 AB=00 pbar: expected pb0=1  FAIL"
  let pass = 0
end
if vg_d_c0_e14 > 1.62
  echo "C0 edge 14 AB=00 gbar: expected xs0.x=1  PASS"
else
  echo "C0 edge 14 AB=00 gbar: expected xs0.x=1  FAIL"
  let pass = 0
end
if v_d_c1_e14 > 1.62
  echo "C1 edge 14 AB=00 pbar: expected pb1=1  PASS"
else
  echo "C1 edge 14 AB=00 pbar: expected pb1=1  FAIL"
  let pass = 0
end
if vg_d_c1_e14 > 1.62
  echo "C1 edge 14 AB=00 gbar: expected gb1=1  PASS"
else
  echo "C1 edge 14 AB=00 gbar: expected gb1=1  FAIL"
  let pass = 0
end
if v_d_c2_e14 > 1.62
  echo "C2 edge 14 AB=00 pbar: expected pb2=1  PASS"
else
  echo "C2 edge 14 AB=00 pbar: expected pb2=1  FAIL"
  let pass = 0
end
if vg_d_c2_e14 > 1.62
  echo "C2 edge 14 AB=00 gbar: expected gb2=1  PASS"
else
  echo "C2 edge 14 AB=00 gbar: expected gb2=1  FAIL"
  let pass = 0
end
if vg_d_c3_e14 > 1.62
  echo "C3 edge 14 AB=00 gbar: expected gb3=1  PASS"
else
  echo "C3 edge 14 AB=00 gbar: expected gb3=1  FAIL"
  let pass = 0
end
if v_d_c4_e14 > 1.62
  echo "C4 edge 14 AB=00 pbar: expected pb4=1  PASS"
else
  echo "C4 edge 14 AB=00 pbar: expected pb4=1  FAIL"
  let pass = 0
end
if vg_d_c4_e14 > 1.62
  echo "C4 edge 14 AB=00 gbar: expected gb4=1  PASS"
else
  echo "C4 edge 14 AB=00 gbar: expected gb4=1  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "L0 FINAL VALUES (run 2): PASS (126/126)"
else
  echo "L0 FINAL VALUES (run 2): FAIL"
end
echo "---- 50 % delays: p_bar (single-input edges 1-8) and g_bar (every edge that changes it) ----"
* edge 1 at 15 ns: AB 00 -> 10
meas tran tp_d_c0_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb0) VAL=0.9 TD=14.5n FALL=1
meas tran tp_d_c1_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb1) VAL=0.9 TD=14.5n FALL=1
meas tran tp_d_c2_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb2) VAL=0.9 TD=14.5n FALL=1
meas tran tp_d_c4_e1_ar_pbf TRIG v(a) VAL=0.9 TD=14.5n RISE=1 TARG v(pb4) VAL=0.9 TD=14.5n FALL=1
* edge 2 at 16 ns: AB 10 -> 11
meas tran tp_d_c0_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb0) VAL=0.9 TD=15.5n RISE=1
meas tran tg_d_c0_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(xs0.x) VAL=0.9 TD=15.5n FALL=1
meas tran tp_d_c1_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb1) VAL=0.9 TD=15.5n RISE=1
meas tran tg_d_c1_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb1) VAL=0.9 TD=15.5n FALL=1
meas tran tp_d_c2_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb2) VAL=0.9 TD=15.5n RISE=1
meas tran tg_d_c2_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb2) VAL=0.9 TD=15.5n FALL=1
meas tran tg_d_c3_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb3) VAL=0.9 TD=15.5n FALL=1
meas tran tp_d_c4_e2_br_pbr TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(pb4) VAL=0.9 TD=15.5n RISE=1
meas tran tg_d_c4_e2_br_gbf TRIG v(b) VAL=0.9 TD=15.5n RISE=1 TARG v(gb4) VAL=0.9 TD=15.5n FALL=1
* edge 3 at 17 ns: AB 11 -> 01
meas tran tp_d_c0_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb0) VAL=0.9 TD=16.5n FALL=1
meas tran tg_d_c0_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(xs0.x) VAL=0.9 TD=16.5n RISE=1
meas tran tp_d_c1_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb1) VAL=0.9 TD=16.5n FALL=1
meas tran tg_d_c1_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb1) VAL=0.9 TD=16.5n RISE=1
meas tran tp_d_c2_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb2) VAL=0.9 TD=16.5n FALL=1
meas tran tg_d_c2_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb2) VAL=0.9 TD=16.5n RISE=1
meas tran tg_d_c3_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb3) VAL=0.9 TD=16.5n RISE=1
meas tran tp_d_c4_e3_af_pbf TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(pb4) VAL=0.9 TD=16.5n FALL=1
meas tran tg_d_c4_e3_af_gbr TRIG v(a) VAL=0.9 TD=16.5n FALL=1 TARG v(gb4) VAL=0.9 TD=16.5n RISE=1
* edge 4 at 18 ns: AB 01 -> 00
meas tran tp_d_c0_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb0) VAL=0.9 TD=17.5n RISE=1
meas tran tp_d_c1_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb1) VAL=0.9 TD=17.5n RISE=1
meas tran tp_d_c2_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb2) VAL=0.9 TD=17.5n RISE=1
meas tran tp_d_c4_e4_bf_pbr TRIG v(b) VAL=0.9 TD=17.5n FALL=1 TARG v(pb4) VAL=0.9 TD=17.5n RISE=1
* edge 5 at 19 ns: AB 00 -> 01
meas tran tp_d_c0_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb0) VAL=0.9 TD=18.5n FALL=1
meas tran tp_d_c1_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb1) VAL=0.9 TD=18.5n FALL=1
meas tran tp_d_c2_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb2) VAL=0.9 TD=18.5n FALL=1
meas tran tp_d_c4_e5_br_pbf TRIG v(b) VAL=0.9 TD=18.5n RISE=1 TARG v(pb4) VAL=0.9 TD=18.5n FALL=1
* edge 6 at 20 ns: AB 01 -> 11
meas tran tp_d_c0_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb0) VAL=0.9 TD=19.5n RISE=1
meas tran tg_d_c0_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(xs0.x) VAL=0.9 TD=19.5n FALL=1
meas tran tp_d_c1_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb1) VAL=0.9 TD=19.5n RISE=1
meas tran tg_d_c1_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb1) VAL=0.9 TD=19.5n FALL=1
meas tran tp_d_c2_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb2) VAL=0.9 TD=19.5n RISE=1
meas tran tg_d_c2_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb2) VAL=0.9 TD=19.5n FALL=1
meas tran tg_d_c3_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb3) VAL=0.9 TD=19.5n FALL=1
meas tran tp_d_c4_e6_ar_pbr TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(pb4) VAL=0.9 TD=19.5n RISE=1
meas tran tg_d_c4_e6_ar_gbf TRIG v(a) VAL=0.9 TD=19.5n RISE=1 TARG v(gb4) VAL=0.9 TD=19.5n FALL=1
* edge 7 at 21 ns: AB 11 -> 10
meas tran tp_d_c0_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb0) VAL=0.9 TD=20.5n FALL=1
meas tran tg_d_c0_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(xs0.x) VAL=0.9 TD=20.5n RISE=1
meas tran tp_d_c1_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb1) VAL=0.9 TD=20.5n FALL=1
meas tran tg_d_c1_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb1) VAL=0.9 TD=20.5n RISE=1
meas tran tp_d_c2_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb2) VAL=0.9 TD=20.5n FALL=1
meas tran tg_d_c2_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb2) VAL=0.9 TD=20.5n RISE=1
meas tran tg_d_c3_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb3) VAL=0.9 TD=20.5n RISE=1
meas tran tp_d_c4_e7_bf_pbf TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(pb4) VAL=0.9 TD=20.5n FALL=1
meas tran tg_d_c4_e7_bf_gbr TRIG v(b) VAL=0.9 TD=20.5n FALL=1 TARG v(gb4) VAL=0.9 TD=20.5n RISE=1
* edge 8 at 22 ns: AB 10 -> 00
meas tran tp_d_c0_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb0) VAL=0.9 TD=21.5n RISE=1
meas tran tp_d_c1_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb1) VAL=0.9 TD=21.5n RISE=1
meas tran tp_d_c2_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb2) VAL=0.9 TD=21.5n RISE=1
meas tran tp_d_c4_e8_af_pbr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(pb4) VAL=0.9 TD=21.5n RISE=1
* edge 9 at 23 ns: AB 00 -> 11
meas tran tg_d_c0_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(xs0.x) VAL=0.9 TD=22.5n FALL=1
meas tran tg_d_c1_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb1) VAL=0.9 TD=22.5n FALL=1
meas tran tg_d_c2_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb2) VAL=0.9 TD=22.5n FALL=1
meas tran tg_d_c3_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb3) VAL=0.9 TD=22.5n FALL=1
meas tran tg_d_c4_e9_ar_gbf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(gb4) VAL=0.9 TD=22.5n FALL=1
* edge 10 at 24 ns: AB 11 -> 00
meas tran tg_d_c0_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(xs0.x) VAL=0.9 TD=23.5n RISE=1
meas tran tg_d_c1_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb1) VAL=0.9 TD=23.5n RISE=1
meas tran tg_d_c2_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb2) VAL=0.9 TD=23.5n RISE=1
meas tran tg_d_c3_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb3) VAL=0.9 TD=23.5n RISE=1
meas tran tg_d_c4_e10_af_gbr TRIG v(a) VAL=0.9 TD=23.5n FALL=1 TARG v(gb4) VAL=0.9 TD=23.5n RISE=1
* edge 11 at 25 ns: AB 00 -> 01
meas tran tp_d_c0_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb0) VAL=0.9 TD=24.5n FALL=1
meas tran tp_d_c1_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb1) VAL=0.9 TD=24.5n FALL=1
meas tran tp_d_c2_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb2) VAL=0.9 TD=24.5n FALL=1
meas tran tp_d_c4_e11_br_pbf TRIG v(b) VAL=0.9 TD=24.5n RISE=1 TARG v(pb4) VAL=0.9 TD=24.5n FALL=1
* edge 12 at 26 ns: AB 01 -> 10
* edge 13 at 27 ns: AB 10 -> 01
* edge 14 at 28 ns: AB 01 -> 00
meas tran tp_d_c0_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb0) VAL=0.9 TD=27.5n RISE=1
meas tran tp_d_c1_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb1) VAL=0.9 TD=27.5n RISE=1
meas tran tp_d_c2_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb2) VAL=0.9 TD=27.5n RISE=1
meas tran tp_d_c4_e14_bf_pbr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(pb4) VAL=0.9 TD=27.5n RISE=1
echo "---- simultaneous edges: p_bar extremes (should stay constant) and propagation into L1 / sum (C2) ----"
meas tran gp_d_c0_e9 MIN v(pb0) FROM=22.95n TO=23.6n
meas tran gw_d_c0_e9_w90 TRIG v(pb0) VAL=1.62 TD=22.95n FALL=1 TARG v(pb0) VAL=1.62 TD=22.95n RISE=1
meas tran gp_d_c1_e9 MIN v(pb1) FROM=22.95n TO=23.6n
meas tran gw_d_c1_e9_w90 TRIG v(pb1) VAL=1.62 TD=22.95n FALL=1 TARG v(pb1) VAL=1.62 TD=22.95n RISE=1
meas tran gw_d_c1_e9_w50 TRIG v(pb1) VAL=0.9 TD=22.95n FALL=1 TARG v(pb1) VAL=0.9 TD=22.95n RISE=1
meas tran gp_d_c2_e9 MIN v(pb2) FROM=22.95n TO=23.6n
meas tran gw_d_c2_e9_w90 TRIG v(pb2) VAL=1.62 TD=22.95n FALL=1 TARG v(pb2) VAL=1.62 TD=22.95n RISE=1
meas tran gp_d_c4_e9 MIN v(pb4) FROM=22.95n TO=23.6n
meas tran gw_d_c4_e9_w90 TRIG v(pb4) VAL=1.62 TD=22.95n FALL=1 TARG v(pb4) VAL=1.62 TD=22.95n RISE=1
meas tran dmin_d_g10_e9 MIN v(g10) FROM=22.95n TO=23.8n
meas tran dmax_d_g10_e9 MAX v(g10) FROM=22.95n TO=23.8n
meas tran dmin_d_p21_e9 MIN v(p21) FROM=22.95n TO=23.8n
meas tran dmax_d_p21_e9 MAX v(p21) FROM=22.95n TO=23.8n
meas tran dmin_d_s0_e9 MIN v(s0) FROM=22.95n TO=23.8n
meas tran dmax_d_s0_e9 MAX v(s0) FROM=22.95n TO=23.8n
meas tran gp_d_c0_e10 MIN v(pb0) FROM=23.95n TO=24.6n
meas tran gp_d_c1_e10 MIN v(pb1) FROM=23.95n TO=24.6n
meas tran gp_d_c2_e10 MIN v(pb2) FROM=23.95n TO=24.6n
meas tran gp_d_c4_e10 MIN v(pb4) FROM=23.95n TO=24.6n
meas tran dmin_d_g10_e10 MIN v(g10) FROM=23.95n TO=24.8n
meas tran dmax_d_g10_e10 MAX v(g10) FROM=23.95n TO=24.8n
meas tran dmin_d_p21_e10 MIN v(p21) FROM=23.95n TO=24.8n
meas tran dmax_d_p21_e10 MAX v(p21) FROM=23.95n TO=24.8n
meas tran dmin_d_s0_e10 MIN v(s0) FROM=23.95n TO=24.8n
meas tran dmax_d_s0_e10 MAX v(s0) FROM=23.95n TO=24.8n
meas tran gp_d_c0_e12 MAX v(pb0) FROM=25.95n TO=26.6n
meas tran gp_d_c1_e12 MAX v(pb1) FROM=25.95n TO=26.6n
meas tran gp_d_c2_e12 MAX v(pb2) FROM=25.95n TO=26.6n
meas tran gp_d_c4_e12 MAX v(pb4) FROM=25.95n TO=26.6n
meas tran dmin_d_g10_e12 MIN v(g10) FROM=25.95n TO=26.8n
meas tran dmax_d_g10_e12 MAX v(g10) FROM=25.95n TO=26.8n
meas tran dmin_d_p21_e12 MIN v(p21) FROM=25.95n TO=26.8n
meas tran dmax_d_p21_e12 MAX v(p21) FROM=25.95n TO=26.8n
meas tran dmin_d_s0_e12 MIN v(s0) FROM=25.95n TO=26.8n
meas tran dmax_d_s0_e12 MAX v(s0) FROM=25.95n TO=26.8n
meas tran gp_d_c0_e13 MAX v(pb0) FROM=26.95n TO=27.6n
meas tran gp_d_c1_e13 MAX v(pb1) FROM=26.95n TO=27.6n
meas tran gp_d_c2_e13 MAX v(pb2) FROM=26.95n TO=27.6n
meas tran gp_d_c4_e13 MAX v(pb4) FROM=26.95n TO=27.6n
meas tran dmin_d_g10_e13 MIN v(g10) FROM=26.95n TO=27.8n
meas tran dmax_d_g10_e13 MAX v(g10) FROM=26.95n TO=27.8n
meas tran dmin_d_p21_e13 MIN v(p21) FROM=26.95n TO=27.8n
meas tran dmax_d_p21_e13 MAX v(p21) FROM=26.95n TO=27.8n
meas tran dmin_d_s0_e13 MIN v(s0) FROM=26.95n TO=27.8n
meas tran dmax_d_s0_e13 MAX v(s0) FROM=26.95n TO=27.8n
echo "---- average power per circuit (own gate supply only), 15-43 ns = 2 whole 14 ns patterns ----"
meas tran idd_d_c0 AVG i(vdd0) FROM=15n TO=43n
let p_d_c0 = -idd_d_c0*1.8
print p_d_c0
meas tran idd_d_c1 AVG i(vdd1) FROM=15n TO=43n
let p_d_c1 = -idd_d_c1*1.8
print p_d_c1
meas tran idd_d_c2 AVG i(vdd2) FROM=15n TO=43n
let p_d_c2 = -idd_d_c2*1.8
print p_d_c2
meas tran idd_d_c3 AVG i(vdd3) FROM=15n TO=43n
let p_d_c3 = -idd_d_c3*1.8
print p_d_c3
meas tran idd_d_c4 AVG i(vdd4) FROM=15n TO=43n
let p_d_c4 = -idd_d_c4*1.8
print p_d_c4
.endc
.end
