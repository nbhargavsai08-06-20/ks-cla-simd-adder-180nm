* tspc_setup1_sweep.sp  --  Step 4E C setup-time sweep, case setup1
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

* Case       : D rises tsu BEFORE the 6 ns edge; Q was 0 (edge at 2 ns captured D=0); expect Q 0->1.
* Clock      : 250 MHz, 50 ps edges, rising 50 % at 2 ns (initialise Q), 6 ns (edge under test).
*              The run stops at 9.9 ns, before the next rising edge (10 ns). Load FO1 on VDDL.
* Swept      : tsu = time from the D 50 % crossing to the CLK 50 % crossing (positive = D before the edge).
* Nominal    : first run with tsu = 1 ns gives tcq_nom; limit = 1.10 x tcq_nom (W&H 10.4.2, E5).
* Per point  : qend = AVG v(q) 9.0-9.8 ns (Q must be correct and RETAINED until the next edge);
*              fcap = 1 if qend is a valid logic level of the right value (functional capture);
*              tcq measured only if fcap = 1 (CLK 50 % at 6 ns -> Q 50 %); pass = fcap and tcq <= 1.10 tcq_nom;
*              qmin/qmax = extremes of v(q) 5.9-9.8 ns (glitch / partial-transition detector);
*              yhi/qb9hi = AVG of internal node y and 9T output qb9 at the end of the CLK-high phase (7.8-7.95 ns),
*              supplementary internal-state margin check (not part of the E5 pass rule).
* Run        : ngspice -b tspc_setup1_sweep.sp -o logs/tspc_setup1_sweep.log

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

.param trc=50p tsu=1.0000e-09
VDD  vdd  0 {supply}
VDDL vddl 0 {supply}
* clock: 250 MHz (T = 4 ns), 50 % duty at the 50 % points; rising 50 % crossings at 2, 6, 10, ... ns
VCLK clk 0 PULSE(0 {supply} {2n-trc/2} {trc} {trc} {2n-trc} 4n)
VD d 0 PWL(0.0000n 0 {6n-tsu-25p} 0 {6n-tsu+25p} {supply} 9.9n {supply})

XDUT d clk q qb9 vdd 0 tspc11
XLD  q ql vddl 0 inv

.tran 1p 9.9n

.control
let tsuv = 1.0000e-09
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
let tnom = tcq
let tlim = 1.1*tnom
set tlimv = "$&tlim"
echo "NOMINAL setup1 tsu=$&tsuv tcq_nom=$&tnom limit=$&tlim"
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
alterparam tsu=5.0000e-10
let tsuv = 5.0000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.9000e-10
let tsuv = 4.9000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.8000e-10
let tsuv = 4.8000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.7000e-10
let tsuv = 4.7000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.6000e-10
let tsuv = 4.6000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.5000e-10
let tsuv = 4.5000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.4000e-10
let tsuv = 4.4000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.3000e-10
let tsuv = 4.3000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.2000e-10
let tsuv = 4.2000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.1000e-10
let tsuv = 4.1000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.0000e-10
let tsuv = 4.0000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.9000e-10
let tsuv = 3.9000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.8000e-10
let tsuv = 3.8000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.7000e-10
let tsuv = 3.7000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.6000e-10
let tsuv = 3.6000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.5000e-10
let tsuv = 3.5000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.4000e-10
let tsuv = 3.4000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.3000e-10
let tsuv = 3.3000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.2000e-10
let tsuv = 3.2000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.1000e-10
let tsuv = 3.1000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.0000e-10
let tsuv = 3.0000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.9000e-10
let tsuv = 2.9000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.8000e-10
let tsuv = 2.8000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.7000e-10
let tsuv = 2.7000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.6000e-10
let tsuv = 2.6000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.5000e-10
let tsuv = 2.5000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.4000e-10
let tsuv = 2.4000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.3000e-10
let tsuv = 2.3000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.2000e-10
let tsuv = 2.2000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.1000e-10
let tsuv = 2.1000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.0000e-10
let tsuv = 2.0000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.9000e-10
let tsuv = 1.9000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.8000e-10
let tsuv = 1.8000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.7000e-10
let tsuv = 1.7000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.6000e-10
let tsuv = 1.6000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.5000e-10
let tsuv = 1.5000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.4000e-10
let tsuv = 1.4000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.3000e-10
let tsuv = 1.3000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.2000e-10
let tsuv = 1.2000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.1000e-10
let tsuv = 1.1000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.0000e-10
let tsuv = 1.0000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=9.0000e-11
let tsuv = 9.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=8.0000e-11
let tsuv = 8.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=7.0000e-11
let tsuv = 7.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=6.0000e-11
let tsuv = 6.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=5.0000e-11
let tsuv = 5.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=4.0000e-11
let tsuv = 4.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=3.0000e-11
let tsuv = 3.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=2.0000e-11
let tsuv = 2.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=1.0000e-11
let tsuv = 1.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=0.0000e+00
let tsuv = 0.0000e+00
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.0000e-11
let tsuv = -1.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-2.0000e-11
let tsuv = -2.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-3.0000e-11
let tsuv = -3.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-4.0000e-11
let tsuv = -4.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-5.0000e-11
let tsuv = -5.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-6.0000e-11
let tsuv = -6.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-7.0000e-11
let tsuv = -7.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-8.0000e-11
let tsuv = -8.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-9.0000e-11
let tsuv = -9.0000e-11
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.0000e-10
let tsuv = -1.0000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.1000e-10
let tsuv = -1.1000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.2000e-10
let tsuv = -1.2000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.3000e-10
let tsuv = -1.3000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.4000e-10
let tsuv = -1.4000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.5000e-10
let tsuv = -1.5000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.6000e-10
let tsuv = -1.6000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.7000e-10
let tsuv = -1.7000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.8000e-10
let tsuv = -1.8000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-1.9000e-10
let tsuv = -1.9000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
alterparam tsu=-2.0000e-10
let tsuv = -2.0000e-10
reset
run
meas tran qend AVG v(q) FROM=9.0n TO=9.8n
meas tran qbend AVG v(qb9) FROM=9.0n TO=9.8n
meas tran qmin MIN v(q) FROM=5.9n TO=9.8n
meas tran qmax MAX v(q) FROM=5.9n TO=9.8n
meas tran yhi AVG v(xdut.y) FROM=7.8n TO=7.95n
meas tran qbhi AVG v(qb9) FROM=7.8n TO=7.95n
let fcap = 0
let tcq = -1
let pass = 0
if qend > 1.62
  let fcap = 1
  meas tran tcq TRIG v(clk) VAL=0.9 TD=5.5n RISE=1 TARG v(q) VAL=0.9 TD=5.5n RISE=1
end
if fcap > 0.5
  if tcq <= $tlimv
    let pass = 1
  end
end
echo "RES setup1 tsu=$&tsuv qend=$&qend qb9end=$&qbend tcq=$&tcq fcap=$&fcap pass=$&pass qmin=$&qmin qmax=$&qmax yhi=$&yhi qb9hi=$&qbhi"
.endc
.end
