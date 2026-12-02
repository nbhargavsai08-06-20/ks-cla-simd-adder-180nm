* oai21_tb.sp  --  Step 4C: static CMOS OAI21 characterisation
* Bhargav Sai N, 2025102032
*
* Technology : TSMC 180 nm BSIM3v3.2 (LEVEL 8), models CMOSN / CMOSP, used in place.
*              Run from 04_spice/gates/oai21/, the include ../../../given_by_prof/TSMC_180nm.txt
*              resolves to C:\Sem 3\vlsi_pro\given_by_prof\TSMC_180nm.txt
*              (= "/mnt/c/Sem 3/vlsi_pro/given_by_prof/TSMC_180nm.txt" in WSL). The MAGIC tech file
*              SCN6M_DEEP.09.tech27 is NOT an NGSPICE model and is not included.
* Supply     : VDD = 1.8 V, TEMP = TNOM = 27 C (NGSPICE default), as Steps 4A/4B.
* lambda     : 0.09 um, all L = 2 lambda = 0.18 um.
* OAI21      : Y = not((A + B) . C)   [dual of W&H Fig. 9.4 AOI21, unit = 10 lambda]
*   pull-down: MNA || MNB (at GND), each W = 20 lambda = 1.80 um, in series with
*              MNC (next to Y),         W = 20 lambda = 1.80 um
*   pull-up  : MPA, MPB in series (A next to Y), W = 40 lambda = 3.60 um each;
*              MPC in parallel with that stack,  W = 20 lambda = 1.80 um
* Load       : one reference inverter (Wn/Wp = 10/20 lambda) = FO1, on separate VDDL.
* Inputs     : ideal PWL, 50 ps edges, ONE input changes per edge. 16 ns pattern (1 edge/ns),
*              repeated 3x, cycles start at 1, 17, 33 ns. Initial ABC = 111.
*                 edge k   :   1    2    3    4    5    6    7    8    9   10   11   12   13   14   15   16
*                 edge     :  C-   C+   B-   C-   C+   A-   A+   B+   A-   C-   C+   B-   C-   C+   B+   A+
*                 ABC after: 110  111  101  100  101  001  101  111  011  010  011  001  000  001  011  111
*              edge k of cycle 2 is at t = 17 + (k-1) ns. Measurements: cycle 2 (17-33 ns).
*              Power: cycles 2-3 (17-49 ns).
* Diffusion  : Run 1 ldiff = 0 (no junction cap, primary). Run 2 ldiff = 5 lambda,
*              AS=AD=W*5 lambda, PS=PD=2W+10 lambda (W&H Fig. 8.10) = ESTIMATED diffusion
*              sensitivity, NOT MAGIC-extracted parasitics.
* Run        : ngspice -b oai21_tb.sp -o logs/oai21_tb.log   (from 04_spice/gates/oai21)

.include ../../../given_by_prof/TSMC_180nm.txt

.param lambda=0.09u
.param lch={2*lambda}
.param supply=1.8
.param ldiff=0
.param wn_ab={20*lambda} wn_c={20*lambda} wp_ab={40*lambda} wp_c={20*lambda}

* MOSFET wrappers: add AD/AS/PD/PS from ldiff (all zero when ldiff = 0)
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

.subckt oai21 a b c y vdd gnd
* pull-down: (A parallel B) series C
XNC y  c n1  gnd nfet W={wn_c}
XNA n1 a gnd gnd nfet W={wn_ab}
XNB n1 b gnd gnd nfet W={wn_ab}
* pull-up: (A series B) parallel C
XPA y  a p1  vdd pfet W={wp_ab}
XPB p1 b vdd vdd pfet W={wp_ab}
XPC y  c vdd vdd pfet W={wp_c}
.ends oai21

