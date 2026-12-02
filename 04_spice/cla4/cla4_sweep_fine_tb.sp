* cla4_sweep_fine_tb.sp - Step 4F operational period sweep, 9 periods, 649-641 ps (Bhargav 2025102032)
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

.param per=6.4900e-10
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
.tran 1p 27.2580n
.control
alterparam per=6.4900e-10
reset
tran 1p 2.725800e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.725800e-09 TO=2.888050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.725800e-09 TO=2.888050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.725800e-09 TO=2.888050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.725800e-09 TO=2.888050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.725800e-09 TO=2.888050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.374800e-09 TO=3.537050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.374800e-09 TO=3.537050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.374800e-09 TO=3.537050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.374800e-09 TO=3.537050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.374800e-09 TO=3.537050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.023800e-09 TO=4.186050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.023800e-09 TO=4.186050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.023800e-09 TO=4.186050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.023800e-09 TO=4.186050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.023800e-09 TO=4.186050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.672800e-09 TO=4.835050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.672800e-09 TO=4.835050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.672800e-09 TO=4.835050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.672800e-09 TO=4.835050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.672800e-09 TO=4.835050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.321800e-09 TO=5.484050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.321800e-09 TO=5.484050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.321800e-09 TO=5.484050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.321800e-09 TO=5.484050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.321800e-09 TO=5.484050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.970800e-09 TO=6.133050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.970800e-09 TO=6.133050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.970800e-09 TO=6.133050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.970800e-09 TO=6.133050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.970800e-09 TO=6.133050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.619800e-09 TO=6.782050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.619800e-09 TO=6.782050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.619800e-09 TO=6.782050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.619800e-09 TO=6.782050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.619800e-09 TO=6.782050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.268800e-09 TO=7.431050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.268800e-09 TO=7.431050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.268800e-09 TO=7.431050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.268800e-09 TO=7.431050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.268800e-09 TO=7.431050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.917800e-09 TO=8.080050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.917800e-09 TO=8.080050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.917800e-09 TO=8.080050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.917800e-09 TO=8.080050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.917800e-09 TO=8.080050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.566800e-09 TO=8.729050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.566800e-09 TO=8.729050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.566800e-09 TO=8.729050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.566800e-09 TO=8.729050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.566800e-09 TO=8.729050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.215800e-09 TO=9.378050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.215800e-09 TO=9.378050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.215800e-09 TO=9.378050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.215800e-09 TO=9.378050e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.215800e-09 TO=9.378050e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.864800e-09 TO=1.002705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.864800e-09 TO=1.002705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.864800e-09 TO=1.002705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.864800e-09 TO=1.002705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.864800e-09 TO=1.002705e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.051380e-08 TO=1.067605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.051380e-08 TO=1.067605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.051380e-08 TO=1.067605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.051380e-08 TO=1.067605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.051380e-08 TO=1.067605e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.116280e-08 TO=1.132505e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.116280e-08 TO=1.132505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.116280e-08 TO=1.132505e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.116280e-08 TO=1.132505e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.116280e-08 TO=1.132505e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.181180e-08 TO=1.197405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.181180e-08 TO=1.197405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.181180e-08 TO=1.197405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.181180e-08 TO=1.197405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.181180e-08 TO=1.197405e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.246080e-08 TO=1.262305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.246080e-08 TO=1.262305e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.246080e-08 TO=1.262305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.246080e-08 TO=1.262305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.246080e-08 TO=1.262305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.310980e-08 TO=1.327205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.310980e-08 TO=1.327205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.310980e-08 TO=1.327205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.310980e-08 TO=1.327205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.310980e-08 TO=1.327205e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.375880e-08 TO=1.392105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.375880e-08 TO=1.392105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.375880e-08 TO=1.392105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.375880e-08 TO=1.392105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.375880e-08 TO=1.392105e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.440780e-08 TO=1.457005e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.440780e-08 TO=1.457005e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.440780e-08 TO=1.457005e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.440780e-08 TO=1.457005e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.440780e-08 TO=1.457005e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.505680e-08 TO=1.521905e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.505680e-08 TO=1.521905e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.505680e-08 TO=1.521905e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.505680e-08 TO=1.521905e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.505680e-08 TO=1.521905e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.570580e-08 TO=1.586805e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.570580e-08 TO=1.586805e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.570580e-08 TO=1.586805e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.570580e-08 TO=1.586805e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.570580e-08 TO=1.586805e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.635480e-08 TO=1.651705e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.635480e-08 TO=1.651705e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.635480e-08 TO=1.651705e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.635480e-08 TO=1.651705e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.635480e-08 TO=1.651705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.700380e-08 TO=1.716605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.700380e-08 TO=1.716605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.700380e-08 TO=1.716605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.700380e-08 TO=1.716605e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.700380e-08 TO=1.716605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.765280e-08 TO=1.781505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.765280e-08 TO=1.781505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.765280e-08 TO=1.781505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.765280e-08 TO=1.781505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.765280e-08 TO=1.781505e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.830180e-08 TO=1.846405e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.830180e-08 TO=1.846405e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.830180e-08 TO=1.846405e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.830180e-08 TO=1.846405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.830180e-08 TO=1.846405e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.895080e-08 TO=1.911305e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.895080e-08 TO=1.911305e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.895080e-08 TO=1.911305e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.895080e-08 TO=1.911305e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.895080e-08 TO=1.911305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.959980e-08 TO=1.976205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.959980e-08 TO=1.976205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.959980e-08 TO=1.976205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.959980e-08 TO=1.976205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.959980e-08 TO=1.976205e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.024880e-08 TO=2.041105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.024880e-08 TO=2.041105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.024880e-08 TO=2.041105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.024880e-08 TO=2.041105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.024880e-08 TO=2.041105e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.089780e-08 TO=2.106005e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.089780e-08 TO=2.106005e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.089780e-08 TO=2.106005e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.089780e-08 TO=2.106005e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.089780e-08 TO=2.106005e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.154680e-08 TO=2.170905e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.154680e-08 TO=2.170905e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.154680e-08 TO=2.170905e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.154680e-08 TO=2.170905e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.154680e-08 TO=2.170905e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.219580e-08 TO=2.235805e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.219580e-08 TO=2.235805e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.219580e-08 TO=2.235805e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.219580e-08 TO=2.235805e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.219580e-08 TO=2.235805e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.284480e-08 TO=2.300705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.284480e-08 TO=2.300705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.284480e-08 TO=2.300705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.284480e-08 TO=2.300705e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.284480e-08 TO=2.300705e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.349380e-08 TO=2.365605e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.349380e-08 TO=2.365605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.349380e-08 TO=2.365605e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.349380e-08 TO=2.365605e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.349380e-08 TO=2.365605e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.414280e-08 TO=2.430505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.414280e-08 TO=2.430505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.414280e-08 TO=2.430505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.414280e-08 TO=2.430505e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.414280e-08 TO=2.430505e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.479180e-08 TO=2.495405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.479180e-08 TO=2.495405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.479180e-08 TO=2.495405e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.479180e-08 TO=2.495405e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.479180e-08 TO=2.495405e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.544080e-08 TO=2.560305e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.544080e-08 TO=2.560305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.544080e-08 TO=2.560305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.544080e-08 TO=2.560305e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.544080e-08 TO=2.560305e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.608980e-08 TO=2.625205e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.608980e-08 TO=2.625205e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.608980e-08 TO=2.625205e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.608980e-08 TO=2.625205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.608980e-08 TO=2.625205e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.673880e-08 TO=2.690105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.673880e-08 TO=2.690105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.673880e-08 TO=2.690105e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.673880e-08 TO=2.690105e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.673880e-08 TO=2.690105e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=649.0 failures=$&nf"
destroy all
alterparam per=6.4800e-10
reset
tran 1p 2.721600e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.721600e-09 TO=2.883600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.721600e-09 TO=2.883600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.721600e-09 TO=2.883600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.721600e-09 TO=2.883600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.721600e-09 TO=2.883600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.369600e-09 TO=3.531600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.369600e-09 TO=3.531600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.369600e-09 TO=3.531600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.369600e-09 TO=3.531600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.369600e-09 TO=3.531600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.017600e-09 TO=4.179600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.017600e-09 TO=4.179600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.017600e-09 TO=4.179600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.017600e-09 TO=4.179600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.017600e-09 TO=4.179600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.665600e-09 TO=4.827600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.665600e-09 TO=4.827600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.665600e-09 TO=4.827600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.665600e-09 TO=4.827600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.665600e-09 TO=4.827600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.313600e-09 TO=5.475600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.313600e-09 TO=5.475600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.313600e-09 TO=5.475600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.313600e-09 TO=5.475600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.313600e-09 TO=5.475600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.961600e-09 TO=6.123600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.961600e-09 TO=6.123600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.961600e-09 TO=6.123600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.961600e-09 TO=6.123600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.961600e-09 TO=6.123600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.609600e-09 TO=6.771600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.609600e-09 TO=6.771600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.609600e-09 TO=6.771600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.609600e-09 TO=6.771600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.609600e-09 TO=6.771600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.257600e-09 TO=7.419600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.257600e-09 TO=7.419600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.257600e-09 TO=7.419600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.257600e-09 TO=7.419600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.257600e-09 TO=7.419600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.905600e-09 TO=8.067600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.905600e-09 TO=8.067600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.905600e-09 TO=8.067600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.905600e-09 TO=8.067600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.905600e-09 TO=8.067600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.553600e-09 TO=8.715600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.553600e-09 TO=8.715600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.553600e-09 TO=8.715600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.553600e-09 TO=8.715600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.553600e-09 TO=8.715600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.201600e-09 TO=9.363600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.201600e-09 TO=9.363600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.201600e-09 TO=9.363600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.201600e-09 TO=9.363600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.201600e-09 TO=9.363600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.849600e-09 TO=1.001160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.849600e-09 TO=1.001160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.849600e-09 TO=1.001160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.849600e-09 TO=1.001160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.849600e-09 TO=1.001160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.049760e-08 TO=1.065960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.049760e-08 TO=1.065960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.049760e-08 TO=1.065960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.049760e-08 TO=1.065960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.049760e-08 TO=1.065960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.114560e-08 TO=1.130760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.114560e-08 TO=1.130760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.114560e-08 TO=1.130760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.114560e-08 TO=1.130760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.114560e-08 TO=1.130760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.179360e-08 TO=1.195560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.179360e-08 TO=1.195560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.179360e-08 TO=1.195560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.179360e-08 TO=1.195560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.179360e-08 TO=1.195560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.244160e-08 TO=1.260360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.244160e-08 TO=1.260360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.244160e-08 TO=1.260360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.244160e-08 TO=1.260360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.244160e-08 TO=1.260360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.308960e-08 TO=1.325160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.308960e-08 TO=1.325160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.308960e-08 TO=1.325160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.308960e-08 TO=1.325160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.308960e-08 TO=1.325160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.373760e-08 TO=1.389960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.373760e-08 TO=1.389960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.373760e-08 TO=1.389960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.373760e-08 TO=1.389960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.373760e-08 TO=1.389960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.438560e-08 TO=1.454760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.438560e-08 TO=1.454760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.438560e-08 TO=1.454760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.438560e-08 TO=1.454760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.438560e-08 TO=1.454760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.503360e-08 TO=1.519560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.503360e-08 TO=1.519560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.503360e-08 TO=1.519560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.503360e-08 TO=1.519560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.503360e-08 TO=1.519560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.568160e-08 TO=1.584360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.568160e-08 TO=1.584360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.568160e-08 TO=1.584360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.568160e-08 TO=1.584360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.568160e-08 TO=1.584360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.632960e-08 TO=1.649160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.632960e-08 TO=1.649160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.632960e-08 TO=1.649160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.632960e-08 TO=1.649160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.632960e-08 TO=1.649160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.697760e-08 TO=1.713960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.697760e-08 TO=1.713960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.697760e-08 TO=1.713960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.697760e-08 TO=1.713960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.697760e-08 TO=1.713960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.762560e-08 TO=1.778760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.762560e-08 TO=1.778760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.762560e-08 TO=1.778760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.762560e-08 TO=1.778760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.762560e-08 TO=1.778760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.827360e-08 TO=1.843560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.827360e-08 TO=1.843560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.827360e-08 TO=1.843560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.827360e-08 TO=1.843560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.827360e-08 TO=1.843560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.892160e-08 TO=1.908360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.892160e-08 TO=1.908360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.892160e-08 TO=1.908360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.892160e-08 TO=1.908360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.892160e-08 TO=1.908360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.956960e-08 TO=1.973160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.956960e-08 TO=1.973160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.956960e-08 TO=1.973160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.956960e-08 TO=1.973160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.956960e-08 TO=1.973160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.021760e-08 TO=2.037960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.021760e-08 TO=2.037960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.021760e-08 TO=2.037960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.021760e-08 TO=2.037960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.021760e-08 TO=2.037960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.086560e-08 TO=2.102760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.086560e-08 TO=2.102760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.086560e-08 TO=2.102760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.086560e-08 TO=2.102760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.086560e-08 TO=2.102760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.151360e-08 TO=2.167560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.151360e-08 TO=2.167560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.151360e-08 TO=2.167560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.151360e-08 TO=2.167560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.151360e-08 TO=2.167560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.216160e-08 TO=2.232360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.216160e-08 TO=2.232360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.216160e-08 TO=2.232360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.216160e-08 TO=2.232360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.216160e-08 TO=2.232360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.280960e-08 TO=2.297160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.280960e-08 TO=2.297160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.280960e-08 TO=2.297160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.280960e-08 TO=2.297160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.280960e-08 TO=2.297160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.345760e-08 TO=2.361960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.345760e-08 TO=2.361960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.345760e-08 TO=2.361960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.345760e-08 TO=2.361960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.345760e-08 TO=2.361960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.410560e-08 TO=2.426760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.410560e-08 TO=2.426760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.410560e-08 TO=2.426760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.410560e-08 TO=2.426760e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.410560e-08 TO=2.426760e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.475360e-08 TO=2.491560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.475360e-08 TO=2.491560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.475360e-08 TO=2.491560e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.475360e-08 TO=2.491560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.475360e-08 TO=2.491560e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.540160e-08 TO=2.556360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.540160e-08 TO=2.556360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.540160e-08 TO=2.556360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.540160e-08 TO=2.556360e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.540160e-08 TO=2.556360e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.604960e-08 TO=2.621160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.604960e-08 TO=2.621160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.604960e-08 TO=2.621160e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.604960e-08 TO=2.621160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.604960e-08 TO=2.621160e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.669760e-08 TO=2.685960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.669760e-08 TO=2.685960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.669760e-08 TO=2.685960e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.669760e-08 TO=2.685960e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.669760e-08 TO=2.685960e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=648.0 failures=$&nf"
destroy all
alterparam per=6.4700e-10
reset
tran 1p 2.717400e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.717400e-09 TO=2.879150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.717400e-09 TO=2.879150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.717400e-09 TO=2.879150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.717400e-09 TO=2.879150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.717400e-09 TO=2.879150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.364400e-09 TO=3.526150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.364400e-09 TO=3.526150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.364400e-09 TO=3.526150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.364400e-09 TO=3.526150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.364400e-09 TO=3.526150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.011400e-09 TO=4.173150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.011400e-09 TO=4.173150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.011400e-09 TO=4.173150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.011400e-09 TO=4.173150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.011400e-09 TO=4.173150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.658400e-09 TO=4.820150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.658400e-09 TO=4.820150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.658400e-09 TO=4.820150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.658400e-09 TO=4.820150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.658400e-09 TO=4.820150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.305400e-09 TO=5.467150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.305400e-09 TO=5.467150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.305400e-09 TO=5.467150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.305400e-09 TO=5.467150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.305400e-09 TO=5.467150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.952400e-09 TO=6.114150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.952400e-09 TO=6.114150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.952400e-09 TO=6.114150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.952400e-09 TO=6.114150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.952400e-09 TO=6.114150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.599400e-09 TO=6.761150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.599400e-09 TO=6.761150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.599400e-09 TO=6.761150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.599400e-09 TO=6.761150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.599400e-09 TO=6.761150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.246400e-09 TO=7.408150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.246400e-09 TO=7.408150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.246400e-09 TO=7.408150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.246400e-09 TO=7.408150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.246400e-09 TO=7.408150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.893400e-09 TO=8.055150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.893400e-09 TO=8.055150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.893400e-09 TO=8.055150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.893400e-09 TO=8.055150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.893400e-09 TO=8.055150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.540400e-09 TO=8.702150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.540400e-09 TO=8.702150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.540400e-09 TO=8.702150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.540400e-09 TO=8.702150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.540400e-09 TO=8.702150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.187400e-09 TO=9.349150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.187400e-09 TO=9.349150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.187400e-09 TO=9.349150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.187400e-09 TO=9.349150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.187400e-09 TO=9.349150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.834400e-09 TO=9.996150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.834400e-09 TO=9.996150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.834400e-09 TO=9.996150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.834400e-09 TO=9.996150e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.834400e-09 TO=9.996150e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.048140e-08 TO=1.064315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.048140e-08 TO=1.064315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.048140e-08 TO=1.064315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.048140e-08 TO=1.064315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.048140e-08 TO=1.064315e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.112840e-08 TO=1.129015e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.112840e-08 TO=1.129015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.112840e-08 TO=1.129015e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.112840e-08 TO=1.129015e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.112840e-08 TO=1.129015e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.177540e-08 TO=1.193715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.177540e-08 TO=1.193715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.177540e-08 TO=1.193715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.177540e-08 TO=1.193715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.177540e-08 TO=1.193715e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.242240e-08 TO=1.258415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.242240e-08 TO=1.258415e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.242240e-08 TO=1.258415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.242240e-08 TO=1.258415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.242240e-08 TO=1.258415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.306940e-08 TO=1.323115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.306940e-08 TO=1.323115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.306940e-08 TO=1.323115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.306940e-08 TO=1.323115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.306940e-08 TO=1.323115e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.371640e-08 TO=1.387815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.371640e-08 TO=1.387815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.371640e-08 TO=1.387815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.371640e-08 TO=1.387815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.371640e-08 TO=1.387815e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.436340e-08 TO=1.452515e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.436340e-08 TO=1.452515e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.436340e-08 TO=1.452515e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.436340e-08 TO=1.452515e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.436340e-08 TO=1.452515e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.501040e-08 TO=1.517215e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.501040e-08 TO=1.517215e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.501040e-08 TO=1.517215e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.501040e-08 TO=1.517215e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.501040e-08 TO=1.517215e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.565740e-08 TO=1.581915e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.565740e-08 TO=1.581915e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.565740e-08 TO=1.581915e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.565740e-08 TO=1.581915e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.565740e-08 TO=1.581915e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.630440e-08 TO=1.646615e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.630440e-08 TO=1.646615e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.630440e-08 TO=1.646615e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.630440e-08 TO=1.646615e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.630440e-08 TO=1.646615e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.695140e-08 TO=1.711315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.695140e-08 TO=1.711315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.695140e-08 TO=1.711315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.695140e-08 TO=1.711315e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.695140e-08 TO=1.711315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.759840e-08 TO=1.776015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.759840e-08 TO=1.776015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.759840e-08 TO=1.776015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.759840e-08 TO=1.776015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.759840e-08 TO=1.776015e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.824540e-08 TO=1.840715e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.824540e-08 TO=1.840715e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.824540e-08 TO=1.840715e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.824540e-08 TO=1.840715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.824540e-08 TO=1.840715e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.889240e-08 TO=1.905415e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.889240e-08 TO=1.905415e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.889240e-08 TO=1.905415e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.889240e-08 TO=1.905415e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.889240e-08 TO=1.905415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.953940e-08 TO=1.970115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.953940e-08 TO=1.970115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.953940e-08 TO=1.970115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.953940e-08 TO=1.970115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.953940e-08 TO=1.970115e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.018640e-08 TO=2.034815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.018640e-08 TO=2.034815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.018640e-08 TO=2.034815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.018640e-08 TO=2.034815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.018640e-08 TO=2.034815e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.083340e-08 TO=2.099515e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.083340e-08 TO=2.099515e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.083340e-08 TO=2.099515e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.083340e-08 TO=2.099515e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.083340e-08 TO=2.099515e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.148040e-08 TO=2.164215e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.148040e-08 TO=2.164215e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.148040e-08 TO=2.164215e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.148040e-08 TO=2.164215e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.148040e-08 TO=2.164215e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.212740e-08 TO=2.228915e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.212740e-08 TO=2.228915e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.212740e-08 TO=2.228915e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.212740e-08 TO=2.228915e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.212740e-08 TO=2.228915e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.277440e-08 TO=2.293615e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.277440e-08 TO=2.293615e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.277440e-08 TO=2.293615e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.277440e-08 TO=2.293615e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.277440e-08 TO=2.293615e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.342140e-08 TO=2.358315e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.342140e-08 TO=2.358315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.342140e-08 TO=2.358315e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.342140e-08 TO=2.358315e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.342140e-08 TO=2.358315e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.406840e-08 TO=2.423015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.406840e-08 TO=2.423015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.406840e-08 TO=2.423015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.406840e-08 TO=2.423015e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.406840e-08 TO=2.423015e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.471540e-08 TO=2.487715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.471540e-08 TO=2.487715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.471540e-08 TO=2.487715e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.471540e-08 TO=2.487715e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.471540e-08 TO=2.487715e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.536240e-08 TO=2.552415e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.536240e-08 TO=2.552415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.536240e-08 TO=2.552415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.536240e-08 TO=2.552415e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.536240e-08 TO=2.552415e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.600940e-08 TO=2.617115e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.600940e-08 TO=2.617115e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.600940e-08 TO=2.617115e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.600940e-08 TO=2.617115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.600940e-08 TO=2.617115e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.665640e-08 TO=2.681815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.665640e-08 TO=2.681815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.665640e-08 TO=2.681815e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.665640e-08 TO=2.681815e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.665640e-08 TO=2.681815e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=647.0 failures=$&nf"
destroy all
alterparam per=6.4600e-10
reset
tran 1p 2.713200e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.713200e-09 TO=2.874700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.713200e-09 TO=2.874700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.713200e-09 TO=2.874700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.713200e-09 TO=2.874700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.713200e-09 TO=2.874700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.359200e-09 TO=3.520700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.359200e-09 TO=3.520700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.359200e-09 TO=3.520700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.359200e-09 TO=3.520700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.359200e-09 TO=3.520700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.005200e-09 TO=4.166700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.005200e-09 TO=4.166700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.005200e-09 TO=4.166700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.005200e-09 TO=4.166700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.005200e-09 TO=4.166700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.651200e-09 TO=4.812700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.651200e-09 TO=4.812700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.651200e-09 TO=4.812700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.651200e-09 TO=4.812700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.651200e-09 TO=4.812700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.297200e-09 TO=5.458700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.297200e-09 TO=5.458700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.297200e-09 TO=5.458700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.297200e-09 TO=5.458700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.297200e-09 TO=5.458700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.943200e-09 TO=6.104700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.943200e-09 TO=6.104700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.943200e-09 TO=6.104700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.943200e-09 TO=6.104700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.943200e-09 TO=6.104700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.589200e-09 TO=6.750700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.589200e-09 TO=6.750700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.589200e-09 TO=6.750700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.589200e-09 TO=6.750700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.589200e-09 TO=6.750700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.235200e-09 TO=7.396700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.235200e-09 TO=7.396700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.235200e-09 TO=7.396700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.235200e-09 TO=7.396700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.235200e-09 TO=7.396700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.881200e-09 TO=8.042700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.881200e-09 TO=8.042700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.881200e-09 TO=8.042700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.881200e-09 TO=8.042700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.881200e-09 TO=8.042700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.527200e-09 TO=8.688700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.527200e-09 TO=8.688700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.527200e-09 TO=8.688700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.527200e-09 TO=8.688700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.527200e-09 TO=8.688700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.173200e-09 TO=9.334700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.173200e-09 TO=9.334700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.173200e-09 TO=9.334700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.173200e-09 TO=9.334700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.173200e-09 TO=9.334700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.819200e-09 TO=9.980700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.819200e-09 TO=9.980700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.819200e-09 TO=9.980700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.819200e-09 TO=9.980700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.819200e-09 TO=9.980700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.046520e-08 TO=1.062670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.046520e-08 TO=1.062670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.046520e-08 TO=1.062670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.046520e-08 TO=1.062670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.046520e-08 TO=1.062670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.111120e-08 TO=1.127270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.111120e-08 TO=1.127270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.111120e-08 TO=1.127270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.111120e-08 TO=1.127270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.111120e-08 TO=1.127270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.175720e-08 TO=1.191870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.175720e-08 TO=1.191870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.175720e-08 TO=1.191870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.175720e-08 TO=1.191870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.175720e-08 TO=1.191870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.240320e-08 TO=1.256470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.240320e-08 TO=1.256470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.240320e-08 TO=1.256470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.240320e-08 TO=1.256470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.240320e-08 TO=1.256470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.304920e-08 TO=1.321070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.304920e-08 TO=1.321070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.304920e-08 TO=1.321070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.304920e-08 TO=1.321070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.304920e-08 TO=1.321070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.369520e-08 TO=1.385670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.369520e-08 TO=1.385670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.369520e-08 TO=1.385670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.369520e-08 TO=1.385670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.369520e-08 TO=1.385670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.434120e-08 TO=1.450270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.434120e-08 TO=1.450270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.434120e-08 TO=1.450270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.434120e-08 TO=1.450270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.434120e-08 TO=1.450270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.498720e-08 TO=1.514870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.498720e-08 TO=1.514870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.498720e-08 TO=1.514870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.498720e-08 TO=1.514870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.498720e-08 TO=1.514870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.563320e-08 TO=1.579470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.563320e-08 TO=1.579470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.563320e-08 TO=1.579470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.563320e-08 TO=1.579470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.563320e-08 TO=1.579470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.627920e-08 TO=1.644070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.627920e-08 TO=1.644070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.627920e-08 TO=1.644070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.627920e-08 TO=1.644070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.627920e-08 TO=1.644070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.692520e-08 TO=1.708670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.692520e-08 TO=1.708670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.692520e-08 TO=1.708670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.692520e-08 TO=1.708670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.692520e-08 TO=1.708670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.757120e-08 TO=1.773270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.757120e-08 TO=1.773270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.757120e-08 TO=1.773270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.757120e-08 TO=1.773270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.757120e-08 TO=1.773270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.821720e-08 TO=1.837870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.821720e-08 TO=1.837870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.821720e-08 TO=1.837870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.821720e-08 TO=1.837870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.821720e-08 TO=1.837870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.886320e-08 TO=1.902470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.886320e-08 TO=1.902470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.886320e-08 TO=1.902470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.886320e-08 TO=1.902470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.886320e-08 TO=1.902470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.950920e-08 TO=1.967070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.950920e-08 TO=1.967070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.950920e-08 TO=1.967070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.950920e-08 TO=1.967070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.950920e-08 TO=1.967070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.015520e-08 TO=2.031670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.015520e-08 TO=2.031670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.015520e-08 TO=2.031670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.015520e-08 TO=2.031670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.015520e-08 TO=2.031670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.080120e-08 TO=2.096270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.080120e-08 TO=2.096270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.080120e-08 TO=2.096270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.080120e-08 TO=2.096270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.080120e-08 TO=2.096270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.144720e-08 TO=2.160870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.144720e-08 TO=2.160870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.144720e-08 TO=2.160870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.144720e-08 TO=2.160870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.144720e-08 TO=2.160870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.209320e-08 TO=2.225470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.209320e-08 TO=2.225470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.209320e-08 TO=2.225470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.209320e-08 TO=2.225470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.209320e-08 TO=2.225470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.273920e-08 TO=2.290070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.273920e-08 TO=2.290070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.273920e-08 TO=2.290070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.273920e-08 TO=2.290070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.273920e-08 TO=2.290070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.338520e-08 TO=2.354670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.338520e-08 TO=2.354670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.338520e-08 TO=2.354670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.338520e-08 TO=2.354670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.338520e-08 TO=2.354670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.403120e-08 TO=2.419270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.403120e-08 TO=2.419270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.403120e-08 TO=2.419270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.403120e-08 TO=2.419270e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.403120e-08 TO=2.419270e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.467720e-08 TO=2.483870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.467720e-08 TO=2.483870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.467720e-08 TO=2.483870e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.467720e-08 TO=2.483870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.467720e-08 TO=2.483870e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.532320e-08 TO=2.548470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.532320e-08 TO=2.548470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.532320e-08 TO=2.548470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.532320e-08 TO=2.548470e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.532320e-08 TO=2.548470e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.596920e-08 TO=2.613070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.596920e-08 TO=2.613070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.596920e-08 TO=2.613070e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.596920e-08 TO=2.613070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.596920e-08 TO=2.613070e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.661520e-08 TO=2.677670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.661520e-08 TO=2.677670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.661520e-08 TO=2.677670e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.661520e-08 TO=2.677670e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.661520e-08 TO=2.677670e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=646.0 failures=$&nf"
destroy all
alterparam per=6.4500e-10
reset
tran 1p 2.709000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.709000e-09 TO=2.870250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.709000e-09 TO=2.870250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.709000e-09 TO=2.870250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.709000e-09 TO=2.870250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.709000e-09 TO=2.870250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.354000e-09 TO=3.515250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.354000e-09 TO=3.515250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.354000e-09 TO=3.515250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.354000e-09 TO=3.515250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.354000e-09 TO=3.515250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.999000e-09 TO=4.160250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.999000e-09 TO=4.160250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.999000e-09 TO=4.160250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.999000e-09 TO=4.160250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.999000e-09 TO=4.160250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.644000e-09 TO=4.805250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.644000e-09 TO=4.805250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.644000e-09 TO=4.805250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.644000e-09 TO=4.805250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.644000e-09 TO=4.805250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.289000e-09 TO=5.450250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.289000e-09 TO=5.450250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.289000e-09 TO=5.450250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.289000e-09 TO=5.450250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.289000e-09 TO=5.450250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.934000e-09 TO=6.095250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.934000e-09 TO=6.095250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.934000e-09 TO=6.095250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.934000e-09 TO=6.095250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.934000e-09 TO=6.095250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.579000e-09 TO=6.740250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.579000e-09 TO=6.740250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.579000e-09 TO=6.740250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.579000e-09 TO=6.740250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.579000e-09 TO=6.740250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.224000e-09 TO=7.385250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.224000e-09 TO=7.385250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.224000e-09 TO=7.385250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.224000e-09 TO=7.385250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.224000e-09 TO=7.385250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.869000e-09 TO=8.030250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.869000e-09 TO=8.030250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.869000e-09 TO=8.030250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.869000e-09 TO=8.030250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.869000e-09 TO=8.030250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.514000e-09 TO=8.675250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.514000e-09 TO=8.675250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.514000e-09 TO=8.675250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.514000e-09 TO=8.675250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.514000e-09 TO=8.675250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.159000e-09 TO=9.320250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.159000e-09 TO=9.320250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.159000e-09 TO=9.320250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.159000e-09 TO=9.320250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.159000e-09 TO=9.320250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.804000e-09 TO=9.965250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.804000e-09 TO=9.965250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.804000e-09 TO=9.965250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.804000e-09 TO=9.965250e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.804000e-09 TO=9.965250e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.044900e-08 TO=1.061025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.044900e-08 TO=1.061025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.044900e-08 TO=1.061025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.044900e-08 TO=1.061025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.044900e-08 TO=1.061025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.109400e-08 TO=1.125525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.109400e-08 TO=1.125525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.109400e-08 TO=1.125525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.109400e-08 TO=1.125525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.109400e-08 TO=1.125525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.173900e-08 TO=1.190025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.173900e-08 TO=1.190025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.173900e-08 TO=1.190025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.173900e-08 TO=1.190025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.173900e-08 TO=1.190025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.238400e-08 TO=1.254525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.238400e-08 TO=1.254525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.238400e-08 TO=1.254525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.238400e-08 TO=1.254525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.238400e-08 TO=1.254525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.302900e-08 TO=1.319025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.302900e-08 TO=1.319025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.302900e-08 TO=1.319025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.302900e-08 TO=1.319025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.302900e-08 TO=1.319025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.367400e-08 TO=1.383525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.367400e-08 TO=1.383525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.367400e-08 TO=1.383525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.367400e-08 TO=1.383525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.367400e-08 TO=1.383525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.431900e-08 TO=1.448025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.431900e-08 TO=1.448025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.431900e-08 TO=1.448025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.431900e-08 TO=1.448025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.431900e-08 TO=1.448025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.496400e-08 TO=1.512525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.496400e-08 TO=1.512525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.496400e-08 TO=1.512525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.496400e-08 TO=1.512525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.496400e-08 TO=1.512525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.560900e-08 TO=1.577025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.560900e-08 TO=1.577025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.560900e-08 TO=1.577025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.560900e-08 TO=1.577025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.560900e-08 TO=1.577025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.625400e-08 TO=1.641525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.625400e-08 TO=1.641525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.625400e-08 TO=1.641525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.625400e-08 TO=1.641525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.625400e-08 TO=1.641525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.689900e-08 TO=1.706025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.689900e-08 TO=1.706025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.689900e-08 TO=1.706025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.689900e-08 TO=1.706025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.689900e-08 TO=1.706025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.754400e-08 TO=1.770525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.754400e-08 TO=1.770525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.754400e-08 TO=1.770525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.754400e-08 TO=1.770525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.754400e-08 TO=1.770525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.818900e-08 TO=1.835025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.818900e-08 TO=1.835025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.818900e-08 TO=1.835025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.818900e-08 TO=1.835025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.818900e-08 TO=1.835025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.883400e-08 TO=1.899525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.883400e-08 TO=1.899525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.883400e-08 TO=1.899525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.883400e-08 TO=1.899525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.883400e-08 TO=1.899525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.947900e-08 TO=1.964025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.947900e-08 TO=1.964025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.947900e-08 TO=1.964025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.947900e-08 TO=1.964025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.947900e-08 TO=1.964025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.012400e-08 TO=2.028525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.012400e-08 TO=2.028525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.012400e-08 TO=2.028525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.012400e-08 TO=2.028525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.012400e-08 TO=2.028525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.076900e-08 TO=2.093025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.076900e-08 TO=2.093025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.076900e-08 TO=2.093025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.076900e-08 TO=2.093025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.076900e-08 TO=2.093025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.141400e-08 TO=2.157525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.141400e-08 TO=2.157525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.141400e-08 TO=2.157525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.141400e-08 TO=2.157525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.141400e-08 TO=2.157525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.205900e-08 TO=2.222025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.205900e-08 TO=2.222025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.205900e-08 TO=2.222025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.205900e-08 TO=2.222025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.205900e-08 TO=2.222025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.270400e-08 TO=2.286525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.270400e-08 TO=2.286525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.270400e-08 TO=2.286525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.270400e-08 TO=2.286525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.270400e-08 TO=2.286525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.334900e-08 TO=2.351025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.334900e-08 TO=2.351025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.334900e-08 TO=2.351025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.334900e-08 TO=2.351025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.334900e-08 TO=2.351025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.399400e-08 TO=2.415525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.399400e-08 TO=2.415525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.399400e-08 TO=2.415525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.399400e-08 TO=2.415525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.399400e-08 TO=2.415525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.463900e-08 TO=2.480025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.463900e-08 TO=2.480025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.463900e-08 TO=2.480025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.463900e-08 TO=2.480025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.463900e-08 TO=2.480025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.528400e-08 TO=2.544525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.528400e-08 TO=2.544525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.528400e-08 TO=2.544525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.528400e-08 TO=2.544525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.528400e-08 TO=2.544525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.592900e-08 TO=2.609025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.592900e-08 TO=2.609025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.592900e-08 TO=2.609025e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.592900e-08 TO=2.609025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.592900e-08 TO=2.609025e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.657400e-08 TO=2.673525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.657400e-08 TO=2.673525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.657400e-08 TO=2.673525e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.657400e-08 TO=2.673525e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.657400e-08 TO=2.673525e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=645.0 failures=$&nf"
destroy all
alterparam per=6.4400e-10
reset
tran 1p 2.704800e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.704800e-09 TO=2.865800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.704800e-09 TO=2.865800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.704800e-09 TO=2.865800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.704800e-09 TO=2.865800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.704800e-09 TO=2.865800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.348800e-09 TO=3.509800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.348800e-09 TO=3.509800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.348800e-09 TO=3.509800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.348800e-09 TO=3.509800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.348800e-09 TO=3.509800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.992800e-09 TO=4.153800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.992800e-09 TO=4.153800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.992800e-09 TO=4.153800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.992800e-09 TO=4.153800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.992800e-09 TO=4.153800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.636800e-09 TO=4.797800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.636800e-09 TO=4.797800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.636800e-09 TO=4.797800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.636800e-09 TO=4.797800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.636800e-09 TO=4.797800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.280800e-09 TO=5.441800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.280800e-09 TO=5.441800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.280800e-09 TO=5.441800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.280800e-09 TO=5.441800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.280800e-09 TO=5.441800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.924800e-09 TO=6.085800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.924800e-09 TO=6.085800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.924800e-09 TO=6.085800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.924800e-09 TO=6.085800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.924800e-09 TO=6.085800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.568800e-09 TO=6.729800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.568800e-09 TO=6.729800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.568800e-09 TO=6.729800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.568800e-09 TO=6.729800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.568800e-09 TO=6.729800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.212800e-09 TO=7.373800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.212800e-09 TO=7.373800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.212800e-09 TO=7.373800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.212800e-09 TO=7.373800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.212800e-09 TO=7.373800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.856800e-09 TO=8.017800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.856800e-09 TO=8.017800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.856800e-09 TO=8.017800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.856800e-09 TO=8.017800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.856800e-09 TO=8.017800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.500800e-09 TO=8.661800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.500800e-09 TO=8.661800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.500800e-09 TO=8.661800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.500800e-09 TO=8.661800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.500800e-09 TO=8.661800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.144800e-09 TO=9.305800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.144800e-09 TO=9.305800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.144800e-09 TO=9.305800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.144800e-09 TO=9.305800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.144800e-09 TO=9.305800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.788800e-09 TO=9.949800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.788800e-09 TO=9.949800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.788800e-09 TO=9.949800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.788800e-09 TO=9.949800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.788800e-09 TO=9.949800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.043280e-08 TO=1.059380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.043280e-08 TO=1.059380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.043280e-08 TO=1.059380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.043280e-08 TO=1.059380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.043280e-08 TO=1.059380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.107680e-08 TO=1.123780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.107680e-08 TO=1.123780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.107680e-08 TO=1.123780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.107680e-08 TO=1.123780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.107680e-08 TO=1.123780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.172080e-08 TO=1.188180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.172080e-08 TO=1.188180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.172080e-08 TO=1.188180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.172080e-08 TO=1.188180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.172080e-08 TO=1.188180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.236480e-08 TO=1.252580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.236480e-08 TO=1.252580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.236480e-08 TO=1.252580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.236480e-08 TO=1.252580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.236480e-08 TO=1.252580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.300880e-08 TO=1.316980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.300880e-08 TO=1.316980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.300880e-08 TO=1.316980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.300880e-08 TO=1.316980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.300880e-08 TO=1.316980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.365280e-08 TO=1.381380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.365280e-08 TO=1.381380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.365280e-08 TO=1.381380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.365280e-08 TO=1.381380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.365280e-08 TO=1.381380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.429680e-08 TO=1.445780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.429680e-08 TO=1.445780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.429680e-08 TO=1.445780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.429680e-08 TO=1.445780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.429680e-08 TO=1.445780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.494080e-08 TO=1.510180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.494080e-08 TO=1.510180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.494080e-08 TO=1.510180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.494080e-08 TO=1.510180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.494080e-08 TO=1.510180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.558480e-08 TO=1.574580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.558480e-08 TO=1.574580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.558480e-08 TO=1.574580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.558480e-08 TO=1.574580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.558480e-08 TO=1.574580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.622880e-08 TO=1.638980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.622880e-08 TO=1.638980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.622880e-08 TO=1.638980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.622880e-08 TO=1.638980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.622880e-08 TO=1.638980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.687280e-08 TO=1.703380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.687280e-08 TO=1.703380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.687280e-08 TO=1.703380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.687280e-08 TO=1.703380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.687280e-08 TO=1.703380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.751680e-08 TO=1.767780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.751680e-08 TO=1.767780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.751680e-08 TO=1.767780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.751680e-08 TO=1.767780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.751680e-08 TO=1.767780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.816080e-08 TO=1.832180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.816080e-08 TO=1.832180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.816080e-08 TO=1.832180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.816080e-08 TO=1.832180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.816080e-08 TO=1.832180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.880480e-08 TO=1.896580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.880480e-08 TO=1.896580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.880480e-08 TO=1.896580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.880480e-08 TO=1.896580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.880480e-08 TO=1.896580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.944880e-08 TO=1.960980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.944880e-08 TO=1.960980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.944880e-08 TO=1.960980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.944880e-08 TO=1.960980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.944880e-08 TO=1.960980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.009280e-08 TO=2.025380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.009280e-08 TO=2.025380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.009280e-08 TO=2.025380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.009280e-08 TO=2.025380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.009280e-08 TO=2.025380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.073680e-08 TO=2.089780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.073680e-08 TO=2.089780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.073680e-08 TO=2.089780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.073680e-08 TO=2.089780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.073680e-08 TO=2.089780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.138080e-08 TO=2.154180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.138080e-08 TO=2.154180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.138080e-08 TO=2.154180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.138080e-08 TO=2.154180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.138080e-08 TO=2.154180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.202480e-08 TO=2.218580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.202480e-08 TO=2.218580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.202480e-08 TO=2.218580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.202480e-08 TO=2.218580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.202480e-08 TO=2.218580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.266880e-08 TO=2.282980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.266880e-08 TO=2.282980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.266880e-08 TO=2.282980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.266880e-08 TO=2.282980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.266880e-08 TO=2.282980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.331280e-08 TO=2.347380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.331280e-08 TO=2.347380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.331280e-08 TO=2.347380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.331280e-08 TO=2.347380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.331280e-08 TO=2.347380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.395680e-08 TO=2.411780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.395680e-08 TO=2.411780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.395680e-08 TO=2.411780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.395680e-08 TO=2.411780e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.395680e-08 TO=2.411780e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.460080e-08 TO=2.476180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.460080e-08 TO=2.476180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.460080e-08 TO=2.476180e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.460080e-08 TO=2.476180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.460080e-08 TO=2.476180e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.524480e-08 TO=2.540580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.524480e-08 TO=2.540580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.524480e-08 TO=2.540580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.524480e-08 TO=2.540580e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.524480e-08 TO=2.540580e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.588880e-08 TO=2.604980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.588880e-08 TO=2.604980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.588880e-08 TO=2.604980e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.588880e-08 TO=2.604980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.588880e-08 TO=2.604980e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.653280e-08 TO=2.669380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.653280e-08 TO=2.669380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.653280e-08 TO=2.669380e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.653280e-08 TO=2.669380e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.653280e-08 TO=2.669380e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=644.0 failures=$&nf"
destroy all
alterparam per=6.4300e-10
reset
tran 1p 2.700600e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.700600e-09 TO=2.861350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.700600e-09 TO=2.861350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.700600e-09 TO=2.861350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.700600e-09 TO=2.861350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.700600e-09 TO=2.861350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.343600e-09 TO=3.504350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.343600e-09 TO=3.504350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.343600e-09 TO=3.504350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.343600e-09 TO=3.504350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.343600e-09 TO=3.504350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.986600e-09 TO=4.147350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.986600e-09 TO=4.147350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.986600e-09 TO=4.147350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.986600e-09 TO=4.147350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.986600e-09 TO=4.147350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.629600e-09 TO=4.790350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.629600e-09 TO=4.790350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.629600e-09 TO=4.790350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.629600e-09 TO=4.790350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.629600e-09 TO=4.790350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.272600e-09 TO=5.433350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.272600e-09 TO=5.433350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.272600e-09 TO=5.433350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.272600e-09 TO=5.433350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.272600e-09 TO=5.433350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.915600e-09 TO=6.076350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.915600e-09 TO=6.076350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.915600e-09 TO=6.076350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.915600e-09 TO=6.076350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.915600e-09 TO=6.076350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.558600e-09 TO=6.719350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.558600e-09 TO=6.719350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.558600e-09 TO=6.719350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.558600e-09 TO=6.719350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.558600e-09 TO=6.719350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.201600e-09 TO=7.362350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.201600e-09 TO=7.362350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.201600e-09 TO=7.362350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.201600e-09 TO=7.362350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.201600e-09 TO=7.362350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.844600e-09 TO=8.005350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.844600e-09 TO=8.005350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.844600e-09 TO=8.005350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.844600e-09 TO=8.005350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.844600e-09 TO=8.005350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.487600e-09 TO=8.648350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.487600e-09 TO=8.648350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.487600e-09 TO=8.648350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.487600e-09 TO=8.648350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.487600e-09 TO=8.648350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.130600e-09 TO=9.291350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.130600e-09 TO=9.291350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.130600e-09 TO=9.291350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.130600e-09 TO=9.291350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.130600e-09 TO=9.291350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.773600e-09 TO=9.934350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.773600e-09 TO=9.934350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.773600e-09 TO=9.934350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.773600e-09 TO=9.934350e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.773600e-09 TO=9.934350e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.041660e-08 TO=1.057735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.041660e-08 TO=1.057735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.041660e-08 TO=1.057735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.041660e-08 TO=1.057735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.041660e-08 TO=1.057735e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.105960e-08 TO=1.122035e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.105960e-08 TO=1.122035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.105960e-08 TO=1.122035e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.105960e-08 TO=1.122035e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.105960e-08 TO=1.122035e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.170260e-08 TO=1.186335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.170260e-08 TO=1.186335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.170260e-08 TO=1.186335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.170260e-08 TO=1.186335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.170260e-08 TO=1.186335e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.234560e-08 TO=1.250635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.234560e-08 TO=1.250635e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.234560e-08 TO=1.250635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.234560e-08 TO=1.250635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.234560e-08 TO=1.250635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.298860e-08 TO=1.314935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.298860e-08 TO=1.314935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.298860e-08 TO=1.314935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.298860e-08 TO=1.314935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.298860e-08 TO=1.314935e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.363160e-08 TO=1.379235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.363160e-08 TO=1.379235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.363160e-08 TO=1.379235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.363160e-08 TO=1.379235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.363160e-08 TO=1.379235e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.427460e-08 TO=1.443535e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.427460e-08 TO=1.443535e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.427460e-08 TO=1.443535e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.427460e-08 TO=1.443535e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.427460e-08 TO=1.443535e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.491760e-08 TO=1.507835e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.491760e-08 TO=1.507835e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.491760e-08 TO=1.507835e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.491760e-08 TO=1.507835e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.491760e-08 TO=1.507835e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.556060e-08 TO=1.572135e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.556060e-08 TO=1.572135e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.556060e-08 TO=1.572135e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.556060e-08 TO=1.572135e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.556060e-08 TO=1.572135e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.620360e-08 TO=1.636435e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.620360e-08 TO=1.636435e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.620360e-08 TO=1.636435e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.620360e-08 TO=1.636435e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.620360e-08 TO=1.636435e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.684660e-08 TO=1.700735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.684660e-08 TO=1.700735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.684660e-08 TO=1.700735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.684660e-08 TO=1.700735e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.684660e-08 TO=1.700735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.748960e-08 TO=1.765035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.748960e-08 TO=1.765035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.748960e-08 TO=1.765035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.748960e-08 TO=1.765035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.748960e-08 TO=1.765035e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.813260e-08 TO=1.829335e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.813260e-08 TO=1.829335e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.813260e-08 TO=1.829335e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.813260e-08 TO=1.829335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.813260e-08 TO=1.829335e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.877560e-08 TO=1.893635e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.877560e-08 TO=1.893635e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.877560e-08 TO=1.893635e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.877560e-08 TO=1.893635e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.877560e-08 TO=1.893635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.941860e-08 TO=1.957935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.941860e-08 TO=1.957935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.941860e-08 TO=1.957935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.941860e-08 TO=1.957935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.941860e-08 TO=1.957935e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.006160e-08 TO=2.022235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.006160e-08 TO=2.022235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.006160e-08 TO=2.022235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.006160e-08 TO=2.022235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.006160e-08 TO=2.022235e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.070460e-08 TO=2.086535e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.070460e-08 TO=2.086535e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.070460e-08 TO=2.086535e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.070460e-08 TO=2.086535e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.070460e-08 TO=2.086535e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.134760e-08 TO=2.150835e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.134760e-08 TO=2.150835e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.134760e-08 TO=2.150835e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.134760e-08 TO=2.150835e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.134760e-08 TO=2.150835e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.199060e-08 TO=2.215135e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.199060e-08 TO=2.215135e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.199060e-08 TO=2.215135e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.199060e-08 TO=2.215135e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.199060e-08 TO=2.215135e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.263360e-08 TO=2.279435e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.263360e-08 TO=2.279435e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.263360e-08 TO=2.279435e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.263360e-08 TO=2.279435e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.263360e-08 TO=2.279435e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.327660e-08 TO=2.343735e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.327660e-08 TO=2.343735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.327660e-08 TO=2.343735e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.327660e-08 TO=2.343735e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.327660e-08 TO=2.343735e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.391960e-08 TO=2.408035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.391960e-08 TO=2.408035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.391960e-08 TO=2.408035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.391960e-08 TO=2.408035e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.391960e-08 TO=2.408035e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.456260e-08 TO=2.472335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.456260e-08 TO=2.472335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.456260e-08 TO=2.472335e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.456260e-08 TO=2.472335e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.456260e-08 TO=2.472335e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.520560e-08 TO=2.536635e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.520560e-08 TO=2.536635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.520560e-08 TO=2.536635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.520560e-08 TO=2.536635e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.520560e-08 TO=2.536635e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.584860e-08 TO=2.600935e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.584860e-08 TO=2.600935e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.584860e-08 TO=2.600935e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.584860e-08 TO=2.600935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.584860e-08 TO=2.600935e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.649160e-08 TO=2.665235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.649160e-08 TO=2.665235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.649160e-08 TO=2.665235e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.649160e-08 TO=2.665235e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.649160e-08 TO=2.665235e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=643.0 failures=$&nf"
destroy all
alterparam per=6.4200e-10
reset
tran 1p 2.696400e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.696400e-09 TO=2.856900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.696400e-09 TO=2.856900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.696400e-09 TO=2.856900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.696400e-09 TO=2.856900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.696400e-09 TO=2.856900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.338400e-09 TO=3.498900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.338400e-09 TO=3.498900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.338400e-09 TO=3.498900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.338400e-09 TO=3.498900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.338400e-09 TO=3.498900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.980400e-09 TO=4.140900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.980400e-09 TO=4.140900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.980400e-09 TO=4.140900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.980400e-09 TO=4.140900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.980400e-09 TO=4.140900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.622400e-09 TO=4.782900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.622400e-09 TO=4.782900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.622400e-09 TO=4.782900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.622400e-09 TO=4.782900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.622400e-09 TO=4.782900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.264400e-09 TO=5.424900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.264400e-09 TO=5.424900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.264400e-09 TO=5.424900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.264400e-09 TO=5.424900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.264400e-09 TO=5.424900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.906400e-09 TO=6.066900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.906400e-09 TO=6.066900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.906400e-09 TO=6.066900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.906400e-09 TO=6.066900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.906400e-09 TO=6.066900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.548400e-09 TO=6.708900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.548400e-09 TO=6.708900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.548400e-09 TO=6.708900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.548400e-09 TO=6.708900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.548400e-09 TO=6.708900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.190400e-09 TO=7.350900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.190400e-09 TO=7.350900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.190400e-09 TO=7.350900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.190400e-09 TO=7.350900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.190400e-09 TO=7.350900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.832400e-09 TO=7.992900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.832400e-09 TO=7.992900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.832400e-09 TO=7.992900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.832400e-09 TO=7.992900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.832400e-09 TO=7.992900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.474400e-09 TO=8.634900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.474400e-09 TO=8.634900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.474400e-09 TO=8.634900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.474400e-09 TO=8.634900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.474400e-09 TO=8.634900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.116400e-09 TO=9.276900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.116400e-09 TO=9.276900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.116400e-09 TO=9.276900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.116400e-09 TO=9.276900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.116400e-09 TO=9.276900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.758400e-09 TO=9.918900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.758400e-09 TO=9.918900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.758400e-09 TO=9.918900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.758400e-09 TO=9.918900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.758400e-09 TO=9.918900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.040040e-08 TO=1.056090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.040040e-08 TO=1.056090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.040040e-08 TO=1.056090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.040040e-08 TO=1.056090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.040040e-08 TO=1.056090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.104240e-08 TO=1.120290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.104240e-08 TO=1.120290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.104240e-08 TO=1.120290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.104240e-08 TO=1.120290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.104240e-08 TO=1.120290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.168440e-08 TO=1.184490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.168440e-08 TO=1.184490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.168440e-08 TO=1.184490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.168440e-08 TO=1.184490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.168440e-08 TO=1.184490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.232640e-08 TO=1.248690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.232640e-08 TO=1.248690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.232640e-08 TO=1.248690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.232640e-08 TO=1.248690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.232640e-08 TO=1.248690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.296840e-08 TO=1.312890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.296840e-08 TO=1.312890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.296840e-08 TO=1.312890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.296840e-08 TO=1.312890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.296840e-08 TO=1.312890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.361040e-08 TO=1.377090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.361040e-08 TO=1.377090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.361040e-08 TO=1.377090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.361040e-08 TO=1.377090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.361040e-08 TO=1.377090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.425240e-08 TO=1.441290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.425240e-08 TO=1.441290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.425240e-08 TO=1.441290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.425240e-08 TO=1.441290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.425240e-08 TO=1.441290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.489440e-08 TO=1.505490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.489440e-08 TO=1.505490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.489440e-08 TO=1.505490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.489440e-08 TO=1.505490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.489440e-08 TO=1.505490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.553640e-08 TO=1.569690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.553640e-08 TO=1.569690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.553640e-08 TO=1.569690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.553640e-08 TO=1.569690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.553640e-08 TO=1.569690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.617840e-08 TO=1.633890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.617840e-08 TO=1.633890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.617840e-08 TO=1.633890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.617840e-08 TO=1.633890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.617840e-08 TO=1.633890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.682040e-08 TO=1.698090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.682040e-08 TO=1.698090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.682040e-08 TO=1.698090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.682040e-08 TO=1.698090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.682040e-08 TO=1.698090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.746240e-08 TO=1.762290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.746240e-08 TO=1.762290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.746240e-08 TO=1.762290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.746240e-08 TO=1.762290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.746240e-08 TO=1.762290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.810440e-08 TO=1.826490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.810440e-08 TO=1.826490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.810440e-08 TO=1.826490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.810440e-08 TO=1.826490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.810440e-08 TO=1.826490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.874640e-08 TO=1.890690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.874640e-08 TO=1.890690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.874640e-08 TO=1.890690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.874640e-08 TO=1.890690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.874640e-08 TO=1.890690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.938840e-08 TO=1.954890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.938840e-08 TO=1.954890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.938840e-08 TO=1.954890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.938840e-08 TO=1.954890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.938840e-08 TO=1.954890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.003040e-08 TO=2.019090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.003040e-08 TO=2.019090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.003040e-08 TO=2.019090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.003040e-08 TO=2.019090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.003040e-08 TO=2.019090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.067240e-08 TO=2.083290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.067240e-08 TO=2.083290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.067240e-08 TO=2.083290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.067240e-08 TO=2.083290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.067240e-08 TO=2.083290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.131440e-08 TO=2.147490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.131440e-08 TO=2.147490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.131440e-08 TO=2.147490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.131440e-08 TO=2.147490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.131440e-08 TO=2.147490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.195640e-08 TO=2.211690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.195640e-08 TO=2.211690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.195640e-08 TO=2.211690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.195640e-08 TO=2.211690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.195640e-08 TO=2.211690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.259840e-08 TO=2.275890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.259840e-08 TO=2.275890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.259840e-08 TO=2.275890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.259840e-08 TO=2.275890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.259840e-08 TO=2.275890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.324040e-08 TO=2.340090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.324040e-08 TO=2.340090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.324040e-08 TO=2.340090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.324040e-08 TO=2.340090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.324040e-08 TO=2.340090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.388240e-08 TO=2.404290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.388240e-08 TO=2.404290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.388240e-08 TO=2.404290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.388240e-08 TO=2.404290e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.388240e-08 TO=2.404290e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.452440e-08 TO=2.468490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.452440e-08 TO=2.468490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.452440e-08 TO=2.468490e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.452440e-08 TO=2.468490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.452440e-08 TO=2.468490e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.516640e-08 TO=2.532690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.516640e-08 TO=2.532690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.516640e-08 TO=2.532690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.516640e-08 TO=2.532690e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.516640e-08 TO=2.532690e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.580840e-08 TO=2.596890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.580840e-08 TO=2.596890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.580840e-08 TO=2.596890e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.580840e-08 TO=2.596890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.580840e-08 TO=2.596890e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.645040e-08 TO=2.661090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.645040e-08 TO=2.661090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.645040e-08 TO=2.661090e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.645040e-08 TO=2.661090e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.645040e-08 TO=2.661090e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=642.0 failures=$&nf"
destroy all
alterparam per=6.4100e-10
reset
tran 1p 2.692200e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.692200e-09 TO=2.852450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.692200e-09 TO=2.852450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.692200e-09 TO=2.852450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.692200e-09 TO=2.852450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.692200e-09 TO=2.852450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.333200e-09 TO=3.493450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.333200e-09 TO=3.493450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.333200e-09 TO=3.493450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.333200e-09 TO=3.493450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.333200e-09 TO=3.493450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.974200e-09 TO=4.134450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.974200e-09 TO=4.134450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.974200e-09 TO=4.134450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.974200e-09 TO=4.134450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.974200e-09 TO=4.134450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.615200e-09 TO=4.775450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.615200e-09 TO=4.775450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.615200e-09 TO=4.775450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.615200e-09 TO=4.775450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.615200e-09 TO=4.775450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.256200e-09 TO=5.416450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.256200e-09 TO=5.416450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.256200e-09 TO=5.416450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.256200e-09 TO=5.416450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.256200e-09 TO=5.416450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.897200e-09 TO=6.057450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.897200e-09 TO=6.057450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.897200e-09 TO=6.057450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.897200e-09 TO=6.057450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.897200e-09 TO=6.057450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.538200e-09 TO=6.698450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.538200e-09 TO=6.698450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.538200e-09 TO=6.698450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.538200e-09 TO=6.698450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.538200e-09 TO=6.698450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.179200e-09 TO=7.339450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.179200e-09 TO=7.339450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.179200e-09 TO=7.339450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.179200e-09 TO=7.339450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.179200e-09 TO=7.339450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.820200e-09 TO=7.980450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.820200e-09 TO=7.980450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.820200e-09 TO=7.980450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.820200e-09 TO=7.980450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.820200e-09 TO=7.980450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.461200e-09 TO=8.621450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.461200e-09 TO=8.621450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.461200e-09 TO=8.621450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.461200e-09 TO=8.621450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.461200e-09 TO=8.621450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.102200e-09 TO=9.262450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.102200e-09 TO=9.262450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.102200e-09 TO=9.262450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.102200e-09 TO=9.262450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.102200e-09 TO=9.262450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.743200e-09 TO=9.903450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.743200e-09 TO=9.903450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.743200e-09 TO=9.903450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.743200e-09 TO=9.903450e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.743200e-09 TO=9.903450e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.038420e-08 TO=1.054445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.038420e-08 TO=1.054445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.038420e-08 TO=1.054445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.038420e-08 TO=1.054445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.038420e-08 TO=1.054445e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.102520e-08 TO=1.118545e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.102520e-08 TO=1.118545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.102520e-08 TO=1.118545e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.102520e-08 TO=1.118545e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.102520e-08 TO=1.118545e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.166620e-08 TO=1.182645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.166620e-08 TO=1.182645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.166620e-08 TO=1.182645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.166620e-08 TO=1.182645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.166620e-08 TO=1.182645e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.230720e-08 TO=1.246745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.230720e-08 TO=1.246745e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.230720e-08 TO=1.246745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.230720e-08 TO=1.246745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.230720e-08 TO=1.246745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.294820e-08 TO=1.310845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.294820e-08 TO=1.310845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.294820e-08 TO=1.310845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.294820e-08 TO=1.310845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.294820e-08 TO=1.310845e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.358920e-08 TO=1.374945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.358920e-08 TO=1.374945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.358920e-08 TO=1.374945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.358920e-08 TO=1.374945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.358920e-08 TO=1.374945e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.423020e-08 TO=1.439045e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.423020e-08 TO=1.439045e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.423020e-08 TO=1.439045e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.423020e-08 TO=1.439045e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.423020e-08 TO=1.439045e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.487120e-08 TO=1.503145e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.487120e-08 TO=1.503145e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.487120e-08 TO=1.503145e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.487120e-08 TO=1.503145e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.487120e-08 TO=1.503145e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.551220e-08 TO=1.567245e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.551220e-08 TO=1.567245e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.551220e-08 TO=1.567245e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.551220e-08 TO=1.567245e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.551220e-08 TO=1.567245e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.615320e-08 TO=1.631345e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.615320e-08 TO=1.631345e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.615320e-08 TO=1.631345e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.615320e-08 TO=1.631345e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.615320e-08 TO=1.631345e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.679420e-08 TO=1.695445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.679420e-08 TO=1.695445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.679420e-08 TO=1.695445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.679420e-08 TO=1.695445e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.679420e-08 TO=1.695445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.743520e-08 TO=1.759545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.743520e-08 TO=1.759545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.743520e-08 TO=1.759545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.743520e-08 TO=1.759545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.743520e-08 TO=1.759545e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.807620e-08 TO=1.823645e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.807620e-08 TO=1.823645e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.807620e-08 TO=1.823645e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.807620e-08 TO=1.823645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.807620e-08 TO=1.823645e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.871720e-08 TO=1.887745e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.871720e-08 TO=1.887745e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.871720e-08 TO=1.887745e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.871720e-08 TO=1.887745e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.871720e-08 TO=1.887745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.935820e-08 TO=1.951845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.935820e-08 TO=1.951845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.935820e-08 TO=1.951845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.935820e-08 TO=1.951845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.935820e-08 TO=1.951845e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.999920e-08 TO=2.015945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.999920e-08 TO=2.015945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.999920e-08 TO=2.015945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.999920e-08 TO=2.015945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.999920e-08 TO=2.015945e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.064020e-08 TO=2.080045e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.064020e-08 TO=2.080045e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.064020e-08 TO=2.080045e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.064020e-08 TO=2.080045e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.064020e-08 TO=2.080045e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.128120e-08 TO=2.144145e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.128120e-08 TO=2.144145e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.128120e-08 TO=2.144145e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.128120e-08 TO=2.144145e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.128120e-08 TO=2.144145e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.192220e-08 TO=2.208245e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.192220e-08 TO=2.208245e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.192220e-08 TO=2.208245e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.192220e-08 TO=2.208245e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.192220e-08 TO=2.208245e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.256320e-08 TO=2.272345e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.256320e-08 TO=2.272345e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.256320e-08 TO=2.272345e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.256320e-08 TO=2.272345e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.256320e-08 TO=2.272345e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.320420e-08 TO=2.336445e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.320420e-08 TO=2.336445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.320420e-08 TO=2.336445e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.320420e-08 TO=2.336445e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.320420e-08 TO=2.336445e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.384520e-08 TO=2.400545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.384520e-08 TO=2.400545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.384520e-08 TO=2.400545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.384520e-08 TO=2.400545e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.384520e-08 TO=2.400545e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.448620e-08 TO=2.464645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.448620e-08 TO=2.464645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.448620e-08 TO=2.464645e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.448620e-08 TO=2.464645e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.448620e-08 TO=2.464645e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.512720e-08 TO=2.528745e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.512720e-08 TO=2.528745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.512720e-08 TO=2.528745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.512720e-08 TO=2.528745e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.512720e-08 TO=2.528745e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.576820e-08 TO=2.592845e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.576820e-08 TO=2.592845e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.576820e-08 TO=2.592845e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.576820e-08 TO=2.592845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.576820e-08 TO=2.592845e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.640920e-08 TO=2.656945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.640920e-08 TO=2.656945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.640920e-08 TO=2.656945e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.640920e-08 TO=2.656945e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.640920e-08 TO=2.656945e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=641.0 failures=$&nf"
destroy all
.endc
.end
