* tspc_func_tb.sp  --  Step 4E A: functional operation, state retention and start-up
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

* Clock      : 250 MHz, 50 ps edges (trc), rising 50 % at 2, 6, 10, ..., 30 ns. Load FO1 on VDDL.
* D (50 % times, 50 ps edges): 1.0↑, 2.8↓, 3.4↑, 5.0↓, 5.5↑, 7.0↓, 15.0↑, 15.5↓, 16.5↑, 20.5↓, 24.5↑, 28.5↓, 29.0↑
*   2.8/3.4 and 15.0/15.5 = D pulses while CLK is HIGH (must not reach Q);
*   5.0/5.5 and 28.5/29.0 = D pulses while CLK is LOW that end before the edge.
* Expected Q after each rising edge: 2 ns -> 1, 6 ns -> 1, 10 ns -> 0, 14 ns -> 0, 18 ns -> 1, 22 ns -> 0, 26 ns -> 1, 30 ns -> 1
* Checks     : AVG v(q) over 0.5-1.8 ns after each edge (CLK high) and 2.2-3.8 ns (CLK low).
* Run        : ngspice -b tspc_func_tb.sp -o logs/tspc_func_tb.log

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

.param trc=50p
VDD  vdd  0 {supply}
VDDL vddl 0 {supply}
* clock: 250 MHz (T = 4 ns), 50 % duty at the 50 % points; rising 50 % crossings at 2, 6, 10, ... ns
VCLK clk 0 PULSE(0 {supply} {2n-trc/2} {trc} {trc} {2n-trc} 4n)
VD d 0 PWL(0.0000n 0 0.9750n 0 1.0250n {supply} 2.7750n {supply} 2.8250n 0 3.3750n 0 3.4250n {supply} 4.9750n {supply} 5.0250n 0 5.4750n 0 5.5250n {supply} 6.9750n {supply} 7.0250n 0 14.9750n 0 15.0250n {supply} 15.4750n {supply} 15.5250n 0 16.4750n 0 16.5250n {supply} 20.4750n {supply} 20.5250n 0 24.4750n 0 24.5250n {supply} 28.4750n {supply} 28.5250n 0 28.9750n 0 29.0250n {supply} 34.0000n {supply})

XDUT d clk q qb9 vdd 0 tspc11
XLD  q ql vddl 0 inv

.tran 1p 34n

.control
run
set curplottitle="Bhargav-2025102032-Step4E-tspc-func"
echo "---- start-up (no .ic, no reset): node values from the DC operating point and before the 1st edge ----"
meas tran q_t0 FIND v(q) AT=1p
meas tran qb9_t0 FIND v(qb9) AT=1p
meas tran x_t0 FIND v(xdut.x) AT=1p
meas tran y_t0 FIND v(xdut.y) AT=1p
meas tran q_pre FIND v(q) AT=1.9n
meas tran qb9_pre FIND v(qb9) AT=1.9n
echo "---- capture / retention checks ----"
let pass = 1
meas tran q_e2_hi AVG v(q) FROM=2.5n TO=3.8n
meas tran qb_e2_hi AVG v(qb9) FROM=2.5n TO=3.8n
if q_e2_hi > 1.62
  echo "edge 2 ns, CLK hi: expected Q=1  PASS"
else
  echo "edge 2 ns, CLK hi: expected Q=1  FAIL"
  let pass = 0
end
if qb_e2_hi < 0.18
  echo "edge 2 ns, CLK hi: expected qb9=0  PASS"
else
  echo "edge 2 ns, CLK hi: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e2_lo AVG v(q) FROM=4.2n TO=5.8n
meas tran qb_e2_lo AVG v(qb9) FROM=4.2n TO=5.8n
if q_e2_lo > 1.62
  echo "edge 2 ns, CLK lo: expected Q=1  PASS"
else
  echo "edge 2 ns, CLK lo: expected Q=1  FAIL"
  let pass = 0
end
if qb_e2_lo < 0.18
  echo "edge 2 ns, CLK lo: expected qb9=0  PASS"
else
  echo "edge 2 ns, CLK lo: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e6_hi AVG v(q) FROM=6.5n TO=7.8n
meas tran qb_e6_hi AVG v(qb9) FROM=6.5n TO=7.8n
if q_e6_hi > 1.62
  echo "edge 6 ns, CLK hi: expected Q=1  PASS"
else
  echo "edge 6 ns, CLK hi: expected Q=1  FAIL"
  let pass = 0
