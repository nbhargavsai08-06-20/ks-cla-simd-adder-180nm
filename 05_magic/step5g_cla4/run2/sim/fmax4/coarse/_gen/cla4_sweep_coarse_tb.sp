* cla4_sweep_coarse_tb.sp - Step 4F operational period sweep (post-layout), 9 periods, 1100-700 ps (Bhargav 2025102032)
* One netlist, clock period swept with alterparam per=...; every run is checked for correct
* registered outputs (valid level of the A+B+Cin value) for every vector after the 2 start-up cycles.
* Data edges are centred 100 ps after each falling clock edge (k*per + 100 ps).
* Sequence (A,B,Cin per cycle): 1111/0000/0 1111/0000/0 1111/0000/1 1111/0000/0 1111/0001/0 1111/0000/0 1010/0010/0 1110/0010/0 1010/0010/0 0111/0000/1 1111/0000/1 0111/0000/1 1110/0000/1 1111/0000/1 1110/0000/1 1110/1111/0 0111/1001/0 1110/1111/0 1101/0001/1 1001/0110/1 1101/0001/1 0101/1001/1 0100/0011/1 0101/1001/1 1001/1101/1 0001/1110/1 1001/1101/1 1110/0001/1 1100/0010/1 1110/0001/1 0110/0111/1 1011/0101/1 0110/0111/1 1001/0110/1 0000/0101/1 1001/0110/1 1101/1010/1 1001/0100/1 1101/1010/1 1101/1010/1 1101/1010/1
.include ../../given_by_prof/TSMC_180nm.txt
.include lib/cells_4f.sp
.include lib/cla4_core.sp
.include lib/cla4_reg.sp
.param lambda=0.09u
.param lch={2*lambda}
.param ldiff=0
.param supply=1.8
.temp 27

.param per=1.1000e-09
.param trc=50p
VDDI vddi 0 {supply}
VDDC vddc 0 {supply}
VDDO vddo 0 {supply}
VDDL vddl 0 {supply}

