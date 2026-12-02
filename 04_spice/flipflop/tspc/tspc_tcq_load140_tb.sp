* tspc_tcq_load140_tb.sp  --  Step 4E B/E: clock-to-Q, output transitions and power (load sensitivity: 50 ps clock, estimated 140 lambda register load)
* Bhargav Sai N, 2025102032
*
* Technology : TSMC 180 nm BSIM3v3.2 (LEVEL 8), models CMOSN / CMOSP, used in place.
*              Run from 04_spice/flipflop/tspc/, the include ../../../given_by_prof/TSMC_180nm.txt
*              resolves to C:\Sem 3\vlsi_pro\given_by_prof\TSMC_180nm.txt
*              (= "/mnt/c/Sem 3/vlsi_pro/given_by_prof/TSMC_180nm.txt" in WSL). The MAGIC tech file
*              SCN6M_DEEP.09.tech27 is NOT an NGSPICE model and is not included.
* Supply     : VDD = 1.8 V, TEMP = TNOM = 27 C (NGSPICE default). lambda = 0.09 um, L = 0.18 um.
* DUT        : 11T TSPC positive-edge D flip-flop = Yuan & Svensson [P18] Fig. 13(a) 9T
*              "positive transition latch" (output = Dbar = qb9) + unit output inverter (Q),
*              approved decisions E1-E6 (04_spice/flipflop/tspc/step4e_tspc_open_decisions.md).
* Diffusion  : none (AD=AS=PD=PS=0), as Run 1 of Steps 4B-4D.
* No .ic, no reset (E6): the initial state is whatever the DC operating point gives.

* Clock      : 250 MHz, edges trc = 50p (10-90 % of the PULSE ramp = 0.8 trc), rising 50 % at 2, 6, ... ns.
* D          : toggles at every falling clock edge (4, 8, 12, ... ns; 50 ps edges), i.e. 2 ns before and
*              2 ns after each rising edge.  One D transition per clock cycle (D at 125 MHz); Q toggles every edge:
*              Q rises at 6, 14, 22, 30, 38 ns and falls at 10, 18, 26, 34 ns.
* Load       : estimated real input-register load, 140 lambda of gate width (E4), on VDDL
* Supplies   : DUT on VDD, output load on VDDL, clock from its own ideal source VCLK (power reported separately).
*              Two extra DUTs on the same clock with D held at 0 (VDDI0) and 1 (VDDI1) give clock-only power.
* Power      : 8 whole clock periods, 8-40 ns.
* Run        : ngspice -b tspc_tcq_load140_tb.sp -o logs/tspc_tcq_load140_tb.log

.include ../../../given_by_prof/TSMC_180nm.txt

.param lambda=0.09u
.param lch={2*lambda}
.param supply=1.8

.subckt nfet d g s b W=1u
MN d g s b CMOSN W={W} L={lch}
.ends nfet
.subckt pfet d g s b W=1u
MP d g s b CMOSP W={W} L={lch}
.ends pfet

* reference inverter (Step 4A unit inverter, Wn/Wp = 10/20 lambda): FO1 load
.subckt inv in out vdd gnd
XP out in vdd vdd pfet W={20*lambda}
XN out in gnd gnd nfet W={10*lambda}
.ends inv