VDD  vdd  0 {supply}
VDDL vddl 0 {supply}
VA a 0 PWL(
+ 0.000n {supply} 6.000n {supply} 6.050n 0 7.000n 0
+ 7.050n {supply} 9.000n {supply} 9.050n 0 16.000n 0
+ 16.050n {supply} 22.000n {supply} 22.050n 0 23.000n 0
+ 23.050n {supply} 25.000n {supply} 25.050n 0 32.000n 0
+ 32.050n {supply} 38.000n {supply} 38.050n 0 39.000n 0
+ 39.050n {supply} 41.000n {supply} 41.050n 0 48.000n 0
+ 48.050n {supply} 49.000n {supply} )
VB b 0 PWL(
+ 0.000n {supply} 3.000n {supply} 3.050n 0 8.000n 0
+ 8.050n {supply} 12.000n {supply} 12.050n 0 15.000n 0
+ 15.050n {supply} 19.000n {supply} 19.050n 0 24.000n 0
+ 24.050n {supply} 28.000n {supply} 28.050n 0 31.000n 0
+ 31.050n {supply} 35.000n {supply} 35.050n 0 40.000n 0
+ 40.050n {supply} 44.000n {supply} 44.050n 0 47.000n 0
+ 47.050n {supply} 49.000n {supply} )
VC c 0 PWL(
+ 0.000n {supply} 1.000n {supply} 1.050n 0 2.000n 0
+ 2.050n {supply} 4.000n {supply} 4.050n 0 5.000n 0
+ 5.050n {supply} 10.000n {supply} 10.050n 0 11.000n 0
+ 11.050n {supply} 13.000n {supply} 13.050n 0 14.000n 0
+ 14.050n {supply} 17.000n {supply} 17.050n 0 18.000n 0
+ 18.050n {supply} 20.000n {supply} 20.050n 0 21.000n 0
+ 21.050n {supply} 26.000n {supply} 26.050n 0 27.000n 0
+ 27.050n {supply} 29.000n {supply} 29.050n 0 30.000n 0
+ 30.050n {supply} 33.000n {supply} 33.050n 0 34.000n 0
+ 34.050n {supply} 36.000n {supply} 36.050n 0 37.000n 0
+ 37.050n {supply} 42.000n {supply} 42.050n 0 43.000n 0
+ 43.050n {supply} 45.000n {supply} 45.050n 0 46.000n 0
+ 46.050n {supply} 49.000n {supply} )

XG    a b c y vdd 0 oai21
XLOAD y yl vddl 0 inv

.tran 1p 49n

.control
echo "==== RUN 1: ldiff = 0 (no diffusion capacitance, primary) ===="
run
* curplottitle must be set after run (setting it before run crashes ngspice-42 in batch mode)
set curplottitle="Bhargav-2025102032-Step4C-oai21"
echo "---- truth table: AVG v(y) 0.4-0.9 ns after the edge that enters each state (cycle 2) ----"
let pass = 1
meas tran vy_000 AVG v(y) FROM=29.4n TO=29.9n
meas tran vy_001 AVG v(y) FROM=22.4n TO=22.9n
meas tran vy_010 AVG v(y) FROM=26.4n TO=26.9n
meas tran vy_011 AVG v(y) FROM=25.4n TO=25.9n
meas tran vy_100 AVG v(y) FROM=20.4n TO=20.9n
meas tran vy_101 AVG v(y) FROM=19.4n TO=19.9n
meas tran vy_110 AVG v(y) FROM=17.4n TO=17.9n
meas tran vy_111 AVG v(y) FROM=18.4n TO=18.9n
if vy_000 > 1.62
  echo "ABC=000: expected Y=1  PASS"
else
  echo "ABC=000: expected Y=1  FAIL"
  let pass = 0
end
if vy_001 > 1.62
  echo "ABC=001: expected Y=1  PASS"
else
  echo "ABC=001: expected Y=1  FAIL"
  let pass = 0
end
if vy_010 > 1.62
  echo "ABC=010: expected Y=1  PASS"
else
  echo "ABC=010: expected Y=1  FAIL"
  let pass = 0
end
if vy_011 < 0.18
  echo "ABC=011: expected Y=0  PASS"
else
  echo "ABC=011: expected Y=0  FAIL"
  let pass = 0
end
if vy_100 > 1.62
  echo "ABC=100: expected Y=1  PASS"
else
  echo "ABC=100: expected Y=1  FAIL"
  let pass = 0
end
if vy_101 < 0.18
  echo "ABC=101: expected Y=0  PASS"
else
  echo "ABC=101: expected Y=0  FAIL"
  let pass = 0
end
if vy_110 > 1.62
  echo "ABC=110: expected Y=1  PASS"