VCLK clk 0 PULSE(0 {supply} {per/2-trc/2} {trc} {trc} {per/2-trc} {per})
VA0 a0 0 PWL(0 {supply} {6*per+75p} {supply} {6*per+125p} 0 {9*per+75p} 0 {9*per+125p} {supply} {12*per+75p} {supply} {12*per+125p} 0 {13*per+75p} 0 {13*per+125p} {supply} {14*per+75p} {supply} {14*per+125p} 0 {16*per+75p} 0 {16*per+125p} {supply} {17*per+75p} {supply} {17*per+125p} 0 {18*per+75p} 0 {18*per+125p} {supply} {22*per+75p} {supply} {22*per+125p} 0 {23*per+75p} 0 {23*per+125p} {supply} {27*per+75p} {supply} {27*per+125p} 0 {31*per+75p} 0 {31*per+125p} {supply} {32*per+75p} {supply} {32*per+125p} 0 {33*per+75p} 0 {33*per+125p} {supply} {34*per+75p} {supply} {34*per+125p} 0 {35*per+75p} 0 {35*per+125p} {supply})
VA1 a1 0 PWL(0 {supply} {18*per+75p} {supply} {18*per+125p} 0 {27*per+75p} 0 {27*per+125p} {supply} {28*per+75p} {supply} {28*per+125p} 0 {29*per+75p} 0 {29*per+125p} {supply} {33*per+75p} {supply} {33*per+125p} 0)
VA2 a2 0 PWL(0 {supply} {6*per+75p} {supply} {6*per+125p} 0 {7*per+75p} 0 {7*per+125p} {supply} {8*per+75p} {supply} {8*per+125p} 0 {9*per+75p} 0 {9*per+125p} {supply} {19*per+75p} {supply} {19*per+125p} 0 {20*per+75p} 0 {20*per+125p} {supply} {24*per+75p} {supply} {24*per+125p} 0 {27*per+75p} 0 {27*per+125p} {supply} {31*per+75p} {supply} {31*per+125p} 0 {32*per+75p} 0 {32*per+125p} {supply} {33*per+75p} {supply} {33*per+125p} 0 {36*per+75p} 0 {36*per+125p} {supply} {37*per+75p} {supply} {37*per+125p} 0 {38*per+75p} 0 {38*per+125p} {supply})
VA3 a3 0 PWL(0 {supply} {9*per+75p} {supply} {9*per+125p} 0 {10*per+75p} 0 {10*per+125p} {supply} {11*per+75p} {supply} {11*per+125p} 0 {12*per+75p} 0 {12*per+125p} {supply} {16*per+75p} {supply} {16*per+125p} 0 {17*per+75p} 0 {17*per+125p} {supply} {21*per+75p} {supply} {21*per+125p} 0 {24*per+75p} 0 {24*per+125p} {supply} {25*per+75p} {supply} {25*per+125p} 0 {26*per+75p} 0 {26*per+125p} {supply} {30*per+75p} {supply} {30*per+125p} 0 {31*per+75p} 0 {31*per+125p} {supply} {32*per+75p} {supply} {32*per+125p} 0 {33*per+75p} 0 {33*per+125p} {supply} {34*per+75p} {supply} {34*per+125p} 0 {35*per+75p} 0 {35*per+125p} {supply})
VB0 b0 0 PWL(0 0 {4*per+75p} 0 {4*per+125p} {supply} {5*per+75p} {supply} {5*per+125p} 0 {15*per+75p} 0 {15*per+125p} {supply} {19*per+75p} {supply} {19*per+125p} 0 {20*per+75p} 0 {20*per+125p} {supply} {25*per+75p} {supply} {25*per+125p} 0 {26*per+75p} 0 {26*per+125p} {supply} {28*per+75p} {supply} {28*per+125p} 0 {29*per+75p} 0 {29*per+125p} {supply} {33*per+75p} {supply} {33*per+125p} 0 {34*per+75p} 0 {34*per+125p} {supply} {35*per+75p} {supply} {35*per+125p} 0)
VB1 b1 0 PWL(0 0 {6*per+75p} 0 {6*per+125p} {supply} {9*per+75p} {supply} {9*per+125p} 0 {15*per+75p} 0 {15*per+125p} {supply} {16*per+75p} {supply} {16*per+125p} 0 {17*per+75p} 0 {17*per+125p} {supply} {18*per+75p} {supply} {18*per+125p} 0 {19*per+75p} 0 {19*per+125p} {supply} {20*per+75p} {supply} {20*per+125p} 0 {22*per+75p} 0 {22*per+125p} {supply} {23*per+75p} {supply} {23*per+125p} 0 {25*per+75p} 0 {25*per+125p} {supply} {26*per+75p} {supply} {26*per+125p} 0 {28*per+75p} 0 {28*per+125p} {supply} {29*per+75p} {supply} {29*per+125p} 0 {30*per+75p} 0 {30*per+125p} {supply} {31*per+75p} {supply} {31*per+125p} 0 {32*per+75p} 0 {32*per+125p} {supply} {34*per+75p} {supply} {34*per+125p} 0 {35*per+75p} 0 {35*per+125p} {supply} {37*per+75p} {supply} {37*per+125p} 0 {38*per+75p} 0 {38*per+125p} {supply})
VB2 b2 0 PWL(0 0 {15*per+75p} 0 {15*per+125p} {supply} {16*per+75p} {supply} {16*per+125p} 0 {17*per+75p} 0 {17*per+125p} {supply} {18*per+75p} {supply} {18*per+125p} 0 {19*per+75p} 0 {19*per+125p} {supply} {20*per+75p} {supply} {20*per+125p} 0 {24*per+75p} 0 {24*per+125p} {supply} {27*per+75p} {supply} {27*per+125p} 0 {30*per+75p} 0 {30*per+125p} {supply} {36*per+75p} {supply} {36*per+125p} 0 {37*per+75p} 0 {37*per+125p} {supply} {38*per+75p} {supply} {38*per+125p} 0)
VB3 b3 0 PWL(0 0 {15*per+75p} 0 {15*per+125p} {supply} {18*per+75p} {supply} {18*per+125p} 0 {21*per+75p} 0 {21*per+125p} {supply} {22*per+75p} {supply} {22*per+125p} 0 {23*per+75p} 0 {23*per+125p} {supply} {27*per+75p} {supply} {27*per+125p} 0 {36*per+75p} 0 {36*per+125p} {supply} {37*per+75p} {supply} {37*per+125p} 0 {38*per+75p} 0 {38*per+125p} {supply})
VCIN cin 0 PWL(0 0 {2*per+75p} 0 {2*per+125p} {supply} {3*per+75p} {supply} {3*per+125p} 0 {9*per+75p} 0 {9*per+125p} {supply} {15*per+75p} {supply} {15*per+125p} 0 {18*per+75p} 0 {18*per+125p} {supply})
XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(q0) v(q1) v(q2) v(q3) v(qc) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4)
.tran 1p 46.2000n
.control
alterparam per=1.1000e-09
reset
tran 1p 4.620000e-08
let nf = 0
meas tran m AVG v(q0) FROM=4.620000e-09 TO=4.895000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.620000e-09 TO=4.895000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.620000e-09 TO=4.895000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.620000e-09 TO=4.895000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.620000e-09 TO=4.895000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.720000e-09 TO=5.995000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.720000e-09 TO=5.995000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.720000e-09 TO=5.995000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.720000e-09 TO=5.995000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.720000e-09 TO=5.995000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.820000e-09 TO=7.095000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.820000e-09 TO=7.095000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.820000e-09 TO=7.095000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.820000e-09 TO=7.095000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.820000e-09 TO=7.095000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.920000e-09 TO=8.195000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=7.920000e-09 TO=8.195000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=7.920000e-09 TO=8.195000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.920000e-09 TO=8.195000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.920000e-09 TO=8.195000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.020000e-09 TO=9.295000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.020000e-09 TO=9.295000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.020000e-09 TO=9.295000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.020000e-09 TO=9.295000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.020000e-09 TO=9.295000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.012000e-08 TO=1.039500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.012000e-08 TO=1.039500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.012000e-08 TO=1.039500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.012000e-08 TO=1.039500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.012000e-08 TO=1.039500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.122000e-08 TO=1.149500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.122000e-08 TO=1.149500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.122000e-08 TO=1.149500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.122000e-08 TO=1.149500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.122000e-08 TO=1.149500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.232000e-08 TO=1.259500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.232000e-08 TO=1.259500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.232000e-08 TO=1.259500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.232000e-08 TO=1.259500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.232000e-08 TO=1.259500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.342000e-08 TO=1.369500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.342000e-08 TO=1.369500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.342000e-08 TO=1.369500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.342000e-08 TO=1.369500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.342000e-08 TO=1.369500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.452000e-08 TO=1.479500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.452000e-08 TO=1.479500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.452000e-08 TO=1.479500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.452000e-08 TO=1.479500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.452000e-08 TO=1.479500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.562000e-08 TO=1.589500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.562000e-08 TO=1.589500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.562000e-08 TO=1.589500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.562000e-08 TO=1.589500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.562000e-08 TO=1.589500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.672000e-08 TO=1.699500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.672000e-08 TO=1.699500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.672000e-08 TO=1.699500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.672000e-08 TO=1.699500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.672000e-08 TO=1.699500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.782000e-08 TO=1.809500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.782000e-08 TO=1.809500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.782000e-08 TO=1.809500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.782000e-08 TO=1.809500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.782000e-08 TO=1.809500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.892000e-08 TO=1.919500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.892000e-08 TO=1.919500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.892000e-08 TO=1.919500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.892000e-08 TO=1.919500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.892000e-08 TO=1.919500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.002000e-08 TO=2.029500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.002000e-08 TO=2.029500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.002000e-08 TO=2.029500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.002000e-08 TO=2.029500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.002000e-08 TO=2.029500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.112000e-08 TO=2.139500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.112000e-08 TO=2.139500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.112000e-08 TO=2.139500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.112000e-08 TO=2.139500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.112000e-08 TO=2.139500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.222000e-08 TO=2.249500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.222000e-08 TO=2.249500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.222000e-08 TO=2.249500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.222000e-08 TO=2.249500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.222000e-08 TO=2.249500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.332000e-08 TO=2.359500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.332000e-08 TO=2.359500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.332000e-08 TO=2.359500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.332000e-08 TO=2.359500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.332000e-08 TO=2.359500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.442000e-08 TO=2.469500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.442000e-08 TO=2.469500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.442000e-08 TO=2.469500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.442000e-08 TO=2.469500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.442000e-08 TO=2.469500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.552000e-08 TO=2.579500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.552000e-08 TO=2.579500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.552000e-08 TO=2.579500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.552000e-08 TO=2.579500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.552000e-08 TO=2.579500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.662000e-08 TO=2.689500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.662000e-08 TO=2.689500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.662000e-08 TO=2.689500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.662000e-08 TO=2.689500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.662000e-08 TO=2.689500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.772000e-08 TO=2.799500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.772000e-08 TO=2.799500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.772000e-08 TO=2.799500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.772000e-08 TO=2.799500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.772000e-08 TO=2.799500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.882000e-08 TO=2.909500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.882000e-08 TO=2.909500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.882000e-08 TO=2.909500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.882000e-08 TO=2.909500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.882000e-08 TO=2.909500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.992000e-08 TO=3.019500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.992000e-08 TO=3.019500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.992000e-08 TO=3.019500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.992000e-08 TO=3.019500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.992000e-08 TO=3.019500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.102000e-08 TO=3.129500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.102000e-08 TO=3.129500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.102000e-08 TO=3.129500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.102000e-08 TO=3.129500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.102000e-08 TO=3.129500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.212000e-08 TO=3.239500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.212000e-08 TO=3.239500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.212000e-08 TO=3.239500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.212000e-08 TO=3.239500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.212000e-08 TO=3.239500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.322000e-08 TO=3.349500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.322000e-08 TO=3.349500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.322000e-08 TO=3.349500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.322000e-08 TO=3.349500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.322000e-08 TO=3.349500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.432000e-08 TO=3.459500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.432000e-08 TO=3.459500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.432000e-08 TO=3.459500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.432000e-08 TO=3.459500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.432000e-08 TO=3.459500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.542000e-08 TO=3.569500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.542000e-08 TO=3.569500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.542000e-08 TO=3.569500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.542000e-08 TO=3.569500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.542000e-08 TO=3.569500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.652000e-08 TO=3.679500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.652000e-08 TO=3.679500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.652000e-08 TO=3.679500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.652000e-08 TO=3.679500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.652000e-08 TO=3.679500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.762000e-08 TO=3.789500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.762000e-08 TO=3.789500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.762000e-08 TO=3.789500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.762000e-08 TO=3.789500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.762000e-08 TO=3.789500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.872000e-08 TO=3.899500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.872000e-08 TO=3.899500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.872000e-08 TO=3.899500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.872000e-08 TO=3.899500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.872000e-08 TO=3.899500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.982000e-08 TO=4.009500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.982000e-08 TO=4.009500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.982000e-08 TO=4.009500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.982000e-08 TO=4.009500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.982000e-08 TO=4.009500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.092000e-08 TO=4.119500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.092000e-08 TO=4.119500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.092000e-08 TO=4.119500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.092000e-08 TO=4.119500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.092000e-08 TO=4.119500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.202000e-08 TO=4.229500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.202000e-08 TO=4.229500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.202000e-08 TO=4.229500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.202000e-08 TO=4.229500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.202000e-08 TO=4.229500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.312000e-08 TO=4.339500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.312000e-08 TO=4.339500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.312000e-08 TO=4.339500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.312000e-08 TO=4.339500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.312000e-08 TO=4.339500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.422000e-08 TO=4.449500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.422000e-08 TO=4.449500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.422000e-08 TO=4.449500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.422000e-08 TO=4.449500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.422000e-08 TO=4.449500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.532000e-08 TO=4.559500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.532000e-08 TO=4.559500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.532000e-08 TO=4.559500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.532000e-08 TO=4.559500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.532000e-08 TO=4.559500e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=1100.0 failures=$&nf"
destroy all
alterparam per=1.0500e-09
reset
tran 1p 4.410000e-08
let nf = 0
meas tran m AVG v(q0) FROM=4.410000e-09 TO=4.672500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.410000e-09 TO=4.672500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.410000e-09 TO=4.672500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.410000e-09 TO=4.672500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.410000e-09 TO=4.672500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.460000e-09 TO=5.722500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.460000e-09 TO=5.722500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.460000e-09 TO=5.722500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.460000e-09 TO=5.722500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.460000e-09 TO=5.722500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.510000e-09 TO=6.772500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.510000e-09 TO=6.772500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.510000e-09 TO=6.772500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.510000e-09 TO=6.772500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.510000e-09 TO=6.772500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.560000e-09 TO=7.822500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=7.560000e-09 TO=7.822500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=7.560000e-09 TO=7.822500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.560000e-09 TO=7.822500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.560000e-09 TO=7.822500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.610000e-09 TO=8.872500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.610000e-09 TO=8.872500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.610000e-09 TO=8.872500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.610000e-09 TO=8.872500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.610000e-09 TO=8.872500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.660000e-09 TO=9.922500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.660000e-09 TO=9.922500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.660000e-09 TO=9.922500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.660000e-09 TO=9.922500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.660000e-09 TO=9.922500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.071000e-08 TO=1.097250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.071000e-08 TO=1.097250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.071000e-08 TO=1.097250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.071000e-08 TO=1.097250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.071000e-08 TO=1.097250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.176000e-08 TO=1.202250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.176000e-08 TO=1.202250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.176000e-08 TO=1.202250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.176000e-08 TO=1.202250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.176000e-08 TO=1.202250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.281000e-08 TO=1.307250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.281000e-08 TO=1.307250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.281000e-08 TO=1.307250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.281000e-08 TO=1.307250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.281000e-08 TO=1.307250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.386000e-08 TO=1.412250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.386000e-08 TO=1.412250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.386000e-08 TO=1.412250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.386000e-08 TO=1.412250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.386000e-08 TO=1.412250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.491000e-08 TO=1.517250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.491000e-08 TO=1.517250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.491000e-08 TO=1.517250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.491000e-08 TO=1.517250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.491000e-08 TO=1.517250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.596000e-08 TO=1.622250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.596000e-08 TO=1.622250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.596000e-08 TO=1.622250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.596000e-08 TO=1.622250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.596000e-08 TO=1.622250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.701000e-08 TO=1.727250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.701000e-08 TO=1.727250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.701000e-08 TO=1.727250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.701000e-08 TO=1.727250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.701000e-08 TO=1.727250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.806000e-08 TO=1.832250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.806000e-08 TO=1.832250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.806000e-08 TO=1.832250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.806000e-08 TO=1.832250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.806000e-08 TO=1.832250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.911000e-08 TO=1.937250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.911000e-08 TO=1.937250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.911000e-08 TO=1.937250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.911000e-08 TO=1.937250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.911000e-08 TO=1.937250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.016000e-08 TO=2.042250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.016000e-08 TO=2.042250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.016000e-08 TO=2.042250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.016000e-08 TO=2.042250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.016000e-08 TO=2.042250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.121000e-08 TO=2.147250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.121000e-08 TO=2.147250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.121000e-08 TO=2.147250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.121000e-08 TO=2.147250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.121000e-08 TO=2.147250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.226000e-08 TO=2.252250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.226000e-08 TO=2.252250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.226000e-08 TO=2.252250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.226000e-08 TO=2.252250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.226000e-08 TO=2.252250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.331000e-08 TO=2.357250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.331000e-08 TO=2.357250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.331000e-08 TO=2.357250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.331000e-08 TO=2.357250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.331000e-08 TO=2.357250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.436000e-08 TO=2.462250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.436000e-08 TO=2.462250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.436000e-08 TO=2.462250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.436000e-08 TO=2.462250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.436000e-08 TO=2.462250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.541000e-08 TO=2.567250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.541000e-08 TO=2.567250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.541000e-08 TO=2.567250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.541000e-08 TO=2.567250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.541000e-08 TO=2.567250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.646000e-08 TO=2.672250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.646000e-08 TO=2.672250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.646000e-08 TO=2.672250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.646000e-08 TO=2.672250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.646000e-08 TO=2.672250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.751000e-08 TO=2.777250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.751000e-08 TO=2.777250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.751000e-08 TO=2.777250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.751000e-08 TO=2.777250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.751000e-08 TO=2.777250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.856000e-08 TO=2.882250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.856000e-08 TO=2.882250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.856000e-08 TO=2.882250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.856000e-08 TO=2.882250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.856000e-08 TO=2.882250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.961000e-08 TO=2.987250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.961000e-08 TO=2.987250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.961000e-08 TO=2.987250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.961000e-08 TO=2.987250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.961000e-08 TO=2.987250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.066000e-08 TO=3.092250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.066000e-08 TO=3.092250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.066000e-08 TO=3.092250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.066000e-08 TO=3.092250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.066000e-08 TO=3.092250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.171000e-08 TO=3.197250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.171000e-08 TO=3.197250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.171000e-08 TO=3.197250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.171000e-08 TO=3.197250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.171000e-08 TO=3.197250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.276000e-08 TO=3.302250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.276000e-08 TO=3.302250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.276000e-08 TO=3.302250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.276000e-08 TO=3.302250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.276000e-08 TO=3.302250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.381000e-08 TO=3.407250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.381000e-08 TO=3.407250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.381000e-08 TO=3.407250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.381000e-08 TO=3.407250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.381000e-08 TO=3.407250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.486000e-08 TO=3.512250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.486000e-08 TO=3.512250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.486000e-08 TO=3.512250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.486000e-08 TO=3.512250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.486000e-08 TO=3.512250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.591000e-08 TO=3.617250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.591000e-08 TO=3.617250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.591000e-08 TO=3.617250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.591000e-08 TO=3.617250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.591000e-08 TO=3.617250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.696000e-08 TO=3.722250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.696000e-08 TO=3.722250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.696000e-08 TO=3.722250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.696000e-08 TO=3.722250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.696000e-08 TO=3.722250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.801000e-08 TO=3.827250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.801000e-08 TO=3.827250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.801000e-08 TO=3.827250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.801000e-08 TO=3.827250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.801000e-08 TO=3.827250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.906000e-08 TO=3.932250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.906000e-08 TO=3.932250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.906000e-08 TO=3.932250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.906000e-08 TO=3.932250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.906000e-08 TO=3.932250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.011000e-08 TO=4.037250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.011000e-08 TO=4.037250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.011000e-08 TO=4.037250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.011000e-08 TO=4.037250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.011000e-08 TO=4.037250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.116000e-08 TO=4.142250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.116000e-08 TO=4.142250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.116000e-08 TO=4.142250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.116000e-08 TO=4.142250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.116000e-08 TO=4.142250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.221000e-08 TO=4.247250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.221000e-08 TO=4.247250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.221000e-08 TO=4.247250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.221000e-08 TO=4.247250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.221000e-08 TO=4.247250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.326000e-08 TO=4.352250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.326000e-08 TO=4.352250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.326000e-08 TO=4.352250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.326000e-08 TO=4.352250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.326000e-08 TO=4.352250e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=1050.0 failures=$&nf"
destroy all
alterparam per=1.0000e-09
reset
tran 1p 4.200000e-08
let nf = 0
meas tran m AVG v(q0) FROM=4.200000e-09 TO=4.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.200000e-09 TO=4.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.200000e-09 TO=4.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.200000e-09 TO=4.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.200000e-09 TO=4.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.200000e-09 TO=5.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.200000e-09 TO=5.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.200000e-09 TO=5.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.200000e-09 TO=5.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.200000e-09 TO=5.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.200000e-09 TO=6.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.200000e-09 TO=6.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.200000e-09 TO=6.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.200000e-09 TO=6.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.200000e-09 TO=6.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.200000e-09 TO=7.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=7.200000e-09 TO=7.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=7.200000e-09 TO=7.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.200000e-09 TO=7.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.200000e-09 TO=7.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.200000e-09 TO=8.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.200000e-09 TO=8.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.200000e-09 TO=8.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.200000e-09 TO=8.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.200000e-09 TO=8.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.200000e-09 TO=9.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.200000e-09 TO=9.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.200000e-09 TO=9.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.200000e-09 TO=9.450000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.200000e-09 TO=9.450000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.020000e-08 TO=1.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.020000e-08 TO=1.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.020000e-08 TO=1.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.020000e-08 TO=1.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.020000e-08 TO=1.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.120000e-08 TO=1.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.120000e-08 TO=1.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.120000e-08 TO=1.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.120000e-08 TO=1.145000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.120000e-08 TO=1.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.220000e-08 TO=1.245000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.220000e-08 TO=1.245000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.220000e-08 TO=1.245000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.220000e-08 TO=1.245000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.220000e-08 TO=1.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.320000e-08 TO=1.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.320000e-08 TO=1.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.320000e-08 TO=1.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.320000e-08 TO=1.345000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.320000e-08 TO=1.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.420000e-08 TO=1.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.420000e-08 TO=1.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.420000e-08 TO=1.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.420000e-08 TO=1.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.420000e-08 TO=1.445000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.520000e-08 TO=1.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.520000e-08 TO=1.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.520000e-08 TO=1.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.520000e-08 TO=1.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.520000e-08 TO=1.545000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.620000e-08 TO=1.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.620000e-08 TO=1.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.620000e-08 TO=1.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.620000e-08 TO=1.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.620000e-08 TO=1.645000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.720000e-08 TO=1.745000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.720000e-08 TO=1.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.720000e-08 TO=1.745000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.720000e-08 TO=1.745000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.720000e-08 TO=1.745000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.820000e-08 TO=1.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.820000e-08 TO=1.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.820000e-08 TO=1.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.820000e-08 TO=1.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.820000e-08 TO=1.845000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.920000e-08 TO=1.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.920000e-08 TO=1.945000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.920000e-08 TO=1.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.920000e-08 TO=1.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.920000e-08 TO=1.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.020000e-08 TO=2.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.020000e-08 TO=2.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.020000e-08 TO=2.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.020000e-08 TO=2.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.020000e-08 TO=2.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.120000e-08 TO=2.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.120000e-08 TO=2.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.120000e-08 TO=2.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.120000e-08 TO=2.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.120000e-08 TO=2.145000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.220000e-08 TO=2.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.220000e-08 TO=2.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.220000e-08 TO=2.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.220000e-08 TO=2.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.220000e-08 TO=2.245000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.320000e-08 TO=2.345000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.320000e-08 TO=2.345000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.320000e-08 TO=2.345000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.320000e-08 TO=2.345000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.320000e-08 TO=2.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.420000e-08 TO=2.445000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.420000e-08 TO=2.445000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.420000e-08 TO=2.445000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.420000e-08 TO=2.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.420000e-08 TO=2.445000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.520000e-08 TO=2.545000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.520000e-08 TO=2.545000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.520000e-08 TO=2.545000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.520000e-08 TO=2.545000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.520000e-08 TO=2.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.620000e-08 TO=2.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.620000e-08 TO=2.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.620000e-08 TO=2.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.620000e-08 TO=2.645000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.620000e-08 TO=2.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.720000e-08 TO=2.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.720000e-08 TO=2.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.720000e-08 TO=2.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.720000e-08 TO=2.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.720000e-08 TO=2.745000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.820000e-08 TO=2.845000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.820000e-08 TO=2.845000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.820000e-08 TO=2.845000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.820000e-08 TO=2.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.820000e-08 TO=2.845000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.920000e-08 TO=2.945000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.920000e-08 TO=2.945000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.920000e-08 TO=2.945000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.920000e-08 TO=2.945000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.920000e-08 TO=2.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.020000e-08 TO=3.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.020000e-08 TO=3.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.020000e-08 TO=3.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.020000e-08 TO=3.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.020000e-08 TO=3.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.120000e-08 TO=3.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.120000e-08 TO=3.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.120000e-08 TO=3.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.120000e-08 TO=3.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.120000e-08 TO=3.145000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.220000e-08 TO=3.245000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.220000e-08 TO=3.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.220000e-08 TO=3.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.220000e-08 TO=3.245000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.220000e-08 TO=3.245000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.320000e-08 TO=3.345000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.320000e-08 TO=3.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.320000e-08 TO=3.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.320000e-08 TO=3.345000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.320000e-08 TO=3.345000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.420000e-08 TO=3.445000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.420000e-08 TO=3.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.420000e-08 TO=3.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.420000e-08 TO=3.445000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.420000e-08 TO=3.445000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.520000e-08 TO=3.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.520000e-08 TO=3.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.520000e-08 TO=3.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.520000e-08 TO=3.545000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.520000e-08 TO=3.545000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.620000e-08 TO=3.645000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.620000e-08 TO=3.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.620000e-08 TO=3.645000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.620000e-08 TO=3.645000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.620000e-08 TO=3.645000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.720000e-08 TO=3.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.720000e-08 TO=3.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.720000e-08 TO=3.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.720000e-08 TO=3.745000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.720000e-08 TO=3.745000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.820000e-08 TO=3.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.820000e-08 TO=3.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.820000e-08 TO=3.845000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.820000e-08 TO=3.845000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.820000e-08 TO=3.845000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.920000e-08 TO=3.945000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.920000e-08 TO=3.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.920000e-08 TO=3.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.920000e-08 TO=3.945000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.920000e-08 TO=3.945000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.020000e-08 TO=4.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.020000e-08 TO=4.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.020000e-08 TO=4.045000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.020000e-08 TO=4.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.020000e-08 TO=4.045000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.120000e-08 TO=4.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.120000e-08 TO=4.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.120000e-08 TO=4.145000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.120000e-08 TO=4.145000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.120000e-08 TO=4.145000e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=1000.0 failures=$&nf"
destroy all
alterparam per=9.5000e-10
reset
tran 1p 3.990000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.990000e-09 TO=4.227500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.990000e-09 TO=4.227500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.990000e-09 TO=4.227500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.990000e-09 TO=4.227500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.990000e-09 TO=4.227500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.940000e-09 TO=5.177500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.940000e-09 TO=5.177500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.940000e-09 TO=5.177500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.940000e-09 TO=5.177500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.940000e-09 TO=5.177500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.890000e-09 TO=6.127500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.890000e-09 TO=6.127500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.890000e-09 TO=6.127500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.890000e-09 TO=6.127500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.890000e-09 TO=6.127500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.840000e-09 TO=7.077500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.840000e-09 TO=7.077500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.840000e-09 TO=7.077500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.840000e-09 TO=7.077500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.840000e-09 TO=7.077500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.790000e-09 TO=8.027500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.790000e-09 TO=8.027500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.790000e-09 TO=8.027500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.790000e-09 TO=8.027500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.790000e-09 TO=8.027500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.740000e-09 TO=8.977500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.740000e-09 TO=8.977500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.740000e-09 TO=8.977500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.740000e-09 TO=8.977500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.740000e-09 TO=8.977500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.690000e-09 TO=9.927500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.690000e-09 TO=9.927500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.690000e-09 TO=9.927500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.690000e-09 TO=9.927500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.690000e-09 TO=9.927500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.064000e-08 TO=1.087750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.064000e-08 TO=1.087750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.064000e-08 TO=1.087750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.064000e-08 TO=1.087750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.064000e-08 TO=1.087750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.159000e-08 TO=1.182750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.159000e-08 TO=1.182750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.159000e-08 TO=1.182750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.159000e-08 TO=1.182750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.159000e-08 TO=1.182750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.254000e-08 TO=1.277750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.254000e-08 TO=1.277750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.254000e-08 TO=1.277750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.254000e-08 TO=1.277750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.254000e-08 TO=1.277750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.349000e-08 TO=1.372750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.349000e-08 TO=1.372750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.349000e-08 TO=1.372750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.349000e-08 TO=1.372750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.349000e-08 TO=1.372750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.444000e-08 TO=1.467750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.444000e-08 TO=1.467750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.444000e-08 TO=1.467750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.444000e-08 TO=1.467750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.444000e-08 TO=1.467750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.539000e-08 TO=1.562750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.539000e-08 TO=1.562750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.539000e-08 TO=1.562750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.539000e-08 TO=1.562750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.539000e-08 TO=1.562750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.634000e-08 TO=1.657750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.634000e-08 TO=1.657750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.634000e-08 TO=1.657750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.634000e-08 TO=1.657750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.634000e-08 TO=1.657750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.729000e-08 TO=1.752750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.729000e-08 TO=1.752750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.729000e-08 TO=1.752750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.729000e-08 TO=1.752750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.729000e-08 TO=1.752750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.824000e-08 TO=1.847750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.824000e-08 TO=1.847750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.824000e-08 TO=1.847750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.824000e-08 TO=1.847750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.824000e-08 TO=1.847750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.919000e-08 TO=1.942750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.919000e-08 TO=1.942750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.919000e-08 TO=1.942750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.919000e-08 TO=1.942750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.919000e-08 TO=1.942750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.014000e-08 TO=2.037750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.014000e-08 TO=2.037750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.014000e-08 TO=2.037750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.014000e-08 TO=2.037750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.014000e-08 TO=2.037750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.109000e-08 TO=2.132750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.109000e-08 TO=2.132750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.109000e-08 TO=2.132750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.109000e-08 TO=2.132750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.109000e-08 TO=2.132750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.204000e-08 TO=2.227750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.204000e-08 TO=2.227750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.204000e-08 TO=2.227750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.204000e-08 TO=2.227750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.204000e-08 TO=2.227750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.299000e-08 TO=2.322750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.299000e-08 TO=2.322750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.299000e-08 TO=2.322750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.299000e-08 TO=2.322750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.299000e-08 TO=2.322750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.394000e-08 TO=2.417750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.394000e-08 TO=2.417750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.394000e-08 TO=2.417750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.394000e-08 TO=2.417750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.394000e-08 TO=2.417750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.489000e-08 TO=2.512750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.489000e-08 TO=2.512750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.489000e-08 TO=2.512750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.489000e-08 TO=2.512750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.489000e-08 TO=2.512750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.584000e-08 TO=2.607750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.584000e-08 TO=2.607750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.584000e-08 TO=2.607750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.584000e-08 TO=2.607750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.584000e-08 TO=2.607750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.679000e-08 TO=2.702750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.679000e-08 TO=2.702750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.679000e-08 TO=2.702750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.679000e-08 TO=2.702750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.679000e-08 TO=2.702750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.774000e-08 TO=2.797750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.774000e-08 TO=2.797750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.774000e-08 TO=2.797750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.774000e-08 TO=2.797750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.774000e-08 TO=2.797750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.869000e-08 TO=2.892750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.869000e-08 TO=2.892750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.869000e-08 TO=2.892750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.869000e-08 TO=2.892750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.869000e-08 TO=2.892750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.964000e-08 TO=2.987750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.964000e-08 TO=2.987750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.964000e-08 TO=2.987750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.964000e-08 TO=2.987750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.964000e-08 TO=2.987750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.059000e-08 TO=3.082750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.059000e-08 TO=3.082750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.059000e-08 TO=3.082750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.059000e-08 TO=3.082750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.059000e-08 TO=3.082750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.154000e-08 TO=3.177750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.154000e-08 TO=3.177750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.154000e-08 TO=3.177750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.154000e-08 TO=3.177750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.154000e-08 TO=3.177750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.249000e-08 TO=3.272750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.249000e-08 TO=3.272750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.249000e-08 TO=3.272750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.249000e-08 TO=3.272750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.249000e-08 TO=3.272750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.344000e-08 TO=3.367750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.344000e-08 TO=3.367750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.344000e-08 TO=3.367750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.344000e-08 TO=3.367750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.344000e-08 TO=3.367750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.439000e-08 TO=3.462750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.439000e-08 TO=3.462750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.439000e-08 TO=3.462750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.439000e-08 TO=3.462750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.439000e-08 TO=3.462750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.534000e-08 TO=3.557750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.534000e-08 TO=3.557750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.534000e-08 TO=3.557750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.534000e-08 TO=3.557750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.534000e-08 TO=3.557750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.629000e-08 TO=3.652750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.629000e-08 TO=3.652750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.629000e-08 TO=3.652750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.629000e-08 TO=3.652750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.629000e-08 TO=3.652750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.724000e-08 TO=3.747750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.724000e-08 TO=3.747750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.724000e-08 TO=3.747750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.724000e-08 TO=3.747750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.724000e-08 TO=3.747750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.819000e-08 TO=3.842750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.819000e-08 TO=3.842750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.819000e-08 TO=3.842750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.819000e-08 TO=3.842750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.819000e-08 TO=3.842750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.914000e-08 TO=3.937750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.914000e-08 TO=3.937750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.914000e-08 TO=3.937750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.914000e-08 TO=3.937750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.914000e-08 TO=3.937750e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=950.0 failures=$&nf"
destroy all
alterparam per=9.0000e-10
reset
tran 1p 3.780000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.780000e-09 TO=4.005000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.780000e-09 TO=4.005000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.780000e-09 TO=4.005000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.780000e-09 TO=4.005000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.780000e-09 TO=4.005000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.680000e-09 TO=4.905000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.680000e-09 TO=4.905000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.680000e-09 TO=4.905000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.680000e-09 TO=4.905000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.680000e-09 TO=4.905000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.580000e-09 TO=5.805000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.580000e-09 TO=5.805000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.580000e-09 TO=5.805000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.580000e-09 TO=5.805000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.580000e-09 TO=5.805000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.480000e-09 TO=6.705000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.480000e-09 TO=6.705000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.480000e-09 TO=6.705000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.480000e-09 TO=6.705000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.480000e-09 TO=6.705000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.380000e-09 TO=7.605000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.380000e-09 TO=7.605000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.380000e-09 TO=7.605000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.380000e-09 TO=7.605000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.380000e-09 TO=7.605000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.280000e-09 TO=8.505000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.280000e-09 TO=8.505000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.280000e-09 TO=8.505000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.280000e-09 TO=8.505000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.280000e-09 TO=8.505000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.180000e-09 TO=9.405000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.180000e-09 TO=9.405000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.180000e-09 TO=9.405000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.180000e-09 TO=9.405000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.180000e-09 TO=9.405000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.008000e-08 TO=1.030500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.008000e-08 TO=1.030500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.008000e-08 TO=1.030500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.008000e-08 TO=1.030500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.008000e-08 TO=1.030500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.098000e-08 TO=1.120500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.098000e-08 TO=1.120500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.098000e-08 TO=1.120500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.098000e-08 TO=1.120500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.098000e-08 TO=1.120500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.188000e-08 TO=1.210500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.188000e-08 TO=1.210500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.188000e-08 TO=1.210500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.188000e-08 TO=1.210500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.188000e-08 TO=1.210500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.278000e-08 TO=1.300500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.278000e-08 TO=1.300500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.278000e-08 TO=1.300500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.278000e-08 TO=1.300500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.278000e-08 TO=1.300500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.368000e-08 TO=1.390500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.368000e-08 TO=1.390500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.368000e-08 TO=1.390500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.368000e-08 TO=1.390500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.368000e-08 TO=1.390500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.458000e-08 TO=1.480500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.458000e-08 TO=1.480500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.458000e-08 TO=1.480500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.458000e-08 TO=1.480500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.458000e-08 TO=1.480500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.548000e-08 TO=1.570500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.548000e-08 TO=1.570500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.548000e-08 TO=1.570500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.548000e-08 TO=1.570500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.548000e-08 TO=1.570500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.638000e-08 TO=1.660500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.638000e-08 TO=1.660500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.638000e-08 TO=1.660500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.638000e-08 TO=1.660500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.638000e-08 TO=1.660500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.728000e-08 TO=1.750500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.728000e-08 TO=1.750500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.728000e-08 TO=1.750500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.728000e-08 TO=1.750500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.728000e-08 TO=1.750500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.818000e-08 TO=1.840500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.818000e-08 TO=1.840500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.818000e-08 TO=1.840500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.818000e-08 TO=1.840500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.818000e-08 TO=1.840500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.908000e-08 TO=1.930500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.908000e-08 TO=1.930500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.908000e-08 TO=1.930500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.908000e-08 TO=1.930500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.908000e-08 TO=1.930500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.998000e-08 TO=2.020500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.998000e-08 TO=2.020500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.998000e-08 TO=2.020500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.998000e-08 TO=2.020500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.998000e-08 TO=2.020500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.088000e-08 TO=2.110500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.088000e-08 TO=2.110500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.088000e-08 TO=2.110500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.088000e-08 TO=2.110500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.088000e-08 TO=2.110500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.178000e-08 TO=2.200500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.178000e-08 TO=2.200500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.178000e-08 TO=2.200500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.178000e-08 TO=2.200500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.178000e-08 TO=2.200500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.268000e-08 TO=2.290500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.268000e-08 TO=2.290500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.268000e-08 TO=2.290500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.268000e-08 TO=2.290500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.268000e-08 TO=2.290500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.358000e-08 TO=2.380500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.358000e-08 TO=2.380500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.358000e-08 TO=2.380500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.358000e-08 TO=2.380500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.358000e-08 TO=2.380500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.448000e-08 TO=2.470500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.448000e-08 TO=2.470500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.448000e-08 TO=2.470500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.448000e-08 TO=2.470500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.448000e-08 TO=2.470500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.538000e-08 TO=2.560500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.538000e-08 TO=2.560500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.538000e-08 TO=2.560500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.538000e-08 TO=2.560500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.538000e-08 TO=2.560500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.628000e-08 TO=2.650500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.628000e-08 TO=2.650500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.628000e-08 TO=2.650500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.628000e-08 TO=2.650500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.628000e-08 TO=2.650500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.718000e-08 TO=2.740500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.718000e-08 TO=2.740500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.718000e-08 TO=2.740500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.718000e-08 TO=2.740500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.718000e-08 TO=2.740500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.808000e-08 TO=2.830500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.808000e-08 TO=2.830500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.808000e-08 TO=2.830500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.808000e-08 TO=2.830500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.808000e-08 TO=2.830500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.898000e-08 TO=2.920500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.898000e-08 TO=2.920500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.898000e-08 TO=2.920500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.898000e-08 TO=2.920500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.898000e-08 TO=2.920500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.988000e-08 TO=3.010500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.988000e-08 TO=3.010500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.988000e-08 TO=3.010500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.988000e-08 TO=3.010500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.988000e-08 TO=3.010500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.078000e-08 TO=3.100500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.078000e-08 TO=3.100500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.078000e-08 TO=3.100500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.078000e-08 TO=3.100500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.078000e-08 TO=3.100500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.168000e-08 TO=3.190500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.168000e-08 TO=3.190500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.168000e-08 TO=3.190500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.168000e-08 TO=3.190500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.168000e-08 TO=3.190500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.258000e-08 TO=3.280500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.258000e-08 TO=3.280500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.258000e-08 TO=3.280500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.258000e-08 TO=3.280500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.258000e-08 TO=3.280500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.348000e-08 TO=3.370500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.348000e-08 TO=3.370500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.348000e-08 TO=3.370500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.348000e-08 TO=3.370500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.348000e-08 TO=3.370500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.438000e-08 TO=3.460500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.438000e-08 TO=3.460500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.438000e-08 TO=3.460500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.438000e-08 TO=3.460500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.438000e-08 TO=3.460500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.528000e-08 TO=3.550500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.528000e-08 TO=3.550500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.528000e-08 TO=3.550500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.528000e-08 TO=3.550500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.528000e-08 TO=3.550500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.618000e-08 TO=3.640500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.618000e-08 TO=3.640500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.618000e-08 TO=3.640500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.618000e-08 TO=3.640500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.618000e-08 TO=3.640500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.708000e-08 TO=3.730500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.708000e-08 TO=3.730500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.708000e-08 TO=3.730500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.708000e-08 TO=3.730500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.708000e-08 TO=3.730500e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=900.0 failures=$&nf"
destroy all
alterparam per=8.5000e-10
reset
tran 1p 3.570000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.570000e-09 TO=3.782500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.570000e-09 TO=3.782500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.570000e-09 TO=3.782500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.570000e-09 TO=3.782500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.570000e-09 TO=3.782500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.420000e-09 TO=4.632500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.420000e-09 TO=4.632500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.420000e-09 TO=4.632500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.420000e-09 TO=4.632500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.420000e-09 TO=4.632500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.270000e-09 TO=5.482500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.270000e-09 TO=5.482500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.270000e-09 TO=5.482500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.270000e-09 TO=5.482500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.270000e-09 TO=5.482500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.120000e-09 TO=6.332500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.120000e-09 TO=6.332500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.120000e-09 TO=6.332500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.120000e-09 TO=6.332500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.120000e-09 TO=6.332500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.970000e-09 TO=7.182500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.970000e-09 TO=7.182500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.970000e-09 TO=7.182500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.970000e-09 TO=7.182500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.970000e-09 TO=7.182500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.820000e-09 TO=8.032500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.820000e-09 TO=8.032500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.820000e-09 TO=8.032500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.820000e-09 TO=8.032500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.820000e-09 TO=8.032500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.670000e-09 TO=8.882500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.670000e-09 TO=8.882500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.670000e-09 TO=8.882500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.670000e-09 TO=8.882500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.670000e-09 TO=8.882500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.520000e-09 TO=9.732500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.520000e-09 TO=9.732500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.520000e-09 TO=9.732500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.520000e-09 TO=9.732500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.520000e-09 TO=9.732500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.037000e-08 TO=1.058250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.037000e-08 TO=1.058250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.037000e-08 TO=1.058250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.037000e-08 TO=1.058250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.037000e-08 TO=1.058250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.122000e-08 TO=1.143250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.122000e-08 TO=1.143250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.122000e-08 TO=1.143250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.122000e-08 TO=1.143250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.122000e-08 TO=1.143250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.207000e-08 TO=1.228250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.207000e-08 TO=1.228250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.207000e-08 TO=1.228250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.207000e-08 TO=1.228250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.207000e-08 TO=1.228250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.292000e-08 TO=1.313250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.292000e-08 TO=1.313250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.292000e-08 TO=1.313250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.292000e-08 TO=1.313250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.292000e-08 TO=1.313250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.377000e-08 TO=1.398250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.377000e-08 TO=1.398250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.377000e-08 TO=1.398250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.377000e-08 TO=1.398250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.377000e-08 TO=1.398250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.462000e-08 TO=1.483250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.462000e-08 TO=1.483250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.462000e-08 TO=1.483250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.462000e-08 TO=1.483250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.462000e-08 TO=1.483250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.547000e-08 TO=1.568250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.547000e-08 TO=1.568250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.547000e-08 TO=1.568250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.547000e-08 TO=1.568250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.547000e-08 TO=1.568250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.632000e-08 TO=1.653250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.632000e-08 TO=1.653250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.632000e-08 TO=1.653250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.632000e-08 TO=1.653250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.632000e-08 TO=1.653250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.717000e-08 TO=1.738250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.717000e-08 TO=1.738250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.717000e-08 TO=1.738250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.717000e-08 TO=1.738250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.717000e-08 TO=1.738250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.802000e-08 TO=1.823250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.802000e-08 TO=1.823250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.802000e-08 TO=1.823250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.802000e-08 TO=1.823250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.802000e-08 TO=1.823250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.887000e-08 TO=1.908250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.887000e-08 TO=1.908250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.887000e-08 TO=1.908250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.887000e-08 TO=1.908250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.887000e-08 TO=1.908250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.972000e-08 TO=1.993250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.972000e-08 TO=1.993250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.972000e-08 TO=1.993250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.972000e-08 TO=1.993250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.972000e-08 TO=1.993250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.057000e-08 TO=2.078250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.057000e-08 TO=2.078250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.057000e-08 TO=2.078250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.057000e-08 TO=2.078250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.057000e-08 TO=2.078250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.142000e-08 TO=2.163250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.142000e-08 TO=2.163250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.142000e-08 TO=2.163250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.142000e-08 TO=2.163250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.142000e-08 TO=2.163250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.227000e-08 TO=2.248250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.227000e-08 TO=2.248250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.227000e-08 TO=2.248250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.227000e-08 TO=2.248250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.227000e-08 TO=2.248250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.312000e-08 TO=2.333250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.312000e-08 TO=2.333250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.312000e-08 TO=2.333250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.312000e-08 TO=2.333250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.312000e-08 TO=2.333250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.397000e-08 TO=2.418250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.397000e-08 TO=2.418250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.397000e-08 TO=2.418250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.397000e-08 TO=2.418250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.397000e-08 TO=2.418250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.482000e-08 TO=2.503250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.482000e-08 TO=2.503250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.482000e-08 TO=2.503250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.482000e-08 TO=2.503250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.482000e-08 TO=2.503250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.567000e-08 TO=2.588250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.567000e-08 TO=2.588250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.567000e-08 TO=2.588250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.567000e-08 TO=2.588250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.567000e-08 TO=2.588250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.652000e-08 TO=2.673250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.652000e-08 TO=2.673250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.652000e-08 TO=2.673250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.652000e-08 TO=2.673250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.652000e-08 TO=2.673250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.737000e-08 TO=2.758250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.737000e-08 TO=2.758250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.737000e-08 TO=2.758250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.737000e-08 TO=2.758250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.737000e-08 TO=2.758250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.822000e-08 TO=2.843250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.822000e-08 TO=2.843250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.822000e-08 TO=2.843250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.822000e-08 TO=2.843250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.822000e-08 TO=2.843250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.907000e-08 TO=2.928250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.907000e-08 TO=2.928250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.907000e-08 TO=2.928250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.907000e-08 TO=2.928250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.907000e-08 TO=2.928250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.992000e-08 TO=3.013250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.992000e-08 TO=3.013250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.992000e-08 TO=3.013250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.992000e-08 TO=3.013250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.992000e-08 TO=3.013250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.077000e-08 TO=3.098250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.077000e-08 TO=3.098250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.077000e-08 TO=3.098250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.077000e-08 TO=3.098250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.077000e-08 TO=3.098250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.162000e-08 TO=3.183250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.162000e-08 TO=3.183250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.162000e-08 TO=3.183250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.162000e-08 TO=3.183250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.162000e-08 TO=3.183250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.247000e-08 TO=3.268250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.247000e-08 TO=3.268250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.247000e-08 TO=3.268250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.247000e-08 TO=3.268250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.247000e-08 TO=3.268250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.332000e-08 TO=3.353250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.332000e-08 TO=3.353250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.332000e-08 TO=3.353250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.332000e-08 TO=3.353250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.332000e-08 TO=3.353250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.417000e-08 TO=3.438250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.417000e-08 TO=3.438250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.417000e-08 TO=3.438250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.417000e-08 TO=3.438250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.417000e-08 TO=3.438250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.502000e-08 TO=3.523250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.502000e-08 TO=3.523250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.502000e-08 TO=3.523250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.502000e-08 TO=3.523250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.502000e-08 TO=3.523250e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=850.0 failures=$&nf"
destroy all
alterparam per=8.0000e-10
reset
tran 1p 3.360000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.360000e-09 TO=3.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.360000e-09 TO=3.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.360000e-09 TO=3.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.360000e-09 TO=3.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.360000e-09 TO=3.560000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.160000e-09 TO=4.360000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.160000e-09 TO=4.360000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.160000e-09 TO=4.360000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.160000e-09 TO=4.360000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.160000e-09 TO=4.360000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.960000e-09 TO=5.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.960000e-09 TO=5.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.960000e-09 TO=5.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.960000e-09 TO=5.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.960000e-09 TO=5.160000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.760000e-09 TO=5.960000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.760000e-09 TO=5.960000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.760000e-09 TO=5.960000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.760000e-09 TO=5.960000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.760000e-09 TO=5.960000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.560000e-09 TO=6.760000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.560000e-09 TO=6.760000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.560000e-09 TO=6.760000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.560000e-09 TO=6.760000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.560000e-09 TO=6.760000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.360000e-09 TO=7.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.360000e-09 TO=7.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.360000e-09 TO=7.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.360000e-09 TO=7.560000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.360000e-09 TO=7.560000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.160000e-09 TO=8.360000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.160000e-09 TO=8.360000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.160000e-09 TO=8.360000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.160000e-09 TO=8.360000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.160000e-09 TO=8.360000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.960000e-09 TO=9.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.960000e-09 TO=9.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.960000e-09 TO=9.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.960000e-09 TO=9.160000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.960000e-09 TO=9.160000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.760000e-09 TO=9.960000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.760000e-09 TO=9.960000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.760000e-09 TO=9.960000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.760000e-09 TO=9.960000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.760000e-09 TO=9.960000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.056000e-08 TO=1.076000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.056000e-08 TO=1.076000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.056000e-08 TO=1.076000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.056000e-08 TO=1.076000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.056000e-08 TO=1.076000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.136000e-08 TO=1.156000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.136000e-08 TO=1.156000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.136000e-08 TO=1.156000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.136000e-08 TO=1.156000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.136000e-08 TO=1.156000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.216000e-08 TO=1.236000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.216000e-08 TO=1.236000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.216000e-08 TO=1.236000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.216000e-08 TO=1.236000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.216000e-08 TO=1.236000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.296000e-08 TO=1.316000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.296000e-08 TO=1.316000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.296000e-08 TO=1.316000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.296000e-08 TO=1.316000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.296000e-08 TO=1.316000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.376000e-08 TO=1.396000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.376000e-08 TO=1.396000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.376000e-08 TO=1.396000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.376000e-08 TO=1.396000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.376000e-08 TO=1.396000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.456000e-08 TO=1.476000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.456000e-08 TO=1.476000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.456000e-08 TO=1.476000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.456000e-08 TO=1.476000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.456000e-08 TO=1.476000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.536000e-08 TO=1.556000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.536000e-08 TO=1.556000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.536000e-08 TO=1.556000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.536000e-08 TO=1.556000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.536000e-08 TO=1.556000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.616000e-08 TO=1.636000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.616000e-08 TO=1.636000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.616000e-08 TO=1.636000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.616000e-08 TO=1.636000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.616000e-08 TO=1.636000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.696000e-08 TO=1.716000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.696000e-08 TO=1.716000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.696000e-08 TO=1.716000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.696000e-08 TO=1.716000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.696000e-08 TO=1.716000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.776000e-08 TO=1.796000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.776000e-08 TO=1.796000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.776000e-08 TO=1.796000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.776000e-08 TO=1.796000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.776000e-08 TO=1.796000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.856000e-08 TO=1.876000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.856000e-08 TO=1.876000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.856000e-08 TO=1.876000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.856000e-08 TO=1.876000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.856000e-08 TO=1.876000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.936000e-08 TO=1.956000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.936000e-08 TO=1.956000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.936000e-08 TO=1.956000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.936000e-08 TO=1.956000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.936000e-08 TO=1.956000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.016000e-08 TO=2.036000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.016000e-08 TO=2.036000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.016000e-08 TO=2.036000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.016000e-08 TO=2.036000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.016000e-08 TO=2.036000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.096000e-08 TO=2.116000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.096000e-08 TO=2.116000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.096000e-08 TO=2.116000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.096000e-08 TO=2.116000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.096000e-08 TO=2.116000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.176000e-08 TO=2.196000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.176000e-08 TO=2.196000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.176000e-08 TO=2.196000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.176000e-08 TO=2.196000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.176000e-08 TO=2.196000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.256000e-08 TO=2.276000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.256000e-08 TO=2.276000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.256000e-08 TO=2.276000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.256000e-08 TO=2.276000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.256000e-08 TO=2.276000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.336000e-08 TO=2.356000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.336000e-08 TO=2.356000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.336000e-08 TO=2.356000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.336000e-08 TO=2.356000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.336000e-08 TO=2.356000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.416000e-08 TO=2.436000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.416000e-08 TO=2.436000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.416000e-08 TO=2.436000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.416000e-08 TO=2.436000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.416000e-08 TO=2.436000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.496000e-08 TO=2.516000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.496000e-08 TO=2.516000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.496000e-08 TO=2.516000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.496000e-08 TO=2.516000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.496000e-08 TO=2.516000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.576000e-08 TO=2.596000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.576000e-08 TO=2.596000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.576000e-08 TO=2.596000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.576000e-08 TO=2.596000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.576000e-08 TO=2.596000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.656000e-08 TO=2.676000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.656000e-08 TO=2.676000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.656000e-08 TO=2.676000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.656000e-08 TO=2.676000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.656000e-08 TO=2.676000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.736000e-08 TO=2.756000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.736000e-08 TO=2.756000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.736000e-08 TO=2.756000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.736000e-08 TO=2.756000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.736000e-08 TO=2.756000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.816000e-08 TO=2.836000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.816000e-08 TO=2.836000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.816000e-08 TO=2.836000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.816000e-08 TO=2.836000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.816000e-08 TO=2.836000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.896000e-08 TO=2.916000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.896000e-08 TO=2.916000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.896000e-08 TO=2.916000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.896000e-08 TO=2.916000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.896000e-08 TO=2.916000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.976000e-08 TO=2.996000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.976000e-08 TO=2.996000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.976000e-08 TO=2.996000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.976000e-08 TO=2.996000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.976000e-08 TO=2.996000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.056000e-08 TO=3.076000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.056000e-08 TO=3.076000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.056000e-08 TO=3.076000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.056000e-08 TO=3.076000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.056000e-08 TO=3.076000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.136000e-08 TO=3.156000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.136000e-08 TO=3.156000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.136000e-08 TO=3.156000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.136000e-08 TO=3.156000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.136000e-08 TO=3.156000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.216000e-08 TO=3.236000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.216000e-08 TO=3.236000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.216000e-08 TO=3.236000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.216000e-08 TO=3.236000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.216000e-08 TO=3.236000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.296000e-08 TO=3.316000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.296000e-08 TO=3.316000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.296000e-08 TO=3.316000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.296000e-08 TO=3.316000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.296000e-08 TO=3.316000e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=800.0 failures=$&nf"
destroy all
alterparam per=7.5000e-10
reset
tran 1p 3.150000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.150000e-09 TO=3.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.150000e-09 TO=3.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.150000e-09 TO=3.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.150000e-09 TO=3.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.150000e-09 TO=3.337500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.900000e-09 TO=4.087500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.900000e-09 TO=4.087500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.900000e-09 TO=4.087500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.900000e-09 TO=4.087500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.900000e-09 TO=4.087500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.650000e-09 TO=4.837500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.650000e-09 TO=4.837500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.650000e-09 TO=4.837500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.650000e-09 TO=4.837500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.650000e-09 TO=4.837500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.400000e-09 TO=5.587500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.400000e-09 TO=5.587500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.400000e-09 TO=5.587500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.400000e-09 TO=5.587500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.400000e-09 TO=5.587500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.150000e-09 TO=6.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.150000e-09 TO=6.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.150000e-09 TO=6.337500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.150000e-09 TO=6.337500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.150000e-09 TO=6.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.900000e-09 TO=7.087500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.900000e-09 TO=7.087500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.900000e-09 TO=7.087500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.900000e-09 TO=7.087500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.900000e-09 TO=7.087500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.650000e-09 TO=7.837500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.650000e-09 TO=7.837500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.650000e-09 TO=7.837500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.650000e-09 TO=7.837500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.650000e-09 TO=7.837500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.400000e-09 TO=8.587500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.400000e-09 TO=8.587500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.400000e-09 TO=8.587500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.400000e-09 TO=8.587500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.400000e-09 TO=8.587500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.150000e-09 TO=9.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.150000e-09 TO=9.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.150000e-09 TO=9.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.150000e-09 TO=9.337500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.150000e-09 TO=9.337500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.900000e-09 TO=1.008750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.900000e-09 TO=1.008750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.900000e-09 TO=1.008750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.900000e-09 TO=1.008750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.900000e-09 TO=1.008750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.065000e-08 TO=1.083750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.065000e-08 TO=1.083750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.065000e-08 TO=1.083750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.065000e-08 TO=1.083750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.065000e-08 TO=1.083750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.140000e-08 TO=1.158750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.140000e-08 TO=1.158750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.140000e-08 TO=1.158750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.140000e-08 TO=1.158750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.140000e-08 TO=1.158750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.215000e-08 TO=1.233750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.215000e-08 TO=1.233750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.215000e-08 TO=1.233750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.215000e-08 TO=1.233750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.215000e-08 TO=1.233750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.040000e-08 TO=2.058750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.040000e-08 TO=2.058750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.040000e-08 TO=2.058750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.040000e-08 TO=2.058750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.040000e-08 TO=2.058750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.190000e-08 TO=2.208750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.190000e-08 TO=2.208750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.190000e-08 TO=2.208750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.190000e-08 TO=2.208750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.190000e-08 TO=2.208750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.565000e-08 TO=2.583750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.565000e-08 TO=2.583750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.565000e-08 TO=2.583750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.565000e-08 TO=2.583750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.565000e-08 TO=2.583750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.640000e-08 TO=2.658750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.640000e-08 TO=2.658750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.640000e-08 TO=2.658750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.640000e-08 TO=2.658750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.640000e-08 TO=2.658750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=750.0 failures=$&nf"
destroy all
alterparam per=7.0000e-10
reset
tran 1p 2.940000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.940000e-09 TO=3.115000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.940000e-09 TO=3.115000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.940000e-09 TO=3.115000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.940000e-09 TO=3.115000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.940000e-09 TO=3.115000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.640000e-09 TO=3.815000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.640000e-09 TO=3.815000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.640000e-09 TO=3.815000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.640000e-09 TO=3.815000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.640000e-09 TO=3.815000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.340000e-09 TO=4.515000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.340000e-09 TO=4.515000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.340000e-09 TO=4.515000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.340000e-09 TO=4.515000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.340000e-09 TO=4.515000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.040000e-09 TO=5.215000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.040000e-09 TO=5.215000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.040000e-09 TO=5.215000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.040000e-09 TO=5.215000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.040000e-09 TO=5.215000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.740000e-09 TO=5.915000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.740000e-09 TO=5.915000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.740000e-09 TO=5.915000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.740000e-09 TO=5.915000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.740000e-09 TO=5.915000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.440000e-09 TO=6.615000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.440000e-09 TO=6.615000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.440000e-09 TO=6.615000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.440000e-09 TO=6.615000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.440000e-09 TO=6.615000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.140000e-09 TO=7.315000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.140000e-09 TO=7.315000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.140000e-09 TO=7.315000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.140000e-09 TO=7.315000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.140000e-09 TO=7.315000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.840000e-09 TO=8.015000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.840000e-09 TO=8.015000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.840000e-09 TO=8.015000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.840000e-09 TO=8.015000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.840000e-09 TO=8.015000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.540000e-09 TO=8.715000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.540000e-09 TO=8.715000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.540000e-09 TO=8.715000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.540000e-09 TO=8.715000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.540000e-09 TO=8.715000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.240000e-09 TO=9.415000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.240000e-09 TO=9.415000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.240000e-09 TO=9.415000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.240000e-09 TO=9.415000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.240000e-09 TO=9.415000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.940000e-09 TO=1.011500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.940000e-09 TO=1.011500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.940000e-09 TO=1.011500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.940000e-09 TO=1.011500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.940000e-09 TO=1.011500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.064000e-08 TO=1.081500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.064000e-08 TO=1.081500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.064000e-08 TO=1.081500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.064000e-08 TO=1.081500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.064000e-08 TO=1.081500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.134000e-08 TO=1.151500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.134000e-08 TO=1.151500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.134000e-08 TO=1.151500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.134000e-08 TO=1.151500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.134000e-08 TO=1.151500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.204000e-08 TO=1.221500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.204000e-08 TO=1.221500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.204000e-08 TO=1.221500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.204000e-08 TO=1.221500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.204000e-08 TO=1.221500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.274000e-08 TO=1.291500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.274000e-08 TO=1.291500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.274000e-08 TO=1.291500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.274000e-08 TO=1.291500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.274000e-08 TO=1.291500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.344000e-08 TO=1.361500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.344000e-08 TO=1.361500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.344000e-08 TO=1.361500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.344000e-08 TO=1.361500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.344000e-08 TO=1.361500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.414000e-08 TO=1.431500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.414000e-08 TO=1.431500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.414000e-08 TO=1.431500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.414000e-08 TO=1.431500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.414000e-08 TO=1.431500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.484000e-08 TO=1.501500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.484000e-08 TO=1.501500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.484000e-08 TO=1.501500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.484000e-08 TO=1.501500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.484000e-08 TO=1.501500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.554000e-08 TO=1.571500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.554000e-08 TO=1.571500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.554000e-08 TO=1.571500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.554000e-08 TO=1.571500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.554000e-08 TO=1.571500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.624000e-08 TO=1.641500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.624000e-08 TO=1.641500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.624000e-08 TO=1.641500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.624000e-08 TO=1.641500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.624000e-08 TO=1.641500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.694000e-08 TO=1.711500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.694000e-08 TO=1.711500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.694000e-08 TO=1.711500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.694000e-08 TO=1.711500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.694000e-08 TO=1.711500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.764000e-08 TO=1.781500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.764000e-08 TO=1.781500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.764000e-08 TO=1.781500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.764000e-08 TO=1.781500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.764000e-08 TO=1.781500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.834000e-08 TO=1.851500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.834000e-08 TO=1.851500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.834000e-08 TO=1.851500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.834000e-08 TO=1.851500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.834000e-08 TO=1.851500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.904000e-08 TO=1.921500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.904000e-08 TO=1.921500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.904000e-08 TO=1.921500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.904000e-08 TO=1.921500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.904000e-08 TO=1.921500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.974000e-08 TO=1.991500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.974000e-08 TO=1.991500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.974000e-08 TO=1.991500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.974000e-08 TO=1.991500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.974000e-08 TO=1.991500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.044000e-08 TO=2.061500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.044000e-08 TO=2.061500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.044000e-08 TO=2.061500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.044000e-08 TO=2.061500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.044000e-08 TO=2.061500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.114000e-08 TO=2.131500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.114000e-08 TO=2.131500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.114000e-08 TO=2.131500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.114000e-08 TO=2.131500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.114000e-08 TO=2.131500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.184000e-08 TO=2.201500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.184000e-08 TO=2.201500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.184000e-08 TO=2.201500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.184000e-08 TO=2.201500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.184000e-08 TO=2.201500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.254000e-08 TO=2.271500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.254000e-08 TO=2.271500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.254000e-08 TO=2.271500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.254000e-08 TO=2.271500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.254000e-08 TO=2.271500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.324000e-08 TO=2.341500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.324000e-08 TO=2.341500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.324000e-08 TO=2.341500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.324000e-08 TO=2.341500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.324000e-08 TO=2.341500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.394000e-08 TO=2.411500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.394000e-08 TO=2.411500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.394000e-08 TO=2.411500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.394000e-08 TO=2.411500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.394000e-08 TO=2.411500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.464000e-08 TO=2.481500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.464000e-08 TO=2.481500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.464000e-08 TO=2.481500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.464000e-08 TO=2.481500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.464000e-08 TO=2.481500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.534000e-08 TO=2.551500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.534000e-08 TO=2.551500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.534000e-08 TO=2.551500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.534000e-08 TO=2.551500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.534000e-08 TO=2.551500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.604000e-08 TO=2.621500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.604000e-08 TO=2.621500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.604000e-08 TO=2.621500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.604000e-08 TO=2.621500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.604000e-08 TO=2.621500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.674000e-08 TO=2.691500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.674000e-08 TO=2.691500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.674000e-08 TO=2.691500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.674000e-08 TO=2.691500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.674000e-08 TO=2.691500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.744000e-08 TO=2.761500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.744000e-08 TO=2.761500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.744000e-08 TO=2.761500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.744000e-08 TO=2.761500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.744000e-08 TO=2.761500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.814000e-08 TO=2.831500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.814000e-08 TO=2.831500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.814000e-08 TO=2.831500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.814000e-08 TO=2.831500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.814000e-08 TO=2.831500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.884000e-08 TO=2.901500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.884000e-08 TO=2.901500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.884000e-08 TO=2.901500e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.884000e-08 TO=2.901500e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.884000e-08 TO=2.901500e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=700.0 failures=$&nf"
destroy all
.endc
.end
