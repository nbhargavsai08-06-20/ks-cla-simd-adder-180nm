* rca4_sweep_fine_tb.sp - RCA baseline operational period sweep, 9 periods, 745-705 ps (Bhargav 2025102032)
* One netlist, clock period swept with alterparam per=...; every run is checked for correct
* registered outputs (valid level of the A+B+Cin value) for every vector after the 2 start-up cycles.
* Data edges are centred 100 ps after each falling clock edge (k*per + 100 ps).
* Sequence (A,B,Cin per cycle): 1111/0000/0 1111/0000/0 1111/0000/1 1111/0000/0 1111/0001/0 1111/0000/0 1010/0010/0 1110/0010/0 1010/0010/0 0111/0000/1 1111/0000/1 0111/0000/1 1110/0000/1 1111/0000/1 1110/0000/1 1110/0001/1 1100/0010/1 1110/0001/1 1011/1100/1 0110/0000/1 1011/1100/1 0010/0100/1 0110/1001/1 0010/0100/1 1100/0100/1 1000/1111/1 1100/0100/1 1100/1011/1 1101/1000/1 1100/1011/1 1101/0001/1 1001/0110/1 1101/0001/1 1101/1010/1 1001/0100/1 1101/1010/1 1000/0011/0 0011/1100/1 1000/0011/0 1000/0011/0 1000/0011/0
.include ../given_by_prof/TSMC_180nm.txt
.include ../04_spice/cla4/lib/cells_4f.sp
.include lib/rca4_core.sp
.include lib/rca4_reg.sp
.param lambda=0.09u
.param lch={2*lambda}
.param ldiff=0
.param supply=1.8
.temp 27

.param per=7.4500e-10
.param trc=50p
VDDI vddi 0 {supply}
VDDC vddc 0 {supply}
VDDO vddo 0 {supply}
VDDL vddl 0 {supply}

