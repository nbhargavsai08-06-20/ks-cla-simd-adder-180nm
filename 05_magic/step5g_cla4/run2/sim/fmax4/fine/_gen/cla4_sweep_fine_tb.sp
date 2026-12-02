* cla4_sweep_fine_tb.sp - Step 4F operational period sweep (post-layout), 4 periods, 940-910 ps (Bhargav 2025102032)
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

.param per=9.4000e-10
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
.tran 1p 39.4800n
.control
alterparam per=9.4000e-10
reset
tran 1p 3.948000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.948000e-09 TO=4.183000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.948000e-09 TO=4.183000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.948000e-09 TO=4.183000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.948000e-09 TO=4.183000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.948000e-09 TO=4.183000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.888000e-09 TO=5.123000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.888000e-09 TO=5.123000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.888000e-09 TO=5.123000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.888000e-09 TO=5.123000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.888000e-09 TO=5.123000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.828000e-09 TO=6.063000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.828000e-09 TO=6.063000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.828000e-09 TO=6.063000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.828000e-09 TO=6.063000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.828000e-09 TO=6.063000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.768000e-09 TO=7.003000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.768000e-09 TO=7.003000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.768000e-09 TO=7.003000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.768000e-09 TO=7.003000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.768000e-09 TO=7.003000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.708000e-09 TO=7.943000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.708000e-09 TO=7.943000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.708000e-09 TO=7.943000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.708000e-09 TO=7.943000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.708000e-09 TO=7.943000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.648000e-09 TO=8.883000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.648000e-09 TO=8.883000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.648000e-09 TO=8.883000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.648000e-09 TO=8.883000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.648000e-09 TO=8.883000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.588000e-09 TO=9.823000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.588000e-09 TO=9.823000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.588000e-09 TO=9.823000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.588000e-09 TO=9.823000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.588000e-09 TO=9.823000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.052800e-08 TO=1.076300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.052800e-08 TO=1.076300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.052800e-08 TO=1.076300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.052800e-08 TO=1.076300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.052800e-08 TO=1.076300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.146800e-08 TO=1.170300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.146800e-08 TO=1.170300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.146800e-08 TO=1.170300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.146800e-08 TO=1.170300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.146800e-08 TO=1.170300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.240800e-08 TO=1.264300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.240800e-08 TO=1.264300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.240800e-08 TO=1.264300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.240800e-08 TO=1.264300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.240800e-08 TO=1.264300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.334800e-08 TO=1.358300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.334800e-08 TO=1.358300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.334800e-08 TO=1.358300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.334800e-08 TO=1.358300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.334800e-08 TO=1.358300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.428800e-08 TO=1.452300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.428800e-08 TO=1.452300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.428800e-08 TO=1.452300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.428800e-08 TO=1.452300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.428800e-08 TO=1.452300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.522800e-08 TO=1.546300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.522800e-08 TO=1.546300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.522800e-08 TO=1.546300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.522800e-08 TO=1.546300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.522800e-08 TO=1.546300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.616800e-08 TO=1.640300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.616800e-08 TO=1.640300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.616800e-08 TO=1.640300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.616800e-08 TO=1.640300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.616800e-08 TO=1.640300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.710800e-08 TO=1.734300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.710800e-08 TO=1.734300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.710800e-08 TO=1.734300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.710800e-08 TO=1.734300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.710800e-08 TO=1.734300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.804800e-08 TO=1.828300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.804800e-08 TO=1.828300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.804800e-08 TO=1.828300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.804800e-08 TO=1.828300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.804800e-08 TO=1.828300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.898800e-08 TO=1.922300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.898800e-08 TO=1.922300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.898800e-08 TO=1.922300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.898800e-08 TO=1.922300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.898800e-08 TO=1.922300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.992800e-08 TO=2.016300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.992800e-08 TO=2.016300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.992800e-08 TO=2.016300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.992800e-08 TO=2.016300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.992800e-08 TO=2.016300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.086800e-08 TO=2.110300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.086800e-08 TO=2.110300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.086800e-08 TO=2.110300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.086800e-08 TO=2.110300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.086800e-08 TO=2.110300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.180800e-08 TO=2.204300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.180800e-08 TO=2.204300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.180800e-08 TO=2.204300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.180800e-08 TO=2.204300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.180800e-08 TO=2.204300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.274800e-08 TO=2.298300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.274800e-08 TO=2.298300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.274800e-08 TO=2.298300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.274800e-08 TO=2.298300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.274800e-08 TO=2.298300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.368800e-08 TO=2.392300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.368800e-08 TO=2.392300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.368800e-08 TO=2.392300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.368800e-08 TO=2.392300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.368800e-08 TO=2.392300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.462800e-08 TO=2.486300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.462800e-08 TO=2.486300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.462800e-08 TO=2.486300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.462800e-08 TO=2.486300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.462800e-08 TO=2.486300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.556800e-08 TO=2.580300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.556800e-08 TO=2.580300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.556800e-08 TO=2.580300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.556800e-08 TO=2.580300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.556800e-08 TO=2.580300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.650800e-08 TO=2.674300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.650800e-08 TO=2.674300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.650800e-08 TO=2.674300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.650800e-08 TO=2.674300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.650800e-08 TO=2.674300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.744800e-08 TO=2.768300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.744800e-08 TO=2.768300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.744800e-08 TO=2.768300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.744800e-08 TO=2.768300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.744800e-08 TO=2.768300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.838800e-08 TO=2.862300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.838800e-08 TO=2.862300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.838800e-08 TO=2.862300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.838800e-08 TO=2.862300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.838800e-08 TO=2.862300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.932800e-08 TO=2.956300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.932800e-08 TO=2.956300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.932800e-08 TO=2.956300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.932800e-08 TO=2.956300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.932800e-08 TO=2.956300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.026800e-08 TO=3.050300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.026800e-08 TO=3.050300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.026800e-08 TO=3.050300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.026800e-08 TO=3.050300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.026800e-08 TO=3.050300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.120800e-08 TO=3.144300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.120800e-08 TO=3.144300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.120800e-08 TO=3.144300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.120800e-08 TO=3.144300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.120800e-08 TO=3.144300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.214800e-08 TO=3.238300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.214800e-08 TO=3.238300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.214800e-08 TO=3.238300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.214800e-08 TO=3.238300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.214800e-08 TO=3.238300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.308800e-08 TO=3.332300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.308800e-08 TO=3.332300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.308800e-08 TO=3.332300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.308800e-08 TO=3.332300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.308800e-08 TO=3.332300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.402800e-08 TO=3.426300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.402800e-08 TO=3.426300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.402800e-08 TO=3.426300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.402800e-08 TO=3.426300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.402800e-08 TO=3.426300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.496800e-08 TO=3.520300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.496800e-08 TO=3.520300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.496800e-08 TO=3.520300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.496800e-08 TO=3.520300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.496800e-08 TO=3.520300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.590800e-08 TO=3.614300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.590800e-08 TO=3.614300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.590800e-08 TO=3.614300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.590800e-08 TO=3.614300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.590800e-08 TO=3.614300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.684800e-08 TO=3.708300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.684800e-08 TO=3.708300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.684800e-08 TO=3.708300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.684800e-08 TO=3.708300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.684800e-08 TO=3.708300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.778800e-08 TO=3.802300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.778800e-08 TO=3.802300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.778800e-08 TO=3.802300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.778800e-08 TO=3.802300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.778800e-08 TO=3.802300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.872800e-08 TO=3.896300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.872800e-08 TO=3.896300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.872800e-08 TO=3.896300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.872800e-08 TO=3.896300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.872800e-08 TO=3.896300e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=940.0 failures=$&nf"
destroy all
alterparam per=9.3000e-10
reset
tran 1p 3.906000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.906000e-09 TO=4.138500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.906000e-09 TO=4.138500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.906000e-09 TO=4.138500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.906000e-09 TO=4.138500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.906000e-09 TO=4.138500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.836000e-09 TO=5.068500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.836000e-09 TO=5.068500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.836000e-09 TO=5.068500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.836000e-09 TO=5.068500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.836000e-09 TO=5.068500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.766000e-09 TO=5.998500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.766000e-09 TO=5.998500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.766000e-09 TO=5.998500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.766000e-09 TO=5.998500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.766000e-09 TO=5.998500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.696000e-09 TO=6.928500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.696000e-09 TO=6.928500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.696000e-09 TO=6.928500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.696000e-09 TO=6.928500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.696000e-09 TO=6.928500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.626000e-09 TO=7.858500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.626000e-09 TO=7.858500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.626000e-09 TO=7.858500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.626000e-09 TO=7.858500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.626000e-09 TO=7.858500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.556000e-09 TO=8.788500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.556000e-09 TO=8.788500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.556000e-09 TO=8.788500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.556000e-09 TO=8.788500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.556000e-09 TO=8.788500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.486000e-09 TO=9.718500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.486000e-09 TO=9.718500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.486000e-09 TO=9.718500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.486000e-09 TO=9.718500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.486000e-09 TO=9.718500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.041600e-08 TO=1.064850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.041600e-08 TO=1.064850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.041600e-08 TO=1.064850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.041600e-08 TO=1.064850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.041600e-08 TO=1.064850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.134600e-08 TO=1.157850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.134600e-08 TO=1.157850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.134600e-08 TO=1.157850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.134600e-08 TO=1.157850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.134600e-08 TO=1.157850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.227600e-08 TO=1.250850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.227600e-08 TO=1.250850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.227600e-08 TO=1.250850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.227600e-08 TO=1.250850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.227600e-08 TO=1.250850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.320600e-08 TO=1.343850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.320600e-08 TO=1.343850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.320600e-08 TO=1.343850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.320600e-08 TO=1.343850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.320600e-08 TO=1.343850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.413600e-08 TO=1.436850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.413600e-08 TO=1.436850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.413600e-08 TO=1.436850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.413600e-08 TO=1.436850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.413600e-08 TO=1.436850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.506600e-08 TO=1.529850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.506600e-08 TO=1.529850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.506600e-08 TO=1.529850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.506600e-08 TO=1.529850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.506600e-08 TO=1.529850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.599600e-08 TO=1.622850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.599600e-08 TO=1.622850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.599600e-08 TO=1.622850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.599600e-08 TO=1.622850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.599600e-08 TO=1.622850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.692600e-08 TO=1.715850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.692600e-08 TO=1.715850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.692600e-08 TO=1.715850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.692600e-08 TO=1.715850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.692600e-08 TO=1.715850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.785600e-08 TO=1.808850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.785600e-08 TO=1.808850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.785600e-08 TO=1.808850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.785600e-08 TO=1.808850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.785600e-08 TO=1.808850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.878600e-08 TO=1.901850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.878600e-08 TO=1.901850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.878600e-08 TO=1.901850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.878600e-08 TO=1.901850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.878600e-08 TO=1.901850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.971600e-08 TO=1.994850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.971600e-08 TO=1.994850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.971600e-08 TO=1.994850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.971600e-08 TO=1.994850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.971600e-08 TO=1.994850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.064600e-08 TO=2.087850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.064600e-08 TO=2.087850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.064600e-08 TO=2.087850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.064600e-08 TO=2.087850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.064600e-08 TO=2.087850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.157600e-08 TO=2.180850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.157600e-08 TO=2.180850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.157600e-08 TO=2.180850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.157600e-08 TO=2.180850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.157600e-08 TO=2.180850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.250600e-08 TO=2.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.250600e-08 TO=2.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.250600e-08 TO=2.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.250600e-08 TO=2.273850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.250600e-08 TO=2.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.343600e-08 TO=2.366850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.343600e-08 TO=2.366850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.343600e-08 TO=2.366850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.343600e-08 TO=2.366850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.343600e-08 TO=2.366850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.436600e-08 TO=2.459850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.436600e-08 TO=2.459850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.436600e-08 TO=2.459850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.436600e-08 TO=2.459850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.436600e-08 TO=2.459850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.529600e-08 TO=2.552850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.529600e-08 TO=2.552850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.529600e-08 TO=2.552850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.529600e-08 TO=2.552850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.529600e-08 TO=2.552850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.622600e-08 TO=2.645850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.622600e-08 TO=2.645850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.622600e-08 TO=2.645850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.622600e-08 TO=2.645850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.622600e-08 TO=2.645850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.715600e-08 TO=2.738850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.715600e-08 TO=2.738850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.715600e-08 TO=2.738850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.715600e-08 TO=2.738850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.715600e-08 TO=2.738850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.808600e-08 TO=2.831850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.808600e-08 TO=2.831850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.808600e-08 TO=2.831850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.808600e-08 TO=2.831850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.808600e-08 TO=2.831850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.901600e-08 TO=2.924850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.901600e-08 TO=2.924850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.901600e-08 TO=2.924850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.901600e-08 TO=2.924850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.901600e-08 TO=2.924850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.994600e-08 TO=3.017850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.994600e-08 TO=3.017850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.994600e-08 TO=3.017850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.994600e-08 TO=3.017850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.994600e-08 TO=3.017850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.087600e-08 TO=3.110850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.087600e-08 TO=3.110850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.087600e-08 TO=3.110850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.087600e-08 TO=3.110850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.087600e-08 TO=3.110850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.180600e-08 TO=3.203850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.180600e-08 TO=3.203850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.180600e-08 TO=3.203850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.180600e-08 TO=3.203850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.180600e-08 TO=3.203850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.273600e-08 TO=3.296850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.273600e-08 TO=3.296850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.273600e-08 TO=3.296850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.273600e-08 TO=3.296850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.273600e-08 TO=3.296850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.366600e-08 TO=3.389850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.366600e-08 TO=3.389850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.366600e-08 TO=3.389850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.366600e-08 TO=3.389850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.366600e-08 TO=3.389850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.459600e-08 TO=3.482850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.459600e-08 TO=3.482850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.459600e-08 TO=3.482850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.459600e-08 TO=3.482850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.459600e-08 TO=3.482850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.552600e-08 TO=3.575850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.552600e-08 TO=3.575850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.552600e-08 TO=3.575850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.552600e-08 TO=3.575850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.552600e-08 TO=3.575850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.645600e-08 TO=3.668850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.645600e-08 TO=3.668850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.645600e-08 TO=3.668850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.645600e-08 TO=3.668850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.645600e-08 TO=3.668850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.738600e-08 TO=3.761850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.738600e-08 TO=3.761850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.738600e-08 TO=3.761850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.738600e-08 TO=3.761850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.738600e-08 TO=3.761850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.831600e-08 TO=3.854850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.831600e-08 TO=3.854850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.831600e-08 TO=3.854850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.831600e-08 TO=3.854850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.831600e-08 TO=3.854850e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=930.0 failures=$&nf"
destroy all
alterparam per=9.2000e-10
reset
tran 1p 3.864000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.864000e-09 TO=4.094000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.864000e-09 TO=4.094000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.864000e-09 TO=4.094000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.864000e-09 TO=4.094000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.864000e-09 TO=4.094000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.784000e-09 TO=5.014000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.784000e-09 TO=5.014000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.784000e-09 TO=5.014000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.784000e-09 TO=5.014000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.784000e-09 TO=5.014000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.704000e-09 TO=5.934000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.704000e-09 TO=5.934000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.704000e-09 TO=5.934000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.704000e-09 TO=5.934000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.704000e-09 TO=5.934000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.624000e-09 TO=6.854000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.624000e-09 TO=6.854000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.624000e-09 TO=6.854000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.624000e-09 TO=6.854000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.624000e-09 TO=6.854000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.544000e-09 TO=7.774000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.544000e-09 TO=7.774000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.544000e-09 TO=7.774000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.544000e-09 TO=7.774000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.544000e-09 TO=7.774000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.464000e-09 TO=8.694000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.464000e-09 TO=8.694000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.464000e-09 TO=8.694000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.464000e-09 TO=8.694000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.464000e-09 TO=8.694000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.384000e-09 TO=9.614000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.384000e-09 TO=9.614000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.384000e-09 TO=9.614000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.384000e-09 TO=9.614000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.384000e-09 TO=9.614000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.030400e-08 TO=1.053400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.030400e-08 TO=1.053400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.030400e-08 TO=1.053400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.030400e-08 TO=1.053400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.030400e-08 TO=1.053400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.122400e-08 TO=1.145400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.122400e-08 TO=1.145400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.122400e-08 TO=1.145400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.122400e-08 TO=1.145400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.122400e-08 TO=1.145400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.214400e-08 TO=1.237400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.214400e-08 TO=1.237400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.214400e-08 TO=1.237400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.214400e-08 TO=1.237400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.214400e-08 TO=1.237400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.306400e-08 TO=1.329400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.306400e-08 TO=1.329400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.306400e-08 TO=1.329400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.306400e-08 TO=1.329400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.306400e-08 TO=1.329400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.398400e-08 TO=1.421400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.398400e-08 TO=1.421400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.398400e-08 TO=1.421400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.398400e-08 TO=1.421400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.398400e-08 TO=1.421400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.490400e-08 TO=1.513400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.490400e-08 TO=1.513400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.490400e-08 TO=1.513400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.490400e-08 TO=1.513400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.490400e-08 TO=1.513400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.582400e-08 TO=1.605400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.582400e-08 TO=1.605400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.582400e-08 TO=1.605400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.582400e-08 TO=1.605400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.582400e-08 TO=1.605400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.674400e-08 TO=1.697400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.674400e-08 TO=1.697400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.674400e-08 TO=1.697400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.674400e-08 TO=1.697400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.674400e-08 TO=1.697400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.766400e-08 TO=1.789400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.766400e-08 TO=1.789400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.766400e-08 TO=1.789400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.766400e-08 TO=1.789400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.766400e-08 TO=1.789400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.858400e-08 TO=1.881400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.858400e-08 TO=1.881400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.858400e-08 TO=1.881400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.858400e-08 TO=1.881400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.858400e-08 TO=1.881400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.950400e-08 TO=1.973400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.950400e-08 TO=1.973400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.950400e-08 TO=1.973400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.950400e-08 TO=1.973400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.950400e-08 TO=1.973400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.042400e-08 TO=2.065400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.042400e-08 TO=2.065400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.042400e-08 TO=2.065400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.042400e-08 TO=2.065400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.042400e-08 TO=2.065400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.134400e-08 TO=2.157400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.134400e-08 TO=2.157400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.134400e-08 TO=2.157400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.134400e-08 TO=2.157400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.134400e-08 TO=2.157400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.226400e-08 TO=2.249400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.226400e-08 TO=2.249400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.226400e-08 TO=2.249400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.226400e-08 TO=2.249400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.226400e-08 TO=2.249400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.318400e-08 TO=2.341400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.318400e-08 TO=2.341400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.318400e-08 TO=2.341400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.318400e-08 TO=2.341400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.318400e-08 TO=2.341400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.410400e-08 TO=2.433400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.410400e-08 TO=2.433400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.410400e-08 TO=2.433400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.410400e-08 TO=2.433400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.410400e-08 TO=2.433400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.502400e-08 TO=2.525400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.502400e-08 TO=2.525400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.502400e-08 TO=2.525400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.502400e-08 TO=2.525400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.502400e-08 TO=2.525400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.594400e-08 TO=2.617400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.594400e-08 TO=2.617400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.594400e-08 TO=2.617400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.594400e-08 TO=2.617400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.594400e-08 TO=2.617400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.686400e-08 TO=2.709400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.686400e-08 TO=2.709400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.686400e-08 TO=2.709400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.686400e-08 TO=2.709400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.686400e-08 TO=2.709400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.778400e-08 TO=2.801400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.778400e-08 TO=2.801400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.778400e-08 TO=2.801400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.778400e-08 TO=2.801400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.778400e-08 TO=2.801400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.870400e-08 TO=2.893400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.870400e-08 TO=2.893400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.870400e-08 TO=2.893400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.870400e-08 TO=2.893400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.870400e-08 TO=2.893400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.962400e-08 TO=2.985400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.962400e-08 TO=2.985400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.962400e-08 TO=2.985400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.962400e-08 TO=2.985400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.962400e-08 TO=2.985400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.054400e-08 TO=3.077400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.054400e-08 TO=3.077400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.054400e-08 TO=3.077400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.054400e-08 TO=3.077400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.054400e-08 TO=3.077400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.146400e-08 TO=3.169400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.146400e-08 TO=3.169400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.146400e-08 TO=3.169400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.146400e-08 TO=3.169400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.146400e-08 TO=3.169400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.238400e-08 TO=3.261400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.238400e-08 TO=3.261400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.238400e-08 TO=3.261400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.238400e-08 TO=3.261400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.238400e-08 TO=3.261400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.330400e-08 TO=3.353400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.330400e-08 TO=3.353400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.330400e-08 TO=3.353400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.330400e-08 TO=3.353400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.330400e-08 TO=3.353400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.422400e-08 TO=3.445400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.422400e-08 TO=3.445400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.422400e-08 TO=3.445400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.422400e-08 TO=3.445400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.422400e-08 TO=3.445400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.514400e-08 TO=3.537400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.514400e-08 TO=3.537400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.514400e-08 TO=3.537400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.514400e-08 TO=3.537400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.514400e-08 TO=3.537400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.606400e-08 TO=3.629400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.606400e-08 TO=3.629400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.606400e-08 TO=3.629400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.606400e-08 TO=3.629400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.606400e-08 TO=3.629400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.698400e-08 TO=3.721400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.698400e-08 TO=3.721400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.698400e-08 TO=3.721400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.698400e-08 TO=3.721400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.698400e-08 TO=3.721400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.790400e-08 TO=3.813400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.790400e-08 TO=3.813400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.790400e-08 TO=3.813400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.790400e-08 TO=3.813400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.790400e-08 TO=3.813400e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=920.0 failures=$&nf"
destroy all
alterparam per=9.1000e-10
reset
tran 1p 3.822000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.822000e-09 TO=4.049500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.822000e-09 TO=4.049500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.822000e-09 TO=4.049500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.822000e-09 TO=4.049500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.822000e-09 TO=4.049500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.732000e-09 TO=4.959500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.732000e-09 TO=4.959500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.732000e-09 TO=4.959500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.732000e-09 TO=4.959500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.732000e-09 TO=4.959500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.642000e-09 TO=5.869500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.642000e-09 TO=5.869500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.642000e-09 TO=5.869500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.642000e-09 TO=5.869500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.642000e-09 TO=5.869500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.552000e-09 TO=6.779500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.552000e-09 TO=6.779500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.552000e-09 TO=6.779500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.552000e-09 TO=6.779500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.552000e-09 TO=6.779500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.462000e-09 TO=7.689500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.462000e-09 TO=7.689500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.462000e-09 TO=7.689500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.462000e-09 TO=7.689500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.462000e-09 TO=7.689500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.372000e-09 TO=8.599500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.372000e-09 TO=8.599500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.372000e-09 TO=8.599500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.372000e-09 TO=8.599500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.372000e-09 TO=8.599500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.282000e-09 TO=9.509500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.282000e-09 TO=9.509500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.282000e-09 TO=9.509500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.282000e-09 TO=9.509500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.282000e-09 TO=9.509500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.019200e-08 TO=1.041950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.019200e-08 TO=1.041950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.019200e-08 TO=1.041950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.019200e-08 TO=1.041950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.019200e-08 TO=1.041950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.110200e-08 TO=1.132950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.110200e-08 TO=1.132950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.110200e-08 TO=1.132950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.110200e-08 TO=1.132950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.110200e-08 TO=1.132950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.201200e-08 TO=1.223950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.201200e-08 TO=1.223950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.201200e-08 TO=1.223950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.201200e-08 TO=1.223950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.201200e-08 TO=1.223950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.292200e-08 TO=1.314950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.292200e-08 TO=1.314950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.292200e-08 TO=1.314950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.292200e-08 TO=1.314950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.292200e-08 TO=1.314950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.383200e-08 TO=1.405950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.383200e-08 TO=1.405950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.383200e-08 TO=1.405950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.383200e-08 TO=1.405950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.383200e-08 TO=1.405950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.474200e-08 TO=1.496950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.474200e-08 TO=1.496950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.474200e-08 TO=1.496950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.474200e-08 TO=1.496950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.474200e-08 TO=1.496950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.565200e-08 TO=1.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.565200e-08 TO=1.587950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.565200e-08 TO=1.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.565200e-08 TO=1.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.565200e-08 TO=1.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.656200e-08 TO=1.678950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.656200e-08 TO=1.678950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.656200e-08 TO=1.678950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.656200e-08 TO=1.678950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.656200e-08 TO=1.678950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.747200e-08 TO=1.769950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.747200e-08 TO=1.769950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.747200e-08 TO=1.769950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.747200e-08 TO=1.769950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.747200e-08 TO=1.769950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.838200e-08 TO=1.860950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.838200e-08 TO=1.860950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.838200e-08 TO=1.860950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.838200e-08 TO=1.860950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.838200e-08 TO=1.860950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.929200e-08 TO=1.951950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.929200e-08 TO=1.951950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.929200e-08 TO=1.951950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.929200e-08 TO=1.951950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.929200e-08 TO=1.951950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.020200e-08 TO=2.042950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.020200e-08 TO=2.042950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.020200e-08 TO=2.042950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.020200e-08 TO=2.042950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.020200e-08 TO=2.042950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.111200e-08 TO=2.133950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.111200e-08 TO=2.133950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.111200e-08 TO=2.133950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.111200e-08 TO=2.133950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.111200e-08 TO=2.133950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.202200e-08 TO=2.224950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.202200e-08 TO=2.224950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.202200e-08 TO=2.224950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.202200e-08 TO=2.224950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.202200e-08 TO=2.224950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.293200e-08 TO=2.315950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.293200e-08 TO=2.315950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.293200e-08 TO=2.315950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.293200e-08 TO=2.315950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.293200e-08 TO=2.315950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.384200e-08 TO=2.406950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.384200e-08 TO=2.406950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.384200e-08 TO=2.406950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.384200e-08 TO=2.406950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.384200e-08 TO=2.406950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.475200e-08 TO=2.497950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.475200e-08 TO=2.497950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.475200e-08 TO=2.497950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.475200e-08 TO=2.497950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.475200e-08 TO=2.497950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.566200e-08 TO=2.588950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.566200e-08 TO=2.588950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.566200e-08 TO=2.588950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.566200e-08 TO=2.588950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.566200e-08 TO=2.588950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.657200e-08 TO=2.679950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.657200e-08 TO=2.679950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.657200e-08 TO=2.679950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.657200e-08 TO=2.679950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.657200e-08 TO=2.679950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.748200e-08 TO=2.770950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.748200e-08 TO=2.770950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.748200e-08 TO=2.770950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.748200e-08 TO=2.770950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.748200e-08 TO=2.770950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.839200e-08 TO=2.861950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.839200e-08 TO=2.861950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.839200e-08 TO=2.861950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.839200e-08 TO=2.861950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.839200e-08 TO=2.861950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.930200e-08 TO=2.952950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.930200e-08 TO=2.952950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.930200e-08 TO=2.952950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.930200e-08 TO=2.952950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.930200e-08 TO=2.952950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.021200e-08 TO=3.043950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.021200e-08 TO=3.043950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.021200e-08 TO=3.043950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.021200e-08 TO=3.043950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.021200e-08 TO=3.043950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.112200e-08 TO=3.134950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.112200e-08 TO=3.134950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.112200e-08 TO=3.134950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.112200e-08 TO=3.134950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.112200e-08 TO=3.134950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.203200e-08 TO=3.225950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.203200e-08 TO=3.225950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.203200e-08 TO=3.225950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.203200e-08 TO=3.225950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.203200e-08 TO=3.225950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.294200e-08 TO=3.316950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.294200e-08 TO=3.316950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.294200e-08 TO=3.316950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.294200e-08 TO=3.316950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.294200e-08 TO=3.316950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.385200e-08 TO=3.407950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.385200e-08 TO=3.407950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.385200e-08 TO=3.407950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.385200e-08 TO=3.407950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.385200e-08 TO=3.407950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.476200e-08 TO=3.498950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.476200e-08 TO=3.498950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.476200e-08 TO=3.498950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.476200e-08 TO=3.498950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.476200e-08 TO=3.498950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.567200e-08 TO=3.589950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.567200e-08 TO=3.589950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.567200e-08 TO=3.589950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.567200e-08 TO=3.589950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.567200e-08 TO=3.589950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.658200e-08 TO=3.680950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.658200e-08 TO=3.680950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.658200e-08 TO=3.680950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.658200e-08 TO=3.680950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.658200e-08 TO=3.680950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.749200e-08 TO=3.771950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.749200e-08 TO=3.771950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.749200e-08 TO=3.771950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.749200e-08 TO=3.771950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.749200e-08 TO=3.771950e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=910.0 failures=$&nf"
destroy all
.endc
.end
