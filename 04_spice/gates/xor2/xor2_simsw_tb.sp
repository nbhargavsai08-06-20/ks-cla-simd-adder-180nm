* xor2_simsw_tb.sp  --  Step 4D: XOR2 (T2) simultaneous A/B switching (hazard) test
* Bhargav Sai N, 2025102032
*
* Technology : TSMC 180 nm BSIM3v3.2 (LEVEL 8), models CMOSN / CMOSP, used in place.
*              Run from 04_spice/gates/xor2/, the include ../../../given_by_prof/TSMC_180nm.txt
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
* Load       : one reference inverter = FO1 on separate VDDL (same as the main test).
* Inputs     : ideal PWL, 50 ps edges. 6 ns pattern, repeated 3x, cycles start at 1, 7, 13 ns.
*              Both inputs switch at the SAME instant on edges 1, 2, 4, 5 (no skew).
*                 edge k   :     1     2     3     4     5     6
*                 AB       : 00>11 11>00 00>01 01>10 10>01 01>00
*              (edges 3 and 6 are single-input set-up edges). Measurements: cycle 2 (7-13 ns).
* Run        : ngspice -b xor2_simsw_tb.sp -o logs/xor2_simsw_tb.log   (from 04_spice/gates/xor2)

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

* XOR2 (T2) = AOI21(A, B; C = z), z = NOR2(A, B)   -- proposal Sec. 4.3
* proposal device name -> instance:  MNZ1->XNZ1  MNZ2->XNZ2  MPZ1->XPZ1  MPZ2->XPZ2
*                                    MNA->XNA  MNB->XNB  MNC->XNC  MPA->XPA  MPB->XPB  MPC->XPC
.subckt xor2c a b y vdd gnd
* internal NOR2 (Step 4B cell): parallel NMOS 10 lambda, series PMOS 40 lambda (A inner, next to z)
XNZ1 z  a gnd gnd nfet W={10*lambda}
XNZ2 z  b gnd gnd nfet W={10*lambda}
XPZ1 z  a q0  vdd pfet W={40*lambda}
XPZ2 q0 b vdd vdd pfet W={40*lambda}
* AOI21 (Step 4C cell): pull-down MNA (inner, next to Y) series MNB 20 lambda, parallel MNC (gate z) 10 lambda
XNA  y  a n1  gnd nfet W={20*lambda}
XNB  n1 b gnd gnd nfet W={20*lambda}
XNC  y  z gnd gnd nfet W={10*lambda}
* pull-up: MPA || MPB (at VDD) 40 lambda, in series with MPC (gate z, next to Y) 40 lambda
XPA  p1 a vdd vdd pfet W={40*lambda}
XPB  p1 b vdd vdd pfet W={40*lambda}
XPC  y  z p1  vdd pfet W={40*lambda}
.ends xor2c

VDD  vdd  0 {supply}
VDDL vddl 0 {supply}
VA a 0 PWL(
+ 0.000n 0 1.000n 0 1.050n {supply} 2.000n {supply}
+ 2.050n 0 4.000n 0 4.050n {supply} 5.000n {supply}
+ 5.050n 0 7.000n 0 7.050n {supply} 8.000n {supply}
+ 8.050n 0 10.000n 0 10.050n {supply} 11.000n {supply}
+ 11.050n 0 13.000n 0 13.050n {supply} 14.000n {supply}
+ 14.050n 0 16.000n 0 16.050n {supply} 17.000n {supply}
+ 17.050n 0 19.000n 0 )
VB b 0 PWL(
+ 0.000n 0 1.000n 0 1.050n {supply} 2.000n {supply}
+ 2.050n 0 3.000n 0 3.050n {supply} 4.000n {supply}
+ 4.050n 0 5.000n 0 5.050n {supply} 6.000n {supply}
+ 6.050n 0 7.000n 0 7.050n {supply} 8.000n {supply}
+ 8.050n 0 9.000n 0 9.050n {supply} 10.000n {supply}
+ 10.050n 0 11.000n 0 11.050n {supply} 12.000n {supply}
+ 12.050n 0 13.000n 0 13.050n {supply} 14.000n {supply}
+ 14.050n 0 15.000n 0 15.050n {supply} 16.000n {supply}
+ 16.050n 0 17.000n 0 17.050n {supply} 18.000n {supply}
+ 18.050n 0 19.000n 0 )

XG    a b y vdd 0 xor2c
XLOAD y yl vddl 0 inv

.tran 1p 19n

.control
echo "==== RUN 1: ldiff = 0 (primary) ===="
run
set curplottitle="Bhargav-2025102032-Step4D-xor2-simsw"
echo "---- final values: AVG v(y) 0.5-0.9 ns after each edge ----"
let pass = 1
meas tran vy_e1_11 AVG v(y) FROM=7.5n TO=7.9n
meas tran vy_e2_00 AVG v(y) FROM=8.5n TO=8.9n
meas tran vy_e3_01 AVG v(y) FROM=9.5n TO=9.9n
meas tran vy_e4_10 AVG v(y) FROM=10.5n TO=10.9n
meas tran vy_e5_01 AVG v(y) FROM=11.5n TO=11.9n
meas tran vy_e6_00 AVG v(y) FROM=12.5n TO=12.9n
if vy_e1_11 < 0.18
  echo "edge 1 AB 00->11 final: expected y=0  PASS"