end
if qb_e6_hi < 0.18
  echo "edge 6 ns, CLK hi: expected qb9=0  PASS"
else
  echo "edge 6 ns, CLK hi: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e6_lo AVG v(q) FROM=8.2n TO=9.8n
meas tran qb_e6_lo AVG v(qb9) FROM=8.2n TO=9.8n
if q_e6_lo > 1.62
  echo "edge 6 ns, CLK lo: expected Q=1  PASS"
else
  echo "edge 6 ns, CLK lo: expected Q=1  FAIL"
  let pass = 0
end
if qb_e6_lo < 0.18
  echo "edge 6 ns, CLK lo: expected qb9=0  PASS"
else
  echo "edge 6 ns, CLK lo: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e10_hi AVG v(q) FROM=10.5n TO=11.8n
meas tran qb_e10_hi AVG v(qb9) FROM=10.5n TO=11.8n
if q_e10_hi < 0.18
  echo "edge 10 ns, CLK hi: expected Q=0  PASS"
else
  echo "edge 10 ns, CLK hi: expected Q=0  FAIL"
  let pass = 0
end
if qb_e10_hi > 1.62
  echo "edge 10 ns, CLK hi: expected qb9=1  PASS"
else
  echo "edge 10 ns, CLK hi: expected qb9=1  FAIL"
  let pass = 0
end
meas tran q_e10_lo AVG v(q) FROM=12.2n TO=13.8n
meas tran qb_e10_lo AVG v(qb9) FROM=12.2n TO=13.8n
if q_e10_lo < 0.18
  echo "edge 10 ns, CLK lo: expected Q=0  PASS"
else
  echo "edge 10 ns, CLK lo: expected Q=0  FAIL"
  let pass = 0
end
if qb_e10_lo > 1.62
  echo "edge 10 ns, CLK lo: expected qb9=1  PASS"
else
  echo "edge 10 ns, CLK lo: expected qb9=1  FAIL"
  let pass = 0
end
meas tran q_e14_hi AVG v(q) FROM=14.5n TO=15.8n
meas tran qb_e14_hi AVG v(qb9) FROM=14.5n TO=15.8n
if q_e14_hi < 0.18
  echo "edge 14 ns, CLK hi: expected Q=0  PASS"
else
  echo "edge 14 ns, CLK hi: expected Q=0  FAIL"
  let pass = 0
end
if qb_e14_hi > 1.62
  echo "edge 14 ns, CLK hi: expected qb9=1  PASS"
else
  echo "edge 14 ns, CLK hi: expected qb9=1  FAIL"
  let pass = 0
end
meas tran q_e14_lo AVG v(q) FROM=16.2n TO=17.8n
meas tran qb_e14_lo AVG v(qb9) FROM=16.2n TO=17.8n
if q_e14_lo < 0.18
  echo "edge 14 ns, CLK lo: expected Q=0  PASS"
else
  echo "edge 14 ns, CLK lo: expected Q=0  FAIL"
  let pass = 0
end
if qb_e14_lo > 1.62
  echo "edge 14 ns, CLK lo: expected qb9=1  PASS"
else
  echo "edge 14 ns, CLK lo: expected qb9=1  FAIL"
  let pass = 0
end
meas tran q_e18_hi AVG v(q) FROM=18.5n TO=19.8n
meas tran qb_e18_hi AVG v(qb9) FROM=18.5n TO=19.8n
if q_e18_hi > 1.62
  echo "edge 18 ns, CLK hi: expected Q=1  PASS"
else
  echo "edge 18 ns, CLK hi: expected Q=1  FAIL"
  let pass = 0
end
if qb_e18_hi < 0.18
  echo "edge 18 ns, CLK hi: expected qb9=0  PASS"
else
  echo "edge 18 ns, CLK hi: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e18_lo AVG v(q) FROM=20.2n TO=21.8n
meas tran qb_e18_lo AVG v(qb9) FROM=20.2n TO=21.8n
if q_e18_lo > 1.62
  echo "edge 18 ns, CLK lo: expected Q=1  PASS"
else
  echo "edge 18 ns, CLK lo: expected Q=1  FAIL"
  let pass = 0
end
if qb_e18_lo < 0.18
  echo "edge 18 ns, CLK lo: expected qb9=0  PASS"
else
  echo "edge 18 ns, CLK lo: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e22_hi AVG v(q) FROM=22.5n TO=23.8n