* ---------------------------------------------------------------------------------------
* 11T TSPC D flip-flop.  Device order exactly as [P18] Fig. 13(a) (top = nearest VDD):
*  Stage 1  P-C2MOS      : MP1A gate d   VDD -> s1      40 lambda
*                          MP1B gate clk s1  -> x       40 lambda
*                          MN1  gate d   x   -> GND     10 lambda
*  Stage 2  N-precharge  : MP2  gate clk VDD -> y       20 lambda
*                          MN2A gate x   y   -> s2      20 lambda   (next to y)
*                          MN2B gate clk s2  -> GND     20 lambda
*  Stage 3  N-C2MOS      : MP3  gate y   VDD -> qb9     20 lambda
*                          MN3A gate clk qb9 -> s3      20 lambda   (next to output)
*                          MN3B gate y   s3  -> GND     20 lambda
*  qb9 = 9T output (= Dbar of [P18]).  Output inverter (E2): MPO 20 / MNO 10 lambda, q = not(qb9).
* ---------------------------------------------------------------------------------------
.subckt tspc11 d clk q qb9 vdd gnd
XMP1A s1  d   vdd vdd pfet W={40*lambda}
XMP1B x   clk s1  vdd pfet W={40*lambda}
XMN1  x   d   gnd gnd nfet W={10*lambda}
XMP2  y   clk vdd vdd pfet W={20*lambda}
XMN2A y   x   s2  gnd nfet W={20*lambda}
XMN2B s2  clk gnd gnd nfet W={20*lambda}
XMP3  qb9 y   vdd vdd pfet W={20*lambda}
XMN3A qb9 clk s3  gnd nfet W={20*lambda}
XMN3B s3  y   gnd gnd nfet W={20*lambda}
XMPO  q   qb9 vdd vdd pfet W={20*lambda}
XMNO  q   qb9 gnd gnd nfet W={10*lambda}
.ends tspc11

* Step 4B NAND2 and Step 4D XNOR2 (T2) cells, used only as the 140 lambda register load
.subckt nand2 a b y vdd gnd
XN1 y  a n0  gnd nfet W={20*lambda}
XN2 n0 b gnd gnd nfet W={20*lambda}
XP1 y  a vdd vdd pfet W={20*lambda}
XP2 y  b vdd vdd pfet W={20*lambda}
.ends nand2
.subckt xnor2c a b y vdd gnd
XNX1 x  a n0  gnd nfet W={20*lambda}
XNX2 n0 b gnd gnd nfet W={20*lambda}
XPX1 x  a vdd vdd pfet W={20*lambda}
XPX2 x  b vdd vdd pfet W={20*lambda}
XNC  y  x n1  gnd nfet W={20*lambda}
XNA  n1 a gnd gnd nfet W={20*lambda}
XNB  n1 b gnd gnd nfet W={20*lambda}
XPA  y  a p1  vdd pfet W={40*lambda}
XPB  p1 b vdd vdd pfet W={40*lambda}
XPC  y  x vdd vdd pfet W={20*lambda}
.ends xnor2c

.param trc=50p
VDD   vdd   0 {supply}
VDDL  vddl  0 {supply}
VDDI0 vddi0 0 {supply}
VDDI1 vddi1 0 {supply}
VDDLI vddli 0 {supply}
VHI hi 0 {supply}
VLO lo 0 0
* clock: 250 MHz (T = 4 ns), 50 % duty at the 50 % points; rising 50 % crossings at 2, 6, 10, ... ns
VCLK clk 0 PULSE(0 {supply} {2n-trc/2} {trc} {trc} {2n-trc} 4n)
VCLKI0 clki0 0 PULSE(0 {supply} {2n-trc/2} {trc} {trc} {2n-trc} 4n)
VCLKI1 clki1 0 PULSE(0 {supply} {2n-trc/2} {trc} {trc} {2n-trc} 4n)
VD d 0 PWL(0.0000n 0 3.9750n 0 4.0250n {supply} 7.9750n {supply} 8.0250n 0 11.9750n 0 12.0250n {supply} 15.9750n {supply} 16.0250n 0 19.9750n 0 20.0250n {supply} 23.9750n {supply} 24.0250n 0 27.9750n 0 28.0250n {supply} 31.9750n {supply} 32.0250n 0 35.9750n 0 36.0250n {supply} 39.9750n {supply} 40.0250n 0 42.0000n 0)

XDUT d clk q qb9 vdd 0 tspc11
* 140 lambda register load: L0 NAND2 pin A (40 lambda) + L0 XNOR2 (T2) pin A (100 lambda); other pins tied to 1
XLN  q hi gl vddl 0 nand2
XLX  q hi pl vddl 0 xnor2c
* clock-only reference DUTs (D constant)
XI0 lo clki0 qi0 qbi0 vddi0 0 tspc11
XLI0 qi0 qli0 vddli 0 inv
XI1 hi clki1 qi1 qbi1 vddi1 0 tspc11
XLI1 qi1 qli1 vddli 0 inv

.tran 1p 42n

