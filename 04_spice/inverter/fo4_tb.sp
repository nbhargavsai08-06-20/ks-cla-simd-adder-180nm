* fo4_tb.sp  --  Step 4: fanout-of-4 (FO4) inverter delay
* Bhargav Sai N, 2025102032
*
* Same model file, supply and inverter as inverter_tb.sp:
*   TSMC 180 nm BSIM3v3.2 (LEVEL 8) CMOSN / CMOSP, VDD = 1.8 V,
*   Wn = 10 lambda = 0.90 um, Wp = 20 lambda = 1.80 um, L = 2 lambda = 0.18 um, lambda = 0.09 um.
*
* Every inverter in this file is the SAME unit inverter (subckt inv).
*
* Structure (each stage drives exactly four unit-inverter inputs):
*
*   VIN --> S1 --a1--> S2 --a2--> DUT --y--> L1, L2, L3, L4
*            |          |                    |   |   |   |
*            +-> D1a..c +-> D2a..c           each Li drives 4 more unit
*            (3 dummies)  (3 dummies)        inverters (M1..M16)
*
*   S1, S2  : input-shaping stages. Each one drives the next stage plus three
*             dummy inverters, so each is itself loaded with FO4 and the DUT
*             input edge (node a2) has a realistic FO4 slope instead of the
*             ideal 50 ps source edge.
*   DUT     : the reference inverter whose delay is measured.
*   L1..L4  : the fanout of four. Four separate, identical inverters whose
*             gates all connect to the DUT output y. They are the load:
*             4 x (Cg of one unit inverter), including their Miller effect.
*   M1..M16 : load the outputs of L1..L4 with four inverters each, so that
*             L1..L4 switch like real FO4 gates (their Miller capacitance seen
*             by y is then realistic).
*
* Measured: 50 % (0.9 V) of DUT input a2  ->  50 % of DUT output y.
*   tpdf = a2 rising  -> y falling (output high-to-low)
*   tpdr = a2 falling -> y rising  (output low-to-high)
*   FO4  = (tpdf + tpdr) / 2   (convention used in the report)
*
* Junction capacitance: param ldiff = diffusion length used for AD/AS/PD/PS.
*   Run 1: ldiff = 0      -> no diffusion cap (pre-layout, the primary result).
*   Run 2: ldiff = 0.45u  -> 5 lambda diffusion, an ESTIMATE for sensitivity only.
*
* Run: ngspice -b fo4_tb.sp -o logs/fo4_tb.log   (from 04_spice/inverter)

.include ../../given_by_prof/TSMC_180nm.txt

.param lambda=0.09u
.param wn={10*lambda} wp={20*lambda} lch={2*lambda}
.param supply=1.8
.param ldiff=0

.subckt inv in out vdd gnd
MP out in vdd vdd CMOSP W={wp} L={lch}
+ AD={wp*ldiff} AS={wp*ldiff} PD={(ldiff>0)*2*(wp+ldiff)} PS={(ldiff>0)*2*(wp+ldiff)}
MN out in gnd gnd CMOSN W={wn} L={lch}
+ AD={wn*ldiff} AS={wn*ldiff} PD={(ldiff>0)*2*(wn+ldiff)} PS={(ldiff>0)*2*(wn+ldiff)}
.ends inv

VDD vdd 0 {supply}
VIN vin 0 PULSE(0 {supply} 1n 50p 50p 1.95n 4n)

* shaping stage 1 (FO4: S2 + 3 dummies)
XS1  vin a1 vdd 0 inv
XD1a a1 d1a vdd 0 inv
XD1b a1 d1b vdd 0 inv
XD1c a1 d1c vdd 0 inv
* shaping stage 2 (FO4: DUT + 3 dummies)
XS2  a1 a2 vdd 0 inv
XD2a a2 d2a vdd 0 inv
XD2b a2 d2b vdd 0 inv
XD2c a2 d2c vdd 0 inv
* reference inverter (device under test)
XDUT a2 y vdd 0 inv
* fanout of four: four identical inverters on node y
XL1 y z1 vdd 0 inv
XL2 y z2 vdd 0 inv
XL3 y z3 vdd 0 inv
XL4 y z4 vdd 0 inv
* second-level loads: four per Li
XM1  z1 w1  vdd 0 inv
XM2  z1 w2  vdd 0 inv
XM3  z1 w3  vdd 0 inv
XM4  z1 w4  vdd 0 inv
XM5  z2 w5  vdd 0 inv
XM6  z2 w6  vdd 0 inv
XM7  z2 w7  vdd 0 inv
XM8  z2 w8  vdd 0 inv
XM9  z3 w9  vdd 0 inv
XM10 z3 w10 vdd 0 inv
XM11 z3 w11 vdd 0 inv
XM12 z3 w12 vdd 0 inv
XM13 z4 w13 vdd 0 inv
XM14 z4 w14 vdd 0 inv
XM15 z4 w15 vdd 0 inv
XM16 z4 w16 vdd 0 inv

.tran 1p 21n

.control
echo "==== RUN 1: ldiff = 0 (no diffusion capacitance, primary result) ===="
run
set curplottitle="Bhargav-2025102032-Step4-FO4"
meas tran tpdf  TRIG v(a2) VAL=0.9 RISE=3 TARG v(y) VAL=0.9 FALL=3
meas tran tpdr  TRIG v(a2) VAL=0.9 FALL=3 TARG v(y) VAL=0.9 RISE=3
let fo4 = (tpdf+tpdr)/2
print fo4
meas tran tr_a2 TRIG v(a2) VAL=0.18 RISE=3 TARG v(a2) VAL=1.62 RISE=3
meas tran tf_a2 TRIG v(a2) VAL=1.62 FALL=3 TARG v(a2) VAL=0.18 FALL=3
meas tran tr_y  TRIG v(y)  VAL=0.18 RISE=3 TARG v(y)  VAL=1.62 RISE=3
meas tran tf_y  TRIG v(y)  VAL=1.62 FALL=3 TARG v(y)  VAL=0.18 FALL=3
meas tran vol_y AVG v(y) FROM=10.5n TO=10.9n
meas tran voh_y AVG v(y) FROM=12.5n TO=12.9n
wrdata fo4_tb_waves.txt v(vin) v(a1) v(a2) v(y) v(z1)
write fo4_tb.raw v(vin) v(a1) v(a2) v(y) v(z1)
plot v(a2) v(y) v(z1) xlimit 8n 14n title 'Bhargav-2025102032-Step4-FO4'

echo "==== RUN 2: ldiff = 0.45u (5 lambda diffusion, ESTIMATE, sensitivity only) ===="
alterparam ldiff=0.45u
reset
run
meas tran tpdf_d TRIG v(a2) VAL=0.9 RISE=3 TARG v(y) VAL=0.9 FALL=3
meas tran tpdr_d TRIG v(a2) VAL=0.9 FALL=3 TARG v(y) VAL=0.9 RISE=3
let fo4_d = (tpdf_d+tpdr_d)/2
print fo4_d
.endc
.end