else
  echo "ABC=110: expected Y=1  FAIL"
  let pass = 0
end
if vy_111 < 0.18
  echo "ABC=111: expected Y=0  PASS"
else
  echo "ABC=111: expected Y=0  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "TRUTH TABLE OAI21: PASS (8/8)"
else
  echo "TRUTH TABLE OAI21: FAIL"
end
echo "---- output levels ----"
meas tran voh AVG v(y) FROM=29.4n TO=29.9n
meas tran vol AVG v(y) FROM=25.4n TO=25.9n
echo "---- delays (50 %-50 %) and output transition times (10-90 %), cycle 2 ----"
* edge 1 at 17 ns: ABC 111 -> 110, y 0 -> 1
meas tran tp_e01_cf_yr TRIG v(c) VAL=0.9 TD=16.5n FALL=1 TARG v(y) VAL=0.9 TD=16.5n RISE=1
meas tran tt_e01_cf_yr TRIG v(y) VAL=0.18 TD=16.5n RISE=1 TARG v(y) VAL=1.62 TD=16.5n RISE=1
* edge 2 at 18 ns: ABC 110 -> 111, y 1 -> 0
meas tran tp_e02_cr_yf TRIG v(c) VAL=0.9 TD=17.5n RISE=1 TARG v(y) VAL=0.9 TD=17.5n FALL=1
meas tran tt_e02_cr_yf TRIG v(y) VAL=1.62 TD=17.5n FALL=1 TARG v(y) VAL=0.18 TD=17.5n FALL=1
* edge 4 at 20 ns: ABC 101 -> 100, y 0 -> 1
meas tran tp_e04_cf_yr TRIG v(c) VAL=0.9 TD=19.5n FALL=1 TARG v(y) VAL=0.9 TD=19.5n RISE=1
meas tran tt_e04_cf_yr TRIG v(y) VAL=0.18 TD=19.5n RISE=1 TARG v(y) VAL=1.62 TD=19.5n RISE=1
* edge 5 at 21 ns: ABC 100 -> 101, y 1 -> 0
meas tran tp_e05_cr_yf TRIG v(c) VAL=0.9 TD=20.5n RISE=1 TARG v(y) VAL=0.9 TD=20.5n FALL=1
meas tran tt_e05_cr_yf TRIG v(y) VAL=1.62 TD=20.5n FALL=1 TARG v(y) VAL=0.18 TD=20.5n FALL=1
* edge 6 at 22 ns: ABC 101 -> 001, y 0 -> 1
meas tran tp_e06_af_yr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(y) VAL=0.9 TD=21.5n RISE=1
meas tran tt_e06_af_yr TRIG v(y) VAL=0.18 TD=21.5n RISE=1 TARG v(y) VAL=1.62 TD=21.5n RISE=1
* edge 7 at 23 ns: ABC 001 -> 101, y 1 -> 0
meas tran tp_e07_ar_yf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(y) VAL=0.9 TD=22.5n FALL=1
meas tran tt_e07_ar_yf TRIG v(y) VAL=1.62 TD=22.5n FALL=1 TARG v(y) VAL=0.18 TD=22.5n FALL=1
* edge 10 at 26 ns: ABC 011 -> 010, y 0 -> 1
meas tran tp_e10_cf_yr TRIG v(c) VAL=0.9 TD=25.5n FALL=1 TARG v(y) VAL=0.9 TD=25.5n RISE=1
meas tran tt_e10_cf_yr TRIG v(y) VAL=0.18 TD=25.5n RISE=1 TARG v(y) VAL=1.62 TD=25.5n RISE=1
* edge 11 at 27 ns: ABC 010 -> 011, y 1 -> 0
meas tran tp_e11_cr_yf TRIG v(c) VAL=0.9 TD=26.5n RISE=1 TARG v(y) VAL=0.9 TD=26.5n FALL=1
meas tran tt_e11_cr_yf TRIG v(y) VAL=1.62 TD=26.5n FALL=1 TARG v(y) VAL=0.18 TD=26.5n FALL=1
* edge 12 at 28 ns: ABC 011 -> 001, y 0 -> 1
meas tran tp_e12_bf_yr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(y) VAL=0.9 TD=27.5n RISE=1
meas tran tt_e12_bf_yr TRIG v(y) VAL=0.18 TD=27.5n RISE=1 TARG v(y) VAL=1.62 TD=27.5n RISE=1
* edge 15 at 31 ns: ABC 001 -> 011, y 1 -> 0
meas tran tp_e15_br_yf TRIG v(b) VAL=0.9 TD=30.5n RISE=1 TARG v(y) VAL=0.9 TD=30.5n FALL=1
meas tran tt_e15_br_yf TRIG v(y) VAL=1.62 TD=30.5n FALL=1 TARG v(y) VAL=0.18 TD=30.5n FALL=1
echo "---- glitch check: y extreme 0.05 ns before to 0.5 ns after edges that must NOT change y ----"
* edge 3 at 19 ns: ABC 111 -> 101, y stays 0
meas tran g_e03_bf_yf MAX v(y) FROM=18.95n TO=19.50n
* edge 8 at 24 ns: ABC 101 -> 111, y stays 0
meas tran g_e08_br_yf MAX v(y) FROM=23.95n TO=24.50n
* edge 9 at 25 ns: ABC 111 -> 011, y stays 0
meas tran g_e09_af_yf MAX v(y) FROM=24.95n TO=25.50n
* edge 13 at 29 ns: ABC 001 -> 000, y stays 1
meas tran g_e13_cf_yr MIN v(y) FROM=28.95n TO=29.50n
* edge 14 at 30 ns: ABC 000 -> 001, y stays 1
meas tran g_e14_cr_yr MIN v(y) FROM=29.95n TO=30.50n
* edge 16 at 32 ns: ABC 011 -> 111, y stays 0
meas tran g_e16_ar_yf MAX v(y) FROM=31.95n TO=32.50n
echo "---- average power of the gate (VDD only), 17-49 ns = 2 whole 16 ns patterns ----"
meas tran idd_avg AVG i(vdd) FROM=17n TO=49n
let pavg = -idd_avg*1.8
print pavg
wrdata oai21_tb_waves.txt v(a) v(b) v(c) v(y) i(vdd)
write oai21_tb.raw v(a) v(b) v(c) v(y) v(yl) i(vdd)
plot v(a)+6 v(b)+4 v(c)+2 v(y) xlimit 17n 33n title 'Bhargav-2025102032-Step4C-oai21'
echo "==== RUN 2: ldiff = 5 lambda = 0.45u (ESTIMATED diffusion sensitivity, not MAGIC-extracted) ===="
alterparam ldiff=0.45u
reset
run
meas tran td_e01_cf_yr TRIG v(c) VAL=0.9 TD=16.5n FALL=1 TARG v(y) VAL=0.9 TD=16.5n RISE=1
meas tran td_e02_cr_yf TRIG v(c) VAL=0.9 TD=17.5n RISE=1 TARG v(y) VAL=0.9 TD=17.5n FALL=1
meas tran td_e04_cf_yr TRIG v(c) VAL=0.9 TD=19.5n FALL=1 TARG v(y) VAL=0.9 TD=19.5n RISE=1
meas tran td_e05_cr_yf TRIG v(c) VAL=0.9 TD=20.5n RISE=1 TARG v(y) VAL=0.9 TD=20.5n FALL=1
meas tran td_e06_af_yr TRIG v(a) VAL=0.9 TD=21.5n FALL=1 TARG v(y) VAL=0.9 TD=21.5n RISE=1
meas tran td_e07_ar_yf TRIG v(a) VAL=0.9 TD=22.5n RISE=1 TARG v(y) VAL=0.9 TD=22.5n FALL=1
meas tran td_e10_cf_yr TRIG v(c) VAL=0.9 TD=25.5n FALL=1 TARG v(y) VAL=0.9 TD=25.5n RISE=1
meas tran td_e11_cr_yf TRIG v(c) VAL=0.9 TD=26.5n RISE=1 TARG v(y) VAL=0.9 TD=26.5n FALL=1
meas tran td_e12_bf_yr TRIG v(b) VAL=0.9 TD=27.5n FALL=1 TARG v(y) VAL=0.9 TD=27.5n RISE=1
meas tran td_e15_br_yf TRIG v(b) VAL=0.9 TD=30.5n RISE=1 TARG v(y) VAL=0.9 TD=30.5n FALL=1
.endc
.end
