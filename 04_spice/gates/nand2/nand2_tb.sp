* nand2_tb.sp  --  Step 4B: static CMOS NAND2 characterisation
* Bhargav Sai N, 2025102032
*
* Technology : TSMC 180 nm BSIM3v3.2 (LEVEL 8), models CMOSN / CMOSP, used in place from
*              the project root through a relative path (READ-ONLY, not copied). The
*              relative path resolves to C:\Sem 3\vlsi_pro\given_by_prof\TSMC_180nm.txt
*              (= "/mnt/c/Sem 3/vlsi_pro/given_by_prof/TSMC_180nm.txt" in WSL) when run from
*              04_spice/gates/nand2/, exactly as in Step 4A.
* Supply     : VDD = 1.8 V, TEMP = 27 C (= TNOM, NGSPICE default; same as Step 4A).
* lambda     : 0.09 um.  All L = 2 lambda = 0.18 um.
* NAND2      : Y = not(A.B). Two series NMOS, Wn = 20 lambda = 1.80 um each;
*              two parallel PMOS, Wp = 20 lambda = 1.80 um each.
*              Stack order: MNA (gate A) is next to the output Y, MNB (gate B) next to GND.
* Load       : one reference inverter (Wn/Wp = 10/20 lambda) = FO1, on its own supply
*              VDDL so that i(VDD) contains only the NAND2 (same as inverter_tb.sp).
* Inputs     : ideal PWL sources, 50 ps edges (same edge as Step 4A). One input changes
*              at a time. 8 ns pattern, repeated 3 times (cycles start at 1, 9, 17 ns):
*                 t(cycle)  0    1    2    3    4    5    6    7   (ns)
*                 edge      A+   B+   B-   A-   B+   A+   A-   B-
*                 AB after  10   11   10   00   01   11   01   00
*              Measurements use cycle 2 (9-17 ns); power uses cycles 2-3 (9-25 ns).
* Diffusion  : param ldiff. Run 1 ldiff = 0 (no junction cap, primary, as Step 4A
*              Run 1). Run 2 ldiff = 5 lambda, W&H Fig. 8.10 convention (ESTIMATE).
* Run        : ngspice -b nand2_tb.sp -o logs/nand2_tb.log   (from 04_spice/gates/nand2)

.include ../../../given_by_prof/TSMC_180nm.txt

.param lambda=0.09u
.param lch={2*lambda}
.param supply=1.8
.param ldiff=0
.param wn_g={20*lambda} wp_g={20*lambda}

* MOSFET wrappers: adds AD/AS/PD/PS from ldiff (all zero when ldiff = 0)
.subckt nfet d g s b W=1u
MN d g s b CMOSN W={W} L={lch} AD={W*ldiff} AS={W*ldiff} PD={(ldiff>0)*2*(W+ldiff)} PS={(ldiff>0)*2*(W+ldiff)}
.ends nfet
.subckt pfet d g s b W=1u
MP d g s b CMOSP W={W} L={lch} AD={W*ldiff} AS={W*ldiff} PD={(ldiff>0)*2*(W+ldiff)} PS={(ldiff>0)*2*(W+ldiff)}
.ends pfet

* reference inverter (Step 4A unit inverter), used only as the FO1 load
.subckt inv in out vdd gnd
XP out in vdd vdd pfet W={20*lambda}
XN out in gnd gnd nfet W={10*lambda}
.ends inv

.subckt nand2 a b y vdd gnd
* pull-up: two PMOS in parallel
XPA y a vdd vdd pfet W={wp_g}
XPB y b vdd vdd pfet W={wp_g}
* pull-down: two NMOS in series, A next to the output
XNA y a n1  gnd nfet W={wn_g}
XNB n1 b gnd gnd nfet W={wn_g}
.ends nand2

VDD  vdd  0 {supply}
VDDL vddl 0 {supply}
VA a 0 PWL(
+ 0.000n 0 1.000n 0 1.050n {supply} 4.000n {supply}
+ 4.050n 0 6.000n 0 6.050n {supply} 7.000n {supply}
+ 7.050n 0 9.000n 0 9.050n {supply} 12.000n {supply}
+ 12.050n 0 14.000n 0 14.050n {supply} 15.000n {supply}
+ 15.050n 0 17.000n 0 17.050n {supply} 20.000n {supply}
+ 20.050n 0 22.000n 0 22.050n {supply} 23.000n {supply}
+ 23.050n 0 25.000n 0 )
VB b 0 PWL(
+ 0.000n 0 2.000n 0 2.050n {supply} 3.000n {supply}
+ 3.050n 0 5.000n 0 5.050n {supply} 8.000n {supply}
+ 8.050n 0 10.000n 0 10.050n {supply} 11.000n {supply}
+ 11.050n 0 13.000n 0 13.050n {supply} 16.000n {supply}
+ 16.050n 0 18.000n 0 18.050n {supply} 19.000n {supply}
+ 19.050n 0 21.000n 0 21.050n {supply} 24.000n {supply}
+ 24.050n 0 25.000n 0 )

XG    a b y vdd 0 nand2
XLOAD y yl vddl 0 inv

.tran 1p 25n