VCLK clk 0 PULSE(0 {supply} {per/2-trc/2} {trc} {trc} {per/2-trc} {per})
VA0 a0 0 PWL(0 {supply} {6*per+75p} {supply} {6*per+125p} 0 {9*per+75p} 0 {9*per+125p} {supply} {12*per+75p} {supply} {12*per+125p} 0 {13*per+75p} 0 {13*per+125p} {supply} {14*per+75p} {supply} {14*per+125p} 0 {18*per+75p} 0 {18*per+125p} {supply} {19*per+75p} {supply} {19*per+125p} 0 {20*per+75p} 0 {20*per+125p} {supply} {21*per+75p} {supply} {21*per+125p} 0 {28*per+75p} 0 {28*per+125p} {supply} {29*per+75p} {supply} {29*per+125p} 0 {30*per+75p} 0 {30*per+125p} {supply} {36*per+75p} {supply} {36*per+125p} 0 {37*per+75p} 0 {37*per+125p} {supply} {38*per+75p} {supply} {38*per+125p} 0)
VA1 a1 0 PWL(0 {supply} {16*per+75p} {supply} {16*per+125p} 0 {17*per+75p} 0 {17*per+125p} {supply} {24*per+75p} {supply} {24*per+125p} 0 {37*per+75p} 0 {37*per+125p} {supply} {38*per+75p} {supply} {38*per+125p} 0)
VA2 a2 0 PWL(0 {supply} {6*per+75p} {supply} {6*per+125p} 0 {7*per+75p} 0 {7*per+125p} {supply} {8*per+75p} {supply} {8*per+125p} 0 {9*per+75p} 0 {9*per+125p} {supply} {18*per+75p} {supply} {18*per+125p} 0 {19*per+75p} 0 {19*per+125p} {supply} {20*per+75p} {supply} {20*per+125p} 0 {22*per+75p} 0 {22*per+125p} {supply} {23*per+75p} {supply} {23*per+125p} 0 {24*per+75p} 0 {24*per+125p} {supply} {25*per+75p} {supply} {25*per+125p} 0 {26*per+75p} 0 {26*per+125p} {supply} {31*per+75p} {supply} {31*per+125p} 0 {32*per+75p} 0 {32*per+125p} {supply} {34*per+75p} {supply} {34*per+125p} 0 {35*per+75p} 0 {35*per+125p} {supply} {36*per+75p} {supply} {36*per+125p} 0)
VA3 a3 0 PWL(0 {supply} {9*per+75p} {supply} {9*per+125p} 0 {10*per+75p} 0 {10*per+125p} {supply} {11*per+75p} {supply} {11*per+125p} 0 {12*per+75p} 0 {12*per+125p} {supply} {19*per+75p} {supply} {19*per+125p} 0 {20*per+75p} 0 {20*per+125p} {supply} {21*per+75p} {supply} {21*per+125p} 0 {24*per+75p} 0 {24*per+125p} {supply} {37*per+75p} {supply} {37*per+125p} 0 {38*per+75p} 0 {38*per+125p} {supply})
VB0 b0 0 PWL(0 0 {4*per+75p} 0 {4*per+125p} {supply} {5*per+75p} {supply} {5*per+125p} 0 {15*per+75p} 0 {15*per+125p} {supply} {16*per+75p} {supply} {16*per+125p} 0 {17*per+75p} 0 {17*per+125p} {supply} {18*per+75p} {supply} {18*per+125p} 0 {22*per+75p} 0 {22*per+125p} {supply} {23*per+75p} {supply} {23*per+125p} 0 {25*per+75p} 0 {25*per+125p} {supply} {26*per+75p} {supply} {26*per+125p} 0 {27*per+75p} 0 {27*per+125p} {supply} {28*per+75p} {supply} {28*per+125p} 0 {29*per+75p} 0 {29*per+125p} {supply} {31*per+75p} {supply} {31*per+125p} 0 {32*per+75p} 0 {32*per+125p} {supply} {33*per+75p} {supply} {33*per+125p} 0 {36*per+75p} 0 {36*per+125p} {supply} {37*per+75p} {supply} {37*per+125p} 0 {38*per+75p} 0 {38*per+125p} {supply})
VB1 b1 0 PWL(0 0 {6*per+75p} 0 {6*per+125p} {supply} {9*per+75p} {supply} {9*per+125p} 0 {16*per+75p} 0 {16*per+125p} {supply} {17*per+75p} {supply} {17*per+125p} 0 {25*per+75p} 0 {25*per+125p} {supply} {26*per+75p} {supply} {26*per+125p} 0 {27*per+75p} 0 {27*per+125p} {supply} {28*per+75p} {supply} {28*per+125p} 0 {29*per+75p} 0 {29*per+125p} {supply} {30*per+75p} {supply} {30*per+125p} 0 {31*per+75p} 0 {31*per+125p} {supply} {32*per+75p} {supply} {32*per+125p} 0 {33*per+75p} 0 {33*per+125p} {supply} {34*per+75p} {supply} {34*per+125p} 0 {35*per+75p} 0 {35*per+125p} {supply} {37*per+75p} {supply} {37*per+125p} 0 {38*per+75p} 0 {38*per+125p} {supply})
VB2 b2 0 PWL(0 0 {18*per+75p} 0 {18*per+125p} {supply} {19*per+75p} {supply} {19*per+125p} 0 {20*per+75p} 0 {20*per+125p} {supply} {22*per+75p} {supply} {22*per+125p} 0 {23*per+75p} 0 {23*per+125p} {supply} {27*per+75p} {supply} {27*per+125p} 0 {31*per+75p} 0 {31*per+125p} {supply} {32*per+75p} {supply} {32*per+125p} 0 {34*per+75p} 0 {34*per+125p} {supply} {35*per+75p} {supply} {35*per+125p} 0 {37*per+75p} 0 {37*per+125p} {supply} {38*per+75p} {supply} {38*per+125p} 0)
VB3 b3 0 PWL(0 0 {18*per+75p} 0 {18*per+125p} {supply} {19*per+75p} {supply} {19*per+125p} 0 {20*per+75p} 0 {20*per+125p} {supply} {21*per+75p} {supply} {21*per+125p} 0 {22*per+75p} 0 {22*per+125p} {supply} {23*per+75p} {supply} {23*per+125p} 0 {25*per+75p} 0 {25*per+125p} {supply} {26*per+75p} {supply} {26*per+125p} 0 {27*per+75p} 0 {27*per+125p} {supply} {30*per+75p} {supply} {30*per+125p} 0 {33*per+75p} 0 {33*per+125p} {supply} {34*per+75p} {supply} {34*per+125p} 0 {35*per+75p} 0 {35*per+125p} {supply} {36*per+75p} {supply} {36*per+125p} 0 {37*per+75p} 0 {37*per+125p} {supply} {38*per+75p} {supply} {38*per+125p} 0)
VCIN cin 0 PWL(0 0 {2*per+75p} 0 {2*per+125p} {supply} {3*per+75p} {supply} {3*per+125p} 0 {9*per+75p} 0 {9*per+125p} {supply} {36*per+75p} {supply} {36*per+125p} 0 {37*per+75p} 0 {37*per+125p} {supply} {38*per+75p} {supply} {38*per+125p} 0)
XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 rca4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(q0) v(q1) v(q2) v(q3) v(qc) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4)
.tran 1p 31.2900n
.control
alterparam per=7.4500e-10
reset
tran 1p 3.129000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.129000e-09 TO=3.315250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.129000e-09 TO=3.315250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.129000e-09 TO=3.315250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.129000e-09 TO=3.315250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.129000e-09 TO=3.315250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.874000e-09 TO=4.060250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.874000e-09 TO=4.060250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.874000e-09 TO=4.060250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.874000e-09 TO=4.060250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.874000e-09 TO=4.060250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.619000e-09 TO=4.805250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.619000e-09 TO=4.805250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.619000e-09 TO=4.805250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.619000e-09 TO=4.805250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.619000e-09 TO=4.805250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.364000e-09 TO=5.550250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.364000e-09 TO=5.550250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.364000e-09 TO=5.550250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.364000e-09 TO=5.550250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.364000e-09 TO=5.550250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.109000e-09 TO=6.295250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.109000e-09 TO=6.295250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.109000e-09 TO=6.295250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.109000e-09 TO=6.295250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.109000e-09 TO=6.295250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.854000e-09 TO=7.040250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.854000e-09 TO=7.040250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.854000e-09 TO=7.040250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.854000e-09 TO=7.040250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.854000e-09 TO=7.040250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.599000e-09 TO=7.785250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.599000e-09 TO=7.785250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.599000e-09 TO=7.785250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.599000e-09 TO=7.785250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.599000e-09 TO=7.785250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.344000e-09 TO=8.530250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.344000e-09 TO=8.530250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.344000e-09 TO=8.530250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.344000e-09 TO=8.530250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.344000e-09 TO=8.530250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.089000e-09 TO=9.275250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.089000e-09 TO=9.275250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.089000e-09 TO=9.275250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.089000e-09 TO=9.275250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.089000e-09 TO=9.275250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.834000e-09 TO=1.002025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.834000e-09 TO=1.002025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.834000e-09 TO=1.002025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.834000e-09 TO=1.002025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.834000e-09 TO=1.002025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.057900e-08 TO=1.076525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.057900e-08 TO=1.076525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.057900e-08 TO=1.076525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.057900e-08 TO=1.076525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.057900e-08 TO=1.076525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.132400e-08 TO=1.151025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.132400e-08 TO=1.151025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.132400e-08 TO=1.151025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.132400e-08 TO=1.151025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.132400e-08 TO=1.151025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.206900e-08 TO=1.225525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.206900e-08 TO=1.225525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.206900e-08 TO=1.225525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.206900e-08 TO=1.225525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.206900e-08 TO=1.225525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.281400e-08 TO=1.300025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.281400e-08 TO=1.300025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.281400e-08 TO=1.300025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.281400e-08 TO=1.300025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.281400e-08 TO=1.300025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.355900e-08 TO=1.374525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.355900e-08 TO=1.374525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.355900e-08 TO=1.374525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.355900e-08 TO=1.374525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.355900e-08 TO=1.374525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.430400e-08 TO=1.449025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.430400e-08 TO=1.449025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.430400e-08 TO=1.449025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.430400e-08 TO=1.449025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.430400e-08 TO=1.449025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.504900e-08 TO=1.523525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.504900e-08 TO=1.523525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.504900e-08 TO=1.523525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.504900e-08 TO=1.523525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.504900e-08 TO=1.523525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.579400e-08 TO=1.598025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.579400e-08 TO=1.598025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.579400e-08 TO=1.598025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.579400e-08 TO=1.598025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.579400e-08 TO=1.598025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.653900e-08 TO=1.672525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.653900e-08 TO=1.672525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.653900e-08 TO=1.672525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.653900e-08 TO=1.672525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.653900e-08 TO=1.672525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.728400e-08 TO=1.747025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.728400e-08 TO=1.747025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.728400e-08 TO=1.747025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.728400e-08 TO=1.747025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.728400e-08 TO=1.747025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.802900e-08 TO=1.821525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.802900e-08 TO=1.821525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.802900e-08 TO=1.821525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.802900e-08 TO=1.821525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.802900e-08 TO=1.821525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.877400e-08 TO=1.896025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.877400e-08 TO=1.896025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.877400e-08 TO=1.896025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.877400e-08 TO=1.896025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.877400e-08 TO=1.896025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.951900e-08 TO=1.970525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.951900e-08 TO=1.970525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.951900e-08 TO=1.970525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.951900e-08 TO=1.970525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.951900e-08 TO=1.970525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.026400e-08 TO=2.045025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.026400e-08 TO=2.045025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.026400e-08 TO=2.045025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.026400e-08 TO=2.045025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.026400e-08 TO=2.045025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.100900e-08 TO=2.119525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.100900e-08 TO=2.119525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.100900e-08 TO=2.119525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.100900e-08 TO=2.119525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.100900e-08 TO=2.119525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.175400e-08 TO=2.194025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.175400e-08 TO=2.194025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.175400e-08 TO=2.194025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.175400e-08 TO=2.194025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.175400e-08 TO=2.194025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.249900e-08 TO=2.268525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.249900e-08 TO=2.268525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.249900e-08 TO=2.268525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.249900e-08 TO=2.268525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.249900e-08 TO=2.268525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.324400e-08 TO=2.343025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.324400e-08 TO=2.343025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.324400e-08 TO=2.343025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.324400e-08 TO=2.343025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.324400e-08 TO=2.343025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.398900e-08 TO=2.417525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.398900e-08 TO=2.417525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.398900e-08 TO=2.417525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.398900e-08 TO=2.417525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.398900e-08 TO=2.417525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.473400e-08 TO=2.492025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.473400e-08 TO=2.492025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.473400e-08 TO=2.492025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.473400e-08 TO=2.492025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.473400e-08 TO=2.492025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.547900e-08 TO=2.566525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.547900e-08 TO=2.566525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.547900e-08 TO=2.566525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.547900e-08 TO=2.566525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.547900e-08 TO=2.566525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.622400e-08 TO=2.641025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.622400e-08 TO=2.641025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.622400e-08 TO=2.641025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.622400e-08 TO=2.641025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.622400e-08 TO=2.641025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.696900e-08 TO=2.715525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.696900e-08 TO=2.715525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.696900e-08 TO=2.715525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.696900e-08 TO=2.715525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.696900e-08 TO=2.715525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.771400e-08 TO=2.790025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.771400e-08 TO=2.790025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.771400e-08 TO=2.790025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.771400e-08 TO=2.790025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.771400e-08 TO=2.790025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.845900e-08 TO=2.864525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.845900e-08 TO=2.864525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.845900e-08 TO=2.864525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.845900e-08 TO=2.864525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.845900e-08 TO=2.864525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.920400e-08 TO=2.939025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.920400e-08 TO=2.939025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.920400e-08 TO=2.939025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.920400e-08 TO=2.939025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.920400e-08 TO=2.939025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.994900e-08 TO=3.013525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.994900e-08 TO=3.013525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.994900e-08 TO=3.013525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.994900e-08 TO=3.013525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.994900e-08 TO=3.013525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.069400e-08 TO=3.088025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.069400e-08 TO=3.088025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.069400e-08 TO=3.088025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.069400e-08 TO=3.088025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.069400e-08 TO=3.088025e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=745.0 failures=$&nf"
destroy all
alterparam per=7.4000e-10
reset
tran 1p 3.108000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.108000e-09 TO=3.293000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.108000e-09 TO=3.293000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.108000e-09 TO=3.293000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.108000e-09 TO=3.293000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.108000e-09 TO=3.293000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.848000e-09 TO=4.033000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.848000e-09 TO=4.033000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.848000e-09 TO=4.033000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.848000e-09 TO=4.033000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.848000e-09 TO=4.033000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.588000e-09 TO=4.773000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.588000e-09 TO=4.773000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.588000e-09 TO=4.773000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.588000e-09 TO=4.773000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.588000e-09 TO=4.773000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.328000e-09 TO=5.513000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.328000e-09 TO=5.513000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.328000e-09 TO=5.513000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.328000e-09 TO=5.513000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.328000e-09 TO=5.513000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.068000e-09 TO=6.253000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.068000e-09 TO=6.253000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.068000e-09 TO=6.253000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.068000e-09 TO=6.253000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.068000e-09 TO=6.253000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.808000e-09 TO=6.993000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.808000e-09 TO=6.993000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.808000e-09 TO=6.993000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.808000e-09 TO=6.993000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.808000e-09 TO=6.993000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.548000e-09 TO=7.733000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.548000e-09 TO=7.733000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.548000e-09 TO=7.733000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.548000e-09 TO=7.733000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.548000e-09 TO=7.733000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.288000e-09 TO=8.473000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.288000e-09 TO=8.473000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.288000e-09 TO=8.473000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.288000e-09 TO=8.473000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.288000e-09 TO=8.473000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.028000e-09 TO=9.213000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.028000e-09 TO=9.213000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.028000e-09 TO=9.213000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.028000e-09 TO=9.213000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.028000e-09 TO=9.213000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.768000e-09 TO=9.953000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.768000e-09 TO=9.953000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.768000e-09 TO=9.953000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.768000e-09 TO=9.953000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.768000e-09 TO=9.953000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.050800e-08 TO=1.069300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.050800e-08 TO=1.069300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.050800e-08 TO=1.069300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.050800e-08 TO=1.069300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.050800e-08 TO=1.069300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.124800e-08 TO=1.143300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.124800e-08 TO=1.143300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.124800e-08 TO=1.143300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.124800e-08 TO=1.143300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.124800e-08 TO=1.143300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.198800e-08 TO=1.217300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.198800e-08 TO=1.217300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.198800e-08 TO=1.217300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.198800e-08 TO=1.217300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.198800e-08 TO=1.217300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.012800e-08 TO=2.031300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.012800e-08 TO=2.031300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.012800e-08 TO=2.031300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.012800e-08 TO=2.031300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.012800e-08 TO=2.031300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.160800e-08 TO=2.179300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.160800e-08 TO=2.179300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.160800e-08 TO=2.179300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.160800e-08 TO=2.179300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.160800e-08 TO=2.179300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.530800e-08 TO=2.549300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.530800e-08 TO=2.549300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.530800e-08 TO=2.549300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.530800e-08 TO=2.549300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.530800e-08 TO=2.549300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.604800e-08 TO=2.623300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.604800e-08 TO=2.623300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.604800e-08 TO=2.623300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.604800e-08 TO=2.623300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.604800e-08 TO=2.623300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=740.0 failures=$&nf"
destroy all
alterparam per=7.3500e-10
reset
tran 1p 3.087000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.087000e-09 TO=3.270750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.087000e-09 TO=3.270750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.087000e-09 TO=3.270750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.087000e-09 TO=3.270750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.087000e-09 TO=3.270750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.822000e-09 TO=4.005750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.822000e-09 TO=4.005750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.822000e-09 TO=4.005750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.822000e-09 TO=4.005750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.822000e-09 TO=4.005750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.557000e-09 TO=4.740750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.557000e-09 TO=4.740750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.557000e-09 TO=4.740750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.557000e-09 TO=4.740750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.557000e-09 TO=4.740750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.292000e-09 TO=5.475750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.292000e-09 TO=5.475750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.292000e-09 TO=5.475750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.292000e-09 TO=5.475750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.292000e-09 TO=5.475750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.027000e-09 TO=6.210750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.027000e-09 TO=6.210750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.027000e-09 TO=6.210750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.027000e-09 TO=6.210750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.027000e-09 TO=6.210750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.762000e-09 TO=6.945750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.762000e-09 TO=6.945750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.762000e-09 TO=6.945750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.762000e-09 TO=6.945750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.762000e-09 TO=6.945750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.497000e-09 TO=7.680750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.497000e-09 TO=7.680750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.497000e-09 TO=7.680750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.497000e-09 TO=7.680750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.497000e-09 TO=7.680750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.232000e-09 TO=8.415750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.232000e-09 TO=8.415750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.232000e-09 TO=8.415750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.232000e-09 TO=8.415750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.232000e-09 TO=8.415750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.967000e-09 TO=9.150750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.967000e-09 TO=9.150750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.967000e-09 TO=9.150750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.967000e-09 TO=9.150750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.967000e-09 TO=9.150750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.702000e-09 TO=9.885750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.702000e-09 TO=9.885750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.702000e-09 TO=9.885750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.702000e-09 TO=9.885750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.702000e-09 TO=9.885750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.043700e-08 TO=1.062075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.043700e-08 TO=1.062075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.043700e-08 TO=1.062075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.043700e-08 TO=1.062075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.043700e-08 TO=1.062075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.117200e-08 TO=1.135575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.117200e-08 TO=1.135575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.117200e-08 TO=1.135575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.117200e-08 TO=1.135575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.117200e-08 TO=1.135575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.190700e-08 TO=1.209075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.190700e-08 TO=1.209075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.190700e-08 TO=1.209075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.190700e-08 TO=1.209075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.190700e-08 TO=1.209075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.264200e-08 TO=1.282575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.264200e-08 TO=1.282575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.264200e-08 TO=1.282575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.264200e-08 TO=1.282575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.264200e-08 TO=1.282575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.337700e-08 TO=1.356075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.337700e-08 TO=1.356075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.337700e-08 TO=1.356075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.337700e-08 TO=1.356075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.337700e-08 TO=1.356075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.411200e-08 TO=1.429575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.411200e-08 TO=1.429575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.411200e-08 TO=1.429575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.411200e-08 TO=1.429575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.411200e-08 TO=1.429575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.484700e-08 TO=1.503075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.484700e-08 TO=1.503075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.484700e-08 TO=1.503075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.484700e-08 TO=1.503075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.484700e-08 TO=1.503075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.558200e-08 TO=1.576575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.558200e-08 TO=1.576575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.558200e-08 TO=1.576575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.558200e-08 TO=1.576575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.558200e-08 TO=1.576575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.631700e-08 TO=1.650075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.631700e-08 TO=1.650075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.631700e-08 TO=1.650075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.631700e-08 TO=1.650075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.631700e-08 TO=1.650075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.705200e-08 TO=1.723575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.705200e-08 TO=1.723575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.705200e-08 TO=1.723575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.705200e-08 TO=1.723575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.705200e-08 TO=1.723575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.778700e-08 TO=1.797075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.778700e-08 TO=1.797075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.778700e-08 TO=1.797075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.778700e-08 TO=1.797075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.778700e-08 TO=1.797075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.852200e-08 TO=1.870575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.852200e-08 TO=1.870575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.852200e-08 TO=1.870575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.852200e-08 TO=1.870575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.852200e-08 TO=1.870575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.925700e-08 TO=1.944075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.925700e-08 TO=1.944075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.925700e-08 TO=1.944075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.925700e-08 TO=1.944075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.925700e-08 TO=1.944075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.999200e-08 TO=2.017575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.999200e-08 TO=2.017575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.999200e-08 TO=2.017575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.999200e-08 TO=2.017575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.999200e-08 TO=2.017575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.072700e-08 TO=2.091075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.072700e-08 TO=2.091075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.072700e-08 TO=2.091075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.072700e-08 TO=2.091075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.072700e-08 TO=2.091075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.146200e-08 TO=2.164575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.146200e-08 TO=2.164575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.146200e-08 TO=2.164575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.146200e-08 TO=2.164575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.146200e-08 TO=2.164575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.219700e-08 TO=2.238075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.219700e-08 TO=2.238075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.219700e-08 TO=2.238075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.219700e-08 TO=2.238075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.219700e-08 TO=2.238075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.293200e-08 TO=2.311575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.293200e-08 TO=2.311575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.293200e-08 TO=2.311575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.293200e-08 TO=2.311575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.293200e-08 TO=2.311575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.366700e-08 TO=2.385075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.366700e-08 TO=2.385075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.366700e-08 TO=2.385075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.366700e-08 TO=2.385075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.366700e-08 TO=2.385075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.440200e-08 TO=2.458575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.440200e-08 TO=2.458575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.440200e-08 TO=2.458575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.440200e-08 TO=2.458575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.440200e-08 TO=2.458575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.513700e-08 TO=2.532075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.513700e-08 TO=2.532075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.513700e-08 TO=2.532075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.513700e-08 TO=2.532075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.513700e-08 TO=2.532075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.587200e-08 TO=2.605575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.587200e-08 TO=2.605575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.587200e-08 TO=2.605575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.587200e-08 TO=2.605575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.587200e-08 TO=2.605575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.660700e-08 TO=2.679075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.660700e-08 TO=2.679075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.660700e-08 TO=2.679075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.660700e-08 TO=2.679075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.660700e-08 TO=2.679075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.734200e-08 TO=2.752575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.734200e-08 TO=2.752575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.734200e-08 TO=2.752575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.734200e-08 TO=2.752575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.734200e-08 TO=2.752575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.807700e-08 TO=2.826075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.807700e-08 TO=2.826075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.807700e-08 TO=2.826075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.807700e-08 TO=2.826075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.807700e-08 TO=2.826075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.881200e-08 TO=2.899575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.881200e-08 TO=2.899575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.881200e-08 TO=2.899575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.881200e-08 TO=2.899575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.881200e-08 TO=2.899575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.954700e-08 TO=2.973075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.954700e-08 TO=2.973075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.954700e-08 TO=2.973075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.954700e-08 TO=2.973075e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.954700e-08 TO=2.973075e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.028200e-08 TO=3.046575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.028200e-08 TO=3.046575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.028200e-08 TO=3.046575e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.028200e-08 TO=3.046575e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.028200e-08 TO=3.046575e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=735.0 failures=$&nf"
destroy all
alterparam per=7.3000e-10
reset
tran 1p 3.066000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.066000e-09 TO=3.248500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.066000e-09 TO=3.248500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.066000e-09 TO=3.248500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.066000e-09 TO=3.248500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.066000e-09 TO=3.248500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.796000e-09 TO=3.978500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.796000e-09 TO=3.978500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.796000e-09 TO=3.978500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.796000e-09 TO=3.978500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.796000e-09 TO=3.978500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.526000e-09 TO=4.708500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.526000e-09 TO=4.708500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.526000e-09 TO=4.708500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.526000e-09 TO=4.708500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.526000e-09 TO=4.708500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.256000e-09 TO=5.438500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.256000e-09 TO=5.438500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.256000e-09 TO=5.438500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.256000e-09 TO=5.438500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.256000e-09 TO=5.438500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.986000e-09 TO=6.168500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.986000e-09 TO=6.168500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.986000e-09 TO=6.168500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.986000e-09 TO=6.168500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.986000e-09 TO=6.168500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.716000e-09 TO=6.898500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.716000e-09 TO=6.898500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.716000e-09 TO=6.898500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.716000e-09 TO=6.898500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.716000e-09 TO=6.898500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.446000e-09 TO=7.628500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.446000e-09 TO=7.628500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.446000e-09 TO=7.628500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.446000e-09 TO=7.628500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.446000e-09 TO=7.628500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.176000e-09 TO=8.358500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.176000e-09 TO=8.358500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.176000e-09 TO=8.358500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.176000e-09 TO=8.358500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.176000e-09 TO=8.358500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.906000e-09 TO=9.088500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.906000e-09 TO=9.088500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.906000e-09 TO=9.088500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.906000e-09 TO=9.088500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.906000e-09 TO=9.088500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.636000e-09 TO=9.818500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.636000e-09 TO=9.818500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.636000e-09 TO=9.818500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.636000e-09 TO=9.818500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.636000e-09 TO=9.818500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.036600e-08 TO=1.054850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.036600e-08 TO=1.054850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.036600e-08 TO=1.054850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.036600e-08 TO=1.054850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.036600e-08 TO=1.054850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.109600e-08 TO=1.127850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.109600e-08 TO=1.127850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.109600e-08 TO=1.127850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.109600e-08 TO=1.127850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.109600e-08 TO=1.127850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.182600e-08 TO=1.200850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.182600e-08 TO=1.200850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.182600e-08 TO=1.200850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.182600e-08 TO=1.200850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.182600e-08 TO=1.200850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.985600e-08 TO=2.003850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.985600e-08 TO=2.003850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.985600e-08 TO=2.003850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.985600e-08 TO=2.003850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.985600e-08 TO=2.003850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.131600e-08 TO=2.149850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.131600e-08 TO=2.149850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.131600e-08 TO=2.149850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.131600e-08 TO=2.149850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.131600e-08 TO=2.149850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.496600e-08 TO=2.514850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.496600e-08 TO=2.514850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.496600e-08 TO=2.514850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.496600e-08 TO=2.514850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.496600e-08 TO=2.514850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.569600e-08 TO=2.587850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.569600e-08 TO=2.587850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.569600e-08 TO=2.587850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.569600e-08 TO=2.587850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.569600e-08 TO=2.587850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=730.0 failures=$&nf"
destroy all
alterparam per=7.2500e-10
reset
tran 1p 3.045000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.045000e-09 TO=3.226250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.045000e-09 TO=3.226250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.045000e-09 TO=3.226250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.045000e-09 TO=3.226250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.045000e-09 TO=3.226250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.770000e-09 TO=3.951250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.770000e-09 TO=3.951250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.770000e-09 TO=3.951250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.770000e-09 TO=3.951250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.770000e-09 TO=3.951250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.495000e-09 TO=4.676250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.495000e-09 TO=4.676250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.495000e-09 TO=4.676250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.495000e-09 TO=4.676250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.495000e-09 TO=4.676250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.220000e-09 TO=5.401250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.220000e-09 TO=5.401250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.220000e-09 TO=5.401250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.220000e-09 TO=5.401250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.220000e-09 TO=5.401250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.945000e-09 TO=6.126250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.945000e-09 TO=6.126250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.945000e-09 TO=6.126250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.945000e-09 TO=6.126250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.945000e-09 TO=6.126250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.670000e-09 TO=6.851250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.670000e-09 TO=6.851250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.670000e-09 TO=6.851250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.670000e-09 TO=6.851250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.670000e-09 TO=6.851250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.395000e-09 TO=7.576250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.395000e-09 TO=7.576250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.395000e-09 TO=7.576250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.395000e-09 TO=7.576250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.395000e-09 TO=7.576250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.120000e-09 TO=8.301250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.120000e-09 TO=8.301250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.120000e-09 TO=8.301250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.120000e-09 TO=8.301250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.120000e-09 TO=8.301250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.845000e-09 TO=9.026250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.845000e-09 TO=9.026250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.845000e-09 TO=9.026250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.845000e-09 TO=9.026250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.845000e-09 TO=9.026250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.570000e-09 TO=9.751250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.570000e-09 TO=9.751250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.570000e-09 TO=9.751250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.570000e-09 TO=9.751250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.570000e-09 TO=9.751250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.029500e-08 TO=1.047625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.029500e-08 TO=1.047625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.029500e-08 TO=1.047625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.029500e-08 TO=1.047625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.029500e-08 TO=1.047625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.102000e-08 TO=1.120125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.102000e-08 TO=1.120125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.102000e-08 TO=1.120125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.102000e-08 TO=1.120125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.102000e-08 TO=1.120125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.174500e-08 TO=1.192625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.174500e-08 TO=1.192625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.174500e-08 TO=1.192625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.174500e-08 TO=1.192625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.174500e-08 TO=1.192625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.247000e-08 TO=1.265125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.247000e-08 TO=1.265125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.247000e-08 TO=1.265125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.247000e-08 TO=1.265125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.247000e-08 TO=1.265125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.319500e-08 TO=1.337625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.319500e-08 TO=1.337625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.319500e-08 TO=1.337625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.319500e-08 TO=1.337625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.319500e-08 TO=1.337625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.392000e-08 TO=1.410125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.392000e-08 TO=1.410125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.392000e-08 TO=1.410125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.392000e-08 TO=1.410125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.392000e-08 TO=1.410125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.464500e-08 TO=1.482625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.464500e-08 TO=1.482625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.464500e-08 TO=1.482625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.464500e-08 TO=1.482625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.464500e-08 TO=1.482625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.537000e-08 TO=1.555125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.537000e-08 TO=1.555125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.537000e-08 TO=1.555125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.537000e-08 TO=1.555125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.537000e-08 TO=1.555125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.609500e-08 TO=1.627625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.609500e-08 TO=1.627625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.609500e-08 TO=1.627625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.609500e-08 TO=1.627625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.609500e-08 TO=1.627625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.682000e-08 TO=1.700125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.682000e-08 TO=1.700125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.682000e-08 TO=1.700125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.682000e-08 TO=1.700125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.682000e-08 TO=1.700125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.754500e-08 TO=1.772625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.754500e-08 TO=1.772625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.754500e-08 TO=1.772625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.754500e-08 TO=1.772625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.754500e-08 TO=1.772625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.827000e-08 TO=1.845125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.827000e-08 TO=1.845125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.827000e-08 TO=1.845125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.827000e-08 TO=1.845125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.827000e-08 TO=1.845125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.899500e-08 TO=1.917625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.899500e-08 TO=1.917625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.899500e-08 TO=1.917625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.899500e-08 TO=1.917625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.899500e-08 TO=1.917625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.972000e-08 TO=1.990125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.972000e-08 TO=1.990125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.972000e-08 TO=1.990125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.972000e-08 TO=1.990125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.972000e-08 TO=1.990125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.044500e-08 TO=2.062625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.044500e-08 TO=2.062625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.044500e-08 TO=2.062625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.044500e-08 TO=2.062625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.044500e-08 TO=2.062625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.117000e-08 TO=2.135125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.117000e-08 TO=2.135125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.117000e-08 TO=2.135125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.117000e-08 TO=2.135125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.117000e-08 TO=2.135125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.189500e-08 TO=2.207625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.189500e-08 TO=2.207625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.189500e-08 TO=2.207625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.189500e-08 TO=2.207625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.189500e-08 TO=2.207625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.262000e-08 TO=2.280125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.262000e-08 TO=2.280125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.262000e-08 TO=2.280125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.262000e-08 TO=2.280125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.262000e-08 TO=2.280125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.334500e-08 TO=2.352625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.334500e-08 TO=2.352625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.334500e-08 TO=2.352625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.334500e-08 TO=2.352625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.334500e-08 TO=2.352625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.407000e-08 TO=2.425125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.407000e-08 TO=2.425125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.407000e-08 TO=2.425125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.407000e-08 TO=2.425125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.407000e-08 TO=2.425125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.479500e-08 TO=2.497625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.479500e-08 TO=2.497625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.479500e-08 TO=2.497625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.479500e-08 TO=2.497625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.479500e-08 TO=2.497625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.552000e-08 TO=2.570125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.552000e-08 TO=2.570125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.552000e-08 TO=2.570125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.552000e-08 TO=2.570125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.552000e-08 TO=2.570125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.624500e-08 TO=2.642625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.624500e-08 TO=2.642625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.624500e-08 TO=2.642625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.624500e-08 TO=2.642625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.624500e-08 TO=2.642625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.697000e-08 TO=2.715125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.697000e-08 TO=2.715125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.697000e-08 TO=2.715125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.697000e-08 TO=2.715125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.697000e-08 TO=2.715125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.769500e-08 TO=2.787625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.769500e-08 TO=2.787625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.769500e-08 TO=2.787625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.769500e-08 TO=2.787625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.769500e-08 TO=2.787625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.842000e-08 TO=2.860125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.842000e-08 TO=2.860125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.842000e-08 TO=2.860125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.842000e-08 TO=2.860125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.842000e-08 TO=2.860125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.914500e-08 TO=2.932625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.914500e-08 TO=2.932625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.914500e-08 TO=2.932625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.914500e-08 TO=2.932625e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.914500e-08 TO=2.932625e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.987000e-08 TO=3.005125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.987000e-08 TO=3.005125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.987000e-08 TO=3.005125e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.987000e-08 TO=3.005125e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.987000e-08 TO=3.005125e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=725.0 failures=$&nf"
destroy all
alterparam per=7.2000e-10
reset
tran 1p 3.024000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.024000e-09 TO=3.204000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.024000e-09 TO=3.204000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.024000e-09 TO=3.204000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.024000e-09 TO=3.204000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.024000e-09 TO=3.204000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.744000e-09 TO=3.924000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.744000e-09 TO=3.924000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.744000e-09 TO=3.924000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.744000e-09 TO=3.924000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.744000e-09 TO=3.924000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.464000e-09 TO=4.644000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.464000e-09 TO=4.644000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.464000e-09 TO=4.644000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.464000e-09 TO=4.644000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.464000e-09 TO=4.644000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.184000e-09 TO=5.364000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.184000e-09 TO=5.364000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.184000e-09 TO=5.364000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.184000e-09 TO=5.364000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.184000e-09 TO=5.364000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.904000e-09 TO=6.084000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.904000e-09 TO=6.084000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.904000e-09 TO=6.084000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.904000e-09 TO=6.084000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.904000e-09 TO=6.084000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.624000e-09 TO=6.804000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.624000e-09 TO=6.804000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.624000e-09 TO=6.804000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.624000e-09 TO=6.804000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.624000e-09 TO=6.804000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.344000e-09 TO=7.524000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.344000e-09 TO=7.524000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.344000e-09 TO=7.524000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.344000e-09 TO=7.524000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.344000e-09 TO=7.524000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.064000e-09 TO=8.244000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.064000e-09 TO=8.244000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.064000e-09 TO=8.244000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.064000e-09 TO=8.244000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.064000e-09 TO=8.244000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.784000e-09 TO=8.964000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.784000e-09 TO=8.964000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.784000e-09 TO=8.964000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.784000e-09 TO=8.964000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.784000e-09 TO=8.964000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.504000e-09 TO=9.684000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.504000e-09 TO=9.684000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.504000e-09 TO=9.684000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.504000e-09 TO=9.684000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.504000e-09 TO=9.684000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.022400e-08 TO=1.040400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.022400e-08 TO=1.040400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.022400e-08 TO=1.040400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.022400e-08 TO=1.040400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.022400e-08 TO=1.040400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.094400e-08 TO=1.112400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.094400e-08 TO=1.112400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.094400e-08 TO=1.112400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.094400e-08 TO=1.112400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.094400e-08 TO=1.112400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.166400e-08 TO=1.184400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.166400e-08 TO=1.184400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.166400e-08 TO=1.184400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.166400e-08 TO=1.184400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.166400e-08 TO=1.184400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.958400e-08 TO=1.976400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.958400e-08 TO=1.976400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.958400e-08 TO=1.976400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.958400e-08 TO=1.976400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.958400e-08 TO=1.976400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.102400e-08 TO=2.120400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.102400e-08 TO=2.120400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.102400e-08 TO=2.120400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.102400e-08 TO=2.120400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.102400e-08 TO=2.120400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.462400e-08 TO=2.480400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.462400e-08 TO=2.480400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.462400e-08 TO=2.480400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.462400e-08 TO=2.480400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.462400e-08 TO=2.480400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.534400e-08 TO=2.552400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.534400e-08 TO=2.552400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.534400e-08 TO=2.552400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.534400e-08 TO=2.552400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.534400e-08 TO=2.552400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=720.0 failures=$&nf"
destroy all
alterparam per=7.1500e-10
reset
tran 1p 3.003000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.003000e-09 TO=3.181750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.003000e-09 TO=3.181750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.003000e-09 TO=3.181750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.003000e-09 TO=3.181750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.003000e-09 TO=3.181750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.718000e-09 TO=3.896750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.718000e-09 TO=3.896750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.718000e-09 TO=3.896750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.718000e-09 TO=3.896750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.718000e-09 TO=3.896750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.433000e-09 TO=4.611750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.433000e-09 TO=4.611750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.433000e-09 TO=4.611750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.433000e-09 TO=4.611750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.433000e-09 TO=4.611750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.148000e-09 TO=5.326750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.148000e-09 TO=5.326750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.148000e-09 TO=5.326750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.148000e-09 TO=5.326750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.148000e-09 TO=5.326750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.863000e-09 TO=6.041750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.863000e-09 TO=6.041750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.863000e-09 TO=6.041750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.863000e-09 TO=6.041750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.863000e-09 TO=6.041750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.578000e-09 TO=6.756750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.578000e-09 TO=6.756750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.578000e-09 TO=6.756750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.578000e-09 TO=6.756750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.578000e-09 TO=6.756750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.293000e-09 TO=7.471750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.293000e-09 TO=7.471750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.293000e-09 TO=7.471750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.293000e-09 TO=7.471750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.293000e-09 TO=7.471750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.008000e-09 TO=8.186750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.008000e-09 TO=8.186750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.008000e-09 TO=8.186750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.008000e-09 TO=8.186750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.008000e-09 TO=8.186750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.723000e-09 TO=8.901750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.723000e-09 TO=8.901750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.723000e-09 TO=8.901750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.723000e-09 TO=8.901750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.723000e-09 TO=8.901750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.438000e-09 TO=9.616750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.438000e-09 TO=9.616750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.438000e-09 TO=9.616750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.438000e-09 TO=9.616750e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.438000e-09 TO=9.616750e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.015300e-08 TO=1.033175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.015300e-08 TO=1.033175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.015300e-08 TO=1.033175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.015300e-08 TO=1.033175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.015300e-08 TO=1.033175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.086800e-08 TO=1.104675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.086800e-08 TO=1.104675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.086800e-08 TO=1.104675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.086800e-08 TO=1.104675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.086800e-08 TO=1.104675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.158300e-08 TO=1.176175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.158300e-08 TO=1.176175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.158300e-08 TO=1.176175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.158300e-08 TO=1.176175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.158300e-08 TO=1.176175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.229800e-08 TO=1.247675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.229800e-08 TO=1.247675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.229800e-08 TO=1.247675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.229800e-08 TO=1.247675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.229800e-08 TO=1.247675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.301300e-08 TO=1.319175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.301300e-08 TO=1.319175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.301300e-08 TO=1.319175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.301300e-08 TO=1.319175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.301300e-08 TO=1.319175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.372800e-08 TO=1.390675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.372800e-08 TO=1.390675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.372800e-08 TO=1.390675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.372800e-08 TO=1.390675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.372800e-08 TO=1.390675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.444300e-08 TO=1.462175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.444300e-08 TO=1.462175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.444300e-08 TO=1.462175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.444300e-08 TO=1.462175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.444300e-08 TO=1.462175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.515800e-08 TO=1.533675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.515800e-08 TO=1.533675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.515800e-08 TO=1.533675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.515800e-08 TO=1.533675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.515800e-08 TO=1.533675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.587300e-08 TO=1.605175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.587300e-08 TO=1.605175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.587300e-08 TO=1.605175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.587300e-08 TO=1.605175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.587300e-08 TO=1.605175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.658800e-08 TO=1.676675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.658800e-08 TO=1.676675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.658800e-08 TO=1.676675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.658800e-08 TO=1.676675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.658800e-08 TO=1.676675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.730300e-08 TO=1.748175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.730300e-08 TO=1.748175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.730300e-08 TO=1.748175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.730300e-08 TO=1.748175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.730300e-08 TO=1.748175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.801800e-08 TO=1.819675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.801800e-08 TO=1.819675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.801800e-08 TO=1.819675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.801800e-08 TO=1.819675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.801800e-08 TO=1.819675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.873300e-08 TO=1.891175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.873300e-08 TO=1.891175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.873300e-08 TO=1.891175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.873300e-08 TO=1.891175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.873300e-08 TO=1.891175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.944800e-08 TO=1.962675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.944800e-08 TO=1.962675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.944800e-08 TO=1.962675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.944800e-08 TO=1.962675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.944800e-08 TO=1.962675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.016300e-08 TO=2.034175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.016300e-08 TO=2.034175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.016300e-08 TO=2.034175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.016300e-08 TO=2.034175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.016300e-08 TO=2.034175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.087800e-08 TO=2.105675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.087800e-08 TO=2.105675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.087800e-08 TO=2.105675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.087800e-08 TO=2.105675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.087800e-08 TO=2.105675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.159300e-08 TO=2.177175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.159300e-08 TO=2.177175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.159300e-08 TO=2.177175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.159300e-08 TO=2.177175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.159300e-08 TO=2.177175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.230800e-08 TO=2.248675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.230800e-08 TO=2.248675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.230800e-08 TO=2.248675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.230800e-08 TO=2.248675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.230800e-08 TO=2.248675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.302300e-08 TO=2.320175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.302300e-08 TO=2.320175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.302300e-08 TO=2.320175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.302300e-08 TO=2.320175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.302300e-08 TO=2.320175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.373800e-08 TO=2.391675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.373800e-08 TO=2.391675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.373800e-08 TO=2.391675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.373800e-08 TO=2.391675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.373800e-08 TO=2.391675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.445300e-08 TO=2.463175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.445300e-08 TO=2.463175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.445300e-08 TO=2.463175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.445300e-08 TO=2.463175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.445300e-08 TO=2.463175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.516800e-08 TO=2.534675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.516800e-08 TO=2.534675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.516800e-08 TO=2.534675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.516800e-08 TO=2.534675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.516800e-08 TO=2.534675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.588300e-08 TO=2.606175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.588300e-08 TO=2.606175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.588300e-08 TO=2.606175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.588300e-08 TO=2.606175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.588300e-08 TO=2.606175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.659800e-08 TO=2.677675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.659800e-08 TO=2.677675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.659800e-08 TO=2.677675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.659800e-08 TO=2.677675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.659800e-08 TO=2.677675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.731300e-08 TO=2.749175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.731300e-08 TO=2.749175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.731300e-08 TO=2.749175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.731300e-08 TO=2.749175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.731300e-08 TO=2.749175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.802800e-08 TO=2.820675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.802800e-08 TO=2.820675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.802800e-08 TO=2.820675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.802800e-08 TO=2.820675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.802800e-08 TO=2.820675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.874300e-08 TO=2.892175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.874300e-08 TO=2.892175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.874300e-08 TO=2.892175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.874300e-08 TO=2.892175e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.874300e-08 TO=2.892175e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.945800e-08 TO=2.963675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.945800e-08 TO=2.963675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.945800e-08 TO=2.963675e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.945800e-08 TO=2.963675e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.945800e-08 TO=2.963675e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=715.0 failures=$&nf"
destroy all
alterparam per=7.1000e-10
reset
tran 1p 2.982000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.982000e-09 TO=3.159500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.982000e-09 TO=3.159500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.982000e-09 TO=3.159500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.982000e-09 TO=3.159500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.982000e-09 TO=3.159500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.692000e-09 TO=3.869500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.692000e-09 TO=3.869500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.692000e-09 TO=3.869500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.692000e-09 TO=3.869500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.692000e-09 TO=3.869500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.402000e-09 TO=4.579500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.402000e-09 TO=4.579500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.402000e-09 TO=4.579500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.402000e-09 TO=4.579500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.402000e-09 TO=4.579500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.112000e-09 TO=5.289500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.112000e-09 TO=5.289500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.112000e-09 TO=5.289500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.112000e-09 TO=5.289500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.112000e-09 TO=5.289500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.822000e-09 TO=5.999500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.822000e-09 TO=5.999500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.822000e-09 TO=5.999500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.822000e-09 TO=5.999500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.822000e-09 TO=5.999500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.532000e-09 TO=6.709500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.532000e-09 TO=6.709500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.532000e-09 TO=6.709500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.532000e-09 TO=6.709500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.532000e-09 TO=6.709500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.242000e-09 TO=7.419500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.242000e-09 TO=7.419500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.242000e-09 TO=7.419500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.242000e-09 TO=7.419500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.242000e-09 TO=7.419500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.952000e-09 TO=8.129500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.952000e-09 TO=8.129500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.952000e-09 TO=8.129500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.952000e-09 TO=8.129500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.952000e-09 TO=8.129500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.662000e-09 TO=8.839500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.662000e-09 TO=8.839500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.662000e-09 TO=8.839500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.662000e-09 TO=8.839500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.662000e-09 TO=8.839500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.372000e-09 TO=9.549500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.372000e-09 TO=9.549500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.372000e-09 TO=9.549500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.372000e-09 TO=9.549500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.372000e-09 TO=9.549500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.008200e-08 TO=1.025950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.008200e-08 TO=1.025950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.008200e-08 TO=1.025950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.008200e-08 TO=1.025950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.008200e-08 TO=1.025950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.079200e-08 TO=1.096950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.079200e-08 TO=1.096950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.079200e-08 TO=1.096950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.079200e-08 TO=1.096950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.079200e-08 TO=1.096950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.150200e-08 TO=1.167950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.150200e-08 TO=1.167950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.150200e-08 TO=1.167950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.150200e-08 TO=1.167950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.150200e-08 TO=1.167950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.931200e-08 TO=1.948950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.931200e-08 TO=1.948950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.931200e-08 TO=1.948950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.931200e-08 TO=1.948950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.931200e-08 TO=1.948950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.073200e-08 TO=2.090950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.073200e-08 TO=2.090950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.073200e-08 TO=2.090950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.073200e-08 TO=2.090950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.073200e-08 TO=2.090950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.428200e-08 TO=2.445950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.428200e-08 TO=2.445950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.428200e-08 TO=2.445950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.428200e-08 TO=2.445950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.428200e-08 TO=2.445950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.499200e-08 TO=2.516950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.499200e-08 TO=2.516950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.499200e-08 TO=2.516950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.499200e-08 TO=2.516950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.499200e-08 TO=2.516950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=710.0 failures=$&nf"
destroy all
alterparam per=7.0500e-10
reset
tran 1p 2.961000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.961000e-09 TO=3.137250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.961000e-09 TO=3.137250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.961000e-09 TO=3.137250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.961000e-09 TO=3.137250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.961000e-09 TO=3.137250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.666000e-09 TO=3.842250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.666000e-09 TO=3.842250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.666000e-09 TO=3.842250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.666000e-09 TO=3.842250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.666000e-09 TO=3.842250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.371000e-09 TO=4.547250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.371000e-09 TO=4.547250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.371000e-09 TO=4.547250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.371000e-09 TO=4.547250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.371000e-09 TO=4.547250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.076000e-09 TO=5.252250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.076000e-09 TO=5.252250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.076000e-09 TO=5.252250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.076000e-09 TO=5.252250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.076000e-09 TO=5.252250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.781000e-09 TO=5.957250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.781000e-09 TO=5.957250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.781000e-09 TO=5.957250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.781000e-09 TO=5.957250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.781000e-09 TO=5.957250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.486000e-09 TO=6.662250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.486000e-09 TO=6.662250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.486000e-09 TO=6.662250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.486000e-09 TO=6.662250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.486000e-09 TO=6.662250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.191000e-09 TO=7.367250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.191000e-09 TO=7.367250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.191000e-09 TO=7.367250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.191000e-09 TO=7.367250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.191000e-09 TO=7.367250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.896000e-09 TO=8.072250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.896000e-09 TO=8.072250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.896000e-09 TO=8.072250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.896000e-09 TO=8.072250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.896000e-09 TO=8.072250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.601000e-09 TO=8.777250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.601000e-09 TO=8.777250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.601000e-09 TO=8.777250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.601000e-09 TO=8.777250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.601000e-09 TO=8.777250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.306000e-09 TO=9.482250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.306000e-09 TO=9.482250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.306000e-09 TO=9.482250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.306000e-09 TO=9.482250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.306000e-09 TO=9.482250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.001100e-08 TO=1.018725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.001100e-08 TO=1.018725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.001100e-08 TO=1.018725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.001100e-08 TO=1.018725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.001100e-08 TO=1.018725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.071600e-08 TO=1.089225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.071600e-08 TO=1.089225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.071600e-08 TO=1.089225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.071600e-08 TO=1.089225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.071600e-08 TO=1.089225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.142100e-08 TO=1.159725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.142100e-08 TO=1.159725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.142100e-08 TO=1.159725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.142100e-08 TO=1.159725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.142100e-08 TO=1.159725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.212600e-08 TO=1.230225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.212600e-08 TO=1.230225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.212600e-08 TO=1.230225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.212600e-08 TO=1.230225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.212600e-08 TO=1.230225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.283100e-08 TO=1.300725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.283100e-08 TO=1.300725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.283100e-08 TO=1.300725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.283100e-08 TO=1.300725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.283100e-08 TO=1.300725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.353600e-08 TO=1.371225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.353600e-08 TO=1.371225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.353600e-08 TO=1.371225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.353600e-08 TO=1.371225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.353600e-08 TO=1.371225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.424100e-08 TO=1.441725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.424100e-08 TO=1.441725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.424100e-08 TO=1.441725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.424100e-08 TO=1.441725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.424100e-08 TO=1.441725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.494600e-08 TO=1.512225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.494600e-08 TO=1.512225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.494600e-08 TO=1.512225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.494600e-08 TO=1.512225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.494600e-08 TO=1.512225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.565100e-08 TO=1.582725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.565100e-08 TO=1.582725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.565100e-08 TO=1.582725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.565100e-08 TO=1.582725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.565100e-08 TO=1.582725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.635600e-08 TO=1.653225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.635600e-08 TO=1.653225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.635600e-08 TO=1.653225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.635600e-08 TO=1.653225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.635600e-08 TO=1.653225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.706100e-08 TO=1.723725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.706100e-08 TO=1.723725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.706100e-08 TO=1.723725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.706100e-08 TO=1.723725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.706100e-08 TO=1.723725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.776600e-08 TO=1.794225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.776600e-08 TO=1.794225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.776600e-08 TO=1.794225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.776600e-08 TO=1.794225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.776600e-08 TO=1.794225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.847100e-08 TO=1.864725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.847100e-08 TO=1.864725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.847100e-08 TO=1.864725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.847100e-08 TO=1.864725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.847100e-08 TO=1.864725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.917600e-08 TO=1.935225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.917600e-08 TO=1.935225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.917600e-08 TO=1.935225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.917600e-08 TO=1.935225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.917600e-08 TO=1.935225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.988100e-08 TO=2.005725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.988100e-08 TO=2.005725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.988100e-08 TO=2.005725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.988100e-08 TO=2.005725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.988100e-08 TO=2.005725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.058600e-08 TO=2.076225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.058600e-08 TO=2.076225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.058600e-08 TO=2.076225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.058600e-08 TO=2.076225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.058600e-08 TO=2.076225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.129100e-08 TO=2.146725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.129100e-08 TO=2.146725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.129100e-08 TO=2.146725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.129100e-08 TO=2.146725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.129100e-08 TO=2.146725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.199600e-08 TO=2.217225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.199600e-08 TO=2.217225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.199600e-08 TO=2.217225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.199600e-08 TO=2.217225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.199600e-08 TO=2.217225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.270100e-08 TO=2.287725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.270100e-08 TO=2.287725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.270100e-08 TO=2.287725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.270100e-08 TO=2.287725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.270100e-08 TO=2.287725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.340600e-08 TO=2.358225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.340600e-08 TO=2.358225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.340600e-08 TO=2.358225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.340600e-08 TO=2.358225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.340600e-08 TO=2.358225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.411100e-08 TO=2.428725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.411100e-08 TO=2.428725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.411100e-08 TO=2.428725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.411100e-08 TO=2.428725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.411100e-08 TO=2.428725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.481600e-08 TO=2.499225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.481600e-08 TO=2.499225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.481600e-08 TO=2.499225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.481600e-08 TO=2.499225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.481600e-08 TO=2.499225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.552100e-08 TO=2.569725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.552100e-08 TO=2.569725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.552100e-08 TO=2.569725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.552100e-08 TO=2.569725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.552100e-08 TO=2.569725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.622600e-08 TO=2.640225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.622600e-08 TO=2.640225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.622600e-08 TO=2.640225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.622600e-08 TO=2.640225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.622600e-08 TO=2.640225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.693100e-08 TO=2.710725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.693100e-08 TO=2.710725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.693100e-08 TO=2.710725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.693100e-08 TO=2.710725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.693100e-08 TO=2.710725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.763600e-08 TO=2.781225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.763600e-08 TO=2.781225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.763600e-08 TO=2.781225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.763600e-08 TO=2.781225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.763600e-08 TO=2.781225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.834100e-08 TO=2.851725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.834100e-08 TO=2.851725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.834100e-08 TO=2.851725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.834100e-08 TO=2.851725e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.834100e-08 TO=2.851725e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.904600e-08 TO=2.922225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.904600e-08 TO=2.922225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.904600e-08 TO=2.922225e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.904600e-08 TO=2.922225e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.904600e-08 TO=2.922225e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=705.0 failures=$&nf"
destroy all
.endc
.end
