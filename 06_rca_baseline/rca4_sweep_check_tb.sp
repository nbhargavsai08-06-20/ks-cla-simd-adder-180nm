* rca4_sweep_check_tb.sp - RCA baseline operational period sweep, 7 periods, 760-742 ps (Bhargav 2025102032)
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

.param per=7.6000e-10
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
.tran 1p 31.9200n
.control
alterparam per=7.6000e-10
reset
tran 1p 3.192000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.192000e-09 TO=3.382000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.192000e-09 TO=3.382000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.192000e-09 TO=3.382000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.192000e-09 TO=3.382000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.192000e-09 TO=3.382000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.952000e-09 TO=4.142000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.952000e-09 TO=4.142000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.952000e-09 TO=4.142000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.952000e-09 TO=4.142000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.952000e-09 TO=4.142000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.712000e-09 TO=4.902000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.712000e-09 TO=4.902000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.712000e-09 TO=4.902000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.712000e-09 TO=4.902000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.712000e-09 TO=4.902000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.472000e-09 TO=5.662000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.472000e-09 TO=5.662000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.472000e-09 TO=5.662000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.472000e-09 TO=5.662000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.472000e-09 TO=5.662000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.232000e-09 TO=6.422000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.232000e-09 TO=6.422000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.232000e-09 TO=6.422000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.232000e-09 TO=6.422000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.232000e-09 TO=6.422000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.992000e-09 TO=7.182000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.992000e-09 TO=7.182000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.992000e-09 TO=7.182000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.992000e-09 TO=7.182000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.992000e-09 TO=7.182000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.752000e-09 TO=7.942000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.752000e-09 TO=7.942000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.752000e-09 TO=7.942000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.752000e-09 TO=7.942000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.752000e-09 TO=7.942000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.512000e-09 TO=8.702000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.512000e-09 TO=8.702000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.512000e-09 TO=8.702000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.512000e-09 TO=8.702000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.512000e-09 TO=8.702000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.272000e-09 TO=9.462000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.272000e-09 TO=9.462000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.272000e-09 TO=9.462000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.272000e-09 TO=9.462000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.272000e-09 TO=9.462000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.003200e-08 TO=1.022200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.003200e-08 TO=1.022200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.003200e-08 TO=1.022200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.003200e-08 TO=1.022200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.003200e-08 TO=1.022200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.079200e-08 TO=1.098200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.079200e-08 TO=1.098200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.079200e-08 TO=1.098200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.079200e-08 TO=1.098200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.079200e-08 TO=1.098200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.155200e-08 TO=1.174200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.155200e-08 TO=1.174200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.155200e-08 TO=1.174200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.155200e-08 TO=1.174200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.155200e-08 TO=1.174200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.231200e-08 TO=1.250200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.231200e-08 TO=1.250200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.231200e-08 TO=1.250200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.231200e-08 TO=1.250200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.231200e-08 TO=1.250200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.067200e-08 TO=2.086200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.067200e-08 TO=2.086200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.067200e-08 TO=2.086200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.067200e-08 TO=2.086200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.067200e-08 TO=2.086200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.219200e-08 TO=2.238200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.219200e-08 TO=2.238200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.219200e-08 TO=2.238200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.219200e-08 TO=2.238200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.219200e-08 TO=2.238200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.599200e-08 TO=2.618200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.599200e-08 TO=2.618200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.599200e-08 TO=2.618200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.599200e-08 TO=2.618200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.599200e-08 TO=2.618200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.675200e-08 TO=2.694200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.675200e-08 TO=2.694200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.675200e-08 TO=2.694200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.675200e-08 TO=2.694200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.675200e-08 TO=2.694200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=760.0 failures=$&nf"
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.290000e-08 TO=1.308750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.365000e-08 TO=1.383750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.440000e-08 TO=1.458750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.515000e-08 TO=1.533750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.590000e-08 TO=1.608750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.665000e-08 TO=1.683750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.740000e-08 TO=1.758750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.815000e-08 TO=1.833750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.890000e-08 TO=1.908750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.965000e-08 TO=1.983750e-08
let nf = nf + (m gt 0.18)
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.040000e-08 TO=2.058750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.115000e-08 TO=2.133750e-08
let nf = nf + (m gt 0.18)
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.190000e-08 TO=2.208750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.265000e-08 TO=2.283750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.340000e-08 TO=2.358750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.415000e-08 TO=2.433750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.490000e-08 TO=2.508750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.565000e-08 TO=2.583750e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.640000e-08 TO=2.658750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.715000e-08 TO=2.733750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.790000e-08 TO=2.808750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.865000e-08 TO=2.883750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.940000e-08 TO=2.958750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.015000e-08 TO=3.033750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.090000e-08 TO=3.108750e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=750.0 failures=$&nf"
destroy all
alterparam per=7.4800e-10
reset
tran 1p 3.141600e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.141600e-09 TO=3.328600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.141600e-09 TO=3.328600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.141600e-09 TO=3.328600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.141600e-09 TO=3.328600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.141600e-09 TO=3.328600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.889600e-09 TO=4.076600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.889600e-09 TO=4.076600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.889600e-09 TO=4.076600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.889600e-09 TO=4.076600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.889600e-09 TO=4.076600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.637600e-09 TO=4.824600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.637600e-09 TO=4.824600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.637600e-09 TO=4.824600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.637600e-09 TO=4.824600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.637600e-09 TO=4.824600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.385600e-09 TO=5.572600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.385600e-09 TO=5.572600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.385600e-09 TO=5.572600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.385600e-09 TO=5.572600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.385600e-09 TO=5.572600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.133600e-09 TO=6.320600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.133600e-09 TO=6.320600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.133600e-09 TO=6.320600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.133600e-09 TO=6.320600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.133600e-09 TO=6.320600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.881600e-09 TO=7.068600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.881600e-09 TO=7.068600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.881600e-09 TO=7.068600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.881600e-09 TO=7.068600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.881600e-09 TO=7.068600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.629600e-09 TO=7.816600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.629600e-09 TO=7.816600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.629600e-09 TO=7.816600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.629600e-09 TO=7.816600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.629600e-09 TO=7.816600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.377600e-09 TO=8.564600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.377600e-09 TO=8.564600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.377600e-09 TO=8.564600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.377600e-09 TO=8.564600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.377600e-09 TO=8.564600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.125600e-09 TO=9.312600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.125600e-09 TO=9.312600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.125600e-09 TO=9.312600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.125600e-09 TO=9.312600e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.125600e-09 TO=9.312600e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.873600e-09 TO=1.006060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.873600e-09 TO=1.006060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.873600e-09 TO=1.006060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.873600e-09 TO=1.006060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.873600e-09 TO=1.006060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.062160e-08 TO=1.080860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.062160e-08 TO=1.080860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.062160e-08 TO=1.080860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.062160e-08 TO=1.080860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.062160e-08 TO=1.080860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.136960e-08 TO=1.155660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.136960e-08 TO=1.155660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.136960e-08 TO=1.155660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.136960e-08 TO=1.155660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.136960e-08 TO=1.155660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.211760e-08 TO=1.230460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.211760e-08 TO=1.230460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.211760e-08 TO=1.230460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.211760e-08 TO=1.230460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.211760e-08 TO=1.230460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.286560e-08 TO=1.305260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.286560e-08 TO=1.305260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.286560e-08 TO=1.305260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.286560e-08 TO=1.305260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.286560e-08 TO=1.305260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.361360e-08 TO=1.380060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.361360e-08 TO=1.380060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.361360e-08 TO=1.380060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.361360e-08 TO=1.380060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.361360e-08 TO=1.380060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.436160e-08 TO=1.454860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.436160e-08 TO=1.454860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.436160e-08 TO=1.454860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.436160e-08 TO=1.454860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.436160e-08 TO=1.454860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.510960e-08 TO=1.529660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.510960e-08 TO=1.529660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.510960e-08 TO=1.529660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.510960e-08 TO=1.529660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.510960e-08 TO=1.529660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.585760e-08 TO=1.604460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.585760e-08 TO=1.604460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.585760e-08 TO=1.604460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.585760e-08 TO=1.604460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.585760e-08 TO=1.604460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.660560e-08 TO=1.679260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.660560e-08 TO=1.679260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.660560e-08 TO=1.679260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.660560e-08 TO=1.679260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.660560e-08 TO=1.679260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.735360e-08 TO=1.754060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.735360e-08 TO=1.754060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.735360e-08 TO=1.754060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.735360e-08 TO=1.754060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.735360e-08 TO=1.754060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.810160e-08 TO=1.828860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.810160e-08 TO=1.828860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.810160e-08 TO=1.828860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.810160e-08 TO=1.828860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.810160e-08 TO=1.828860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.884960e-08 TO=1.903660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.884960e-08 TO=1.903660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.884960e-08 TO=1.903660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.884960e-08 TO=1.903660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.884960e-08 TO=1.903660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.959760e-08 TO=1.978460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.959760e-08 TO=1.978460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.959760e-08 TO=1.978460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.959760e-08 TO=1.978460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.959760e-08 TO=1.978460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.034560e-08 TO=2.053260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.034560e-08 TO=2.053260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.034560e-08 TO=2.053260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.034560e-08 TO=2.053260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.034560e-08 TO=2.053260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.109360e-08 TO=2.128060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.109360e-08 TO=2.128060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.109360e-08 TO=2.128060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.109360e-08 TO=2.128060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.109360e-08 TO=2.128060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.184160e-08 TO=2.202860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.184160e-08 TO=2.202860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.184160e-08 TO=2.202860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.184160e-08 TO=2.202860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.184160e-08 TO=2.202860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.258960e-08 TO=2.277660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.258960e-08 TO=2.277660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.258960e-08 TO=2.277660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.258960e-08 TO=2.277660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.258960e-08 TO=2.277660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.333760e-08 TO=2.352460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.333760e-08 TO=2.352460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.333760e-08 TO=2.352460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.333760e-08 TO=2.352460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.333760e-08 TO=2.352460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.408560e-08 TO=2.427260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.408560e-08 TO=2.427260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.408560e-08 TO=2.427260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.408560e-08 TO=2.427260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.408560e-08 TO=2.427260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.483360e-08 TO=2.502060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.483360e-08 TO=2.502060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.483360e-08 TO=2.502060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.483360e-08 TO=2.502060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.483360e-08 TO=2.502060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.558160e-08 TO=2.576860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.558160e-08 TO=2.576860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.558160e-08 TO=2.576860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.558160e-08 TO=2.576860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.558160e-08 TO=2.576860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.632960e-08 TO=2.651660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.632960e-08 TO=2.651660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.632960e-08 TO=2.651660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.632960e-08 TO=2.651660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.632960e-08 TO=2.651660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.707760e-08 TO=2.726460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.707760e-08 TO=2.726460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.707760e-08 TO=2.726460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.707760e-08 TO=2.726460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.707760e-08 TO=2.726460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.782560e-08 TO=2.801260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.782560e-08 TO=2.801260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.782560e-08 TO=2.801260e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.782560e-08 TO=2.801260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.782560e-08 TO=2.801260e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.857360e-08 TO=2.876060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.857360e-08 TO=2.876060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.857360e-08 TO=2.876060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.857360e-08 TO=2.876060e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.857360e-08 TO=2.876060e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.932160e-08 TO=2.950860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.932160e-08 TO=2.950860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.932160e-08 TO=2.950860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.932160e-08 TO=2.950860e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.932160e-08 TO=2.950860e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.006960e-08 TO=3.025660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.006960e-08 TO=3.025660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.006960e-08 TO=3.025660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.006960e-08 TO=3.025660e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.006960e-08 TO=3.025660e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.081760e-08 TO=3.100460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.081760e-08 TO=3.100460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.081760e-08 TO=3.100460e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.081760e-08 TO=3.100460e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.081760e-08 TO=3.100460e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=748.0 failures=$&nf"
destroy all
alterparam per=7.4600e-10
reset
tran 1p 3.133200e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.133200e-09 TO=3.319700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.133200e-09 TO=3.319700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.133200e-09 TO=3.319700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.133200e-09 TO=3.319700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.133200e-09 TO=3.319700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.879200e-09 TO=4.065700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.879200e-09 TO=4.065700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.879200e-09 TO=4.065700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.879200e-09 TO=4.065700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.879200e-09 TO=4.065700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.625200e-09 TO=4.811700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.625200e-09 TO=4.811700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.625200e-09 TO=4.811700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.625200e-09 TO=4.811700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.625200e-09 TO=4.811700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.371200e-09 TO=5.557700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.371200e-09 TO=5.557700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.371200e-09 TO=5.557700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.371200e-09 TO=5.557700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.371200e-09 TO=5.557700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.117200e-09 TO=6.303700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.117200e-09 TO=6.303700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.117200e-09 TO=6.303700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.117200e-09 TO=6.303700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.117200e-09 TO=6.303700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.863200e-09 TO=7.049700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.863200e-09 TO=7.049700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.863200e-09 TO=7.049700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.863200e-09 TO=7.049700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.863200e-09 TO=7.049700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.609200e-09 TO=7.795700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.609200e-09 TO=7.795700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.609200e-09 TO=7.795700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.609200e-09 TO=7.795700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.609200e-09 TO=7.795700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.355200e-09 TO=8.541700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.355200e-09 TO=8.541700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.355200e-09 TO=8.541700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.355200e-09 TO=8.541700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.355200e-09 TO=8.541700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.101200e-09 TO=9.287700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.101200e-09 TO=9.287700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.101200e-09 TO=9.287700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.101200e-09 TO=9.287700e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.101200e-09 TO=9.287700e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.847200e-09 TO=1.003370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.847200e-09 TO=1.003370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.847200e-09 TO=1.003370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.847200e-09 TO=1.003370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.847200e-09 TO=1.003370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.059320e-08 TO=1.077970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.059320e-08 TO=1.077970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.059320e-08 TO=1.077970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.059320e-08 TO=1.077970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.059320e-08 TO=1.077970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.133920e-08 TO=1.152570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.133920e-08 TO=1.152570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.133920e-08 TO=1.152570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.133920e-08 TO=1.152570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.133920e-08 TO=1.152570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.208520e-08 TO=1.227170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.208520e-08 TO=1.227170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.208520e-08 TO=1.227170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.208520e-08 TO=1.227170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.208520e-08 TO=1.227170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.283120e-08 TO=1.301770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.283120e-08 TO=1.301770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.283120e-08 TO=1.301770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.283120e-08 TO=1.301770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.283120e-08 TO=1.301770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.357720e-08 TO=1.376370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.357720e-08 TO=1.376370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.357720e-08 TO=1.376370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.357720e-08 TO=1.376370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.357720e-08 TO=1.376370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.432320e-08 TO=1.450970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.432320e-08 TO=1.450970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.432320e-08 TO=1.450970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.432320e-08 TO=1.450970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.432320e-08 TO=1.450970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.506920e-08 TO=1.525570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.506920e-08 TO=1.525570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.506920e-08 TO=1.525570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.506920e-08 TO=1.525570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.506920e-08 TO=1.525570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.581520e-08 TO=1.600170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.581520e-08 TO=1.600170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.581520e-08 TO=1.600170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.581520e-08 TO=1.600170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.581520e-08 TO=1.600170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.656120e-08 TO=1.674770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.656120e-08 TO=1.674770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.656120e-08 TO=1.674770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.656120e-08 TO=1.674770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.656120e-08 TO=1.674770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.730720e-08 TO=1.749370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.730720e-08 TO=1.749370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.730720e-08 TO=1.749370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.730720e-08 TO=1.749370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.730720e-08 TO=1.749370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.805320e-08 TO=1.823970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.805320e-08 TO=1.823970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.805320e-08 TO=1.823970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.805320e-08 TO=1.823970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.805320e-08 TO=1.823970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.879920e-08 TO=1.898570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.879920e-08 TO=1.898570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.879920e-08 TO=1.898570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.879920e-08 TO=1.898570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.879920e-08 TO=1.898570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.954520e-08 TO=1.973170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.954520e-08 TO=1.973170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.954520e-08 TO=1.973170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.954520e-08 TO=1.973170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.954520e-08 TO=1.973170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.029120e-08 TO=2.047770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.029120e-08 TO=2.047770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.029120e-08 TO=2.047770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.029120e-08 TO=2.047770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.029120e-08 TO=2.047770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.103720e-08 TO=2.122370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.103720e-08 TO=2.122370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.103720e-08 TO=2.122370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.103720e-08 TO=2.122370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.103720e-08 TO=2.122370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.178320e-08 TO=2.196970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.178320e-08 TO=2.196970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.178320e-08 TO=2.196970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.178320e-08 TO=2.196970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.178320e-08 TO=2.196970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.252920e-08 TO=2.271570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.252920e-08 TO=2.271570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.252920e-08 TO=2.271570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.252920e-08 TO=2.271570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.252920e-08 TO=2.271570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.327520e-08 TO=2.346170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.327520e-08 TO=2.346170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.327520e-08 TO=2.346170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.327520e-08 TO=2.346170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.327520e-08 TO=2.346170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.402120e-08 TO=2.420770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.402120e-08 TO=2.420770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.402120e-08 TO=2.420770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.402120e-08 TO=2.420770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.402120e-08 TO=2.420770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.476720e-08 TO=2.495370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.476720e-08 TO=2.495370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.476720e-08 TO=2.495370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.476720e-08 TO=2.495370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.476720e-08 TO=2.495370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.551320e-08 TO=2.569970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.551320e-08 TO=2.569970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.551320e-08 TO=2.569970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.551320e-08 TO=2.569970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.551320e-08 TO=2.569970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.625920e-08 TO=2.644570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.625920e-08 TO=2.644570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.625920e-08 TO=2.644570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.625920e-08 TO=2.644570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.625920e-08 TO=2.644570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.700520e-08 TO=2.719170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.700520e-08 TO=2.719170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.700520e-08 TO=2.719170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.700520e-08 TO=2.719170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.700520e-08 TO=2.719170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.775120e-08 TO=2.793770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.775120e-08 TO=2.793770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.775120e-08 TO=2.793770e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.775120e-08 TO=2.793770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.775120e-08 TO=2.793770e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.849720e-08 TO=2.868370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.849720e-08 TO=2.868370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.849720e-08 TO=2.868370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.849720e-08 TO=2.868370e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.849720e-08 TO=2.868370e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.924320e-08 TO=2.942970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.924320e-08 TO=2.942970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.924320e-08 TO=2.942970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.924320e-08 TO=2.942970e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.924320e-08 TO=2.942970e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.998920e-08 TO=3.017570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.998920e-08 TO=3.017570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.998920e-08 TO=3.017570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.998920e-08 TO=3.017570e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.998920e-08 TO=3.017570e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.073520e-08 TO=3.092170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.073520e-08 TO=3.092170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.073520e-08 TO=3.092170e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.073520e-08 TO=3.092170e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.073520e-08 TO=3.092170e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=746.0 failures=$&nf"
destroy all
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
alterparam per=7.4400e-10
reset
tran 1p 3.124800e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.124800e-09 TO=3.310800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.124800e-09 TO=3.310800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.124800e-09 TO=3.310800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.124800e-09 TO=3.310800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.124800e-09 TO=3.310800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.868800e-09 TO=4.054800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.868800e-09 TO=4.054800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.868800e-09 TO=4.054800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.868800e-09 TO=4.054800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.868800e-09 TO=4.054800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.612800e-09 TO=4.798800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.612800e-09 TO=4.798800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.612800e-09 TO=4.798800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.612800e-09 TO=4.798800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.612800e-09 TO=4.798800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.356800e-09 TO=5.542800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.356800e-09 TO=5.542800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.356800e-09 TO=5.542800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.356800e-09 TO=5.542800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.356800e-09 TO=5.542800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.100800e-09 TO=6.286800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.100800e-09 TO=6.286800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.100800e-09 TO=6.286800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.100800e-09 TO=6.286800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.100800e-09 TO=6.286800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.844800e-09 TO=7.030800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.844800e-09 TO=7.030800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.844800e-09 TO=7.030800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.844800e-09 TO=7.030800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.844800e-09 TO=7.030800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.588800e-09 TO=7.774800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.588800e-09 TO=7.774800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.588800e-09 TO=7.774800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.588800e-09 TO=7.774800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.588800e-09 TO=7.774800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.332800e-09 TO=8.518800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.332800e-09 TO=8.518800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.332800e-09 TO=8.518800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.332800e-09 TO=8.518800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.332800e-09 TO=8.518800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.076800e-09 TO=9.262800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.076800e-09 TO=9.262800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.076800e-09 TO=9.262800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.076800e-09 TO=9.262800e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.076800e-09 TO=9.262800e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.820800e-09 TO=1.000680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.820800e-09 TO=1.000680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.820800e-09 TO=1.000680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.820800e-09 TO=1.000680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.820800e-09 TO=1.000680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.056480e-08 TO=1.075080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.056480e-08 TO=1.075080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.056480e-08 TO=1.075080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.056480e-08 TO=1.075080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.056480e-08 TO=1.075080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.130880e-08 TO=1.149480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.130880e-08 TO=1.149480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.130880e-08 TO=1.149480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.130880e-08 TO=1.149480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.130880e-08 TO=1.149480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.205280e-08 TO=1.223880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.205280e-08 TO=1.223880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.205280e-08 TO=1.223880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.205280e-08 TO=1.223880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.205280e-08 TO=1.223880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.279680e-08 TO=1.298280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.279680e-08 TO=1.298280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.279680e-08 TO=1.298280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.279680e-08 TO=1.298280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.279680e-08 TO=1.298280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.354080e-08 TO=1.372680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.354080e-08 TO=1.372680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.354080e-08 TO=1.372680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.354080e-08 TO=1.372680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.354080e-08 TO=1.372680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.428480e-08 TO=1.447080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.428480e-08 TO=1.447080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.428480e-08 TO=1.447080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.428480e-08 TO=1.447080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.428480e-08 TO=1.447080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.502880e-08 TO=1.521480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.502880e-08 TO=1.521480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.502880e-08 TO=1.521480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.502880e-08 TO=1.521480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.502880e-08 TO=1.521480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.577280e-08 TO=1.595880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.577280e-08 TO=1.595880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.577280e-08 TO=1.595880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.577280e-08 TO=1.595880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.577280e-08 TO=1.595880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.651680e-08 TO=1.670280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.651680e-08 TO=1.670280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.651680e-08 TO=1.670280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.651680e-08 TO=1.670280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.651680e-08 TO=1.670280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.726080e-08 TO=1.744680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.726080e-08 TO=1.744680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.726080e-08 TO=1.744680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.726080e-08 TO=1.744680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.726080e-08 TO=1.744680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.800480e-08 TO=1.819080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.800480e-08 TO=1.819080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.800480e-08 TO=1.819080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.800480e-08 TO=1.819080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.800480e-08 TO=1.819080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.874880e-08 TO=1.893480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.874880e-08 TO=1.893480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.874880e-08 TO=1.893480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.874880e-08 TO=1.893480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.874880e-08 TO=1.893480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.949280e-08 TO=1.967880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.949280e-08 TO=1.967880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.949280e-08 TO=1.967880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.949280e-08 TO=1.967880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.949280e-08 TO=1.967880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.023680e-08 TO=2.042280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.023680e-08 TO=2.042280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.023680e-08 TO=2.042280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.023680e-08 TO=2.042280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.023680e-08 TO=2.042280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.098080e-08 TO=2.116680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.098080e-08 TO=2.116680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.098080e-08 TO=2.116680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.098080e-08 TO=2.116680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.098080e-08 TO=2.116680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.172480e-08 TO=2.191080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.172480e-08 TO=2.191080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.172480e-08 TO=2.191080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.172480e-08 TO=2.191080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.172480e-08 TO=2.191080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.246880e-08 TO=2.265480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.246880e-08 TO=2.265480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.246880e-08 TO=2.265480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.246880e-08 TO=2.265480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.246880e-08 TO=2.265480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.321280e-08 TO=2.339880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.321280e-08 TO=2.339880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.321280e-08 TO=2.339880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.321280e-08 TO=2.339880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.321280e-08 TO=2.339880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.395680e-08 TO=2.414280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.395680e-08 TO=2.414280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.395680e-08 TO=2.414280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.395680e-08 TO=2.414280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.395680e-08 TO=2.414280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.470080e-08 TO=2.488680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.470080e-08 TO=2.488680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.470080e-08 TO=2.488680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.470080e-08 TO=2.488680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.470080e-08 TO=2.488680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.544480e-08 TO=2.563080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.544480e-08 TO=2.563080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.544480e-08 TO=2.563080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.544480e-08 TO=2.563080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.544480e-08 TO=2.563080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.618880e-08 TO=2.637480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.618880e-08 TO=2.637480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.618880e-08 TO=2.637480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.618880e-08 TO=2.637480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.618880e-08 TO=2.637480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.693280e-08 TO=2.711880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.693280e-08 TO=2.711880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.693280e-08 TO=2.711880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.693280e-08 TO=2.711880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.693280e-08 TO=2.711880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.767680e-08 TO=2.786280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.767680e-08 TO=2.786280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.767680e-08 TO=2.786280e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.767680e-08 TO=2.786280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.767680e-08 TO=2.786280e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.842080e-08 TO=2.860680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.842080e-08 TO=2.860680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.842080e-08 TO=2.860680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.842080e-08 TO=2.860680e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.842080e-08 TO=2.860680e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.916480e-08 TO=2.935080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.916480e-08 TO=2.935080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.916480e-08 TO=2.935080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.916480e-08 TO=2.935080e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.916480e-08 TO=2.935080e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.990880e-08 TO=3.009480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.990880e-08 TO=3.009480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.990880e-08 TO=3.009480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.990880e-08 TO=3.009480e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.990880e-08 TO=3.009480e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.065280e-08 TO=3.083880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.065280e-08 TO=3.083880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.065280e-08 TO=3.083880e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.065280e-08 TO=3.083880e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.065280e-08 TO=3.083880e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=744.0 failures=$&nf"
destroy all
alterparam per=7.4200e-10
reset
tran 1p 3.116400e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.116400e-09 TO=3.301900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.116400e-09 TO=3.301900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.116400e-09 TO=3.301900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.116400e-09 TO=3.301900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.116400e-09 TO=3.301900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.858400e-09 TO=4.043900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.858400e-09 TO=4.043900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.858400e-09 TO=4.043900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.858400e-09 TO=4.043900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.858400e-09 TO=4.043900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.600400e-09 TO=4.785900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.600400e-09 TO=4.785900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.600400e-09 TO=4.785900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.600400e-09 TO=4.785900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.600400e-09 TO=4.785900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.342400e-09 TO=5.527900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.342400e-09 TO=5.527900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.342400e-09 TO=5.527900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.342400e-09 TO=5.527900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.342400e-09 TO=5.527900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.084400e-09 TO=6.269900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.084400e-09 TO=6.269900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.084400e-09 TO=6.269900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.084400e-09 TO=6.269900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.084400e-09 TO=6.269900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.826400e-09 TO=7.011900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.826400e-09 TO=7.011900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.826400e-09 TO=7.011900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.826400e-09 TO=7.011900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.826400e-09 TO=7.011900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.568400e-09 TO=7.753900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.568400e-09 TO=7.753900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.568400e-09 TO=7.753900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.568400e-09 TO=7.753900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.568400e-09 TO=7.753900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.310400e-09 TO=8.495900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.310400e-09 TO=8.495900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.310400e-09 TO=8.495900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.310400e-09 TO=8.495900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.310400e-09 TO=8.495900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.052400e-09 TO=9.237900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.052400e-09 TO=9.237900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.052400e-09 TO=9.237900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.052400e-09 TO=9.237900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.052400e-09 TO=9.237900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.794400e-09 TO=9.979900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.794400e-09 TO=9.979900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.794400e-09 TO=9.979900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.794400e-09 TO=9.979900e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.794400e-09 TO=9.979900e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.053640e-08 TO=1.072190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.053640e-08 TO=1.072190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.053640e-08 TO=1.072190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.053640e-08 TO=1.072190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.053640e-08 TO=1.072190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.127840e-08 TO=1.146390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.127840e-08 TO=1.146390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.127840e-08 TO=1.146390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.127840e-08 TO=1.146390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.127840e-08 TO=1.146390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.202040e-08 TO=1.220590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.202040e-08 TO=1.220590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.202040e-08 TO=1.220590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.202040e-08 TO=1.220590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.202040e-08 TO=1.220590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.276240e-08 TO=1.294790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.276240e-08 TO=1.294790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.276240e-08 TO=1.294790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.276240e-08 TO=1.294790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.276240e-08 TO=1.294790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.350440e-08 TO=1.368990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.350440e-08 TO=1.368990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.350440e-08 TO=1.368990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.350440e-08 TO=1.368990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.350440e-08 TO=1.368990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.424640e-08 TO=1.443190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.424640e-08 TO=1.443190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.424640e-08 TO=1.443190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.424640e-08 TO=1.443190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.424640e-08 TO=1.443190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.498840e-08 TO=1.517390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.498840e-08 TO=1.517390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.498840e-08 TO=1.517390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.498840e-08 TO=1.517390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.498840e-08 TO=1.517390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.573040e-08 TO=1.591590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.573040e-08 TO=1.591590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.573040e-08 TO=1.591590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.573040e-08 TO=1.591590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.573040e-08 TO=1.591590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.647240e-08 TO=1.665790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.647240e-08 TO=1.665790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.647240e-08 TO=1.665790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.647240e-08 TO=1.665790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.647240e-08 TO=1.665790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.721440e-08 TO=1.739990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.721440e-08 TO=1.739990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.721440e-08 TO=1.739990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.721440e-08 TO=1.739990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.721440e-08 TO=1.739990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.795640e-08 TO=1.814190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.795640e-08 TO=1.814190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.795640e-08 TO=1.814190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.795640e-08 TO=1.814190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.795640e-08 TO=1.814190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.869840e-08 TO=1.888390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.869840e-08 TO=1.888390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.869840e-08 TO=1.888390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.869840e-08 TO=1.888390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.869840e-08 TO=1.888390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.944040e-08 TO=1.962590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.944040e-08 TO=1.962590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.944040e-08 TO=1.962590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.944040e-08 TO=1.962590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.944040e-08 TO=1.962590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.018240e-08 TO=2.036790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.018240e-08 TO=2.036790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.018240e-08 TO=2.036790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.018240e-08 TO=2.036790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.018240e-08 TO=2.036790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.092440e-08 TO=2.110990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.092440e-08 TO=2.110990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.092440e-08 TO=2.110990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.092440e-08 TO=2.110990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.092440e-08 TO=2.110990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.166640e-08 TO=2.185190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.166640e-08 TO=2.185190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.166640e-08 TO=2.185190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.166640e-08 TO=2.185190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.166640e-08 TO=2.185190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.240840e-08 TO=2.259390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.240840e-08 TO=2.259390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.240840e-08 TO=2.259390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.240840e-08 TO=2.259390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.240840e-08 TO=2.259390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.315040e-08 TO=2.333590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.315040e-08 TO=2.333590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.315040e-08 TO=2.333590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.315040e-08 TO=2.333590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.315040e-08 TO=2.333590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.389240e-08 TO=2.407790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.389240e-08 TO=2.407790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.389240e-08 TO=2.407790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.389240e-08 TO=2.407790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.389240e-08 TO=2.407790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.463440e-08 TO=2.481990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.463440e-08 TO=2.481990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.463440e-08 TO=2.481990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.463440e-08 TO=2.481990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.463440e-08 TO=2.481990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.537640e-08 TO=2.556190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.537640e-08 TO=2.556190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.537640e-08 TO=2.556190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.537640e-08 TO=2.556190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.537640e-08 TO=2.556190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.611840e-08 TO=2.630390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.611840e-08 TO=2.630390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.611840e-08 TO=2.630390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.611840e-08 TO=2.630390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.611840e-08 TO=2.630390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.686040e-08 TO=2.704590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.686040e-08 TO=2.704590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.686040e-08 TO=2.704590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.686040e-08 TO=2.704590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.686040e-08 TO=2.704590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.760240e-08 TO=2.778790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.760240e-08 TO=2.778790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.760240e-08 TO=2.778790e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.760240e-08 TO=2.778790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.760240e-08 TO=2.778790e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.834440e-08 TO=2.852990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.834440e-08 TO=2.852990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.834440e-08 TO=2.852990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.834440e-08 TO=2.852990e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.834440e-08 TO=2.852990e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.908640e-08 TO=2.927190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.908640e-08 TO=2.927190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.908640e-08 TO=2.927190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.908640e-08 TO=2.927190e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.908640e-08 TO=2.927190e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.982840e-08 TO=3.001390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.982840e-08 TO=3.001390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.982840e-08 TO=3.001390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.982840e-08 TO=3.001390e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.982840e-08 TO=3.001390e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.057040e-08 TO=3.075590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.057040e-08 TO=3.075590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.057040e-08 TO=3.075590e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.057040e-08 TO=3.075590e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.057040e-08 TO=3.075590e-08
let nf = nf + (m gt 0.18)
echo "SWEEP per_ps=742.0 failures=$&nf"
destroy all
.endc
.end