else
  echo "edge 1 AB 00->11 final: expected y=0  FAIL"
  let pass = 0
end
if vy_e2_00 < 0.18
  echo "edge 2 AB 11->00 final: expected y=0  PASS"
else
  echo "edge 2 AB 11->00 final: expected y=0  FAIL"
  let pass = 0
end
if vy_e3_01 > 1.62
  echo "edge 3 AB 00->01 final: expected y=1  PASS"
else
  echo "edge 3 AB 00->01 final: expected y=1  FAIL"
  let pass = 0
end
if vy_e4_10 > 1.62
  echo "edge 4 AB 01->10 final: expected y=1  PASS"
else
  echo "edge 4 AB 01->10 final: expected y=1  FAIL"
  let pass = 0
end
if vy_e5_01 > 1.62
  echo "edge 5 AB 10->01 final: expected y=1  PASS"
else
  echo "edge 5 AB 10->01 final: expected y=1  FAIL"
  let pass = 0
end
if vy_e6_00 < 0.18
  echo "edge 6 AB 01->00 final: expected y=0  PASS"
else
  echo "edge 6 AB 01->00 final: expected y=0  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "FINAL VALUES XOR2: PASS (6/6)"
else
  echo "FINAL VALUES XOR2: FAIL"
end
echo "---- simultaneous edges: output and internal-node extremes, 0.05 ns before to 0.6 ns after ----"
* edge 1 at 7 ns: AB 00 -> 11, y should stay 0
meas tran gy_e1_00_11 MAX v(y) FROM=6.95n TO=7.6n
meas tran gyt_e1_00_11 MAX_AT v(y) FROM=6.95n TO=7.6n
meas tran gx_e1_00_11 MIN v(xg.z) FROM=6.95n TO=7.6n
meas tran gxx_e1_00_11 MAX v(xg.z) FROM=6.95n TO=7.6n
meas tran tx_e1_ar_zf TRIG v(a) VAL=0.9 TD=6.5n RISE=1 TARG v(xg.z) VAL=0.9 TD=6.5n FALL=1
* edge 2 at 8 ns: AB 11 -> 00, y should stay 0
meas tran gy_e2_11_00 MAX v(y) FROM=7.95n TO=8.6n
meas tran gyt_e2_11_00 MAX_AT v(y) FROM=7.95n TO=8.6n
meas tran gx_e2_11_00 MIN v(xg.z) FROM=7.95n TO=8.6n
meas tran gxx_e2_11_00 MAX v(xg.z) FROM=7.95n TO=8.6n
meas tran gw_e2_w10 TRIG v(y) VAL=0.18 TD=7.95n RISE=1 TARG v(y) VAL=0.18 TD=7.95n FALL=1
meas tran tx_e2_af_zr TRIG v(a) VAL=0.9 TD=7.5n FALL=1 TARG v(xg.z) VAL=0.9 TD=7.5n RISE=1
* edge 4 at 10 ns: AB 01 -> 10, y should stay 1
meas tran gy_e4_01_10 MIN v(y) FROM=9.95n TO=10.6n
meas tran gyt_e4_01_10 MIN_AT v(y) FROM=9.95n TO=10.6n
meas tran gx_e4_01_10 MIN v(xg.z) FROM=9.95n TO=10.6n
meas tran gxx_e4_01_10 MAX v(xg.z) FROM=9.95n TO=10.6n
* edge 5 at 11 ns: AB 10 -> 01, y should stay 1
meas tran gy_e5_10_01 MIN v(y) FROM=10.95n TO=11.6n
meas tran gyt_e5_10_01 MIN_AT v(y) FROM=10.95n TO=11.6n
meas tran gx_e5_10_01 MIN v(xg.z) FROM=10.95n TO=11.6n
meas tran gxx_e5_10_01 MAX v(xg.z) FROM=10.95n TO=11.6n
wrdata xor2_simsw_tb_waves.txt v(a) v(b) v(xg.z) v(y) i(vdd)
write xor2_simsw_tb.raw v(a) v(b) v(xg.z) v(xg.n1) v(xg.p1) v(y) v(yl) i(vdd)
echo "==== RUN 2: ldiff = 5 lambda = 0.45u (ESTIMATED diffusion sensitivity, not MAGIC-extracted) ===="
alterparam ldiff=0.45u
reset
run
echo "---- final values: AVG v(y) 0.5-0.9 ns after each edge ----"
let pass = 1
meas tran vy_d_e1_11 AVG v(y) FROM=7.5n TO=7.9n
meas tran vy_d_e2_00 AVG v(y) FROM=8.5n TO=8.9n
meas tran vy_d_e3_01 AVG v(y) FROM=9.5n TO=9.9n
meas tran vy_d_e4_10 AVG v(y) FROM=10.5n TO=10.9n
meas tran vy_d_e5_01 AVG v(y) FROM=11.5n TO=11.9n
meas tran vy_d_e6_00 AVG v(y) FROM=12.5n TO=12.9n
if vy_d_e1_11 < 0.18
  echo "edge 1 AB 00->11 final: expected y=0  PASS"