.control
run
set curplottitle="Bhargav-2025102032-Step4E-tspc_tcq_load140_tb"
echo "---- clock-to-Q (CLK 50 % -> Q 50 %) and clock-to-qb9 (9T internal output) ----"
meas tran tcq_22_qr TRIG v(clk) VAL=0.9 TD=21.5n RISE=1 TARG v(q) VAL=0.9 TD=21.5n RISE=1
meas tran tcqb_22_qbf TRIG v(clk) VAL=0.9 TD=21.5n RISE=1 TARG v(qb9) VAL=0.9 TD=21.5n FALL=1
meas tran tr_22 TRIG v(q) VAL=0.18 TD=21.5n RISE=1 TARG v(q) VAL=1.62 TD=21.5n RISE=1
meas tran tcq_26_qf TRIG v(clk) VAL=0.9 TD=25.5n RISE=1 TARG v(q) VAL=0.9 TD=25.5n FALL=1
meas tran tcqb_26_qbr TRIG v(clk) VAL=0.9 TD=25.5n RISE=1 TARG v(qb9) VAL=0.9 TD=25.5n RISE=1
meas tran tf_26 TRIG v(q) VAL=1.62 TD=25.5n FALL=1 TARG v(q) VAL=0.18 TD=25.5n FALL=1
meas tran tcq_30_qr TRIG v(clk) VAL=0.9 TD=29.5n RISE=1 TARG v(q) VAL=0.9 TD=29.5n RISE=1
meas tran tcqb_30_qbf TRIG v(clk) VAL=0.9 TD=29.5n RISE=1 TARG v(qb9) VAL=0.9 TD=29.5n FALL=1
meas tran tr_30 TRIG v(q) VAL=0.18 TD=29.5n RISE=1 TARG v(q) VAL=1.62 TD=29.5n RISE=1
meas tran tcq_34_qf TRIG v(clk) VAL=0.9 TD=33.5n RISE=1 TARG v(q) VAL=0.9 TD=33.5n FALL=1
meas tran tcqb_34_qbr TRIG v(clk) VAL=0.9 TD=33.5n RISE=1 TARG v(qb9) VAL=0.9 TD=33.5n RISE=1
meas tran tf_34 TRIG v(q) VAL=1.62 TD=33.5n FALL=1 TARG v(q) VAL=0.18 TD=33.5n FALL=1
echo "---- clock edge (10-90 %) and output levels ----"
meas tran tclk_r TRIG v(clk) VAL=0.18 TD=21.5n RISE=1 TARG v(clk) VAL=1.62 TD=21.5n RISE=1
meas tran voh AVG v(q) FROM=23n TO=25.5n
meas tran vol AVG v(q) FROM=27n TO=29.5n
echo "---- average power, 8-40 ns (8 clock periods) ----"
meas tran idd_dut AVG i(vdd) FROM=8n TO=40n
let p_dut = -idd_dut*1.8
print p_dut
meas tran idd_load AVG i(vddl) FROM=8n TO=40n
let p_load = -idd_load*1.8
print p_load
let pclk_inst = -v(clk)*i(vclk)
meas tran p_clksrc AVG pclk_inst FROM=8n TO=40n
let pd_inst = -v(d)*i(vd)
meas tran p_dsrc AVG pd_inst FROM=8n TO=40n
meas tran idd_i0 AVG i(vddi0) FROM=8n TO=40n
let p_dut_d0 = -idd_i0*1.8
print p_dut_d0
meas tran idd_i1 AVG i(vddi1) FROM=8n TO=40n
let p_dut_d1 = -idd_i1*1.8
print p_dut_d1
let pclk0_inst = -v(clki0)*i(vclki0)
meas tran p_clksrc_d0 AVG pclk0_inst FROM=8n TO=40n
wrdata tspc_tcq_load140_tb_waves.txt v(clk) v(d) v(xdut.x) v(xdut.y) v(qb9) v(q) i(vdd)
write tspc_tcq_load140_tb.raw v(clk) v(d) v(xdut.x) v(xdut.y) v(qb9) v(q) i(vdd) i(vddl) i(vclk) v(qi0) v(qi1) i(vddi0) i(vddi1)
.endc
.end
