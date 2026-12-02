* REGRESSION copy of inverter/inverter_tb.sp for Step 4F (Bhargav 2025102032).
* Removed local .subckt: inv; replaced by .include ../lib/cells_4f.sp.
* inverter_tb.sp  --  Step 4: baseline CMOS inverter, transient characterisation
* Bhargav Sai N, 2025102032
*
* Technology : TSMC 180 nm BSIM3v3.2 (LEVEL 8) models CMOSN / CMOSP, used in place
*              from the project root (READ-ONLY, not copied).
* Supply     : VDD = 1.8 V (handout).  lambda = 0.09 um (handout).
* DUT        : Wn = 10 lambda = 0.90 um, Wp = 20 lambda = 1.80 um, Ln = Lp = 2 lambda = 0.18 um.
* Load       : one identical inverter (= the handout's 20/10 lambda sum-output load
*              inverter), i.e. fanout of 1 (FO1).  The load has its own supply
*              (VDDL) so that the DUT supply current VDD contains only the DUT.
* Junction (drain/source) capacitance: AD/AS/PD/PS are NOT given (pre-layout),
*              so diffusion capacitance is zero here; see the report.
* Run        : ngspice -b inverter_tb.sp -o logs/inverter_tb.log   (from 04_spice/inverter)

.include ../../../given_by_prof/TSMC_180nm.txt
.include ../lib/cells_4f.sp
* added: the library wrappers need ldiff (0 = no diffusion, as in the source)
.param ldiff=0

.param lambda=0.09u
.param wn={10*lambda} wp={20*lambda} lch={2*lambda}
.param supply=1.8


VDD  vdd  0 {supply}
VDDL vddl 0 {supply}
* input: 0 -> 1.8 V, 50 ps edges, 4 ns period (250 MHz), first edge at 1 ns
VIN  in   0 PULSE(0 {supply} 1n 50p 50p 1.95n 4n)

XDUT  in  out  vdd  0 inv
XLOAD out out2 vddl 0 inv

.tran 1p 21n

.control
run
* (curplottitle must be set after run: setting it before run crashes ngspice-42 in batch mode)
set curplottitle="Bhargav-2025102032-Step4-inverter"
echo "==== inverter_tb measurements (3rd input period, 9 ns - 13 ns) ===="
* output levels on the flat parts of the waveform
meas tran vol AVG v(out) FROM=10n TO=10.9n
meas tran voh AVG v(out) FROM=12n TO=12.9n
* 10 %-90 % rise and 90 %-10 % fall of the DUT output
meas tran trise TRIG v(out) VAL=0.18 RISE=3 TARG v(out) VAL=1.62 RISE=3
meas tran tfall TRIG v(out) VAL=1.62 FALL=3 TARG v(out) VAL=0.18 FALL=3
* 50 %-50 % propagation delays
meas tran tphl  TRIG v(in) VAL=0.9 RISE=3 TARG v(out) VAL=0.9 FALL=3
meas tran tplh  TRIG v(in) VAL=0.9 FALL=3 TARG v(out) VAL=0.9 RISE=3
let tpd = (tphl+tplh)/2
print tpd
* average DUT supply power over 4 whole periods, 5 ns - 21 ns
meas tran idd_avg AVG i(vdd) FROM=5n TO=21n
let pavg = -idd_avg*1.8
print pavg
* input-source edge check
meas tran tin_r TRIG v(in) VAL=0.18 RISE=3 TARG v(in) VAL=1.62 RISE=3
wrdata inverter_tb_lib_waves.txt v(in) v(out) i(vdd)
write inverter_tb_lib.raw v(in) v(out) v(out2) i(vdd)
plot v(in) v(out) xlimit 8n 14n title 'Bhargav-2025102032-Step4-inverter'
.endc
.end