else
  echo "edge 1 AB 00->11 final: expected y=0  FAIL"
  let pass = 0
end
if vy_d_e2_00 < 0.18
  echo "edge 2 AB 11->00 final: expected y=0  PASS"
else
  echo "edge 2 AB 11->00 final: expected y=0  FAIL"
  let pass = 0
end
if vy_d_e3_01 > 1.62
  echo "edge 3 AB 00->01 final: expected y=1  PASS"
else
  echo "edge 3 AB 00->01 final: expected y=1  FAIL"
  let pass = 0
end
if vy_d_e4_10 > 1.62
  echo "edge 4 AB 01->10 final: expected y=1  PASS"
else
  echo "edge 4 AB 01->10 final: expected y=1  FAIL"
  let pass = 0
end
if vy_d_e5_01 > 1.62
  echo "edge 5 AB 10->01 final: expected y=1  PASS"
else
  echo "edge 5 AB 10->01 final: expected y=1  FAIL"
  let pass = 0
end
if vy_d_e6_00 < 0.18
  echo "edge 6 AB 01->00 final: expected y=0  PASS"
else
  echo "edge 6 AB 01->00 final: expected y=0  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "FINAL VALUES XOR2 (run 2): PASS (6/6)"
else
  echo "FINAL VALUES XOR2 (run 2): FAIL"
end
echo "---- simultaneous edges: output and internal-node extremes, 0.05 ns before to 0.6 ns after ----"
* edge 1 at 7 ns: AB 00 -> 11, y should stay 0
meas tran gy_d_e1_00_11 MAX v(y) FROM=6.95n TO=7.6n
meas tran gyt_d_e1_00_11 MAX_AT v(y) FROM=6.95n TO=7.6n
meas tran gx_d_e1_00_11 MIN v(xg.z) FROM=6.95n TO=7.6n
meas tran gxx_d_e1_00_11 MAX v(xg.z) FROM=6.95n TO=7.6n
meas tran gw_d_e1_w10 TRIG v(y) VAL=0.18 TD=6.95n RISE=1 TARG v(y) VAL=0.18 TD=6.95n FALL=1
meas tran tx_d_e1_ar_zf TRIG v(a) VAL=0.9 TD=6.5n RISE=1 TARG v(xg.z) VAL=0.9 TD=6.5n FALL=1
* edge 2 at 8 ns: AB 11 -> 00, y should stay 0
meas tran gy_d_e2_11_00 MAX v(y) FROM=7.95n TO=8.6n
meas tran gyt_d_e2_11_00 MAX_AT v(y) FROM=7.95n TO=8.6n
meas tran gx_d_e2_11_00 MIN v(xg.z) FROM=7.95n TO=8.6n
meas tran gxx_d_e2_11_00 MAX v(xg.z) FROM=7.95n TO=8.6n
meas tran gw_d_e2_w10 TRIG v(y) VAL=0.18 TD=7.95n RISE=1 TARG v(y) VAL=0.18 TD=7.95n FALL=1
meas tran tx_d_e2_af_zr TRIG v(a) VAL=0.9 TD=7.5n FALL=1 TARG v(xg.z) VAL=0.9 TD=7.5n RISE=1
* edge 4 at 10 ns: AB 01 -> 10, y should stay 1
meas tran gy_d_e4_01_10 MIN v(y) FROM=9.95n TO=10.6n
meas tran gyt_d_e4_01_10 MIN_AT v(y) FROM=9.95n TO=10.6n
meas tran gx_d_e4_01_10 MIN v(xg.z) FROM=9.95n TO=10.6n
meas tran gxx_d_e4_01_10 MAX v(xg.z) FROM=9.95n TO=10.6n
* edge 5 at 11 ns: AB 10 -> 01, y should stay 1
meas tran gy_d_e5_10_01 MIN v(y) FROM=10.95n TO=11.6n
meas tran gyt_d_e5_10_01 MIN_AT v(y) FROM=10.95n TO=11.6n
meas tran gx_d_e5_10_01 MIN v(xg.z) FROM=10.95n TO=11.6n
meas tran gxx_d_e5_10_01 MAX v(xg.z) FROM=10.95n TO=11.6n
wrdata xor2_simsw_tb_waves_run2.txt v(a) v(b) v(xg.z) v(y) i(vdd)
.endc
.end
