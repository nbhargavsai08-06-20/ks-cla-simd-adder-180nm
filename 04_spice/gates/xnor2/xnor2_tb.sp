* xnor2_tb.sp  --  Step 4D: static CMOS XNOR2 (T2) single-input characterisation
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
* Load       : one reference inverter (Wn/Wp = 10/20 lambda) = FO1, on separate VDDL.
* Inputs     : ideal PWL, 50 ps edges, ONE input changes per edge. 8 ns pattern (1 edge/ns)
*              covering all 8 single-input transitions, repeated 3x; cycles start at 1, 9, 17 ns.
*              Initial AB = 00.  Measurements: cycle 2 (9-17 ns). Power: cycles 2-3 (9-25 ns).
*                 edge k   :     1     2     3     4     5     6     7     8
*                 edge     :    A+    B+    A-    B-    B+    A+    B-    A-
*                 AB after :    10    11    01    00    01    11    10    00
*                 Y after  :     0     1     0     1     0     1     0     1
*              edge k of cycle 2 is at t = 9 + (k-1) ns.
* Internal   : node x of the cell is saved as v(xg.x).
* Run        : ngspice -b xnor2_tb.sp -o logs/xnor2_tb.log   (from 04_spice/gates/xnor2)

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

VDD  vdd  0 {supply}
VDDL vddl 0 {supply}
VA a 0 PWL(
+ 0.000n 0 1.000n 0 1.050n {supply} 3.000n {supply}
+ 3.050n 0 6.000n 0 6.050n {supply} 8.000n {supply}
+ 8.050n 0 9.000n 0 9.050n {supply} 11.000n {supply}
+ 11.050n 0 14.000n 0 14.050n {supply} 16.000n {supply}
+ 16.050n 0 17.000n 0 17.050n {supply} 19.000n {supply}
+ 19.050n 0 22.000n 0 22.050n {supply} 24.000n {supply}
+ 24.050n 0 25.000n 0 )
VB b 0 PWL(
+ 0.000n 0 2.000n 0 2.050n {supply} 4.000n {supply}
+ 4.050n 0 5.000n 0 5.050n {supply} 7.000n {supply}
+ 7.050n 0 10.000n 0 10.050n {supply} 12.000n {supply}
+ 12.050n 0 13.000n 0 13.050n {supply} 15.000n {supply}
+ 15.050n 0 18.000n 0 18.050n {supply} 20.000n {supply}
+ 20.050n 0 21.000n 0 21.050n {supply} 23.000n {supply}
+ 23.050n 0 25.000n 0 )

XG    a b y vdd 0 xnor2c
XLOAD y yl vddl 0 inv

.tran 1p 25n

.control
echo "==== RUN 1: ldiff = 0 (no diffusion capacitance, primary) ===="
run
* curplottitle must be set after run (setting it before run crashes ngspice-42 in batch mode)
set curplottitle="Bhargav-2025102032-Step4D-xnor2"
echo "---- truth table: AVG v(y) 0.4-0.9 ns after each edge of cycle 2 (every state checked twice) ----"
let pass = 1
meas tran vy_e1_10 AVG v(y) FROM=9.4n TO=9.9n
meas tran vy_e2_11 AVG v(y) FROM=10.4n TO=10.9n
meas tran vy_e3_01 AVG v(y) FROM=11.4n TO=11.9n
meas tran vy_e4_00 AVG v(y) FROM=12.4n TO=12.9n
meas tran vy_e5_01 AVG v(y) FROM=13.4n TO=13.9n
meas tran vy_e6_11 AVG v(y) FROM=14.4n TO=14.9n
meas tran vy_e7_10 AVG v(y) FROM=15.4n TO=15.9n
meas tran vy_e8_00 AVG v(y) FROM=16.4n TO=16.9n
if vy_e1_10 < 0.18
  echo "edge 1 AB=10: expected y=0  PASS"
else
  echo "edge 1 AB=10: expected y=0  FAIL"
  let pass = 0
end
if vy_e2_11 > 1.62
  echo "edge 2 AB=11: expected y=1  PASS"
else
  echo "edge 2 AB=11: expected y=1  FAIL"
  let pass = 0
end
if vy_e3_01 < 0.18
  echo "edge 3 AB=01: expected y=0  PASS"
else
  echo "edge 3 AB=01: expected y=0  FAIL"
  let pass = 0