.control
echo "==== RUN 1: ldiff = 0 (no diffusion capacitance, primary) ===="
run
* curplottitle must be set after run (setting it before run crashes ngspice-42 in batch mode)
set curplottitle="Bhargav-2025102032-Step4B-nand2"
echo "---- truth table: AVG v(y) in the middle of each input state (cycle 2) ----"
meas tran vy_10 AVG v(y) FROM=9.4n TO=9.9n
meas tran vy_11 AVG v(y) FROM=10.4n TO=10.9n
meas tran vy_00 AVG v(y) FROM=12.4n TO=12.9n
meas tran vy_01 AVG v(y) FROM=13.4n TO=13.9n
let pass = 1
if vy_10 > 1.62
  echo "AB=10: expected Y=1  PASS"
else
  echo "AB=10: expected Y=1  FAIL"
  let pass = 0
end
if vy_11 < 0.18
  echo "AB=11: expected Y=0  PASS"
else
  echo "AB=11: expected Y=0  FAIL"
  let pass = 0
end
if vy_00 > 1.62
  echo "AB=00: expected Y=1  PASS"
else
  echo "AB=00: expected Y=1  FAIL"
  let pass = 0
end
if vy_01 > 1.62
  echo "AB=01: expected Y=1  PASS"
else
  echo "AB=01: expected Y=1  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "TRUTH TABLE NAND2: PASS (4/4)"
else
  echo "TRUTH TABLE NAND2: FAIL"
end
echo "---- output levels ----"
meas tran voh AVG v(y) FROM=9.4n TO=9.9n
meas tran vol AVG v(y) FROM=10.4n TO=10.9n
echo "---- delays (50 %-50 %) and transition times (10-90 %), cycle 2 ----"
* edge at 10 ns: b rises, y falls
meas tran tp_b_r_yf TRIG v(b) VAL=0.9 TD=9.5n RISE=1 TARG v(y) VAL=0.9 TD=9.5n FALL=1
meas tran tt_b_r_yf TRIG v(y) VAL=1.62 TD=9.5n FALL=1 TARG v(y) VAL=0.18 TD=9.5n FALL=1
* edge at 11 ns: b falls, y rises
meas tran tp_b_f_yr TRIG v(b) VAL=0.9 TD=10.5n FALL=1 TARG v(y) VAL=0.9 TD=10.5n RISE=1
meas tran tt_b_f_yr TRIG v(y) VAL=0.18 TD=10.5n RISE=1 TARG v(y) VAL=1.62 TD=10.5n RISE=1
* edge at 14 ns: a rises, y falls
meas tran tp_a_r_yf TRIG v(a) VAL=0.9 TD=13.5n RISE=1 TARG v(y) VAL=0.9 TD=13.5n FALL=1
meas tran tt_a_r_yf TRIG v(y) VAL=1.62 TD=13.5n FALL=1 TARG v(y) VAL=0.18 TD=13.5n FALL=1
* edge at 15 ns: a falls, y rises
meas tran tp_a_f_yr TRIG v(a) VAL=0.9 TD=14.5n FALL=1 TARG v(y) VAL=0.9 TD=14.5n RISE=1
meas tran tt_a_f_yr TRIG v(y) VAL=0.18 TD=14.5n RISE=1 TARG v(y) VAL=1.62 TD=14.5n RISE=1
echo "---- glitch check: y extreme during input edges that must NOT change y ----"
meas tran g_a_r_10 MIN v(y) FROM=8.95n TO=9.5n
meas tran g_a_f_00 MIN v(y) FROM=11.95n TO=12.5n
meas tran g_b_r_01 MIN v(y) FROM=12.95n TO=13.5n
meas tran g_b_f_00 MIN v(y) FROM=15.95n TO=16.5n
echo "---- average power of the gate (VDD only), 9-25 ns = 2 whole 8 ns patterns ----"
meas tran idd_avg AVG i(vdd) FROM=9n TO=25n
let pavg = -idd_avg*1.8
print pavg
wrdata nand2_tb_waves.txt v(a) v(b) v(y) i(vdd)
write nand2_tb.raw v(a) v(b) v(y) v(yl) i(vdd)
plot v(a)+4 v(b)+2 v(y) xlimit 9n 17n title 'Bhargav-2025102032-Step4B-nand2'
echo "==== RUN 2: ldiff = 5 lambda = 0.45u (W&H diffusion ESTIMATE, sensitivity only) ===="
alterparam ldiff=0.45u
reset
run
meas tran tpd_b_r_yf TRIG v(b) VAL=0.9 TD=9.5n RISE=1 TARG v(y) VAL=0.9 TD=9.5n FALL=1
meas tran tpd_b_f_yr TRIG v(b) VAL=0.9 TD=10.5n FALL=1 TARG v(y) VAL=0.9 TD=10.5n RISE=1
meas tran tpd_a_r_yf TRIG v(a) VAL=0.9 TD=13.5n RISE=1 TARG v(y) VAL=0.9 TD=13.5n FALL=1
meas tran tpd_a_f_yr TRIG v(a) VAL=0.9 TD=14.5n FALL=1 TARG v(y) VAL=0.9 TD=14.5n RISE=1
.endc
.end