meas tran qb_e22_hi AVG v(qb9) FROM=22.5n TO=23.8n
if q_e22_hi < 0.18
  echo "edge 22 ns, CLK hi: expected Q=0  PASS"
else
  echo "edge 22 ns, CLK hi: expected Q=0  FAIL"
  let pass = 0
end
if qb_e22_hi > 1.62
  echo "edge 22 ns, CLK hi: expected qb9=1  PASS"
else
  echo "edge 22 ns, CLK hi: expected qb9=1  FAIL"
  let pass = 0
end
meas tran q_e22_lo AVG v(q) FROM=24.2n TO=25.8n
meas tran qb_e22_lo AVG v(qb9) FROM=24.2n TO=25.8n
if q_e22_lo < 0.18
  echo "edge 22 ns, CLK lo: expected Q=0  PASS"
else
  echo "edge 22 ns, CLK lo: expected Q=0  FAIL"
  let pass = 0
end
if qb_e22_lo > 1.62
  echo "edge 22 ns, CLK lo: expected qb9=1  PASS"
else
  echo "edge 22 ns, CLK lo: expected qb9=1  FAIL"
  let pass = 0
end
meas tran q_e26_hi AVG v(q) FROM=26.5n TO=27.8n
meas tran qb_e26_hi AVG v(qb9) FROM=26.5n TO=27.8n
if q_e26_hi > 1.62
  echo "edge 26 ns, CLK hi: expected Q=1  PASS"
else
  echo "edge 26 ns, CLK hi: expected Q=1  FAIL"
  let pass = 0
end
if qb_e26_hi < 0.18
  echo "edge 26 ns, CLK hi: expected qb9=0  PASS"
else
  echo "edge 26 ns, CLK hi: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e26_lo AVG v(q) FROM=28.2n TO=29.8n
meas tran qb_e26_lo AVG v(qb9) FROM=28.2n TO=29.8n
if q_e26_lo > 1.62
  echo "edge 26 ns, CLK lo: expected Q=1  PASS"
else
  echo "edge 26 ns, CLK lo: expected Q=1  FAIL"
  let pass = 0
end
if qb_e26_lo < 0.18
  echo "edge 26 ns, CLK lo: expected qb9=0  PASS"
else
  echo "edge 26 ns, CLK lo: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e30_hi AVG v(q) FROM=30.5n TO=31.8n
meas tran qb_e30_hi AVG v(qb9) FROM=30.5n TO=31.8n
if q_e30_hi > 1.62
  echo "edge 30 ns, CLK hi: expected Q=1  PASS"
else
  echo "edge 30 ns, CLK hi: expected Q=1  FAIL"
  let pass = 0
end
if qb_e30_hi < 0.18
  echo "edge 30 ns, CLK hi: expected qb9=0  PASS"
else
  echo "edge 30 ns, CLK hi: expected qb9=0  FAIL"
  let pass = 0
end
meas tran q_e30_lo AVG v(q) FROM=32.2n TO=33.8n
meas tran qb_e30_lo AVG v(qb9) FROM=32.2n TO=33.8n
if q_e30_lo > 1.62
  echo "edge 30 ns, CLK lo: expected Q=1  PASS"
else
  echo "edge 30 ns, CLK lo: expected Q=1  FAIL"
  let pass = 0
end
if qb_e30_lo < 0.18
  echo "edge 30 ns, CLK lo: expected qb9=0  PASS"
else
  echo "edge 30 ns, CLK lo: expected qb9=0  FAIL"
  let pass = 0
end
if pass > 0.5
  echo "FUNCTIONAL TSPC: PASS (32/32 checks)"
else
  echo "FUNCTIONAL TSPC: FAIL"
end
echo "---- extremes of Q while D pulses with CLK high (must stay put) ----"
meas tran qmin_p1 MIN v(q) FROM=2.6n TO=3.9n
meas tran qmax_p2 MAX v(q) FROM=14.8n TO=15.9n
meas tran qmin_p3 MIN v(q) FROM=4.8n TO=5.9n
meas tran qmin_p4 MIN v(q) FROM=28.3n TO=29.9n
wrdata tspc_func_tb_waves.txt v(clk) v(d) v(xdut.x) v(xdut.y) v(qb9) v(q) i(vdd)
write tspc_func_tb.raw v(clk) v(d) v(xdut.x) v(xdut.y) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(qb9) v(q) v(ql) i(vdd) i(vddl)
.endc
.end