end
if vy_e4_00 > 1.62
  echo "edge 4 AB=00: expected y=1  PASS"
else
  echo "edge 4 AB=00: expected y=1  FAIL"
  let pass = 0
end
if vy_e5_01 < 0.18
  echo "edge 5 AB=01: expected y=0  PASS"
else
  echo "edge 5 AB=01: expected y=0  FAIL"
  let pass = 0
end
if vy_e6_11 > 1.62
  echo "edge 6 AB=11: expected y=1  PASS"
else
  echo "edge 6 AB=11: expected y=1  FAIL"
  let pass = 0
end
if vy_e7_10 < 0.18
  echo "edge 7 AB=10: expected y=0  PASS"
else
  echo "edge 7 AB=10: expected y=0  FAIL"
  let pass = 0
end
if vy_e8_00 > 1.62
  echo "edge 8 AB=00: expected y=1  PASS"
else
  echo "edge 8 AB=00: expected y=1  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "TRUTH TABLE XNOR2: PASS (8/8)"
else
  echo "TRUTH TABLE XNOR2: FAIL"
end
echo "---- output levels ----"
meas tran voh AVG v(y) FROM=10.4n TO=10.9n
meas tran vol AVG v(y) FROM=9.4n TO=9.9n
meas tran voh_max MAX v(y) FROM=10.4n TO=10.9n
meas tran vol_min MIN v(y) FROM=9.4n TO=9.9n
echo "---- delays (50 %-50 %) and output transition times (10-90 %), cycle 2, all 8 single-input edges ----"
* edge 1 at 9 ns: AB 00 -> 10 (Arise, B=0), y 1 -> 0
meas tran tp_e1_ar_yf TRIG v(a) VAL=0.9 TD=8.5n RISE=1 TARG v(y) VAL=0.9 TD=8.5n FALL=1
meas tran tt_e1_yf TRIG v(y) VAL=1.62 TD=8.5n FALL=1 TARG v(y) VAL=0.18 TD=8.5n FALL=1
* edge 2 at 10 ns: AB 10 -> 11 (Brise, A=1), y 0 -> 1
meas tran tp_e2_br_yr TRIG v(b) VAL=0.9 TD=9.5n RISE=1 TARG v(y) VAL=0.9 TD=9.5n RISE=1
meas tran tt_e2_yr TRIG v(y) VAL=0.18 TD=9.5n RISE=1 TARG v(y) VAL=1.62 TD=9.5n RISE=1
* edge 3 at 11 ns: AB 11 -> 01 (Afall, B=1), y 1 -> 0
meas tran tp_e3_af_yf TRIG v(a) VAL=0.9 TD=10.5n FALL=1 TARG v(y) VAL=0.9 TD=10.5n FALL=1
meas tran tt_e3_yf TRIG v(y) VAL=1.62 TD=10.5n FALL=1 TARG v(y) VAL=0.18 TD=10.5n FALL=1
* edge 4 at 12 ns: AB 01 -> 00 (Bfall, A=0), y 0 -> 1
meas tran tp_e4_bf_yr TRIG v(b) VAL=0.9 TD=11.5n FALL=1 TARG v(y) VAL=0.9 TD=11.5n RISE=1
meas tran tt_e4_yr TRIG v(y) VAL=0.18 TD=11.5n RISE=1 TARG v(y) VAL=1.62 TD=11.5n RISE=1
* edge 5 at 13 ns: AB 00 -> 01 (Brise, A=0), y 1 -> 0
meas tran tp_e5_br_yf TRIG v(b) VAL=0.9 TD=12.5n RISE=1 TARG v(y) VAL=0.9 TD=12.5n FALL=1
meas tran tt_e5_yf TRIG v(y) VAL=1.62 TD=12.5n FALL=1 TARG v(y) VAL=0.18 TD=12.5n FALL=1
* edge 6 at 14 ns: AB 01 -> 11 (Arise, B=1), y 0 -> 1
meas tran tp_e6_ar_yr TRIG v(a) VAL=0.9 TD=13.5n RISE=1 TARG v(y) VAL=0.9 TD=13.5n RISE=1
meas tran tt_e6_yr TRIG v(y) VAL=0.18 TD=13.5n RISE=1 TARG v(y) VAL=1.62 TD=13.5n RISE=1
* edge 7 at 15 ns: AB 11 -> 10 (Bfall, A=1), y 1 -> 0
meas tran tp_e7_bf_yf TRIG v(b) VAL=0.9 TD=14.5n FALL=1 TARG v(y) VAL=0.9 TD=14.5n FALL=1
meas tran tt_e7_yf TRIG v(y) VAL=1.62 TD=14.5n FALL=1 TARG v(y) VAL=0.18 TD=14.5n FALL=1
* edge 8 at 16 ns: AB 10 -> 00 (Afall, B=0), y 0 -> 1
meas tran tp_e8_af_yr TRIG v(a) VAL=0.9 TD=15.5n FALL=1 TARG v(y) VAL=0.9 TD=15.5n RISE=1
meas tran tt_e8_yr TRIG v(y) VAL=0.18 TD=15.5n RISE=1 TARG v(y) VAL=1.62 TD=15.5n RISE=1
echo "---- internal node x: 50 % delay from the switching input on edges that change x; extremes on edges that must not ----"
meas tran gx_e1_xhi MIN v(xg.x) FROM=8.95n TO=9.5n
meas tran tx_e2_br_xf TRIG v(b) VAL=0.9 TD=9.5n RISE=1 TARG v(xg.x) VAL=0.9 TD=9.5n FALL=1
meas tran tx_e3_af_xr TRIG v(a) VAL=0.9 TD=10.5n FALL=1 TARG v(xg.x) VAL=0.9 TD=10.5n RISE=1
meas tran gx_e4_xhi MIN v(xg.x) FROM=11.95n TO=12.5n
meas tran gx_e5_xhi MIN v(xg.x) FROM=12.95n TO=13.5n
meas tran tx_e6_ar_xf TRIG v(a) VAL=0.9 TD=13.5n RISE=1 TARG v(xg.x) VAL=0.9 TD=13.5n FALL=1
meas tran tx_e7_bf_xr TRIG v(b) VAL=0.9 TD=14.5n FALL=1 TARG v(xg.x) VAL=0.9 TD=14.5n RISE=1
meas tran gx_e8_xhi MIN v(xg.x) FROM=15.95n TO=16.5n
echo "---- average power of the gate (VDD only), 9-25 ns = 2 whole 8 ns patterns ----"
meas tran idd_avg AVG i(vdd) FROM=9n TO=25n
let pavg = -idd_avg*1.8
print pavg
wrdata xnor2_tb_waves.txt v(a) v(b) v(xg.x) v(y) i(vdd)
write xnor2_tb.raw v(a) v(b) v(xg.x) v(xg.n1) v(xg.p1) v(y) v(yl) i(vdd)
echo "==== RUN 2: ldiff = 5 lambda = 0.45u (ESTIMATED diffusion sensitivity, not MAGIC-extracted) ===="
alterparam ldiff=0.45u
reset
run
meas tran td_e1_ar_yf TRIG v(a) VAL=0.9 TD=8.5n RISE=1 TARG v(y) VAL=0.9 TD=8.5n FALL=1
meas tran td_e2_br_yr TRIG v(b) VAL=0.9 TD=9.5n RISE=1 TARG v(y) VAL=0.9 TD=9.5n RISE=1
meas tran td_e3_af_yf TRIG v(a) VAL=0.9 TD=10.5n FALL=1 TARG v(y) VAL=0.9 TD=10.5n FALL=1
meas tran td_e4_bf_yr TRIG v(b) VAL=0.9 TD=11.5n FALL=1 TARG v(y) VAL=0.9 TD=11.5n RISE=1
meas tran td_e5_br_yf TRIG v(b) VAL=0.9 TD=12.5n RISE=1 TARG v(y) VAL=0.9 TD=12.5n FALL=1
meas tran td_e6_ar_yr TRIG v(a) VAL=0.9 TD=13.5n RISE=1 TARG v(y) VAL=0.9 TD=13.5n RISE=1
meas tran td_e7_bf_yf TRIG v(b) VAL=0.9 TD=14.5n FALL=1 TARG v(y) VAL=0.9 TD=14.5n FALL=1
meas tran td_e8_af_yr TRIG v(a) VAL=0.9 TD=15.5n FALL=1 TARG v(y) VAL=0.9 TD=15.5n RISE=1
meas tran idd_avg_d AVG i(vdd) FROM=9n TO=25n
let pavg_d = -idd_avg_d*1.8
print pavg_d
wrdata xnor2_tb_waves_run2.txt v(a) v(b) v(xg.x) v(y) i(vdd)
.endc
.end
