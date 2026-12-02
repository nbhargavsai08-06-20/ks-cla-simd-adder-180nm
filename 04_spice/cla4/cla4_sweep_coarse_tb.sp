* cla4_sweep_coarse_tb.sp - Step 4F operational period sweep, 36 periods, 900-550 ps (Bhargav 2025102032)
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

.param per=9.0000e-10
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
.tran 1p 37.8000n
.control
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
alterparam per=8.9000e-10
reset
tran 1p 3.738000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.738000e-09 TO=3.960500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.738000e-09 TO=3.960500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.738000e-09 TO=3.960500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.738000e-09 TO=3.960500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.738000e-09 TO=3.960500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.628000e-09 TO=4.850500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.628000e-09 TO=4.850500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.628000e-09 TO=4.850500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.628000e-09 TO=4.850500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.628000e-09 TO=4.850500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.518000e-09 TO=5.740500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.518000e-09 TO=5.740500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.518000e-09 TO=5.740500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.518000e-09 TO=5.740500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.518000e-09 TO=5.740500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.408000e-09 TO=6.630500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.408000e-09 TO=6.630500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.408000e-09 TO=6.630500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.408000e-09 TO=6.630500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.408000e-09 TO=6.630500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.298000e-09 TO=7.520500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.298000e-09 TO=7.520500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.298000e-09 TO=7.520500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.298000e-09 TO=7.520500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.298000e-09 TO=7.520500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.188000e-09 TO=8.410500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.188000e-09 TO=8.410500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.188000e-09 TO=8.410500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.188000e-09 TO=8.410500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.188000e-09 TO=8.410500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.078000e-09 TO=9.300500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.078000e-09 TO=9.300500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.078000e-09 TO=9.300500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.078000e-09 TO=9.300500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.078000e-09 TO=9.300500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.968000e-09 TO=1.019050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.968000e-09 TO=1.019050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.968000e-09 TO=1.019050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.968000e-09 TO=1.019050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.968000e-09 TO=1.019050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.085800e-08 TO=1.108050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.085800e-08 TO=1.108050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.085800e-08 TO=1.108050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.085800e-08 TO=1.108050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.085800e-08 TO=1.108050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.174800e-08 TO=1.197050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.174800e-08 TO=1.197050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.174800e-08 TO=1.197050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.174800e-08 TO=1.197050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.174800e-08 TO=1.197050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.263800e-08 TO=1.286050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.263800e-08 TO=1.286050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.263800e-08 TO=1.286050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.263800e-08 TO=1.286050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.263800e-08 TO=1.286050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.352800e-08 TO=1.375050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.352800e-08 TO=1.375050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.352800e-08 TO=1.375050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.352800e-08 TO=1.375050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.352800e-08 TO=1.375050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.441800e-08 TO=1.464050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.441800e-08 TO=1.464050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.441800e-08 TO=1.464050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.441800e-08 TO=1.464050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.441800e-08 TO=1.464050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.530800e-08 TO=1.553050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.530800e-08 TO=1.553050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.530800e-08 TO=1.553050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.530800e-08 TO=1.553050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.530800e-08 TO=1.553050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.619800e-08 TO=1.642050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.619800e-08 TO=1.642050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.619800e-08 TO=1.642050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.619800e-08 TO=1.642050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.619800e-08 TO=1.642050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.708800e-08 TO=1.731050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.708800e-08 TO=1.731050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.708800e-08 TO=1.731050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.708800e-08 TO=1.731050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.708800e-08 TO=1.731050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.797800e-08 TO=1.820050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.797800e-08 TO=1.820050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.797800e-08 TO=1.820050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.797800e-08 TO=1.820050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.797800e-08 TO=1.820050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.886800e-08 TO=1.909050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.886800e-08 TO=1.909050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.886800e-08 TO=1.909050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.886800e-08 TO=1.909050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.886800e-08 TO=1.909050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.975800e-08 TO=1.998050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.975800e-08 TO=1.998050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.975800e-08 TO=1.998050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.975800e-08 TO=1.998050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.975800e-08 TO=1.998050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.064800e-08 TO=2.087050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.064800e-08 TO=2.087050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.064800e-08 TO=2.087050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.064800e-08 TO=2.087050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.064800e-08 TO=2.087050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.153800e-08 TO=2.176050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.153800e-08 TO=2.176050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.153800e-08 TO=2.176050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.153800e-08 TO=2.176050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.153800e-08 TO=2.176050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.242800e-08 TO=2.265050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.242800e-08 TO=2.265050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.242800e-08 TO=2.265050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.242800e-08 TO=2.265050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.242800e-08 TO=2.265050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.331800e-08 TO=2.354050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.331800e-08 TO=2.354050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.331800e-08 TO=2.354050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.331800e-08 TO=2.354050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.331800e-08 TO=2.354050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.420800e-08 TO=2.443050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.420800e-08 TO=2.443050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.420800e-08 TO=2.443050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.420800e-08 TO=2.443050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.420800e-08 TO=2.443050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.509800e-08 TO=2.532050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.509800e-08 TO=2.532050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.509800e-08 TO=2.532050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.509800e-08 TO=2.532050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.509800e-08 TO=2.532050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.598800e-08 TO=2.621050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.598800e-08 TO=2.621050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.598800e-08 TO=2.621050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.598800e-08 TO=2.621050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.598800e-08 TO=2.621050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.687800e-08 TO=2.710050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.687800e-08 TO=2.710050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.687800e-08 TO=2.710050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.687800e-08 TO=2.710050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.687800e-08 TO=2.710050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.776800e-08 TO=2.799050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.776800e-08 TO=2.799050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.776800e-08 TO=2.799050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.776800e-08 TO=2.799050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.776800e-08 TO=2.799050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.865800e-08 TO=2.888050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.865800e-08 TO=2.888050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.865800e-08 TO=2.888050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.865800e-08 TO=2.888050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.865800e-08 TO=2.888050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.954800e-08 TO=2.977050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.954800e-08 TO=2.977050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.954800e-08 TO=2.977050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.954800e-08 TO=2.977050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.954800e-08 TO=2.977050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.043800e-08 TO=3.066050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.043800e-08 TO=3.066050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.043800e-08 TO=3.066050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.043800e-08 TO=3.066050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.043800e-08 TO=3.066050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.132800e-08 TO=3.155050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.132800e-08 TO=3.155050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.132800e-08 TO=3.155050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.132800e-08 TO=3.155050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.132800e-08 TO=3.155050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.221800e-08 TO=3.244050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.221800e-08 TO=3.244050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.221800e-08 TO=3.244050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.221800e-08 TO=3.244050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.221800e-08 TO=3.244050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.310800e-08 TO=3.333050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.310800e-08 TO=3.333050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.310800e-08 TO=3.333050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.310800e-08 TO=3.333050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.310800e-08 TO=3.333050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.399800e-08 TO=3.422050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.399800e-08 TO=3.422050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.399800e-08 TO=3.422050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.399800e-08 TO=3.422050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.399800e-08 TO=3.422050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.488800e-08 TO=3.511050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.488800e-08 TO=3.511050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.488800e-08 TO=3.511050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.488800e-08 TO=3.511050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.488800e-08 TO=3.511050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.577800e-08 TO=3.600050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.577800e-08 TO=3.600050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.577800e-08 TO=3.600050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.577800e-08 TO=3.600050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.577800e-08 TO=3.600050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.666800e-08 TO=3.689050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.666800e-08 TO=3.689050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.666800e-08 TO=3.689050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.666800e-08 TO=3.689050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.666800e-08 TO=3.689050e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=890.0 failures=$&nf"
destroy all
alterparam per=8.8000e-10
reset
tran 1p 3.696000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.696000e-09 TO=3.916000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.696000e-09 TO=3.916000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.696000e-09 TO=3.916000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.696000e-09 TO=3.916000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.696000e-09 TO=3.916000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.576000e-09 TO=4.796000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.576000e-09 TO=4.796000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.576000e-09 TO=4.796000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.576000e-09 TO=4.796000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.576000e-09 TO=4.796000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.456000e-09 TO=5.676000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.456000e-09 TO=5.676000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.456000e-09 TO=5.676000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.456000e-09 TO=5.676000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.456000e-09 TO=5.676000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.336000e-09 TO=6.556000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.336000e-09 TO=6.556000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.336000e-09 TO=6.556000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.336000e-09 TO=6.556000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.336000e-09 TO=6.556000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.216000e-09 TO=7.436000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.216000e-09 TO=7.436000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.216000e-09 TO=7.436000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.216000e-09 TO=7.436000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.216000e-09 TO=7.436000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.096000e-09 TO=8.316000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.096000e-09 TO=8.316000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.096000e-09 TO=8.316000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.096000e-09 TO=8.316000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.096000e-09 TO=8.316000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.976000e-09 TO=9.196000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.976000e-09 TO=9.196000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.976000e-09 TO=9.196000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.976000e-09 TO=9.196000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.976000e-09 TO=9.196000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.856000e-09 TO=1.007600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.856000e-09 TO=1.007600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.856000e-09 TO=1.007600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.856000e-09 TO=1.007600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.856000e-09 TO=1.007600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.073600e-08 TO=1.095600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.073600e-08 TO=1.095600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.073600e-08 TO=1.095600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.073600e-08 TO=1.095600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.073600e-08 TO=1.095600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.161600e-08 TO=1.183600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.161600e-08 TO=1.183600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.161600e-08 TO=1.183600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.161600e-08 TO=1.183600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.161600e-08 TO=1.183600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.249600e-08 TO=1.271600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.249600e-08 TO=1.271600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.249600e-08 TO=1.271600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.249600e-08 TO=1.271600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.249600e-08 TO=1.271600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.337600e-08 TO=1.359600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.337600e-08 TO=1.359600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.337600e-08 TO=1.359600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.337600e-08 TO=1.359600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.337600e-08 TO=1.359600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.425600e-08 TO=1.447600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.425600e-08 TO=1.447600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.425600e-08 TO=1.447600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.425600e-08 TO=1.447600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.425600e-08 TO=1.447600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.513600e-08 TO=1.535600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.513600e-08 TO=1.535600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.513600e-08 TO=1.535600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.513600e-08 TO=1.535600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.513600e-08 TO=1.535600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.601600e-08 TO=1.623600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.601600e-08 TO=1.623600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.601600e-08 TO=1.623600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.601600e-08 TO=1.623600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.601600e-08 TO=1.623600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.689600e-08 TO=1.711600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.689600e-08 TO=1.711600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.689600e-08 TO=1.711600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.689600e-08 TO=1.711600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.689600e-08 TO=1.711600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.777600e-08 TO=1.799600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.777600e-08 TO=1.799600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.777600e-08 TO=1.799600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.777600e-08 TO=1.799600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.777600e-08 TO=1.799600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.865600e-08 TO=1.887600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.865600e-08 TO=1.887600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.865600e-08 TO=1.887600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.865600e-08 TO=1.887600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.865600e-08 TO=1.887600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.953600e-08 TO=1.975600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.953600e-08 TO=1.975600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.953600e-08 TO=1.975600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.953600e-08 TO=1.975600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.953600e-08 TO=1.975600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.041600e-08 TO=2.063600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.041600e-08 TO=2.063600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.041600e-08 TO=2.063600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.041600e-08 TO=2.063600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.041600e-08 TO=2.063600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.129600e-08 TO=2.151600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.129600e-08 TO=2.151600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.129600e-08 TO=2.151600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.129600e-08 TO=2.151600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.129600e-08 TO=2.151600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.217600e-08 TO=2.239600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.217600e-08 TO=2.239600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.217600e-08 TO=2.239600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.217600e-08 TO=2.239600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.217600e-08 TO=2.239600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.305600e-08 TO=2.327600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.305600e-08 TO=2.327600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.305600e-08 TO=2.327600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.305600e-08 TO=2.327600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.305600e-08 TO=2.327600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.393600e-08 TO=2.415600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.393600e-08 TO=2.415600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.393600e-08 TO=2.415600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.393600e-08 TO=2.415600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.393600e-08 TO=2.415600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.481600e-08 TO=2.503600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.481600e-08 TO=2.503600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.481600e-08 TO=2.503600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.481600e-08 TO=2.503600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.481600e-08 TO=2.503600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.569600e-08 TO=2.591600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.569600e-08 TO=2.591600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.569600e-08 TO=2.591600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.569600e-08 TO=2.591600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.569600e-08 TO=2.591600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.657600e-08 TO=2.679600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.657600e-08 TO=2.679600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.657600e-08 TO=2.679600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.657600e-08 TO=2.679600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.657600e-08 TO=2.679600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.745600e-08 TO=2.767600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.745600e-08 TO=2.767600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.745600e-08 TO=2.767600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.745600e-08 TO=2.767600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.745600e-08 TO=2.767600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.833600e-08 TO=2.855600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.833600e-08 TO=2.855600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.833600e-08 TO=2.855600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.833600e-08 TO=2.855600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.833600e-08 TO=2.855600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.921600e-08 TO=2.943600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.921600e-08 TO=2.943600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.921600e-08 TO=2.943600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.921600e-08 TO=2.943600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.921600e-08 TO=2.943600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.009600e-08 TO=3.031600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.009600e-08 TO=3.031600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.009600e-08 TO=3.031600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.009600e-08 TO=3.031600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.009600e-08 TO=3.031600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.097600e-08 TO=3.119600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.097600e-08 TO=3.119600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.097600e-08 TO=3.119600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.097600e-08 TO=3.119600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.097600e-08 TO=3.119600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.185600e-08 TO=3.207600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.185600e-08 TO=3.207600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.185600e-08 TO=3.207600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.185600e-08 TO=3.207600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.185600e-08 TO=3.207600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.273600e-08 TO=3.295600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.273600e-08 TO=3.295600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.273600e-08 TO=3.295600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.273600e-08 TO=3.295600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.273600e-08 TO=3.295600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.361600e-08 TO=3.383600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.361600e-08 TO=3.383600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.361600e-08 TO=3.383600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.361600e-08 TO=3.383600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.361600e-08 TO=3.383600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.449600e-08 TO=3.471600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.449600e-08 TO=3.471600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.449600e-08 TO=3.471600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.449600e-08 TO=3.471600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.449600e-08 TO=3.471600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.537600e-08 TO=3.559600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.537600e-08 TO=3.559600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.537600e-08 TO=3.559600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.537600e-08 TO=3.559600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.537600e-08 TO=3.559600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.625600e-08 TO=3.647600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.625600e-08 TO=3.647600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.625600e-08 TO=3.647600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.625600e-08 TO=3.647600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.625600e-08 TO=3.647600e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=880.0 failures=$&nf"
destroy all
alterparam per=8.7000e-10
reset
tran 1p 3.654000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.654000e-09 TO=3.871500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.654000e-09 TO=3.871500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.654000e-09 TO=3.871500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.654000e-09 TO=3.871500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.654000e-09 TO=3.871500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.524000e-09 TO=4.741500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.524000e-09 TO=4.741500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.524000e-09 TO=4.741500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.524000e-09 TO=4.741500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.524000e-09 TO=4.741500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.394000e-09 TO=5.611500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.394000e-09 TO=5.611500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.394000e-09 TO=5.611500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.394000e-09 TO=5.611500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.394000e-09 TO=5.611500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.264000e-09 TO=6.481500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.264000e-09 TO=6.481500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.264000e-09 TO=6.481500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.264000e-09 TO=6.481500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.264000e-09 TO=6.481500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.134000e-09 TO=7.351500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.134000e-09 TO=7.351500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.134000e-09 TO=7.351500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.134000e-09 TO=7.351500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.134000e-09 TO=7.351500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.004000e-09 TO=8.221500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.004000e-09 TO=8.221500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.004000e-09 TO=8.221500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.004000e-09 TO=8.221500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.004000e-09 TO=8.221500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.874000e-09 TO=9.091500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.874000e-09 TO=9.091500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.874000e-09 TO=9.091500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.874000e-09 TO=9.091500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.874000e-09 TO=9.091500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.744000e-09 TO=9.961500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.744000e-09 TO=9.961500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.744000e-09 TO=9.961500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.744000e-09 TO=9.961500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.744000e-09 TO=9.961500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.061400e-08 TO=1.083150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.061400e-08 TO=1.083150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.061400e-08 TO=1.083150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.061400e-08 TO=1.083150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.061400e-08 TO=1.083150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.148400e-08 TO=1.170150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.148400e-08 TO=1.170150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.148400e-08 TO=1.170150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.148400e-08 TO=1.170150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.148400e-08 TO=1.170150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.235400e-08 TO=1.257150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.235400e-08 TO=1.257150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.235400e-08 TO=1.257150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.235400e-08 TO=1.257150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.235400e-08 TO=1.257150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.322400e-08 TO=1.344150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.322400e-08 TO=1.344150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.322400e-08 TO=1.344150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.322400e-08 TO=1.344150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.322400e-08 TO=1.344150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.409400e-08 TO=1.431150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.409400e-08 TO=1.431150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.409400e-08 TO=1.431150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.409400e-08 TO=1.431150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.409400e-08 TO=1.431150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.496400e-08 TO=1.518150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.496400e-08 TO=1.518150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.496400e-08 TO=1.518150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.496400e-08 TO=1.518150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.496400e-08 TO=1.518150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.583400e-08 TO=1.605150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.583400e-08 TO=1.605150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.583400e-08 TO=1.605150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.583400e-08 TO=1.605150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.583400e-08 TO=1.605150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.670400e-08 TO=1.692150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.670400e-08 TO=1.692150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.670400e-08 TO=1.692150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.670400e-08 TO=1.692150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.670400e-08 TO=1.692150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.757400e-08 TO=1.779150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.757400e-08 TO=1.779150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.757400e-08 TO=1.779150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.757400e-08 TO=1.779150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.757400e-08 TO=1.779150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.844400e-08 TO=1.866150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.844400e-08 TO=1.866150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.844400e-08 TO=1.866150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.844400e-08 TO=1.866150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.844400e-08 TO=1.866150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.931400e-08 TO=1.953150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.931400e-08 TO=1.953150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.931400e-08 TO=1.953150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.931400e-08 TO=1.953150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.931400e-08 TO=1.953150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.018400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.018400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.018400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.018400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.018400e-08 TO=2.040150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.105400e-08 TO=2.127150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.105400e-08 TO=2.127150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.105400e-08 TO=2.127150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.105400e-08 TO=2.127150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.105400e-08 TO=2.127150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.192400e-08 TO=2.214150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.192400e-08 TO=2.214150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.192400e-08 TO=2.214150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.192400e-08 TO=2.214150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.192400e-08 TO=2.214150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.279400e-08 TO=2.301150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.279400e-08 TO=2.301150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.279400e-08 TO=2.301150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.279400e-08 TO=2.301150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.279400e-08 TO=2.301150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.366400e-08 TO=2.388150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.366400e-08 TO=2.388150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.366400e-08 TO=2.388150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.366400e-08 TO=2.388150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.366400e-08 TO=2.388150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.453400e-08 TO=2.475150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.453400e-08 TO=2.475150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.453400e-08 TO=2.475150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.453400e-08 TO=2.475150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.453400e-08 TO=2.475150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.540400e-08 TO=2.562150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.540400e-08 TO=2.562150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.540400e-08 TO=2.562150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.540400e-08 TO=2.562150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.540400e-08 TO=2.562150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.627400e-08 TO=2.649150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.627400e-08 TO=2.649150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.627400e-08 TO=2.649150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.627400e-08 TO=2.649150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.627400e-08 TO=2.649150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.714400e-08 TO=2.736150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.714400e-08 TO=2.736150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.714400e-08 TO=2.736150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.714400e-08 TO=2.736150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.714400e-08 TO=2.736150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.801400e-08 TO=2.823150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.801400e-08 TO=2.823150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.801400e-08 TO=2.823150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.801400e-08 TO=2.823150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.801400e-08 TO=2.823150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.888400e-08 TO=2.910150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.888400e-08 TO=2.910150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.888400e-08 TO=2.910150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.888400e-08 TO=2.910150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.888400e-08 TO=2.910150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.975400e-08 TO=2.997150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.975400e-08 TO=2.997150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.975400e-08 TO=2.997150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.975400e-08 TO=2.997150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.975400e-08 TO=2.997150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.062400e-08 TO=3.084150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.062400e-08 TO=3.084150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.062400e-08 TO=3.084150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.062400e-08 TO=3.084150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.062400e-08 TO=3.084150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.149400e-08 TO=3.171150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.149400e-08 TO=3.171150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.149400e-08 TO=3.171150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.149400e-08 TO=3.171150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.149400e-08 TO=3.171150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.236400e-08 TO=3.258150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.236400e-08 TO=3.258150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.236400e-08 TO=3.258150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.236400e-08 TO=3.258150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.236400e-08 TO=3.258150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.323400e-08 TO=3.345150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.323400e-08 TO=3.345150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.323400e-08 TO=3.345150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.323400e-08 TO=3.345150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.323400e-08 TO=3.345150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.410400e-08 TO=3.432150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.410400e-08 TO=3.432150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.410400e-08 TO=3.432150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.410400e-08 TO=3.432150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.410400e-08 TO=3.432150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.497400e-08 TO=3.519150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.497400e-08 TO=3.519150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.497400e-08 TO=3.519150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.497400e-08 TO=3.519150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.497400e-08 TO=3.519150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.584400e-08 TO=3.606150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.584400e-08 TO=3.606150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.584400e-08 TO=3.606150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.584400e-08 TO=3.606150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.584400e-08 TO=3.606150e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=870.0 failures=$&nf"
destroy all
alterparam per=8.6000e-10
reset
tran 1p 3.612000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.612000e-09 TO=3.827000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.612000e-09 TO=3.827000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.612000e-09 TO=3.827000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.612000e-09 TO=3.827000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.612000e-09 TO=3.827000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.472000e-09 TO=4.687000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.472000e-09 TO=4.687000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.472000e-09 TO=4.687000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.472000e-09 TO=4.687000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.472000e-09 TO=4.687000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.332000e-09 TO=5.547000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.332000e-09 TO=5.547000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.332000e-09 TO=5.547000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.332000e-09 TO=5.547000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.332000e-09 TO=5.547000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.192000e-09 TO=6.407000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.192000e-09 TO=6.407000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.192000e-09 TO=6.407000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.192000e-09 TO=6.407000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.192000e-09 TO=6.407000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.052000e-09 TO=7.267000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.052000e-09 TO=7.267000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.052000e-09 TO=7.267000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.052000e-09 TO=7.267000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.052000e-09 TO=7.267000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.912000e-09 TO=8.127000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.912000e-09 TO=8.127000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.912000e-09 TO=8.127000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.912000e-09 TO=8.127000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.912000e-09 TO=8.127000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.772000e-09 TO=8.987000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.772000e-09 TO=8.987000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.772000e-09 TO=8.987000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.772000e-09 TO=8.987000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.772000e-09 TO=8.987000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.632000e-09 TO=9.847000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.632000e-09 TO=9.847000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.632000e-09 TO=9.847000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.632000e-09 TO=9.847000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.632000e-09 TO=9.847000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.049200e-08 TO=1.070700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.049200e-08 TO=1.070700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.049200e-08 TO=1.070700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.049200e-08 TO=1.070700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.049200e-08 TO=1.070700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.135200e-08 TO=1.156700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.135200e-08 TO=1.156700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.135200e-08 TO=1.156700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.135200e-08 TO=1.156700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.135200e-08 TO=1.156700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.221200e-08 TO=1.242700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.221200e-08 TO=1.242700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.221200e-08 TO=1.242700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.221200e-08 TO=1.242700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.221200e-08 TO=1.242700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.307200e-08 TO=1.328700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.307200e-08 TO=1.328700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.307200e-08 TO=1.328700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.307200e-08 TO=1.328700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.307200e-08 TO=1.328700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.393200e-08 TO=1.414700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.393200e-08 TO=1.414700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.393200e-08 TO=1.414700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.393200e-08 TO=1.414700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.393200e-08 TO=1.414700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.479200e-08 TO=1.500700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.479200e-08 TO=1.500700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.479200e-08 TO=1.500700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.479200e-08 TO=1.500700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.479200e-08 TO=1.500700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.565200e-08 TO=1.586700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.565200e-08 TO=1.586700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.565200e-08 TO=1.586700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.565200e-08 TO=1.586700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.565200e-08 TO=1.586700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.651200e-08 TO=1.672700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.651200e-08 TO=1.672700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.651200e-08 TO=1.672700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.651200e-08 TO=1.672700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.651200e-08 TO=1.672700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.737200e-08 TO=1.758700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.737200e-08 TO=1.758700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.737200e-08 TO=1.758700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.737200e-08 TO=1.758700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.737200e-08 TO=1.758700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.823200e-08 TO=1.844700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.823200e-08 TO=1.844700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.823200e-08 TO=1.844700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.823200e-08 TO=1.844700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.823200e-08 TO=1.844700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.909200e-08 TO=1.930700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.909200e-08 TO=1.930700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.909200e-08 TO=1.930700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.909200e-08 TO=1.930700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.909200e-08 TO=1.930700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.995200e-08 TO=2.016700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.995200e-08 TO=2.016700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.995200e-08 TO=2.016700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.995200e-08 TO=2.016700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.995200e-08 TO=2.016700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.081200e-08 TO=2.102700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.081200e-08 TO=2.102700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.081200e-08 TO=2.102700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.081200e-08 TO=2.102700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.081200e-08 TO=2.102700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.167200e-08 TO=2.188700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.167200e-08 TO=2.188700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.167200e-08 TO=2.188700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.167200e-08 TO=2.188700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.167200e-08 TO=2.188700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.253200e-08 TO=2.274700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.253200e-08 TO=2.274700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.253200e-08 TO=2.274700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.253200e-08 TO=2.274700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.253200e-08 TO=2.274700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.339200e-08 TO=2.360700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.339200e-08 TO=2.360700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.339200e-08 TO=2.360700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.339200e-08 TO=2.360700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.339200e-08 TO=2.360700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.425200e-08 TO=2.446700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.425200e-08 TO=2.446700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.425200e-08 TO=2.446700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.425200e-08 TO=2.446700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.425200e-08 TO=2.446700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.511200e-08 TO=2.532700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.511200e-08 TO=2.532700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.511200e-08 TO=2.532700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.511200e-08 TO=2.532700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.511200e-08 TO=2.532700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.597200e-08 TO=2.618700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.597200e-08 TO=2.618700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.597200e-08 TO=2.618700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.597200e-08 TO=2.618700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.597200e-08 TO=2.618700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.683200e-08 TO=2.704700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.683200e-08 TO=2.704700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.683200e-08 TO=2.704700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.683200e-08 TO=2.704700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.683200e-08 TO=2.704700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.769200e-08 TO=2.790700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.769200e-08 TO=2.790700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.769200e-08 TO=2.790700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.769200e-08 TO=2.790700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.769200e-08 TO=2.790700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.855200e-08 TO=2.876700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.855200e-08 TO=2.876700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.855200e-08 TO=2.876700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.855200e-08 TO=2.876700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.855200e-08 TO=2.876700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.941200e-08 TO=2.962700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.941200e-08 TO=2.962700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.941200e-08 TO=2.962700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.941200e-08 TO=2.962700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.941200e-08 TO=2.962700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.027200e-08 TO=3.048700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.027200e-08 TO=3.048700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.027200e-08 TO=3.048700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.027200e-08 TO=3.048700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.027200e-08 TO=3.048700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.113200e-08 TO=3.134700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.113200e-08 TO=3.134700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.113200e-08 TO=3.134700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.113200e-08 TO=3.134700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.113200e-08 TO=3.134700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.199200e-08 TO=3.220700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.199200e-08 TO=3.220700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.199200e-08 TO=3.220700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.199200e-08 TO=3.220700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.199200e-08 TO=3.220700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.285200e-08 TO=3.306700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.285200e-08 TO=3.306700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.285200e-08 TO=3.306700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.285200e-08 TO=3.306700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.285200e-08 TO=3.306700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.371200e-08 TO=3.392700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.371200e-08 TO=3.392700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.371200e-08 TO=3.392700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.371200e-08 TO=3.392700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.371200e-08 TO=3.392700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.457200e-08 TO=3.478700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.457200e-08 TO=3.478700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.457200e-08 TO=3.478700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.457200e-08 TO=3.478700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.457200e-08 TO=3.478700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.543200e-08 TO=3.564700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.543200e-08 TO=3.564700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.543200e-08 TO=3.564700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.543200e-08 TO=3.564700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.543200e-08 TO=3.564700e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=860.0 failures=$&nf"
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
alterparam per=8.4000e-10
reset
tran 1p 3.528000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.528000e-09 TO=3.738000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.528000e-09 TO=3.738000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.528000e-09 TO=3.738000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.528000e-09 TO=3.738000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.528000e-09 TO=3.738000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.368000e-09 TO=4.578000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.368000e-09 TO=4.578000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.368000e-09 TO=4.578000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.368000e-09 TO=4.578000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.368000e-09 TO=4.578000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.208000e-09 TO=5.418000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.208000e-09 TO=5.418000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.208000e-09 TO=5.418000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.208000e-09 TO=5.418000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.208000e-09 TO=5.418000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.048000e-09 TO=6.258000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=6.048000e-09 TO=6.258000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=6.048000e-09 TO=6.258000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.048000e-09 TO=6.258000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.048000e-09 TO=6.258000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.888000e-09 TO=7.098000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.888000e-09 TO=7.098000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.888000e-09 TO=7.098000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.888000e-09 TO=7.098000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.888000e-09 TO=7.098000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.728000e-09 TO=7.938000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.728000e-09 TO=7.938000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.728000e-09 TO=7.938000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.728000e-09 TO=7.938000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.728000e-09 TO=7.938000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.568000e-09 TO=8.778000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.568000e-09 TO=8.778000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.568000e-09 TO=8.778000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.568000e-09 TO=8.778000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.568000e-09 TO=8.778000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.408000e-09 TO=9.618000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.408000e-09 TO=9.618000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.408000e-09 TO=9.618000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.408000e-09 TO=9.618000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.408000e-09 TO=9.618000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.024800e-08 TO=1.045800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.024800e-08 TO=1.045800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.024800e-08 TO=1.045800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.024800e-08 TO=1.045800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.024800e-08 TO=1.045800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.108800e-08 TO=1.129800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.108800e-08 TO=1.129800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.108800e-08 TO=1.129800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.108800e-08 TO=1.129800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.108800e-08 TO=1.129800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.192800e-08 TO=1.213800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.192800e-08 TO=1.213800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.192800e-08 TO=1.213800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.192800e-08 TO=1.213800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.192800e-08 TO=1.213800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.276800e-08 TO=1.297800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.276800e-08 TO=1.297800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.276800e-08 TO=1.297800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.276800e-08 TO=1.297800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.276800e-08 TO=1.297800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.360800e-08 TO=1.381800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.360800e-08 TO=1.381800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.360800e-08 TO=1.381800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.360800e-08 TO=1.381800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.360800e-08 TO=1.381800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.444800e-08 TO=1.465800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.444800e-08 TO=1.465800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.444800e-08 TO=1.465800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.444800e-08 TO=1.465800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.444800e-08 TO=1.465800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.528800e-08 TO=1.549800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.528800e-08 TO=1.549800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.528800e-08 TO=1.549800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.528800e-08 TO=1.549800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.528800e-08 TO=1.549800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.612800e-08 TO=1.633800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.612800e-08 TO=1.633800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.612800e-08 TO=1.633800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.612800e-08 TO=1.633800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.612800e-08 TO=1.633800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.696800e-08 TO=1.717800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.696800e-08 TO=1.717800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.696800e-08 TO=1.717800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.696800e-08 TO=1.717800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.696800e-08 TO=1.717800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.780800e-08 TO=1.801800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.780800e-08 TO=1.801800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.780800e-08 TO=1.801800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.780800e-08 TO=1.801800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.780800e-08 TO=1.801800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.864800e-08 TO=1.885800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.864800e-08 TO=1.885800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.864800e-08 TO=1.885800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.864800e-08 TO=1.885800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.864800e-08 TO=1.885800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.948800e-08 TO=1.969800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.948800e-08 TO=1.969800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.948800e-08 TO=1.969800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.948800e-08 TO=1.969800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.948800e-08 TO=1.969800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.032800e-08 TO=2.053800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.032800e-08 TO=2.053800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.032800e-08 TO=2.053800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.032800e-08 TO=2.053800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.032800e-08 TO=2.053800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.116800e-08 TO=2.137800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.116800e-08 TO=2.137800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.116800e-08 TO=2.137800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.116800e-08 TO=2.137800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.116800e-08 TO=2.137800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.200800e-08 TO=2.221800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.200800e-08 TO=2.221800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.200800e-08 TO=2.221800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.200800e-08 TO=2.221800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.200800e-08 TO=2.221800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.284800e-08 TO=2.305800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.284800e-08 TO=2.305800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.284800e-08 TO=2.305800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.284800e-08 TO=2.305800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.284800e-08 TO=2.305800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.368800e-08 TO=2.389800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.368800e-08 TO=2.389800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.368800e-08 TO=2.389800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.368800e-08 TO=2.389800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.368800e-08 TO=2.389800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.452800e-08 TO=2.473800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.452800e-08 TO=2.473800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.452800e-08 TO=2.473800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.452800e-08 TO=2.473800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.452800e-08 TO=2.473800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.536800e-08 TO=2.557800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.536800e-08 TO=2.557800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.536800e-08 TO=2.557800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.536800e-08 TO=2.557800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.536800e-08 TO=2.557800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.620800e-08 TO=2.641800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.620800e-08 TO=2.641800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.620800e-08 TO=2.641800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.620800e-08 TO=2.641800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.620800e-08 TO=2.641800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.704800e-08 TO=2.725800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.704800e-08 TO=2.725800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.704800e-08 TO=2.725800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.704800e-08 TO=2.725800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.704800e-08 TO=2.725800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.788800e-08 TO=2.809800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.788800e-08 TO=2.809800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.788800e-08 TO=2.809800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.788800e-08 TO=2.809800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.788800e-08 TO=2.809800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.872800e-08 TO=2.893800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.872800e-08 TO=2.893800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.872800e-08 TO=2.893800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.872800e-08 TO=2.893800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.872800e-08 TO=2.893800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.956800e-08 TO=2.977800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.956800e-08 TO=2.977800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.956800e-08 TO=2.977800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.956800e-08 TO=2.977800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.956800e-08 TO=2.977800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.040800e-08 TO=3.061800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.040800e-08 TO=3.061800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.040800e-08 TO=3.061800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.040800e-08 TO=3.061800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.040800e-08 TO=3.061800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.124800e-08 TO=3.145800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.124800e-08 TO=3.145800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.124800e-08 TO=3.145800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.124800e-08 TO=3.145800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.124800e-08 TO=3.145800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.208800e-08 TO=3.229800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.208800e-08 TO=3.229800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.208800e-08 TO=3.229800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.208800e-08 TO=3.229800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.208800e-08 TO=3.229800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.292800e-08 TO=3.313800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.292800e-08 TO=3.313800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.292800e-08 TO=3.313800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.292800e-08 TO=3.313800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.292800e-08 TO=3.313800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.376800e-08 TO=3.397800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.376800e-08 TO=3.397800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.376800e-08 TO=3.397800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.376800e-08 TO=3.397800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.376800e-08 TO=3.397800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.460800e-08 TO=3.481800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.460800e-08 TO=3.481800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.460800e-08 TO=3.481800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.460800e-08 TO=3.481800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.460800e-08 TO=3.481800e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=840.0 failures=$&nf"
destroy all
alterparam per=8.3000e-10
reset
tran 1p 3.486000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.486000e-09 TO=3.693500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.486000e-09 TO=3.693500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.486000e-09 TO=3.693500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.486000e-09 TO=3.693500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.486000e-09 TO=3.693500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.316000e-09 TO=4.523500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.316000e-09 TO=4.523500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.316000e-09 TO=4.523500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.316000e-09 TO=4.523500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.316000e-09 TO=4.523500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.146000e-09 TO=5.353500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.146000e-09 TO=5.353500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.146000e-09 TO=5.353500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.146000e-09 TO=5.353500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.146000e-09 TO=5.353500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.976000e-09 TO=6.183500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.976000e-09 TO=6.183500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.976000e-09 TO=6.183500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.976000e-09 TO=6.183500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.976000e-09 TO=6.183500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.806000e-09 TO=7.013500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.806000e-09 TO=7.013500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.806000e-09 TO=7.013500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.806000e-09 TO=7.013500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.806000e-09 TO=7.013500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.636000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.636000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.636000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.636000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.636000e-09 TO=7.843500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.466000e-09 TO=8.673500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.466000e-09 TO=8.673500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.466000e-09 TO=8.673500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.466000e-09 TO=8.673500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.466000e-09 TO=8.673500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.296000e-09 TO=9.503500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.296000e-09 TO=9.503500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.296000e-09 TO=9.503500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.296000e-09 TO=9.503500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.296000e-09 TO=9.503500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.012600e-08 TO=1.033350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.012600e-08 TO=1.033350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.012600e-08 TO=1.033350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.012600e-08 TO=1.033350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.012600e-08 TO=1.033350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.095600e-08 TO=1.116350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.095600e-08 TO=1.116350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.095600e-08 TO=1.116350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.095600e-08 TO=1.116350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.095600e-08 TO=1.116350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.178600e-08 TO=1.199350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.178600e-08 TO=1.199350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.178600e-08 TO=1.199350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.178600e-08 TO=1.199350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.178600e-08 TO=1.199350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.261600e-08 TO=1.282350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.261600e-08 TO=1.282350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.261600e-08 TO=1.282350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.261600e-08 TO=1.282350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.261600e-08 TO=1.282350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.344600e-08 TO=1.365350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.344600e-08 TO=1.365350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.344600e-08 TO=1.365350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.344600e-08 TO=1.365350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.344600e-08 TO=1.365350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.427600e-08 TO=1.448350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.427600e-08 TO=1.448350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.427600e-08 TO=1.448350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.427600e-08 TO=1.448350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.427600e-08 TO=1.448350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.510600e-08 TO=1.531350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.510600e-08 TO=1.531350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.510600e-08 TO=1.531350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.510600e-08 TO=1.531350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.510600e-08 TO=1.531350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.593600e-08 TO=1.614350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.593600e-08 TO=1.614350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.593600e-08 TO=1.614350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.593600e-08 TO=1.614350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.593600e-08 TO=1.614350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.676600e-08 TO=1.697350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.676600e-08 TO=1.697350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.676600e-08 TO=1.697350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.676600e-08 TO=1.697350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.676600e-08 TO=1.697350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.759600e-08 TO=1.780350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.759600e-08 TO=1.780350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.759600e-08 TO=1.780350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.759600e-08 TO=1.780350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.759600e-08 TO=1.780350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.842600e-08 TO=1.863350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.842600e-08 TO=1.863350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.842600e-08 TO=1.863350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.842600e-08 TO=1.863350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.842600e-08 TO=1.863350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.925600e-08 TO=1.946350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.925600e-08 TO=1.946350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.925600e-08 TO=1.946350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.925600e-08 TO=1.946350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.925600e-08 TO=1.946350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.008600e-08 TO=2.029350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.008600e-08 TO=2.029350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.008600e-08 TO=2.029350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.008600e-08 TO=2.029350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.008600e-08 TO=2.029350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.091600e-08 TO=2.112350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.091600e-08 TO=2.112350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.091600e-08 TO=2.112350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.091600e-08 TO=2.112350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.091600e-08 TO=2.112350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.174600e-08 TO=2.195350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.174600e-08 TO=2.195350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.174600e-08 TO=2.195350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.174600e-08 TO=2.195350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.174600e-08 TO=2.195350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.257600e-08 TO=2.278350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.257600e-08 TO=2.278350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.257600e-08 TO=2.278350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.257600e-08 TO=2.278350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.257600e-08 TO=2.278350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.340600e-08 TO=2.361350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.340600e-08 TO=2.361350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.340600e-08 TO=2.361350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.340600e-08 TO=2.361350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.340600e-08 TO=2.361350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.423600e-08 TO=2.444350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.423600e-08 TO=2.444350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.423600e-08 TO=2.444350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.423600e-08 TO=2.444350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.423600e-08 TO=2.444350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.506600e-08 TO=2.527350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.506600e-08 TO=2.527350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.506600e-08 TO=2.527350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.506600e-08 TO=2.527350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.506600e-08 TO=2.527350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.589600e-08 TO=2.610350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.589600e-08 TO=2.610350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.589600e-08 TO=2.610350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.589600e-08 TO=2.610350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.589600e-08 TO=2.610350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.672600e-08 TO=2.693350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.672600e-08 TO=2.693350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.672600e-08 TO=2.693350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.672600e-08 TO=2.693350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.672600e-08 TO=2.693350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.755600e-08 TO=2.776350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.755600e-08 TO=2.776350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.755600e-08 TO=2.776350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.755600e-08 TO=2.776350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.755600e-08 TO=2.776350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.838600e-08 TO=2.859350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.838600e-08 TO=2.859350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.838600e-08 TO=2.859350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.838600e-08 TO=2.859350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.838600e-08 TO=2.859350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.921600e-08 TO=2.942350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.921600e-08 TO=2.942350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.921600e-08 TO=2.942350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.921600e-08 TO=2.942350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.921600e-08 TO=2.942350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.004600e-08 TO=3.025350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.004600e-08 TO=3.025350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.004600e-08 TO=3.025350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.004600e-08 TO=3.025350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.004600e-08 TO=3.025350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.087600e-08 TO=3.108350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.087600e-08 TO=3.108350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.087600e-08 TO=3.108350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.087600e-08 TO=3.108350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.087600e-08 TO=3.108350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.170600e-08 TO=3.191350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.170600e-08 TO=3.191350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.170600e-08 TO=3.191350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.170600e-08 TO=3.191350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.170600e-08 TO=3.191350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.253600e-08 TO=3.274350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.253600e-08 TO=3.274350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.253600e-08 TO=3.274350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.253600e-08 TO=3.274350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.253600e-08 TO=3.274350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.336600e-08 TO=3.357350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.336600e-08 TO=3.357350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.336600e-08 TO=3.357350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.336600e-08 TO=3.357350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.336600e-08 TO=3.357350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.419600e-08 TO=3.440350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.419600e-08 TO=3.440350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.419600e-08 TO=3.440350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.419600e-08 TO=3.440350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.419600e-08 TO=3.440350e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=830.0 failures=$&nf"
destroy all
alterparam per=8.2000e-10
reset
tran 1p 3.444000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.444000e-09 TO=3.649000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.444000e-09 TO=3.649000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.444000e-09 TO=3.649000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.444000e-09 TO=3.649000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.444000e-09 TO=3.649000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.264000e-09 TO=4.469000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.264000e-09 TO=4.469000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.264000e-09 TO=4.469000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.264000e-09 TO=4.469000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.264000e-09 TO=4.469000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.084000e-09 TO=5.289000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.084000e-09 TO=5.289000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.084000e-09 TO=5.289000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.084000e-09 TO=5.289000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.084000e-09 TO=5.289000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.904000e-09 TO=6.109000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.904000e-09 TO=6.109000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.904000e-09 TO=6.109000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.904000e-09 TO=6.109000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.904000e-09 TO=6.109000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.724000e-09 TO=6.929000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.724000e-09 TO=6.929000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.724000e-09 TO=6.929000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.724000e-09 TO=6.929000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.724000e-09 TO=6.929000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.544000e-09 TO=7.749000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.544000e-09 TO=7.749000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.544000e-09 TO=7.749000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.544000e-09 TO=7.749000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.544000e-09 TO=7.749000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.364000e-09 TO=8.569000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.364000e-09 TO=8.569000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.364000e-09 TO=8.569000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.364000e-09 TO=8.569000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.364000e-09 TO=8.569000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.184000e-09 TO=9.389000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.184000e-09 TO=9.389000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.184000e-09 TO=9.389000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.184000e-09 TO=9.389000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.184000e-09 TO=9.389000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.000400e-08 TO=1.020900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.000400e-08 TO=1.020900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.000400e-08 TO=1.020900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.000400e-08 TO=1.020900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.000400e-08 TO=1.020900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.082400e-08 TO=1.102900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.082400e-08 TO=1.102900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.082400e-08 TO=1.102900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.082400e-08 TO=1.102900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.082400e-08 TO=1.102900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.164400e-08 TO=1.184900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.164400e-08 TO=1.184900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.164400e-08 TO=1.184900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.164400e-08 TO=1.184900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.164400e-08 TO=1.184900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.246400e-08 TO=1.266900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.246400e-08 TO=1.266900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.246400e-08 TO=1.266900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.246400e-08 TO=1.266900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.246400e-08 TO=1.266900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.328400e-08 TO=1.348900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.328400e-08 TO=1.348900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.328400e-08 TO=1.348900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.328400e-08 TO=1.348900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.328400e-08 TO=1.348900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.410400e-08 TO=1.430900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.410400e-08 TO=1.430900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.410400e-08 TO=1.430900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.410400e-08 TO=1.430900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.410400e-08 TO=1.430900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.492400e-08 TO=1.512900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.492400e-08 TO=1.512900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.492400e-08 TO=1.512900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.492400e-08 TO=1.512900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.492400e-08 TO=1.512900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.574400e-08 TO=1.594900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.574400e-08 TO=1.594900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.574400e-08 TO=1.594900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.574400e-08 TO=1.594900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.574400e-08 TO=1.594900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.656400e-08 TO=1.676900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.656400e-08 TO=1.676900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.656400e-08 TO=1.676900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.656400e-08 TO=1.676900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.656400e-08 TO=1.676900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.738400e-08 TO=1.758900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.738400e-08 TO=1.758900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.738400e-08 TO=1.758900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.738400e-08 TO=1.758900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.738400e-08 TO=1.758900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.820400e-08 TO=1.840900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.820400e-08 TO=1.840900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.820400e-08 TO=1.840900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.820400e-08 TO=1.840900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.820400e-08 TO=1.840900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.902400e-08 TO=1.922900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.902400e-08 TO=1.922900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.902400e-08 TO=1.922900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.902400e-08 TO=1.922900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.902400e-08 TO=1.922900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.984400e-08 TO=2.004900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.984400e-08 TO=2.004900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.984400e-08 TO=2.004900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.984400e-08 TO=2.004900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.984400e-08 TO=2.004900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.066400e-08 TO=2.086900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.066400e-08 TO=2.086900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.066400e-08 TO=2.086900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.066400e-08 TO=2.086900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.066400e-08 TO=2.086900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.148400e-08 TO=2.168900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.148400e-08 TO=2.168900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.148400e-08 TO=2.168900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.148400e-08 TO=2.168900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.148400e-08 TO=2.168900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.230400e-08 TO=2.250900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.230400e-08 TO=2.250900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.230400e-08 TO=2.250900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.230400e-08 TO=2.250900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.230400e-08 TO=2.250900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.312400e-08 TO=2.332900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.312400e-08 TO=2.332900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.312400e-08 TO=2.332900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.312400e-08 TO=2.332900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.312400e-08 TO=2.332900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.394400e-08 TO=2.414900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.394400e-08 TO=2.414900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.394400e-08 TO=2.414900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.394400e-08 TO=2.414900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.394400e-08 TO=2.414900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.476400e-08 TO=2.496900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.476400e-08 TO=2.496900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.476400e-08 TO=2.496900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.476400e-08 TO=2.496900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.476400e-08 TO=2.496900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.558400e-08 TO=2.578900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.558400e-08 TO=2.578900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.558400e-08 TO=2.578900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.558400e-08 TO=2.578900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.558400e-08 TO=2.578900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.640400e-08 TO=2.660900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.640400e-08 TO=2.660900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.640400e-08 TO=2.660900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.640400e-08 TO=2.660900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.640400e-08 TO=2.660900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.722400e-08 TO=2.742900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.722400e-08 TO=2.742900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.722400e-08 TO=2.742900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.722400e-08 TO=2.742900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.722400e-08 TO=2.742900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.804400e-08 TO=2.824900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.804400e-08 TO=2.824900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.804400e-08 TO=2.824900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.804400e-08 TO=2.824900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.804400e-08 TO=2.824900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.886400e-08 TO=2.906900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.886400e-08 TO=2.906900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.886400e-08 TO=2.906900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.886400e-08 TO=2.906900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.886400e-08 TO=2.906900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.968400e-08 TO=2.988900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.968400e-08 TO=2.988900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.968400e-08 TO=2.988900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.968400e-08 TO=2.988900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.968400e-08 TO=2.988900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.050400e-08 TO=3.070900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.050400e-08 TO=3.070900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.050400e-08 TO=3.070900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.050400e-08 TO=3.070900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.050400e-08 TO=3.070900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.132400e-08 TO=3.152900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.132400e-08 TO=3.152900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.132400e-08 TO=3.152900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.132400e-08 TO=3.152900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.132400e-08 TO=3.152900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.214400e-08 TO=3.234900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.214400e-08 TO=3.234900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.214400e-08 TO=3.234900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.214400e-08 TO=3.234900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.214400e-08 TO=3.234900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.296400e-08 TO=3.316900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.296400e-08 TO=3.316900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.296400e-08 TO=3.316900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.296400e-08 TO=3.316900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.296400e-08 TO=3.316900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.378400e-08 TO=3.398900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.378400e-08 TO=3.398900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.378400e-08 TO=3.398900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.378400e-08 TO=3.398900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.378400e-08 TO=3.398900e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=820.0 failures=$&nf"
destroy all
alterparam per=8.1000e-10
reset
tran 1p 3.402000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.402000e-09 TO=3.604500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.402000e-09 TO=3.604500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.402000e-09 TO=3.604500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.402000e-09 TO=3.604500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.402000e-09 TO=3.604500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.212000e-09 TO=4.414500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.212000e-09 TO=4.414500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.212000e-09 TO=4.414500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.212000e-09 TO=4.414500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.212000e-09 TO=4.414500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.022000e-09 TO=5.224500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.022000e-09 TO=5.224500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.022000e-09 TO=5.224500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.022000e-09 TO=5.224500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.022000e-09 TO=5.224500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.832000e-09 TO=6.034500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.832000e-09 TO=6.034500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.832000e-09 TO=6.034500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.832000e-09 TO=6.034500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.832000e-09 TO=6.034500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.642000e-09 TO=6.844500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.642000e-09 TO=6.844500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.642000e-09 TO=6.844500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.642000e-09 TO=6.844500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.642000e-09 TO=6.844500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.452000e-09 TO=7.654500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.452000e-09 TO=7.654500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.452000e-09 TO=7.654500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.452000e-09 TO=7.654500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.452000e-09 TO=7.654500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.262000e-09 TO=8.464500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.262000e-09 TO=8.464500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.262000e-09 TO=8.464500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.262000e-09 TO=8.464500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.262000e-09 TO=8.464500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.072000e-09 TO=9.274500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.072000e-09 TO=9.274500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.072000e-09 TO=9.274500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.072000e-09 TO=9.274500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.072000e-09 TO=9.274500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.882000e-09 TO=1.008450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.882000e-09 TO=1.008450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.882000e-09 TO=1.008450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.882000e-09 TO=1.008450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.882000e-09 TO=1.008450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.069200e-08 TO=1.089450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.069200e-08 TO=1.089450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.069200e-08 TO=1.089450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.069200e-08 TO=1.089450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.069200e-08 TO=1.089450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.150200e-08 TO=1.170450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.150200e-08 TO=1.170450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.150200e-08 TO=1.170450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.150200e-08 TO=1.170450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.150200e-08 TO=1.170450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.231200e-08 TO=1.251450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.231200e-08 TO=1.251450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.231200e-08 TO=1.251450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.231200e-08 TO=1.251450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.231200e-08 TO=1.251450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.312200e-08 TO=1.332450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.312200e-08 TO=1.332450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.312200e-08 TO=1.332450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.312200e-08 TO=1.332450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.312200e-08 TO=1.332450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.393200e-08 TO=1.413450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.393200e-08 TO=1.413450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.393200e-08 TO=1.413450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.393200e-08 TO=1.413450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.393200e-08 TO=1.413450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.474200e-08 TO=1.494450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.474200e-08 TO=1.494450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.474200e-08 TO=1.494450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.474200e-08 TO=1.494450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.474200e-08 TO=1.494450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.555200e-08 TO=1.575450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.555200e-08 TO=1.575450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.555200e-08 TO=1.575450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.555200e-08 TO=1.575450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.555200e-08 TO=1.575450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.636200e-08 TO=1.656450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.636200e-08 TO=1.656450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.636200e-08 TO=1.656450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.636200e-08 TO=1.656450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.636200e-08 TO=1.656450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.717200e-08 TO=1.737450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.717200e-08 TO=1.737450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.717200e-08 TO=1.737450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.717200e-08 TO=1.737450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.717200e-08 TO=1.737450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.798200e-08 TO=1.818450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.798200e-08 TO=1.818450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.798200e-08 TO=1.818450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.798200e-08 TO=1.818450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.798200e-08 TO=1.818450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.879200e-08 TO=1.899450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.879200e-08 TO=1.899450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.879200e-08 TO=1.899450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.879200e-08 TO=1.899450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.879200e-08 TO=1.899450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.960200e-08 TO=1.980450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.960200e-08 TO=1.980450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.960200e-08 TO=1.980450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.960200e-08 TO=1.980450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.960200e-08 TO=1.980450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.041200e-08 TO=2.061450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.041200e-08 TO=2.061450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.041200e-08 TO=2.061450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.041200e-08 TO=2.061450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.041200e-08 TO=2.061450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.122200e-08 TO=2.142450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.122200e-08 TO=2.142450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.122200e-08 TO=2.142450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.122200e-08 TO=2.142450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.122200e-08 TO=2.142450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.203200e-08 TO=2.223450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.203200e-08 TO=2.223450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.203200e-08 TO=2.223450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.203200e-08 TO=2.223450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.203200e-08 TO=2.223450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.284200e-08 TO=2.304450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.284200e-08 TO=2.304450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.284200e-08 TO=2.304450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.284200e-08 TO=2.304450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.284200e-08 TO=2.304450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.365200e-08 TO=2.385450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.365200e-08 TO=2.385450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.365200e-08 TO=2.385450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.365200e-08 TO=2.385450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.365200e-08 TO=2.385450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.446200e-08 TO=2.466450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.446200e-08 TO=2.466450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.446200e-08 TO=2.466450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.446200e-08 TO=2.466450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.446200e-08 TO=2.466450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.527200e-08 TO=2.547450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.527200e-08 TO=2.547450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.527200e-08 TO=2.547450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.527200e-08 TO=2.547450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.527200e-08 TO=2.547450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.608200e-08 TO=2.628450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.608200e-08 TO=2.628450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.608200e-08 TO=2.628450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.608200e-08 TO=2.628450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.608200e-08 TO=2.628450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.689200e-08 TO=2.709450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.689200e-08 TO=2.709450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.689200e-08 TO=2.709450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.689200e-08 TO=2.709450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.689200e-08 TO=2.709450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.770200e-08 TO=2.790450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.770200e-08 TO=2.790450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.770200e-08 TO=2.790450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.770200e-08 TO=2.790450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.770200e-08 TO=2.790450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.851200e-08 TO=2.871450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.851200e-08 TO=2.871450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.851200e-08 TO=2.871450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.851200e-08 TO=2.871450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.851200e-08 TO=2.871450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.932200e-08 TO=2.952450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.932200e-08 TO=2.952450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.932200e-08 TO=2.952450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.932200e-08 TO=2.952450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.932200e-08 TO=2.952450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.013200e-08 TO=3.033450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.013200e-08 TO=3.033450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.013200e-08 TO=3.033450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.013200e-08 TO=3.033450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.013200e-08 TO=3.033450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.094200e-08 TO=3.114450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.094200e-08 TO=3.114450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.094200e-08 TO=3.114450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.094200e-08 TO=3.114450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.094200e-08 TO=3.114450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.175200e-08 TO=3.195450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.175200e-08 TO=3.195450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.175200e-08 TO=3.195450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.175200e-08 TO=3.195450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.175200e-08 TO=3.195450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.256200e-08 TO=3.276450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.256200e-08 TO=3.276450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.256200e-08 TO=3.276450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.256200e-08 TO=3.276450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.256200e-08 TO=3.276450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.337200e-08 TO=3.357450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.337200e-08 TO=3.357450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.337200e-08 TO=3.357450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.337200e-08 TO=3.357450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.337200e-08 TO=3.357450e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=810.0 failures=$&nf"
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
alterparam per=7.9000e-10
reset
tran 1p 3.318000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.318000e-09 TO=3.515500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.318000e-09 TO=3.515500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.318000e-09 TO=3.515500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.318000e-09 TO=3.515500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.318000e-09 TO=3.515500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.108000e-09 TO=4.305500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.108000e-09 TO=4.305500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.108000e-09 TO=4.305500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.108000e-09 TO=4.305500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.108000e-09 TO=4.305500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.898000e-09 TO=5.095500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.898000e-09 TO=5.095500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.898000e-09 TO=5.095500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.898000e-09 TO=5.095500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.898000e-09 TO=5.095500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.688000e-09 TO=5.885500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.688000e-09 TO=5.885500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.688000e-09 TO=5.885500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.688000e-09 TO=5.885500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.688000e-09 TO=5.885500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.478000e-09 TO=6.675500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.478000e-09 TO=6.675500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.478000e-09 TO=6.675500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.478000e-09 TO=6.675500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.478000e-09 TO=6.675500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.268000e-09 TO=7.465500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.268000e-09 TO=7.465500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.268000e-09 TO=7.465500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.268000e-09 TO=7.465500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.268000e-09 TO=7.465500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.058000e-09 TO=8.255500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.058000e-09 TO=8.255500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.058000e-09 TO=8.255500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.058000e-09 TO=8.255500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.058000e-09 TO=8.255500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.848000e-09 TO=9.045500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.848000e-09 TO=9.045500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.848000e-09 TO=9.045500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.848000e-09 TO=9.045500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.848000e-09 TO=9.045500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.638000e-09 TO=9.835500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.638000e-09 TO=9.835500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.638000e-09 TO=9.835500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.638000e-09 TO=9.835500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.638000e-09 TO=9.835500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.042800e-08 TO=1.062550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.042800e-08 TO=1.062550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.042800e-08 TO=1.062550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.042800e-08 TO=1.062550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.042800e-08 TO=1.062550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.121800e-08 TO=1.141550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.121800e-08 TO=1.141550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.121800e-08 TO=1.141550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.121800e-08 TO=1.141550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.121800e-08 TO=1.141550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.200800e-08 TO=1.220550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.200800e-08 TO=1.220550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.200800e-08 TO=1.220550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.200800e-08 TO=1.220550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.200800e-08 TO=1.220550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.279800e-08 TO=1.299550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.279800e-08 TO=1.299550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.279800e-08 TO=1.299550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.279800e-08 TO=1.299550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.279800e-08 TO=1.299550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.358800e-08 TO=1.378550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.358800e-08 TO=1.378550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.358800e-08 TO=1.378550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.358800e-08 TO=1.378550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.358800e-08 TO=1.378550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.437800e-08 TO=1.457550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.437800e-08 TO=1.457550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.437800e-08 TO=1.457550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.437800e-08 TO=1.457550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.437800e-08 TO=1.457550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.516800e-08 TO=1.536550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.516800e-08 TO=1.536550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.516800e-08 TO=1.536550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.516800e-08 TO=1.536550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.516800e-08 TO=1.536550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.595800e-08 TO=1.615550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.595800e-08 TO=1.615550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.595800e-08 TO=1.615550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.595800e-08 TO=1.615550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.595800e-08 TO=1.615550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.674800e-08 TO=1.694550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.674800e-08 TO=1.694550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.674800e-08 TO=1.694550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.674800e-08 TO=1.694550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.674800e-08 TO=1.694550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.753800e-08 TO=1.773550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.753800e-08 TO=1.773550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.753800e-08 TO=1.773550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.753800e-08 TO=1.773550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.753800e-08 TO=1.773550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.832800e-08 TO=1.852550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.832800e-08 TO=1.852550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.832800e-08 TO=1.852550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.832800e-08 TO=1.852550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.832800e-08 TO=1.852550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.911800e-08 TO=1.931550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.911800e-08 TO=1.931550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.911800e-08 TO=1.931550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.911800e-08 TO=1.931550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.911800e-08 TO=1.931550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.990800e-08 TO=2.010550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.990800e-08 TO=2.010550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.990800e-08 TO=2.010550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.990800e-08 TO=2.010550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.990800e-08 TO=2.010550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.069800e-08 TO=2.089550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.069800e-08 TO=2.089550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.069800e-08 TO=2.089550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.069800e-08 TO=2.089550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.069800e-08 TO=2.089550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.148800e-08 TO=2.168550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.148800e-08 TO=2.168550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.148800e-08 TO=2.168550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.148800e-08 TO=2.168550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.148800e-08 TO=2.168550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.227800e-08 TO=2.247550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.227800e-08 TO=2.247550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.227800e-08 TO=2.247550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.227800e-08 TO=2.247550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.227800e-08 TO=2.247550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.306800e-08 TO=2.326550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.306800e-08 TO=2.326550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.306800e-08 TO=2.326550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.306800e-08 TO=2.326550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.306800e-08 TO=2.326550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.385800e-08 TO=2.405550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.385800e-08 TO=2.405550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.385800e-08 TO=2.405550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.385800e-08 TO=2.405550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.385800e-08 TO=2.405550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.464800e-08 TO=2.484550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.464800e-08 TO=2.484550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.464800e-08 TO=2.484550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.464800e-08 TO=2.484550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.464800e-08 TO=2.484550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.543800e-08 TO=2.563550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.543800e-08 TO=2.563550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.543800e-08 TO=2.563550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.543800e-08 TO=2.563550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.543800e-08 TO=2.563550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.622800e-08 TO=2.642550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.622800e-08 TO=2.642550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.622800e-08 TO=2.642550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.622800e-08 TO=2.642550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.622800e-08 TO=2.642550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.701800e-08 TO=2.721550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.701800e-08 TO=2.721550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.701800e-08 TO=2.721550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.701800e-08 TO=2.721550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.701800e-08 TO=2.721550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.780800e-08 TO=2.800550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.780800e-08 TO=2.800550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.780800e-08 TO=2.800550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.780800e-08 TO=2.800550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.780800e-08 TO=2.800550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.859800e-08 TO=2.879550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.859800e-08 TO=2.879550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.859800e-08 TO=2.879550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.859800e-08 TO=2.879550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.859800e-08 TO=2.879550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.938800e-08 TO=2.958550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.938800e-08 TO=2.958550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.938800e-08 TO=2.958550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.938800e-08 TO=2.958550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.938800e-08 TO=2.958550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.017800e-08 TO=3.037550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.017800e-08 TO=3.037550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.017800e-08 TO=3.037550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.017800e-08 TO=3.037550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.017800e-08 TO=3.037550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.096800e-08 TO=3.116550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.096800e-08 TO=3.116550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.096800e-08 TO=3.116550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.096800e-08 TO=3.116550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.096800e-08 TO=3.116550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.175800e-08 TO=3.195550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.175800e-08 TO=3.195550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.175800e-08 TO=3.195550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.175800e-08 TO=3.195550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.175800e-08 TO=3.195550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.254800e-08 TO=3.274550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.254800e-08 TO=3.274550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.254800e-08 TO=3.274550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.254800e-08 TO=3.274550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.254800e-08 TO=3.274550e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=790.0 failures=$&nf"
destroy all
alterparam per=7.8000e-10
reset
tran 1p 3.276000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.276000e-09 TO=3.471000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.276000e-09 TO=3.471000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.276000e-09 TO=3.471000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.276000e-09 TO=3.471000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.276000e-09 TO=3.471000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.056000e-09 TO=4.251000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.056000e-09 TO=4.251000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.056000e-09 TO=4.251000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.056000e-09 TO=4.251000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.056000e-09 TO=4.251000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.836000e-09 TO=5.031000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.836000e-09 TO=5.031000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.836000e-09 TO=5.031000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.836000e-09 TO=5.031000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.836000e-09 TO=5.031000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.616000e-09 TO=5.811000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.616000e-09 TO=5.811000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.616000e-09 TO=5.811000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.616000e-09 TO=5.811000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.616000e-09 TO=5.811000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.396000e-09 TO=6.591000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.396000e-09 TO=6.591000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.396000e-09 TO=6.591000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.396000e-09 TO=6.591000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.396000e-09 TO=6.591000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.176000e-09 TO=7.371000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.176000e-09 TO=7.371000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.176000e-09 TO=7.371000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.176000e-09 TO=7.371000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.176000e-09 TO=7.371000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.956000e-09 TO=8.151000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.956000e-09 TO=8.151000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.956000e-09 TO=8.151000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.956000e-09 TO=8.151000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.956000e-09 TO=8.151000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.736000e-09 TO=8.931000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.736000e-09 TO=8.931000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.736000e-09 TO=8.931000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.736000e-09 TO=8.931000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.736000e-09 TO=8.931000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.516000e-09 TO=9.711000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.516000e-09 TO=9.711000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.516000e-09 TO=9.711000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.516000e-09 TO=9.711000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.516000e-09 TO=9.711000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.029600e-08 TO=1.049100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.029600e-08 TO=1.049100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.029600e-08 TO=1.049100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.029600e-08 TO=1.049100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.029600e-08 TO=1.049100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.107600e-08 TO=1.127100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.107600e-08 TO=1.127100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.107600e-08 TO=1.127100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.107600e-08 TO=1.127100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.107600e-08 TO=1.127100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.185600e-08 TO=1.205100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.185600e-08 TO=1.205100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.185600e-08 TO=1.205100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.185600e-08 TO=1.205100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.185600e-08 TO=1.205100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.263600e-08 TO=1.283100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.263600e-08 TO=1.283100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.263600e-08 TO=1.283100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.263600e-08 TO=1.283100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.263600e-08 TO=1.283100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.341600e-08 TO=1.361100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.341600e-08 TO=1.361100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.341600e-08 TO=1.361100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.341600e-08 TO=1.361100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.341600e-08 TO=1.361100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.419600e-08 TO=1.439100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.419600e-08 TO=1.439100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.419600e-08 TO=1.439100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.419600e-08 TO=1.439100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.419600e-08 TO=1.439100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.497600e-08 TO=1.517100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.497600e-08 TO=1.517100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.497600e-08 TO=1.517100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.497600e-08 TO=1.517100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.497600e-08 TO=1.517100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.575600e-08 TO=1.595100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.575600e-08 TO=1.595100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.575600e-08 TO=1.595100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.575600e-08 TO=1.595100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.575600e-08 TO=1.595100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.653600e-08 TO=1.673100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.653600e-08 TO=1.673100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.653600e-08 TO=1.673100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.653600e-08 TO=1.673100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.653600e-08 TO=1.673100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.731600e-08 TO=1.751100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.731600e-08 TO=1.751100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.731600e-08 TO=1.751100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.731600e-08 TO=1.751100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.731600e-08 TO=1.751100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.809600e-08 TO=1.829100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.809600e-08 TO=1.829100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.809600e-08 TO=1.829100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.809600e-08 TO=1.829100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.809600e-08 TO=1.829100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.887600e-08 TO=1.907100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.887600e-08 TO=1.907100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.887600e-08 TO=1.907100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.887600e-08 TO=1.907100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.887600e-08 TO=1.907100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.965600e-08 TO=1.985100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.965600e-08 TO=1.985100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.965600e-08 TO=1.985100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.965600e-08 TO=1.985100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.965600e-08 TO=1.985100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.043600e-08 TO=2.063100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.043600e-08 TO=2.063100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.043600e-08 TO=2.063100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.043600e-08 TO=2.063100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.043600e-08 TO=2.063100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.121600e-08 TO=2.141100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.121600e-08 TO=2.141100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.121600e-08 TO=2.141100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.121600e-08 TO=2.141100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.121600e-08 TO=2.141100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.199600e-08 TO=2.219100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.199600e-08 TO=2.219100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.199600e-08 TO=2.219100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.199600e-08 TO=2.219100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.199600e-08 TO=2.219100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.277600e-08 TO=2.297100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.277600e-08 TO=2.297100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.277600e-08 TO=2.297100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.277600e-08 TO=2.297100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.277600e-08 TO=2.297100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.355600e-08 TO=2.375100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.355600e-08 TO=2.375100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.355600e-08 TO=2.375100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.355600e-08 TO=2.375100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.355600e-08 TO=2.375100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.433600e-08 TO=2.453100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.433600e-08 TO=2.453100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.433600e-08 TO=2.453100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.433600e-08 TO=2.453100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.433600e-08 TO=2.453100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.511600e-08 TO=2.531100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.511600e-08 TO=2.531100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.511600e-08 TO=2.531100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.511600e-08 TO=2.531100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.511600e-08 TO=2.531100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.589600e-08 TO=2.609100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.589600e-08 TO=2.609100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.589600e-08 TO=2.609100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.589600e-08 TO=2.609100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.589600e-08 TO=2.609100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.667600e-08 TO=2.687100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.667600e-08 TO=2.687100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.667600e-08 TO=2.687100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.667600e-08 TO=2.687100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.667600e-08 TO=2.687100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.745600e-08 TO=2.765100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.745600e-08 TO=2.765100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.745600e-08 TO=2.765100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.745600e-08 TO=2.765100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.745600e-08 TO=2.765100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.823600e-08 TO=2.843100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.823600e-08 TO=2.843100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.823600e-08 TO=2.843100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.823600e-08 TO=2.843100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.823600e-08 TO=2.843100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.901600e-08 TO=2.921100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.901600e-08 TO=2.921100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.901600e-08 TO=2.921100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.901600e-08 TO=2.921100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.901600e-08 TO=2.921100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.979600e-08 TO=2.999100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.979600e-08 TO=2.999100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.979600e-08 TO=2.999100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.979600e-08 TO=2.999100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.979600e-08 TO=2.999100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.057600e-08 TO=3.077100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.057600e-08 TO=3.077100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.057600e-08 TO=3.077100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.057600e-08 TO=3.077100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.057600e-08 TO=3.077100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.135600e-08 TO=3.155100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.135600e-08 TO=3.155100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.135600e-08 TO=3.155100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.135600e-08 TO=3.155100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.135600e-08 TO=3.155100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.213600e-08 TO=3.233100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.213600e-08 TO=3.233100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.213600e-08 TO=3.233100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.213600e-08 TO=3.233100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.213600e-08 TO=3.233100e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=780.0 failures=$&nf"
destroy all
alterparam per=7.7000e-10
reset
tran 1p 3.234000e-08
let nf = 0
meas tran m AVG v(q0) FROM=3.234000e-09 TO=3.426500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.234000e-09 TO=3.426500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.234000e-09 TO=3.426500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.234000e-09 TO=3.426500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.234000e-09 TO=3.426500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.004000e-09 TO=4.196500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.004000e-09 TO=4.196500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.004000e-09 TO=4.196500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.004000e-09 TO=4.196500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.004000e-09 TO=4.196500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.774000e-09 TO=4.966500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.774000e-09 TO=4.966500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.774000e-09 TO=4.966500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.774000e-09 TO=4.966500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.774000e-09 TO=4.966500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.544000e-09 TO=5.736500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=5.544000e-09 TO=5.736500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=5.544000e-09 TO=5.736500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.544000e-09 TO=5.736500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.544000e-09 TO=5.736500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.314000e-09 TO=6.506500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.314000e-09 TO=6.506500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.314000e-09 TO=6.506500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.314000e-09 TO=6.506500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.314000e-09 TO=6.506500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.084000e-09 TO=7.276500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.084000e-09 TO=7.276500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.084000e-09 TO=7.276500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.084000e-09 TO=7.276500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.084000e-09 TO=7.276500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.854000e-09 TO=8.046500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.854000e-09 TO=8.046500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.854000e-09 TO=8.046500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.854000e-09 TO=8.046500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.854000e-09 TO=8.046500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.624000e-09 TO=8.816500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.624000e-09 TO=8.816500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.624000e-09 TO=8.816500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.624000e-09 TO=8.816500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.624000e-09 TO=8.816500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.394000e-09 TO=9.586500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.394000e-09 TO=9.586500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.394000e-09 TO=9.586500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.394000e-09 TO=9.586500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.394000e-09 TO=9.586500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.016400e-08 TO=1.035650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.016400e-08 TO=1.035650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.016400e-08 TO=1.035650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.016400e-08 TO=1.035650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.016400e-08 TO=1.035650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.093400e-08 TO=1.112650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.093400e-08 TO=1.112650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.093400e-08 TO=1.112650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.093400e-08 TO=1.112650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.093400e-08 TO=1.112650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.170400e-08 TO=1.189650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.170400e-08 TO=1.189650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.170400e-08 TO=1.189650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.170400e-08 TO=1.189650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.170400e-08 TO=1.189650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.247400e-08 TO=1.266650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.247400e-08 TO=1.266650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.247400e-08 TO=1.266650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.247400e-08 TO=1.266650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.247400e-08 TO=1.266650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.324400e-08 TO=1.343650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.324400e-08 TO=1.343650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.324400e-08 TO=1.343650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.324400e-08 TO=1.343650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.324400e-08 TO=1.343650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.401400e-08 TO=1.420650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.401400e-08 TO=1.420650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.401400e-08 TO=1.420650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.401400e-08 TO=1.420650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.401400e-08 TO=1.420650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.478400e-08 TO=1.497650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.478400e-08 TO=1.497650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.478400e-08 TO=1.497650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.478400e-08 TO=1.497650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.478400e-08 TO=1.497650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.555400e-08 TO=1.574650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.555400e-08 TO=1.574650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.555400e-08 TO=1.574650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.555400e-08 TO=1.574650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.555400e-08 TO=1.574650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.632400e-08 TO=1.651650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.632400e-08 TO=1.651650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.632400e-08 TO=1.651650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.632400e-08 TO=1.651650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.632400e-08 TO=1.651650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.709400e-08 TO=1.728650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.709400e-08 TO=1.728650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.709400e-08 TO=1.728650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.709400e-08 TO=1.728650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.709400e-08 TO=1.728650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.786400e-08 TO=1.805650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.786400e-08 TO=1.805650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.786400e-08 TO=1.805650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.786400e-08 TO=1.805650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.786400e-08 TO=1.805650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.863400e-08 TO=1.882650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.863400e-08 TO=1.882650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.863400e-08 TO=1.882650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.863400e-08 TO=1.882650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.863400e-08 TO=1.882650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.940400e-08 TO=1.959650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.940400e-08 TO=1.959650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.940400e-08 TO=1.959650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.940400e-08 TO=1.959650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.940400e-08 TO=1.959650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.017400e-08 TO=2.036650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.017400e-08 TO=2.036650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.017400e-08 TO=2.036650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.017400e-08 TO=2.036650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.017400e-08 TO=2.036650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.094400e-08 TO=2.113650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.094400e-08 TO=2.113650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.094400e-08 TO=2.113650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.094400e-08 TO=2.113650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.094400e-08 TO=2.113650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.171400e-08 TO=2.190650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.171400e-08 TO=2.190650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.171400e-08 TO=2.190650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.171400e-08 TO=2.190650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.171400e-08 TO=2.190650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.248400e-08 TO=2.267650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.248400e-08 TO=2.267650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.248400e-08 TO=2.267650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.248400e-08 TO=2.267650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.248400e-08 TO=2.267650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.325400e-08 TO=2.344650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.325400e-08 TO=2.344650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.325400e-08 TO=2.344650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.325400e-08 TO=2.344650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.325400e-08 TO=2.344650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.402400e-08 TO=2.421650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.402400e-08 TO=2.421650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.402400e-08 TO=2.421650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.402400e-08 TO=2.421650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.402400e-08 TO=2.421650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.479400e-08 TO=2.498650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.479400e-08 TO=2.498650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.479400e-08 TO=2.498650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.479400e-08 TO=2.498650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.479400e-08 TO=2.498650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.556400e-08 TO=2.575650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.556400e-08 TO=2.575650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.556400e-08 TO=2.575650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.556400e-08 TO=2.575650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.556400e-08 TO=2.575650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.633400e-08 TO=2.652650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.633400e-08 TO=2.652650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.633400e-08 TO=2.652650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.633400e-08 TO=2.652650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.633400e-08 TO=2.652650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.710400e-08 TO=2.729650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.710400e-08 TO=2.729650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.710400e-08 TO=2.729650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.710400e-08 TO=2.729650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.710400e-08 TO=2.729650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.787400e-08 TO=2.806650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.787400e-08 TO=2.806650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.787400e-08 TO=2.806650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.787400e-08 TO=2.806650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.787400e-08 TO=2.806650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.864400e-08 TO=2.883650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.864400e-08 TO=2.883650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.864400e-08 TO=2.883650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.864400e-08 TO=2.883650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.864400e-08 TO=2.883650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.941400e-08 TO=2.960650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.941400e-08 TO=2.960650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.941400e-08 TO=2.960650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.941400e-08 TO=2.960650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.941400e-08 TO=2.960650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.018400e-08 TO=3.037650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.018400e-08 TO=3.037650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.018400e-08 TO=3.037650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.018400e-08 TO=3.037650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.018400e-08 TO=3.037650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.095400e-08 TO=3.114650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.095400e-08 TO=3.114650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.095400e-08 TO=3.114650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.095400e-08 TO=3.114650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.095400e-08 TO=3.114650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.172400e-08 TO=3.191650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.172400e-08 TO=3.191650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.172400e-08 TO=3.191650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.172400e-08 TO=3.191650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.172400e-08 TO=3.191650e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=770.0 failures=$&nf"
destroy all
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.307200e-08 TO=1.326200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.383200e-08 TO=1.402200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.459200e-08 TO=1.478200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.535200e-08 TO=1.554200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.611200e-08 TO=1.630200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.687200e-08 TO=1.706200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.763200e-08 TO=1.782200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.839200e-08 TO=1.858200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.915200e-08 TO=1.934200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.991200e-08 TO=2.010200e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.067200e-08 TO=2.086200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.143200e-08 TO=2.162200e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.219200e-08 TO=2.238200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.295200e-08 TO=2.314200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.371200e-08 TO=2.390200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.447200e-08 TO=2.466200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.523200e-08 TO=2.542200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.599200e-08 TO=2.618200e-08
let nf = nf + (m gt 0.18)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.675200e-08 TO=2.694200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.751200e-08 TO=2.770200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.827200e-08 TO=2.846200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.903200e-08 TO=2.922200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.979200e-08 TO=2.998200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.055200e-08 TO=3.074200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.131200e-08 TO=3.150200e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.272800e-08 TO=1.291300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.346800e-08 TO=1.365300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.420800e-08 TO=1.439300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.494800e-08 TO=1.513300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.568800e-08 TO=1.587300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.642800e-08 TO=1.661300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.716800e-08 TO=1.735300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.790800e-08 TO=1.809300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.864800e-08 TO=1.883300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.938800e-08 TO=1.957300e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.012800e-08 TO=2.031300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.086800e-08 TO=2.105300e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.160800e-08 TO=2.179300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.234800e-08 TO=2.253300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.308800e-08 TO=2.327300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.382800e-08 TO=2.401300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.456800e-08 TO=2.475300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.530800e-08 TO=2.549300e-08
let nf = nf + (m gt 0.18)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.604800e-08 TO=2.623300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.678800e-08 TO=2.697300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.752800e-08 TO=2.771300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.826800e-08 TO=2.845300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.900800e-08 TO=2.919300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.974800e-08 TO=2.993300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.048800e-08 TO=3.067300e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=740.0 failures=$&nf"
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.255600e-08 TO=1.273850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.328600e-08 TO=1.346850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.401600e-08 TO=1.419850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.474600e-08 TO=1.492850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.547600e-08 TO=1.565850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.620600e-08 TO=1.638850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.693600e-08 TO=1.711850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.766600e-08 TO=1.784850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.839600e-08 TO=1.857850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.912600e-08 TO=1.930850e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.985600e-08 TO=2.003850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.058600e-08 TO=2.076850e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.131600e-08 TO=2.149850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.204600e-08 TO=2.222850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.277600e-08 TO=2.295850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.350600e-08 TO=2.368850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.423600e-08 TO=2.441850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.496600e-08 TO=2.514850e-08
let nf = nf + (m gt 0.18)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.569600e-08 TO=2.587850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.642600e-08 TO=2.660850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.715600e-08 TO=2.733850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.788600e-08 TO=2.806850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.861600e-08 TO=2.879850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.934600e-08 TO=2.952850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.007600e-08 TO=3.025850e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=730.0 failures=$&nf"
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.238400e-08 TO=1.256400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.310400e-08 TO=1.328400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.382400e-08 TO=1.400400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.454400e-08 TO=1.472400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.526400e-08 TO=1.544400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.598400e-08 TO=1.616400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.670400e-08 TO=1.688400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.742400e-08 TO=1.760400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.814400e-08 TO=1.832400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.886400e-08 TO=1.904400e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.958400e-08 TO=1.976400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.030400e-08 TO=2.048400e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.102400e-08 TO=2.120400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.174400e-08 TO=2.192400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.246400e-08 TO=2.264400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.318400e-08 TO=2.336400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.390400e-08 TO=2.408400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.462400e-08 TO=2.480400e-08
let nf = nf + (m gt 0.18)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.534400e-08 TO=2.552400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.606400e-08 TO=2.624400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.678400e-08 TO=2.696400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.750400e-08 TO=2.768400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.822400e-08 TO=2.840400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.894400e-08 TO=2.912400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.966400e-08 TO=2.984400e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=720.0 failures=$&nf"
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
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.221200e-08 TO=1.238950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.292200e-08 TO=1.309950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.363200e-08 TO=1.380950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.434200e-08 TO=1.451950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.505200e-08 TO=1.522950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.576200e-08 TO=1.593950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.647200e-08 TO=1.664950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.718200e-08 TO=1.735950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.789200e-08 TO=1.806950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.860200e-08 TO=1.877950e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.931200e-08 TO=1.948950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.002200e-08 TO=2.019950e-08
let nf = nf + (m lt 1.62)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.073200e-08 TO=2.090950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.144200e-08 TO=2.161950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.215200e-08 TO=2.232950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.286200e-08 TO=2.303950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.357200e-08 TO=2.374950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.428200e-08 TO=2.445950e-08
let nf = nf + (m gt 0.18)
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
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.499200e-08 TO=2.516950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.570200e-08 TO=2.587950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.641200e-08 TO=2.658950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.712200e-08 TO=2.729950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.783200e-08 TO=2.800950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.854200e-08 TO=2.871950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.925200e-08 TO=2.942950e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=710.0 failures=$&nf"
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
alterparam per=6.9000e-10
reset
tran 1p 2.898000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.898000e-09 TO=3.070500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.898000e-09 TO=3.070500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.898000e-09 TO=3.070500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.898000e-09 TO=3.070500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.898000e-09 TO=3.070500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.588000e-09 TO=3.760500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.588000e-09 TO=3.760500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.588000e-09 TO=3.760500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.588000e-09 TO=3.760500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.588000e-09 TO=3.760500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.278000e-09 TO=4.450500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.278000e-09 TO=4.450500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.278000e-09 TO=4.450500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.278000e-09 TO=4.450500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.278000e-09 TO=4.450500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.968000e-09 TO=5.140500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.968000e-09 TO=5.140500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.968000e-09 TO=5.140500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.968000e-09 TO=5.140500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.968000e-09 TO=5.140500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.658000e-09 TO=5.830500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.658000e-09 TO=5.830500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.658000e-09 TO=5.830500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.658000e-09 TO=5.830500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.658000e-09 TO=5.830500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.348000e-09 TO=6.520500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.348000e-09 TO=6.520500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.348000e-09 TO=6.520500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.348000e-09 TO=6.520500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.348000e-09 TO=6.520500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.038000e-09 TO=7.210500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.038000e-09 TO=7.210500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.038000e-09 TO=7.210500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.038000e-09 TO=7.210500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.038000e-09 TO=7.210500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.728000e-09 TO=7.900500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.728000e-09 TO=7.900500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.728000e-09 TO=7.900500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.728000e-09 TO=7.900500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.728000e-09 TO=7.900500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.418000e-09 TO=8.590500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.418000e-09 TO=8.590500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.418000e-09 TO=8.590500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.418000e-09 TO=8.590500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.418000e-09 TO=8.590500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.108000e-09 TO=9.280500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.108000e-09 TO=9.280500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.108000e-09 TO=9.280500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.108000e-09 TO=9.280500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.108000e-09 TO=9.280500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.798000e-09 TO=9.970500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.798000e-09 TO=9.970500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.798000e-09 TO=9.970500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.798000e-09 TO=9.970500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.798000e-09 TO=9.970500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.048800e-08 TO=1.066050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.048800e-08 TO=1.066050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.048800e-08 TO=1.066050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.048800e-08 TO=1.066050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.048800e-08 TO=1.066050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.117800e-08 TO=1.135050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.117800e-08 TO=1.135050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.117800e-08 TO=1.135050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.117800e-08 TO=1.135050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.117800e-08 TO=1.135050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.186800e-08 TO=1.204050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.186800e-08 TO=1.204050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.186800e-08 TO=1.204050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.186800e-08 TO=1.204050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.186800e-08 TO=1.204050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.255800e-08 TO=1.273050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.255800e-08 TO=1.273050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.255800e-08 TO=1.273050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.255800e-08 TO=1.273050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.255800e-08 TO=1.273050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.324800e-08 TO=1.342050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.324800e-08 TO=1.342050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.324800e-08 TO=1.342050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.324800e-08 TO=1.342050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.324800e-08 TO=1.342050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.393800e-08 TO=1.411050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.393800e-08 TO=1.411050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.393800e-08 TO=1.411050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.393800e-08 TO=1.411050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.393800e-08 TO=1.411050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.462800e-08 TO=1.480050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.462800e-08 TO=1.480050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.462800e-08 TO=1.480050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.462800e-08 TO=1.480050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.462800e-08 TO=1.480050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.531800e-08 TO=1.549050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.531800e-08 TO=1.549050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.531800e-08 TO=1.549050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.531800e-08 TO=1.549050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.531800e-08 TO=1.549050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.600800e-08 TO=1.618050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.600800e-08 TO=1.618050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.600800e-08 TO=1.618050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.600800e-08 TO=1.618050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.600800e-08 TO=1.618050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.669800e-08 TO=1.687050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.669800e-08 TO=1.687050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.669800e-08 TO=1.687050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.669800e-08 TO=1.687050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.669800e-08 TO=1.687050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.738800e-08 TO=1.756050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.738800e-08 TO=1.756050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.738800e-08 TO=1.756050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.738800e-08 TO=1.756050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.738800e-08 TO=1.756050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.807800e-08 TO=1.825050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.807800e-08 TO=1.825050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.807800e-08 TO=1.825050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.807800e-08 TO=1.825050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.807800e-08 TO=1.825050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.876800e-08 TO=1.894050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.876800e-08 TO=1.894050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.876800e-08 TO=1.894050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.876800e-08 TO=1.894050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.876800e-08 TO=1.894050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.945800e-08 TO=1.963050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.945800e-08 TO=1.963050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.945800e-08 TO=1.963050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.945800e-08 TO=1.963050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.945800e-08 TO=1.963050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.014800e-08 TO=2.032050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.014800e-08 TO=2.032050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.014800e-08 TO=2.032050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.014800e-08 TO=2.032050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.014800e-08 TO=2.032050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.083800e-08 TO=2.101050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.083800e-08 TO=2.101050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.083800e-08 TO=2.101050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.083800e-08 TO=2.101050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.083800e-08 TO=2.101050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.152800e-08 TO=2.170050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.152800e-08 TO=2.170050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.152800e-08 TO=2.170050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.152800e-08 TO=2.170050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.152800e-08 TO=2.170050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.221800e-08 TO=2.239050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.221800e-08 TO=2.239050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.221800e-08 TO=2.239050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.221800e-08 TO=2.239050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.221800e-08 TO=2.239050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.290800e-08 TO=2.308050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.290800e-08 TO=2.308050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.290800e-08 TO=2.308050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.290800e-08 TO=2.308050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.290800e-08 TO=2.308050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.359800e-08 TO=2.377050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.359800e-08 TO=2.377050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.359800e-08 TO=2.377050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.359800e-08 TO=2.377050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.359800e-08 TO=2.377050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.428800e-08 TO=2.446050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.428800e-08 TO=2.446050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.428800e-08 TO=2.446050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.428800e-08 TO=2.446050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.428800e-08 TO=2.446050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.497800e-08 TO=2.515050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.497800e-08 TO=2.515050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.497800e-08 TO=2.515050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.497800e-08 TO=2.515050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.497800e-08 TO=2.515050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.566800e-08 TO=2.584050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.566800e-08 TO=2.584050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.566800e-08 TO=2.584050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.566800e-08 TO=2.584050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.566800e-08 TO=2.584050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.635800e-08 TO=2.653050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.635800e-08 TO=2.653050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.635800e-08 TO=2.653050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.635800e-08 TO=2.653050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.635800e-08 TO=2.653050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.704800e-08 TO=2.722050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.704800e-08 TO=2.722050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.704800e-08 TO=2.722050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.704800e-08 TO=2.722050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.704800e-08 TO=2.722050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.773800e-08 TO=2.791050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.773800e-08 TO=2.791050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.773800e-08 TO=2.791050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.773800e-08 TO=2.791050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.773800e-08 TO=2.791050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.842800e-08 TO=2.860050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.842800e-08 TO=2.860050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.842800e-08 TO=2.860050e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.842800e-08 TO=2.860050e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.842800e-08 TO=2.860050e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=690.0 failures=$&nf"
destroy all
alterparam per=6.8000e-10
reset
tran 1p 2.856000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.856000e-09 TO=3.026000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.856000e-09 TO=3.026000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.856000e-09 TO=3.026000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.856000e-09 TO=3.026000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.856000e-09 TO=3.026000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.536000e-09 TO=3.706000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.536000e-09 TO=3.706000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.536000e-09 TO=3.706000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.536000e-09 TO=3.706000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.536000e-09 TO=3.706000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.216000e-09 TO=4.386000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.216000e-09 TO=4.386000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.216000e-09 TO=4.386000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.216000e-09 TO=4.386000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.216000e-09 TO=4.386000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.896000e-09 TO=5.066000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.896000e-09 TO=5.066000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.896000e-09 TO=5.066000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.896000e-09 TO=5.066000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.896000e-09 TO=5.066000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.576000e-09 TO=5.746000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.576000e-09 TO=5.746000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.576000e-09 TO=5.746000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.576000e-09 TO=5.746000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.576000e-09 TO=5.746000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.256000e-09 TO=6.426000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.256000e-09 TO=6.426000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.256000e-09 TO=6.426000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.256000e-09 TO=6.426000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.256000e-09 TO=6.426000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.936000e-09 TO=7.106000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.936000e-09 TO=7.106000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.936000e-09 TO=7.106000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.936000e-09 TO=7.106000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.936000e-09 TO=7.106000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.616000e-09 TO=7.786000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.616000e-09 TO=7.786000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.616000e-09 TO=7.786000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.616000e-09 TO=7.786000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.616000e-09 TO=7.786000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.296000e-09 TO=8.466000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.296000e-09 TO=8.466000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.296000e-09 TO=8.466000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.296000e-09 TO=8.466000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.296000e-09 TO=8.466000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.976000e-09 TO=9.146000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.976000e-09 TO=9.146000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.976000e-09 TO=9.146000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.976000e-09 TO=9.146000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.976000e-09 TO=9.146000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.656000e-09 TO=9.826000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.656000e-09 TO=9.826000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.656000e-09 TO=9.826000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.656000e-09 TO=9.826000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.656000e-09 TO=9.826000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.033600e-08 TO=1.050600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.033600e-08 TO=1.050600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.033600e-08 TO=1.050600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.033600e-08 TO=1.050600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.033600e-08 TO=1.050600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.101600e-08 TO=1.118600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.101600e-08 TO=1.118600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.101600e-08 TO=1.118600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.101600e-08 TO=1.118600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.101600e-08 TO=1.118600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.169600e-08 TO=1.186600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.169600e-08 TO=1.186600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.169600e-08 TO=1.186600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.169600e-08 TO=1.186600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.169600e-08 TO=1.186600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.237600e-08 TO=1.254600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.237600e-08 TO=1.254600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.237600e-08 TO=1.254600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.237600e-08 TO=1.254600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.237600e-08 TO=1.254600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.305600e-08 TO=1.322600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.305600e-08 TO=1.322600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.305600e-08 TO=1.322600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.305600e-08 TO=1.322600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.305600e-08 TO=1.322600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.373600e-08 TO=1.390600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.373600e-08 TO=1.390600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.373600e-08 TO=1.390600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.373600e-08 TO=1.390600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.373600e-08 TO=1.390600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.441600e-08 TO=1.458600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.441600e-08 TO=1.458600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.441600e-08 TO=1.458600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.441600e-08 TO=1.458600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.441600e-08 TO=1.458600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.509600e-08 TO=1.526600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.509600e-08 TO=1.526600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.509600e-08 TO=1.526600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.509600e-08 TO=1.526600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.509600e-08 TO=1.526600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.577600e-08 TO=1.594600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.577600e-08 TO=1.594600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.577600e-08 TO=1.594600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.577600e-08 TO=1.594600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.577600e-08 TO=1.594600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.645600e-08 TO=1.662600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.645600e-08 TO=1.662600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.645600e-08 TO=1.662600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.645600e-08 TO=1.662600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.645600e-08 TO=1.662600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.713600e-08 TO=1.730600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.713600e-08 TO=1.730600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.713600e-08 TO=1.730600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.713600e-08 TO=1.730600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.713600e-08 TO=1.730600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.781600e-08 TO=1.798600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.781600e-08 TO=1.798600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.781600e-08 TO=1.798600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.781600e-08 TO=1.798600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.781600e-08 TO=1.798600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.849600e-08 TO=1.866600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.849600e-08 TO=1.866600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.849600e-08 TO=1.866600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.849600e-08 TO=1.866600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.849600e-08 TO=1.866600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.917600e-08 TO=1.934600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.917600e-08 TO=1.934600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.917600e-08 TO=1.934600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.917600e-08 TO=1.934600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.917600e-08 TO=1.934600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.985600e-08 TO=2.002600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.985600e-08 TO=2.002600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.985600e-08 TO=2.002600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.985600e-08 TO=2.002600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.985600e-08 TO=2.002600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.053600e-08 TO=2.070600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.053600e-08 TO=2.070600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.053600e-08 TO=2.070600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.053600e-08 TO=2.070600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.053600e-08 TO=2.070600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.121600e-08 TO=2.138600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.121600e-08 TO=2.138600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.121600e-08 TO=2.138600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.121600e-08 TO=2.138600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.121600e-08 TO=2.138600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.189600e-08 TO=2.206600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.189600e-08 TO=2.206600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.189600e-08 TO=2.206600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.189600e-08 TO=2.206600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.189600e-08 TO=2.206600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.257600e-08 TO=2.274600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.257600e-08 TO=2.274600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.257600e-08 TO=2.274600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.257600e-08 TO=2.274600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.257600e-08 TO=2.274600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.325600e-08 TO=2.342600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.325600e-08 TO=2.342600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.325600e-08 TO=2.342600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.325600e-08 TO=2.342600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.325600e-08 TO=2.342600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.393600e-08 TO=2.410600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.393600e-08 TO=2.410600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.393600e-08 TO=2.410600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.393600e-08 TO=2.410600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.393600e-08 TO=2.410600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.461600e-08 TO=2.478600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.461600e-08 TO=2.478600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.461600e-08 TO=2.478600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.461600e-08 TO=2.478600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.461600e-08 TO=2.478600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.529600e-08 TO=2.546600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.529600e-08 TO=2.546600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.529600e-08 TO=2.546600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.529600e-08 TO=2.546600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.529600e-08 TO=2.546600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.597600e-08 TO=2.614600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.597600e-08 TO=2.614600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.597600e-08 TO=2.614600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.597600e-08 TO=2.614600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.597600e-08 TO=2.614600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.665600e-08 TO=2.682600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.665600e-08 TO=2.682600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.665600e-08 TO=2.682600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.665600e-08 TO=2.682600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.665600e-08 TO=2.682600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.733600e-08 TO=2.750600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.733600e-08 TO=2.750600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.733600e-08 TO=2.750600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.733600e-08 TO=2.750600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.733600e-08 TO=2.750600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.801600e-08 TO=2.818600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.801600e-08 TO=2.818600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.801600e-08 TO=2.818600e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.801600e-08 TO=2.818600e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.801600e-08 TO=2.818600e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=680.0 failures=$&nf"
destroy all
alterparam per=6.7000e-10
reset
tran 1p 2.814000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.814000e-09 TO=2.981500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.814000e-09 TO=2.981500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.814000e-09 TO=2.981500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.814000e-09 TO=2.981500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.814000e-09 TO=2.981500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.484000e-09 TO=3.651500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.484000e-09 TO=3.651500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.484000e-09 TO=3.651500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.484000e-09 TO=3.651500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.484000e-09 TO=3.651500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.154000e-09 TO=4.321500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.154000e-09 TO=4.321500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.154000e-09 TO=4.321500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.154000e-09 TO=4.321500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.154000e-09 TO=4.321500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.824000e-09 TO=4.991500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.824000e-09 TO=4.991500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.824000e-09 TO=4.991500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.824000e-09 TO=4.991500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.824000e-09 TO=4.991500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.494000e-09 TO=5.661500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.494000e-09 TO=5.661500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.494000e-09 TO=5.661500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.494000e-09 TO=5.661500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.494000e-09 TO=5.661500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.164000e-09 TO=6.331500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.164000e-09 TO=6.331500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.164000e-09 TO=6.331500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.164000e-09 TO=6.331500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.164000e-09 TO=6.331500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.834000e-09 TO=7.001500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.834000e-09 TO=7.001500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.834000e-09 TO=7.001500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.834000e-09 TO=7.001500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.834000e-09 TO=7.001500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.504000e-09 TO=7.671500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.504000e-09 TO=7.671500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.504000e-09 TO=7.671500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.504000e-09 TO=7.671500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.504000e-09 TO=7.671500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.174000e-09 TO=8.341500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.174000e-09 TO=8.341500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.174000e-09 TO=8.341500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.174000e-09 TO=8.341500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.174000e-09 TO=8.341500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.844000e-09 TO=9.011500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.844000e-09 TO=9.011500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.844000e-09 TO=9.011500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.844000e-09 TO=9.011500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.844000e-09 TO=9.011500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.514000e-09 TO=9.681500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.514000e-09 TO=9.681500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.514000e-09 TO=9.681500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.514000e-09 TO=9.681500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.514000e-09 TO=9.681500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.018400e-08 TO=1.035150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.018400e-08 TO=1.035150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.018400e-08 TO=1.035150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.018400e-08 TO=1.035150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.018400e-08 TO=1.035150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.085400e-08 TO=1.102150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.085400e-08 TO=1.102150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.085400e-08 TO=1.102150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.085400e-08 TO=1.102150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.085400e-08 TO=1.102150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.152400e-08 TO=1.169150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.152400e-08 TO=1.169150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.152400e-08 TO=1.169150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.152400e-08 TO=1.169150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.152400e-08 TO=1.169150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.219400e-08 TO=1.236150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.219400e-08 TO=1.236150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.219400e-08 TO=1.236150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.219400e-08 TO=1.236150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.219400e-08 TO=1.236150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.286400e-08 TO=1.303150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.286400e-08 TO=1.303150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.286400e-08 TO=1.303150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.286400e-08 TO=1.303150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.286400e-08 TO=1.303150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.353400e-08 TO=1.370150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.353400e-08 TO=1.370150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.353400e-08 TO=1.370150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.353400e-08 TO=1.370150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.353400e-08 TO=1.370150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.420400e-08 TO=1.437150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.420400e-08 TO=1.437150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.420400e-08 TO=1.437150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.420400e-08 TO=1.437150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.420400e-08 TO=1.437150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.487400e-08 TO=1.504150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.487400e-08 TO=1.504150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.487400e-08 TO=1.504150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.487400e-08 TO=1.504150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.487400e-08 TO=1.504150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.554400e-08 TO=1.571150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.554400e-08 TO=1.571150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.554400e-08 TO=1.571150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.554400e-08 TO=1.571150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.554400e-08 TO=1.571150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.621400e-08 TO=1.638150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.621400e-08 TO=1.638150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.621400e-08 TO=1.638150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.621400e-08 TO=1.638150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.621400e-08 TO=1.638150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.688400e-08 TO=1.705150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.688400e-08 TO=1.705150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.688400e-08 TO=1.705150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.688400e-08 TO=1.705150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.688400e-08 TO=1.705150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.755400e-08 TO=1.772150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.755400e-08 TO=1.772150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.755400e-08 TO=1.772150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.755400e-08 TO=1.772150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.755400e-08 TO=1.772150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.822400e-08 TO=1.839150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.822400e-08 TO=1.839150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.822400e-08 TO=1.839150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.822400e-08 TO=1.839150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.822400e-08 TO=1.839150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.889400e-08 TO=1.906150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.889400e-08 TO=1.906150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.889400e-08 TO=1.906150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.889400e-08 TO=1.906150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.889400e-08 TO=1.906150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.956400e-08 TO=1.973150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.956400e-08 TO=1.973150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.956400e-08 TO=1.973150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.956400e-08 TO=1.973150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.956400e-08 TO=1.973150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.023400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.023400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.023400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.023400e-08 TO=2.040150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.023400e-08 TO=2.040150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.090400e-08 TO=2.107150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.090400e-08 TO=2.107150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.090400e-08 TO=2.107150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.090400e-08 TO=2.107150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.090400e-08 TO=2.107150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.157400e-08 TO=2.174150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.157400e-08 TO=2.174150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.157400e-08 TO=2.174150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.157400e-08 TO=2.174150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.157400e-08 TO=2.174150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.224400e-08 TO=2.241150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.224400e-08 TO=2.241150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.224400e-08 TO=2.241150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.224400e-08 TO=2.241150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.224400e-08 TO=2.241150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.291400e-08 TO=2.308150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.291400e-08 TO=2.308150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.291400e-08 TO=2.308150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.291400e-08 TO=2.308150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.291400e-08 TO=2.308150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.358400e-08 TO=2.375150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.358400e-08 TO=2.375150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.358400e-08 TO=2.375150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.358400e-08 TO=2.375150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.358400e-08 TO=2.375150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.425400e-08 TO=2.442150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.425400e-08 TO=2.442150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.425400e-08 TO=2.442150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.425400e-08 TO=2.442150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.425400e-08 TO=2.442150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.492400e-08 TO=2.509150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.492400e-08 TO=2.509150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.492400e-08 TO=2.509150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.492400e-08 TO=2.509150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.492400e-08 TO=2.509150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.559400e-08 TO=2.576150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.559400e-08 TO=2.576150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.559400e-08 TO=2.576150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.559400e-08 TO=2.576150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.559400e-08 TO=2.576150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.626400e-08 TO=2.643150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.626400e-08 TO=2.643150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.626400e-08 TO=2.643150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.626400e-08 TO=2.643150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.626400e-08 TO=2.643150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.693400e-08 TO=2.710150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.693400e-08 TO=2.710150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.693400e-08 TO=2.710150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.693400e-08 TO=2.710150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.693400e-08 TO=2.710150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.760400e-08 TO=2.777150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.760400e-08 TO=2.777150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.760400e-08 TO=2.777150e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.760400e-08 TO=2.777150e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.760400e-08 TO=2.777150e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=670.0 failures=$&nf"
destroy all
alterparam per=6.6000e-10
reset
tran 1p 2.772000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.772000e-09 TO=2.937000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.772000e-09 TO=2.937000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.772000e-09 TO=2.937000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.772000e-09 TO=2.937000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.772000e-09 TO=2.937000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.432000e-09 TO=3.597000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.432000e-09 TO=3.597000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.432000e-09 TO=3.597000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.432000e-09 TO=3.597000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.432000e-09 TO=3.597000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.092000e-09 TO=4.257000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.092000e-09 TO=4.257000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.092000e-09 TO=4.257000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.092000e-09 TO=4.257000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.092000e-09 TO=4.257000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.752000e-09 TO=4.917000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.752000e-09 TO=4.917000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.752000e-09 TO=4.917000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.752000e-09 TO=4.917000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.752000e-09 TO=4.917000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.412000e-09 TO=5.577000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.412000e-09 TO=5.577000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.412000e-09 TO=5.577000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.412000e-09 TO=5.577000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.412000e-09 TO=5.577000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.072000e-09 TO=6.237000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.072000e-09 TO=6.237000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.072000e-09 TO=6.237000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.072000e-09 TO=6.237000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.072000e-09 TO=6.237000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.732000e-09 TO=6.897000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.732000e-09 TO=6.897000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.732000e-09 TO=6.897000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.732000e-09 TO=6.897000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.732000e-09 TO=6.897000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.392000e-09 TO=7.557000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.392000e-09 TO=7.557000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.392000e-09 TO=7.557000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.392000e-09 TO=7.557000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.392000e-09 TO=7.557000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.052000e-09 TO=8.217000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.052000e-09 TO=8.217000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.052000e-09 TO=8.217000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.052000e-09 TO=8.217000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.052000e-09 TO=8.217000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.712000e-09 TO=8.877000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.712000e-09 TO=8.877000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.712000e-09 TO=8.877000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.712000e-09 TO=8.877000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.712000e-09 TO=8.877000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.372000e-09 TO=9.537000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.372000e-09 TO=9.537000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.372000e-09 TO=9.537000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.372000e-09 TO=9.537000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.372000e-09 TO=9.537000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.003200e-08 TO=1.019700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.003200e-08 TO=1.019700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.003200e-08 TO=1.019700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.003200e-08 TO=1.019700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.003200e-08 TO=1.019700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.069200e-08 TO=1.085700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.069200e-08 TO=1.085700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.069200e-08 TO=1.085700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.069200e-08 TO=1.085700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.069200e-08 TO=1.085700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.135200e-08 TO=1.151700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.135200e-08 TO=1.151700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.135200e-08 TO=1.151700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.135200e-08 TO=1.151700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.135200e-08 TO=1.151700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.201200e-08 TO=1.217700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.201200e-08 TO=1.217700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.201200e-08 TO=1.217700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.201200e-08 TO=1.217700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.201200e-08 TO=1.217700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.267200e-08 TO=1.283700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.267200e-08 TO=1.283700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.267200e-08 TO=1.283700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.267200e-08 TO=1.283700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.267200e-08 TO=1.283700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.333200e-08 TO=1.349700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.333200e-08 TO=1.349700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.333200e-08 TO=1.349700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.333200e-08 TO=1.349700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.333200e-08 TO=1.349700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.399200e-08 TO=1.415700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.399200e-08 TO=1.415700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.399200e-08 TO=1.415700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.399200e-08 TO=1.415700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.399200e-08 TO=1.415700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.465200e-08 TO=1.481700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.465200e-08 TO=1.481700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.465200e-08 TO=1.481700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.465200e-08 TO=1.481700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.465200e-08 TO=1.481700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.531200e-08 TO=1.547700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.531200e-08 TO=1.547700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.531200e-08 TO=1.547700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.531200e-08 TO=1.547700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.531200e-08 TO=1.547700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.597200e-08 TO=1.613700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.597200e-08 TO=1.613700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.597200e-08 TO=1.613700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.597200e-08 TO=1.613700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.597200e-08 TO=1.613700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.663200e-08 TO=1.679700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.663200e-08 TO=1.679700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.663200e-08 TO=1.679700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.663200e-08 TO=1.679700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.663200e-08 TO=1.679700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.729200e-08 TO=1.745700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.729200e-08 TO=1.745700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.729200e-08 TO=1.745700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.729200e-08 TO=1.745700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.729200e-08 TO=1.745700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.795200e-08 TO=1.811700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.795200e-08 TO=1.811700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.795200e-08 TO=1.811700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.795200e-08 TO=1.811700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.795200e-08 TO=1.811700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.861200e-08 TO=1.877700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.861200e-08 TO=1.877700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.861200e-08 TO=1.877700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.861200e-08 TO=1.877700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.861200e-08 TO=1.877700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.927200e-08 TO=1.943700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.927200e-08 TO=1.943700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.927200e-08 TO=1.943700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.927200e-08 TO=1.943700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.927200e-08 TO=1.943700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.993200e-08 TO=2.009700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.993200e-08 TO=2.009700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.993200e-08 TO=2.009700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.993200e-08 TO=2.009700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.993200e-08 TO=2.009700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.059200e-08 TO=2.075700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.059200e-08 TO=2.075700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.059200e-08 TO=2.075700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.059200e-08 TO=2.075700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.059200e-08 TO=2.075700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.125200e-08 TO=2.141700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.125200e-08 TO=2.141700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.125200e-08 TO=2.141700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.125200e-08 TO=2.141700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.125200e-08 TO=2.141700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.191200e-08 TO=2.207700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.191200e-08 TO=2.207700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.191200e-08 TO=2.207700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.191200e-08 TO=2.207700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.191200e-08 TO=2.207700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.257200e-08 TO=2.273700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.257200e-08 TO=2.273700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.257200e-08 TO=2.273700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.257200e-08 TO=2.273700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.257200e-08 TO=2.273700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.323200e-08 TO=2.339700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.323200e-08 TO=2.339700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.323200e-08 TO=2.339700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.323200e-08 TO=2.339700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.323200e-08 TO=2.339700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.389200e-08 TO=2.405700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.389200e-08 TO=2.405700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.389200e-08 TO=2.405700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.389200e-08 TO=2.405700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.389200e-08 TO=2.405700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.455200e-08 TO=2.471700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.455200e-08 TO=2.471700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.455200e-08 TO=2.471700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.455200e-08 TO=2.471700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.455200e-08 TO=2.471700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.521200e-08 TO=2.537700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.521200e-08 TO=2.537700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.521200e-08 TO=2.537700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.521200e-08 TO=2.537700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.521200e-08 TO=2.537700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.587200e-08 TO=2.603700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.587200e-08 TO=2.603700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.587200e-08 TO=2.603700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.587200e-08 TO=2.603700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.587200e-08 TO=2.603700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.653200e-08 TO=2.669700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.653200e-08 TO=2.669700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.653200e-08 TO=2.669700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.653200e-08 TO=2.669700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.653200e-08 TO=2.669700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.719200e-08 TO=2.735700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.719200e-08 TO=2.735700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.719200e-08 TO=2.735700e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.719200e-08 TO=2.735700e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.719200e-08 TO=2.735700e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=660.0 failures=$&nf"
destroy all
alterparam per=6.5000e-10
reset
tran 1p 2.730000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.730000e-09 TO=2.892500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.730000e-09 TO=2.892500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.730000e-09 TO=2.892500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.730000e-09 TO=2.892500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.730000e-09 TO=2.892500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.380000e-09 TO=3.542500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.380000e-09 TO=3.542500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.380000e-09 TO=3.542500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.380000e-09 TO=3.542500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.380000e-09 TO=3.542500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.030000e-09 TO=4.192500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.030000e-09 TO=4.192500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.030000e-09 TO=4.192500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=4.030000e-09 TO=4.192500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=4.030000e-09 TO=4.192500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.680000e-09 TO=4.842500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.680000e-09 TO=4.842500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.680000e-09 TO=4.842500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.680000e-09 TO=4.842500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.680000e-09 TO=4.842500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.330000e-09 TO=5.492500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.330000e-09 TO=5.492500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.330000e-09 TO=5.492500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.330000e-09 TO=5.492500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.330000e-09 TO=5.492500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.980000e-09 TO=6.142500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.980000e-09 TO=6.142500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.980000e-09 TO=6.142500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.980000e-09 TO=6.142500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.980000e-09 TO=6.142500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.630000e-09 TO=6.792500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.630000e-09 TO=6.792500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.630000e-09 TO=6.792500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.630000e-09 TO=6.792500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.630000e-09 TO=6.792500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.280000e-09 TO=7.442500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.280000e-09 TO=7.442500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.280000e-09 TO=7.442500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.280000e-09 TO=7.442500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.280000e-09 TO=7.442500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.930000e-09 TO=8.092500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.930000e-09 TO=8.092500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.930000e-09 TO=8.092500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.930000e-09 TO=8.092500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.930000e-09 TO=8.092500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.580000e-09 TO=8.742500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.580000e-09 TO=8.742500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.580000e-09 TO=8.742500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.580000e-09 TO=8.742500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.580000e-09 TO=8.742500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.230000e-09 TO=9.392500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.230000e-09 TO=9.392500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.230000e-09 TO=9.392500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.230000e-09 TO=9.392500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.230000e-09 TO=9.392500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.880000e-09 TO=1.004250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.880000e-09 TO=1.004250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.880000e-09 TO=1.004250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.880000e-09 TO=1.004250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.880000e-09 TO=1.004250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.053000e-08 TO=1.069250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.053000e-08 TO=1.069250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.053000e-08 TO=1.069250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.053000e-08 TO=1.069250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.053000e-08 TO=1.069250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.118000e-08 TO=1.134250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.118000e-08 TO=1.134250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.118000e-08 TO=1.134250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.118000e-08 TO=1.134250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.118000e-08 TO=1.134250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.183000e-08 TO=1.199250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.183000e-08 TO=1.199250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.183000e-08 TO=1.199250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.183000e-08 TO=1.199250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.183000e-08 TO=1.199250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.248000e-08 TO=1.264250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.248000e-08 TO=1.264250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.248000e-08 TO=1.264250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.248000e-08 TO=1.264250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.248000e-08 TO=1.264250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.313000e-08 TO=1.329250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.313000e-08 TO=1.329250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.313000e-08 TO=1.329250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.313000e-08 TO=1.329250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.313000e-08 TO=1.329250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.378000e-08 TO=1.394250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.378000e-08 TO=1.394250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.378000e-08 TO=1.394250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.378000e-08 TO=1.394250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.378000e-08 TO=1.394250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.443000e-08 TO=1.459250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.443000e-08 TO=1.459250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.443000e-08 TO=1.459250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.443000e-08 TO=1.459250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.443000e-08 TO=1.459250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.508000e-08 TO=1.524250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.508000e-08 TO=1.524250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.508000e-08 TO=1.524250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.508000e-08 TO=1.524250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.508000e-08 TO=1.524250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.573000e-08 TO=1.589250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.573000e-08 TO=1.589250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.573000e-08 TO=1.589250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.573000e-08 TO=1.589250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.573000e-08 TO=1.589250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.638000e-08 TO=1.654250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.638000e-08 TO=1.654250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.638000e-08 TO=1.654250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.638000e-08 TO=1.654250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.638000e-08 TO=1.654250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.703000e-08 TO=1.719250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.703000e-08 TO=1.719250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.703000e-08 TO=1.719250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.703000e-08 TO=1.719250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.703000e-08 TO=1.719250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.768000e-08 TO=1.784250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.768000e-08 TO=1.784250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.768000e-08 TO=1.784250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.768000e-08 TO=1.784250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.768000e-08 TO=1.784250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.833000e-08 TO=1.849250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.833000e-08 TO=1.849250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.833000e-08 TO=1.849250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.833000e-08 TO=1.849250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.833000e-08 TO=1.849250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.898000e-08 TO=1.914250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.898000e-08 TO=1.914250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.898000e-08 TO=1.914250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.898000e-08 TO=1.914250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.898000e-08 TO=1.914250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.963000e-08 TO=1.979250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.963000e-08 TO=1.979250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.963000e-08 TO=1.979250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.963000e-08 TO=1.979250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.963000e-08 TO=1.979250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.028000e-08 TO=2.044250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.028000e-08 TO=2.044250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.028000e-08 TO=2.044250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.028000e-08 TO=2.044250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.028000e-08 TO=2.044250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.093000e-08 TO=2.109250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.093000e-08 TO=2.109250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.093000e-08 TO=2.109250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.093000e-08 TO=2.109250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.093000e-08 TO=2.109250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.158000e-08 TO=2.174250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.158000e-08 TO=2.174250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.158000e-08 TO=2.174250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.158000e-08 TO=2.174250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.158000e-08 TO=2.174250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.223000e-08 TO=2.239250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.223000e-08 TO=2.239250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.223000e-08 TO=2.239250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.223000e-08 TO=2.239250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.223000e-08 TO=2.239250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.288000e-08 TO=2.304250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.288000e-08 TO=2.304250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.288000e-08 TO=2.304250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.288000e-08 TO=2.304250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.288000e-08 TO=2.304250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.353000e-08 TO=2.369250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.353000e-08 TO=2.369250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.353000e-08 TO=2.369250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.353000e-08 TO=2.369250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.353000e-08 TO=2.369250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.418000e-08 TO=2.434250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.418000e-08 TO=2.434250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.418000e-08 TO=2.434250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.418000e-08 TO=2.434250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.418000e-08 TO=2.434250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.483000e-08 TO=2.499250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.483000e-08 TO=2.499250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.483000e-08 TO=2.499250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.483000e-08 TO=2.499250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.483000e-08 TO=2.499250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.548000e-08 TO=2.564250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.548000e-08 TO=2.564250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.548000e-08 TO=2.564250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.548000e-08 TO=2.564250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.548000e-08 TO=2.564250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.613000e-08 TO=2.629250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.613000e-08 TO=2.629250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.613000e-08 TO=2.629250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.613000e-08 TO=2.629250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.613000e-08 TO=2.629250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.678000e-08 TO=2.694250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.678000e-08 TO=2.694250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.678000e-08 TO=2.694250e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.678000e-08 TO=2.694250e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.678000e-08 TO=2.694250e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=650.0 failures=$&nf"
destroy all
alterparam per=6.4000e-10
reset
tran 1p 2.688000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.688000e-09 TO=2.848000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.688000e-09 TO=2.848000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.688000e-09 TO=2.848000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.688000e-09 TO=2.848000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.688000e-09 TO=2.848000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.328000e-09 TO=3.488000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.328000e-09 TO=3.488000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.328000e-09 TO=3.488000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.328000e-09 TO=3.488000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.328000e-09 TO=3.488000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.968000e-09 TO=4.128000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.968000e-09 TO=4.128000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.968000e-09 TO=4.128000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.968000e-09 TO=4.128000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.968000e-09 TO=4.128000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.608000e-09 TO=4.768000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.608000e-09 TO=4.768000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.608000e-09 TO=4.768000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.608000e-09 TO=4.768000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.608000e-09 TO=4.768000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.248000e-09 TO=5.408000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.248000e-09 TO=5.408000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.248000e-09 TO=5.408000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.248000e-09 TO=5.408000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.248000e-09 TO=5.408000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.888000e-09 TO=6.048000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.888000e-09 TO=6.048000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.888000e-09 TO=6.048000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.888000e-09 TO=6.048000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.888000e-09 TO=6.048000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.528000e-09 TO=6.688000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.528000e-09 TO=6.688000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.528000e-09 TO=6.688000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.528000e-09 TO=6.688000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.528000e-09 TO=6.688000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.168000e-09 TO=7.328000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.168000e-09 TO=7.328000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.168000e-09 TO=7.328000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.168000e-09 TO=7.328000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.168000e-09 TO=7.328000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.808000e-09 TO=7.968000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.808000e-09 TO=7.968000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.808000e-09 TO=7.968000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.808000e-09 TO=7.968000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.808000e-09 TO=7.968000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.448000e-09 TO=8.608000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.448000e-09 TO=8.608000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.448000e-09 TO=8.608000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.448000e-09 TO=8.608000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.448000e-09 TO=8.608000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.088000e-09 TO=9.248000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.088000e-09 TO=9.248000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.088000e-09 TO=9.248000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.088000e-09 TO=9.248000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.088000e-09 TO=9.248000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.728000e-09 TO=9.888000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.728000e-09 TO=9.888000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.728000e-09 TO=9.888000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.728000e-09 TO=9.888000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.728000e-09 TO=9.888000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.036800e-08 TO=1.052800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.036800e-08 TO=1.052800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.036800e-08 TO=1.052800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.036800e-08 TO=1.052800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.036800e-08 TO=1.052800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.100800e-08 TO=1.116800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.100800e-08 TO=1.116800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.100800e-08 TO=1.116800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.100800e-08 TO=1.116800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.100800e-08 TO=1.116800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.164800e-08 TO=1.180800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.164800e-08 TO=1.180800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.164800e-08 TO=1.180800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.164800e-08 TO=1.180800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.164800e-08 TO=1.180800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.228800e-08 TO=1.244800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.228800e-08 TO=1.244800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.228800e-08 TO=1.244800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.228800e-08 TO=1.244800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.228800e-08 TO=1.244800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.292800e-08 TO=1.308800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.292800e-08 TO=1.308800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.292800e-08 TO=1.308800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.292800e-08 TO=1.308800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.292800e-08 TO=1.308800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.356800e-08 TO=1.372800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.356800e-08 TO=1.372800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.356800e-08 TO=1.372800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.356800e-08 TO=1.372800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.356800e-08 TO=1.372800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.420800e-08 TO=1.436800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.420800e-08 TO=1.436800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.420800e-08 TO=1.436800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.420800e-08 TO=1.436800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.420800e-08 TO=1.436800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.484800e-08 TO=1.500800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.484800e-08 TO=1.500800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.484800e-08 TO=1.500800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.484800e-08 TO=1.500800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.484800e-08 TO=1.500800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.548800e-08 TO=1.564800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.548800e-08 TO=1.564800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.548800e-08 TO=1.564800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.548800e-08 TO=1.564800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.548800e-08 TO=1.564800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.612800e-08 TO=1.628800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.612800e-08 TO=1.628800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.612800e-08 TO=1.628800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.612800e-08 TO=1.628800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.612800e-08 TO=1.628800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.676800e-08 TO=1.692800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.676800e-08 TO=1.692800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.676800e-08 TO=1.692800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.676800e-08 TO=1.692800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.676800e-08 TO=1.692800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.740800e-08 TO=1.756800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.740800e-08 TO=1.756800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.740800e-08 TO=1.756800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.740800e-08 TO=1.756800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.740800e-08 TO=1.756800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.804800e-08 TO=1.820800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.804800e-08 TO=1.820800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.804800e-08 TO=1.820800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.804800e-08 TO=1.820800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.804800e-08 TO=1.820800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.868800e-08 TO=1.884800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.868800e-08 TO=1.884800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.868800e-08 TO=1.884800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.868800e-08 TO=1.884800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.868800e-08 TO=1.884800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.932800e-08 TO=1.948800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.932800e-08 TO=1.948800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.932800e-08 TO=1.948800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.932800e-08 TO=1.948800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.932800e-08 TO=1.948800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.996800e-08 TO=2.012800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.996800e-08 TO=2.012800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.996800e-08 TO=2.012800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.996800e-08 TO=2.012800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.996800e-08 TO=2.012800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.060800e-08 TO=2.076800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.060800e-08 TO=2.076800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.060800e-08 TO=2.076800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.060800e-08 TO=2.076800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.060800e-08 TO=2.076800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.124800e-08 TO=2.140800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.124800e-08 TO=2.140800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.124800e-08 TO=2.140800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.124800e-08 TO=2.140800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.124800e-08 TO=2.140800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.188800e-08 TO=2.204800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.188800e-08 TO=2.204800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.188800e-08 TO=2.204800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.188800e-08 TO=2.204800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.188800e-08 TO=2.204800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.252800e-08 TO=2.268800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.252800e-08 TO=2.268800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.252800e-08 TO=2.268800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.252800e-08 TO=2.268800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.252800e-08 TO=2.268800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.316800e-08 TO=2.332800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.316800e-08 TO=2.332800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.316800e-08 TO=2.332800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.316800e-08 TO=2.332800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.316800e-08 TO=2.332800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.380800e-08 TO=2.396800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.380800e-08 TO=2.396800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.380800e-08 TO=2.396800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.380800e-08 TO=2.396800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.380800e-08 TO=2.396800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.444800e-08 TO=2.460800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.444800e-08 TO=2.460800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.444800e-08 TO=2.460800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.444800e-08 TO=2.460800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.444800e-08 TO=2.460800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.508800e-08 TO=2.524800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.508800e-08 TO=2.524800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.508800e-08 TO=2.524800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.508800e-08 TO=2.524800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.508800e-08 TO=2.524800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.572800e-08 TO=2.588800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.572800e-08 TO=2.588800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.572800e-08 TO=2.588800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.572800e-08 TO=2.588800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.572800e-08 TO=2.588800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.636800e-08 TO=2.652800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.636800e-08 TO=2.652800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.636800e-08 TO=2.652800e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.636800e-08 TO=2.652800e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.636800e-08 TO=2.652800e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=640.0 failures=$&nf"
destroy all
alterparam per=6.3000e-10
reset
tran 1p 2.646000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.646000e-09 TO=2.803500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.646000e-09 TO=2.803500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.646000e-09 TO=2.803500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.646000e-09 TO=2.803500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.646000e-09 TO=2.803500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.276000e-09 TO=3.433500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.276000e-09 TO=3.433500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.276000e-09 TO=3.433500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.276000e-09 TO=3.433500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.276000e-09 TO=3.433500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.906000e-09 TO=4.063500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.906000e-09 TO=4.063500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.906000e-09 TO=4.063500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.906000e-09 TO=4.063500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.906000e-09 TO=4.063500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.536000e-09 TO=4.693500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.536000e-09 TO=4.693500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.536000e-09 TO=4.693500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.536000e-09 TO=4.693500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.536000e-09 TO=4.693500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.166000e-09 TO=5.323500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.166000e-09 TO=5.323500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.166000e-09 TO=5.323500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.166000e-09 TO=5.323500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.166000e-09 TO=5.323500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.796000e-09 TO=5.953500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.796000e-09 TO=5.953500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.796000e-09 TO=5.953500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.796000e-09 TO=5.953500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.796000e-09 TO=5.953500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.426000e-09 TO=6.583500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.426000e-09 TO=6.583500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.426000e-09 TO=6.583500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.426000e-09 TO=6.583500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.426000e-09 TO=6.583500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.056000e-09 TO=7.213500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.056000e-09 TO=7.213500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.056000e-09 TO=7.213500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.056000e-09 TO=7.213500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.056000e-09 TO=7.213500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.686000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.686000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.686000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.686000e-09 TO=7.843500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.686000e-09 TO=7.843500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.316000e-09 TO=8.473500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.316000e-09 TO=8.473500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.316000e-09 TO=8.473500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.316000e-09 TO=8.473500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.316000e-09 TO=8.473500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.946000e-09 TO=9.103500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.946000e-09 TO=9.103500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.946000e-09 TO=9.103500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.946000e-09 TO=9.103500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.946000e-09 TO=9.103500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.576000e-09 TO=9.733500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.576000e-09 TO=9.733500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.576000e-09 TO=9.733500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.576000e-09 TO=9.733500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.576000e-09 TO=9.733500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.020600e-08 TO=1.036350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.020600e-08 TO=1.036350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.020600e-08 TO=1.036350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.020600e-08 TO=1.036350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.020600e-08 TO=1.036350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.083600e-08 TO=1.099350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.083600e-08 TO=1.099350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.083600e-08 TO=1.099350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.083600e-08 TO=1.099350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.083600e-08 TO=1.099350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.146600e-08 TO=1.162350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.146600e-08 TO=1.162350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.146600e-08 TO=1.162350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.146600e-08 TO=1.162350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.146600e-08 TO=1.162350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.209600e-08 TO=1.225350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.209600e-08 TO=1.225350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.209600e-08 TO=1.225350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.209600e-08 TO=1.225350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.209600e-08 TO=1.225350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.272600e-08 TO=1.288350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.272600e-08 TO=1.288350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.272600e-08 TO=1.288350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.272600e-08 TO=1.288350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.272600e-08 TO=1.288350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.335600e-08 TO=1.351350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.335600e-08 TO=1.351350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.335600e-08 TO=1.351350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.335600e-08 TO=1.351350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.335600e-08 TO=1.351350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.398600e-08 TO=1.414350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.398600e-08 TO=1.414350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.398600e-08 TO=1.414350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.398600e-08 TO=1.414350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.398600e-08 TO=1.414350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.461600e-08 TO=1.477350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.461600e-08 TO=1.477350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.461600e-08 TO=1.477350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.461600e-08 TO=1.477350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.461600e-08 TO=1.477350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.524600e-08 TO=1.540350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.524600e-08 TO=1.540350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.524600e-08 TO=1.540350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.524600e-08 TO=1.540350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.524600e-08 TO=1.540350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.587600e-08 TO=1.603350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.587600e-08 TO=1.603350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.587600e-08 TO=1.603350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.587600e-08 TO=1.603350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.587600e-08 TO=1.603350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.650600e-08 TO=1.666350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.650600e-08 TO=1.666350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.650600e-08 TO=1.666350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.650600e-08 TO=1.666350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.650600e-08 TO=1.666350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.713600e-08 TO=1.729350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.713600e-08 TO=1.729350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.713600e-08 TO=1.729350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.713600e-08 TO=1.729350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.713600e-08 TO=1.729350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.776600e-08 TO=1.792350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.776600e-08 TO=1.792350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.776600e-08 TO=1.792350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.776600e-08 TO=1.792350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.776600e-08 TO=1.792350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.839600e-08 TO=1.855350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.839600e-08 TO=1.855350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.839600e-08 TO=1.855350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.839600e-08 TO=1.855350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.839600e-08 TO=1.855350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.902600e-08 TO=1.918350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.902600e-08 TO=1.918350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.902600e-08 TO=1.918350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.902600e-08 TO=1.918350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.902600e-08 TO=1.918350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.965600e-08 TO=1.981350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.965600e-08 TO=1.981350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.965600e-08 TO=1.981350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.965600e-08 TO=1.981350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.965600e-08 TO=1.981350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.028600e-08 TO=2.044350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.028600e-08 TO=2.044350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.028600e-08 TO=2.044350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.028600e-08 TO=2.044350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.028600e-08 TO=2.044350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.091600e-08 TO=2.107350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.091600e-08 TO=2.107350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.091600e-08 TO=2.107350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.091600e-08 TO=2.107350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.091600e-08 TO=2.107350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.154600e-08 TO=2.170350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.154600e-08 TO=2.170350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.154600e-08 TO=2.170350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.154600e-08 TO=2.170350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.154600e-08 TO=2.170350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.217600e-08 TO=2.233350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.217600e-08 TO=2.233350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.217600e-08 TO=2.233350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.217600e-08 TO=2.233350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.217600e-08 TO=2.233350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.280600e-08 TO=2.296350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.280600e-08 TO=2.296350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.280600e-08 TO=2.296350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.280600e-08 TO=2.296350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.280600e-08 TO=2.296350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.343600e-08 TO=2.359350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.343600e-08 TO=2.359350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.343600e-08 TO=2.359350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.343600e-08 TO=2.359350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.343600e-08 TO=2.359350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.406600e-08 TO=2.422350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.406600e-08 TO=2.422350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.406600e-08 TO=2.422350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.406600e-08 TO=2.422350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.406600e-08 TO=2.422350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.469600e-08 TO=2.485350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.469600e-08 TO=2.485350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.469600e-08 TO=2.485350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.469600e-08 TO=2.485350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.469600e-08 TO=2.485350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.532600e-08 TO=2.548350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.532600e-08 TO=2.548350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.532600e-08 TO=2.548350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.532600e-08 TO=2.548350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.532600e-08 TO=2.548350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.595600e-08 TO=2.611350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.595600e-08 TO=2.611350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.595600e-08 TO=2.611350e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.595600e-08 TO=2.611350e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.595600e-08 TO=2.611350e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=630.0 failures=$&nf"
destroy all
alterparam per=6.2000e-10
reset
tran 1p 2.604000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.604000e-09 TO=2.759000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.604000e-09 TO=2.759000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.604000e-09 TO=2.759000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.604000e-09 TO=2.759000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.604000e-09 TO=2.759000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.224000e-09 TO=3.379000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.224000e-09 TO=3.379000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.224000e-09 TO=3.379000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.224000e-09 TO=3.379000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.224000e-09 TO=3.379000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.844000e-09 TO=3.999000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.844000e-09 TO=3.999000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.844000e-09 TO=3.999000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.844000e-09 TO=3.999000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.844000e-09 TO=3.999000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.464000e-09 TO=4.619000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.464000e-09 TO=4.619000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.464000e-09 TO=4.619000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.464000e-09 TO=4.619000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.464000e-09 TO=4.619000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.084000e-09 TO=5.239000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.084000e-09 TO=5.239000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.084000e-09 TO=5.239000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.084000e-09 TO=5.239000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.084000e-09 TO=5.239000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.704000e-09 TO=5.859000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.704000e-09 TO=5.859000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.704000e-09 TO=5.859000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.704000e-09 TO=5.859000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.704000e-09 TO=5.859000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.324000e-09 TO=6.479000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.324000e-09 TO=6.479000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.324000e-09 TO=6.479000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.324000e-09 TO=6.479000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.324000e-09 TO=6.479000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.944000e-09 TO=7.099000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.944000e-09 TO=7.099000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.944000e-09 TO=7.099000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.944000e-09 TO=7.099000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.944000e-09 TO=7.099000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.564000e-09 TO=7.719000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.564000e-09 TO=7.719000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.564000e-09 TO=7.719000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.564000e-09 TO=7.719000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.564000e-09 TO=7.719000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.184000e-09 TO=8.339000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.184000e-09 TO=8.339000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.184000e-09 TO=8.339000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.184000e-09 TO=8.339000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.184000e-09 TO=8.339000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.804000e-09 TO=8.959000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.804000e-09 TO=8.959000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.804000e-09 TO=8.959000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.804000e-09 TO=8.959000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.804000e-09 TO=8.959000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.424000e-09 TO=9.579000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.424000e-09 TO=9.579000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.424000e-09 TO=9.579000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.424000e-09 TO=9.579000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.424000e-09 TO=9.579000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.004400e-08 TO=1.019900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.004400e-08 TO=1.019900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.004400e-08 TO=1.019900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.004400e-08 TO=1.019900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.004400e-08 TO=1.019900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.066400e-08 TO=1.081900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.066400e-08 TO=1.081900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.066400e-08 TO=1.081900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.066400e-08 TO=1.081900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.066400e-08 TO=1.081900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.128400e-08 TO=1.143900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.128400e-08 TO=1.143900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.128400e-08 TO=1.143900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.128400e-08 TO=1.143900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.128400e-08 TO=1.143900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.190400e-08 TO=1.205900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.190400e-08 TO=1.205900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.190400e-08 TO=1.205900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.190400e-08 TO=1.205900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.190400e-08 TO=1.205900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.252400e-08 TO=1.267900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.252400e-08 TO=1.267900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.252400e-08 TO=1.267900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.252400e-08 TO=1.267900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.252400e-08 TO=1.267900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.314400e-08 TO=1.329900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.314400e-08 TO=1.329900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.314400e-08 TO=1.329900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.314400e-08 TO=1.329900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.314400e-08 TO=1.329900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.376400e-08 TO=1.391900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.376400e-08 TO=1.391900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.376400e-08 TO=1.391900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.376400e-08 TO=1.391900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.376400e-08 TO=1.391900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.438400e-08 TO=1.453900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.438400e-08 TO=1.453900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.438400e-08 TO=1.453900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.438400e-08 TO=1.453900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.438400e-08 TO=1.453900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.500400e-08 TO=1.515900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.500400e-08 TO=1.515900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.500400e-08 TO=1.515900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.500400e-08 TO=1.515900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.500400e-08 TO=1.515900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.562400e-08 TO=1.577900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.562400e-08 TO=1.577900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.562400e-08 TO=1.577900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.562400e-08 TO=1.577900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.562400e-08 TO=1.577900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.624400e-08 TO=1.639900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.624400e-08 TO=1.639900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.624400e-08 TO=1.639900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.624400e-08 TO=1.639900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.624400e-08 TO=1.639900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.686400e-08 TO=1.701900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.686400e-08 TO=1.701900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.686400e-08 TO=1.701900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.686400e-08 TO=1.701900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.686400e-08 TO=1.701900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.748400e-08 TO=1.763900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.748400e-08 TO=1.763900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.748400e-08 TO=1.763900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.748400e-08 TO=1.763900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.748400e-08 TO=1.763900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.810400e-08 TO=1.825900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.810400e-08 TO=1.825900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.810400e-08 TO=1.825900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.810400e-08 TO=1.825900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.810400e-08 TO=1.825900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.872400e-08 TO=1.887900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.872400e-08 TO=1.887900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.872400e-08 TO=1.887900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.872400e-08 TO=1.887900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.872400e-08 TO=1.887900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.934400e-08 TO=1.949900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.934400e-08 TO=1.949900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.934400e-08 TO=1.949900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.934400e-08 TO=1.949900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.934400e-08 TO=1.949900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.996400e-08 TO=2.011900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.996400e-08 TO=2.011900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.996400e-08 TO=2.011900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.996400e-08 TO=2.011900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.996400e-08 TO=2.011900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.058400e-08 TO=2.073900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.058400e-08 TO=2.073900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.058400e-08 TO=2.073900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.058400e-08 TO=2.073900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.058400e-08 TO=2.073900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.120400e-08 TO=2.135900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.120400e-08 TO=2.135900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.120400e-08 TO=2.135900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.120400e-08 TO=2.135900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.120400e-08 TO=2.135900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.182400e-08 TO=2.197900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.182400e-08 TO=2.197900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.182400e-08 TO=2.197900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.182400e-08 TO=2.197900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.182400e-08 TO=2.197900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.244400e-08 TO=2.259900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.244400e-08 TO=2.259900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.244400e-08 TO=2.259900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.244400e-08 TO=2.259900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.244400e-08 TO=2.259900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.306400e-08 TO=2.321900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.306400e-08 TO=2.321900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.306400e-08 TO=2.321900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.306400e-08 TO=2.321900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.306400e-08 TO=2.321900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.368400e-08 TO=2.383900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.368400e-08 TO=2.383900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.368400e-08 TO=2.383900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.368400e-08 TO=2.383900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.368400e-08 TO=2.383900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.430400e-08 TO=2.445900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.430400e-08 TO=2.445900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.430400e-08 TO=2.445900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.430400e-08 TO=2.445900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.430400e-08 TO=2.445900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.492400e-08 TO=2.507900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.492400e-08 TO=2.507900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.492400e-08 TO=2.507900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.492400e-08 TO=2.507900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.492400e-08 TO=2.507900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.554400e-08 TO=2.569900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.554400e-08 TO=2.569900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.554400e-08 TO=2.569900e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.554400e-08 TO=2.569900e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.554400e-08 TO=2.569900e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=620.0 failures=$&nf"
destroy all
alterparam per=6.1000e-10
reset
tran 1p 2.562000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.562000e-09 TO=2.714500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.562000e-09 TO=2.714500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.562000e-09 TO=2.714500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.562000e-09 TO=2.714500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.562000e-09 TO=2.714500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.172000e-09 TO=3.324500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.172000e-09 TO=3.324500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.172000e-09 TO=3.324500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.172000e-09 TO=3.324500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.172000e-09 TO=3.324500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.782000e-09 TO=3.934500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.782000e-09 TO=3.934500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.782000e-09 TO=3.934500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.782000e-09 TO=3.934500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.782000e-09 TO=3.934500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.392000e-09 TO=4.544500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.392000e-09 TO=4.544500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.392000e-09 TO=4.544500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.392000e-09 TO=4.544500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.392000e-09 TO=4.544500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.002000e-09 TO=5.154500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.002000e-09 TO=5.154500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.002000e-09 TO=5.154500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.002000e-09 TO=5.154500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.002000e-09 TO=5.154500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.612000e-09 TO=5.764500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.612000e-09 TO=5.764500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.612000e-09 TO=5.764500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.612000e-09 TO=5.764500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.612000e-09 TO=5.764500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.222000e-09 TO=6.374500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.222000e-09 TO=6.374500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.222000e-09 TO=6.374500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.222000e-09 TO=6.374500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.222000e-09 TO=6.374500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.832000e-09 TO=6.984500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.832000e-09 TO=6.984500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.832000e-09 TO=6.984500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.832000e-09 TO=6.984500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.832000e-09 TO=6.984500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.442000e-09 TO=7.594500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.442000e-09 TO=7.594500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.442000e-09 TO=7.594500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.442000e-09 TO=7.594500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.442000e-09 TO=7.594500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.052000e-09 TO=8.204500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.052000e-09 TO=8.204500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.052000e-09 TO=8.204500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.052000e-09 TO=8.204500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.052000e-09 TO=8.204500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.662000e-09 TO=8.814500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.662000e-09 TO=8.814500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.662000e-09 TO=8.814500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.662000e-09 TO=8.814500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.662000e-09 TO=8.814500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.272000e-09 TO=9.424500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.272000e-09 TO=9.424500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.272000e-09 TO=9.424500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.272000e-09 TO=9.424500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.272000e-09 TO=9.424500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.882000e-09 TO=1.003450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.882000e-09 TO=1.003450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.882000e-09 TO=1.003450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.882000e-09 TO=1.003450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.882000e-09 TO=1.003450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.049200e-08 TO=1.064450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.049200e-08 TO=1.064450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.049200e-08 TO=1.064450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.049200e-08 TO=1.064450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.049200e-08 TO=1.064450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.110200e-08 TO=1.125450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.110200e-08 TO=1.125450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.110200e-08 TO=1.125450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.110200e-08 TO=1.125450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.110200e-08 TO=1.125450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.171200e-08 TO=1.186450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.171200e-08 TO=1.186450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.171200e-08 TO=1.186450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.171200e-08 TO=1.186450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.171200e-08 TO=1.186450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.232200e-08 TO=1.247450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.232200e-08 TO=1.247450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.232200e-08 TO=1.247450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.232200e-08 TO=1.247450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.232200e-08 TO=1.247450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.293200e-08 TO=1.308450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.293200e-08 TO=1.308450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.293200e-08 TO=1.308450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.293200e-08 TO=1.308450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.293200e-08 TO=1.308450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.354200e-08 TO=1.369450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.354200e-08 TO=1.369450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.354200e-08 TO=1.369450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.354200e-08 TO=1.369450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.354200e-08 TO=1.369450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.415200e-08 TO=1.430450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.415200e-08 TO=1.430450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.415200e-08 TO=1.430450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.415200e-08 TO=1.430450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.415200e-08 TO=1.430450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.476200e-08 TO=1.491450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.476200e-08 TO=1.491450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.476200e-08 TO=1.491450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.476200e-08 TO=1.491450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.476200e-08 TO=1.491450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.537200e-08 TO=1.552450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.537200e-08 TO=1.552450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.537200e-08 TO=1.552450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.537200e-08 TO=1.552450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.537200e-08 TO=1.552450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.598200e-08 TO=1.613450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.598200e-08 TO=1.613450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.598200e-08 TO=1.613450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.598200e-08 TO=1.613450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.598200e-08 TO=1.613450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.659200e-08 TO=1.674450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.659200e-08 TO=1.674450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.659200e-08 TO=1.674450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.659200e-08 TO=1.674450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.659200e-08 TO=1.674450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.720200e-08 TO=1.735450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.720200e-08 TO=1.735450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.720200e-08 TO=1.735450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.720200e-08 TO=1.735450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.720200e-08 TO=1.735450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.781200e-08 TO=1.796450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.781200e-08 TO=1.796450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.781200e-08 TO=1.796450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.781200e-08 TO=1.796450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.781200e-08 TO=1.796450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.842200e-08 TO=1.857450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.842200e-08 TO=1.857450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.842200e-08 TO=1.857450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.842200e-08 TO=1.857450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.842200e-08 TO=1.857450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.903200e-08 TO=1.918450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.903200e-08 TO=1.918450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.903200e-08 TO=1.918450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.903200e-08 TO=1.918450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.903200e-08 TO=1.918450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.964200e-08 TO=1.979450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.964200e-08 TO=1.979450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.964200e-08 TO=1.979450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.964200e-08 TO=1.979450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.964200e-08 TO=1.979450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.025200e-08 TO=2.040450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.025200e-08 TO=2.040450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.025200e-08 TO=2.040450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.025200e-08 TO=2.040450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.025200e-08 TO=2.040450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.086200e-08 TO=2.101450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.086200e-08 TO=2.101450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.086200e-08 TO=2.101450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.086200e-08 TO=2.101450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.086200e-08 TO=2.101450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.147200e-08 TO=2.162450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.147200e-08 TO=2.162450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.147200e-08 TO=2.162450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.147200e-08 TO=2.162450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.147200e-08 TO=2.162450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.208200e-08 TO=2.223450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.208200e-08 TO=2.223450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.208200e-08 TO=2.223450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.208200e-08 TO=2.223450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.208200e-08 TO=2.223450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.269200e-08 TO=2.284450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.269200e-08 TO=2.284450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.269200e-08 TO=2.284450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.269200e-08 TO=2.284450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.269200e-08 TO=2.284450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.330200e-08 TO=2.345450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.330200e-08 TO=2.345450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.330200e-08 TO=2.345450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.330200e-08 TO=2.345450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.330200e-08 TO=2.345450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.391200e-08 TO=2.406450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.391200e-08 TO=2.406450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.391200e-08 TO=2.406450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.391200e-08 TO=2.406450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.391200e-08 TO=2.406450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.452200e-08 TO=2.467450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.452200e-08 TO=2.467450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.452200e-08 TO=2.467450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.452200e-08 TO=2.467450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.452200e-08 TO=2.467450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.513200e-08 TO=2.528450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.513200e-08 TO=2.528450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.513200e-08 TO=2.528450e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.513200e-08 TO=2.528450e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.513200e-08 TO=2.528450e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=610.0 failures=$&nf"
destroy all
alterparam per=6.0000e-10
reset
tran 1p 2.520000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.520000e-09 TO=2.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.520000e-09 TO=2.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.520000e-09 TO=2.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.520000e-09 TO=2.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.520000e-09 TO=2.670000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.120000e-09 TO=3.270000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.120000e-09 TO=3.270000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.120000e-09 TO=3.270000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.120000e-09 TO=3.270000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.120000e-09 TO=3.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.720000e-09 TO=3.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.720000e-09 TO=3.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.720000e-09 TO=3.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.720000e-09 TO=3.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.720000e-09 TO=3.870000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.320000e-09 TO=4.470000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.320000e-09 TO=4.470000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.320000e-09 TO=4.470000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.320000e-09 TO=4.470000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.320000e-09 TO=4.470000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.920000e-09 TO=5.070000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.920000e-09 TO=5.070000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.920000e-09 TO=5.070000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.920000e-09 TO=5.070000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.920000e-09 TO=5.070000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.520000e-09 TO=5.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.520000e-09 TO=5.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.520000e-09 TO=5.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.520000e-09 TO=5.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.520000e-09 TO=5.670000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.120000e-09 TO=6.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.120000e-09 TO=6.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.120000e-09 TO=6.270000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.120000e-09 TO=6.270000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.120000e-09 TO=6.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.720000e-09 TO=6.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.720000e-09 TO=6.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.720000e-09 TO=6.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.720000e-09 TO=6.870000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.720000e-09 TO=6.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.320000e-09 TO=7.470000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.320000e-09 TO=7.470000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.320000e-09 TO=7.470000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.320000e-09 TO=7.470000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.320000e-09 TO=7.470000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.920000e-09 TO=8.070000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.920000e-09 TO=8.070000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.920000e-09 TO=8.070000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.920000e-09 TO=8.070000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.920000e-09 TO=8.070000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.520000e-09 TO=8.670000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.520000e-09 TO=8.670000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.520000e-09 TO=8.670000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.520000e-09 TO=8.670000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.520000e-09 TO=8.670000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.120000e-09 TO=9.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=9.120000e-09 TO=9.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.120000e-09 TO=9.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=9.120000e-09 TO=9.270000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=9.120000e-09 TO=9.270000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.720000e-09 TO=9.870000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.720000e-09 TO=9.870000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.720000e-09 TO=9.870000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.720000e-09 TO=9.870000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.720000e-09 TO=9.870000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.032000e-08 TO=1.047000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.032000e-08 TO=1.047000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.032000e-08 TO=1.047000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.032000e-08 TO=1.047000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.032000e-08 TO=1.047000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.092000e-08 TO=1.107000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.092000e-08 TO=1.107000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.092000e-08 TO=1.107000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.092000e-08 TO=1.107000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.092000e-08 TO=1.107000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.152000e-08 TO=1.167000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.152000e-08 TO=1.167000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.152000e-08 TO=1.167000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.152000e-08 TO=1.167000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.152000e-08 TO=1.167000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.212000e-08 TO=1.227000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.212000e-08 TO=1.227000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.212000e-08 TO=1.227000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.212000e-08 TO=1.227000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.212000e-08 TO=1.227000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.272000e-08 TO=1.287000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.272000e-08 TO=1.287000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.272000e-08 TO=1.287000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.272000e-08 TO=1.287000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.272000e-08 TO=1.287000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.332000e-08 TO=1.347000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.332000e-08 TO=1.347000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.332000e-08 TO=1.347000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.332000e-08 TO=1.347000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.332000e-08 TO=1.347000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.392000e-08 TO=1.407000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.392000e-08 TO=1.407000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.392000e-08 TO=1.407000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.392000e-08 TO=1.407000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.392000e-08 TO=1.407000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.452000e-08 TO=1.467000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.452000e-08 TO=1.467000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.452000e-08 TO=1.467000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.452000e-08 TO=1.467000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.452000e-08 TO=1.467000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.512000e-08 TO=1.527000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.512000e-08 TO=1.527000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.512000e-08 TO=1.527000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.512000e-08 TO=1.527000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.512000e-08 TO=1.527000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.572000e-08 TO=1.587000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.572000e-08 TO=1.587000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.572000e-08 TO=1.587000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.572000e-08 TO=1.587000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.572000e-08 TO=1.587000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.632000e-08 TO=1.647000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.632000e-08 TO=1.647000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.632000e-08 TO=1.647000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.632000e-08 TO=1.647000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.632000e-08 TO=1.647000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.692000e-08 TO=1.707000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.692000e-08 TO=1.707000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.692000e-08 TO=1.707000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.692000e-08 TO=1.707000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.692000e-08 TO=1.707000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.752000e-08 TO=1.767000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.752000e-08 TO=1.767000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.752000e-08 TO=1.767000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.752000e-08 TO=1.767000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.752000e-08 TO=1.767000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.812000e-08 TO=1.827000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.812000e-08 TO=1.827000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.812000e-08 TO=1.827000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.812000e-08 TO=1.827000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.812000e-08 TO=1.827000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.872000e-08 TO=1.887000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.872000e-08 TO=1.887000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.872000e-08 TO=1.887000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.872000e-08 TO=1.887000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.872000e-08 TO=1.887000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.932000e-08 TO=1.947000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.932000e-08 TO=1.947000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.932000e-08 TO=1.947000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.932000e-08 TO=1.947000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.932000e-08 TO=1.947000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.992000e-08 TO=2.007000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.992000e-08 TO=2.007000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.992000e-08 TO=2.007000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.992000e-08 TO=2.007000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.992000e-08 TO=2.007000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.052000e-08 TO=2.067000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.052000e-08 TO=2.067000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.052000e-08 TO=2.067000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.052000e-08 TO=2.067000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.052000e-08 TO=2.067000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.112000e-08 TO=2.127000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.112000e-08 TO=2.127000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.112000e-08 TO=2.127000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.112000e-08 TO=2.127000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.112000e-08 TO=2.127000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.172000e-08 TO=2.187000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.172000e-08 TO=2.187000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.172000e-08 TO=2.187000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.172000e-08 TO=2.187000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.172000e-08 TO=2.187000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.232000e-08 TO=2.247000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.232000e-08 TO=2.247000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.232000e-08 TO=2.247000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.232000e-08 TO=2.247000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.232000e-08 TO=2.247000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.292000e-08 TO=2.307000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.292000e-08 TO=2.307000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.292000e-08 TO=2.307000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.292000e-08 TO=2.307000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.292000e-08 TO=2.307000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.352000e-08 TO=2.367000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.352000e-08 TO=2.367000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.352000e-08 TO=2.367000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.352000e-08 TO=2.367000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.352000e-08 TO=2.367000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.412000e-08 TO=2.427000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.412000e-08 TO=2.427000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.412000e-08 TO=2.427000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.412000e-08 TO=2.427000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.412000e-08 TO=2.427000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.472000e-08 TO=2.487000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.472000e-08 TO=2.487000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.472000e-08 TO=2.487000e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.472000e-08 TO=2.487000e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.472000e-08 TO=2.487000e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=600.0 failures=$&nf"
destroy all
alterparam per=5.9000e-10
reset
tran 1p 2.478000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.478000e-09 TO=2.625500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.478000e-09 TO=2.625500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.478000e-09 TO=2.625500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.478000e-09 TO=2.625500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.478000e-09 TO=2.625500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.068000e-09 TO=3.215500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.068000e-09 TO=3.215500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.068000e-09 TO=3.215500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.068000e-09 TO=3.215500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.068000e-09 TO=3.215500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.658000e-09 TO=3.805500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.658000e-09 TO=3.805500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.658000e-09 TO=3.805500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.658000e-09 TO=3.805500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.658000e-09 TO=3.805500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.248000e-09 TO=4.395500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.248000e-09 TO=4.395500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.248000e-09 TO=4.395500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.248000e-09 TO=4.395500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.248000e-09 TO=4.395500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.838000e-09 TO=4.985500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.838000e-09 TO=4.985500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.838000e-09 TO=4.985500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.838000e-09 TO=4.985500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.838000e-09 TO=4.985500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.428000e-09 TO=5.575500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.428000e-09 TO=5.575500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.428000e-09 TO=5.575500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.428000e-09 TO=5.575500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.428000e-09 TO=5.575500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=6.018000e-09 TO=6.165500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.018000e-09 TO=6.165500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.018000e-09 TO=6.165500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=6.018000e-09 TO=6.165500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.018000e-09 TO=6.165500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.608000e-09 TO=6.755500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.608000e-09 TO=6.755500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.608000e-09 TO=6.755500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.608000e-09 TO=6.755500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.608000e-09 TO=6.755500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.198000e-09 TO=7.345500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.198000e-09 TO=7.345500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.198000e-09 TO=7.345500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.198000e-09 TO=7.345500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.198000e-09 TO=7.345500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.788000e-09 TO=7.935500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.788000e-09 TO=7.935500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.788000e-09 TO=7.935500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.788000e-09 TO=7.935500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.788000e-09 TO=7.935500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.378000e-09 TO=8.525500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.378000e-09 TO=8.525500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.378000e-09 TO=8.525500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.378000e-09 TO=8.525500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.378000e-09 TO=8.525500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.968000e-09 TO=9.115500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.968000e-09 TO=9.115500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.968000e-09 TO=9.115500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.968000e-09 TO=9.115500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.968000e-09 TO=9.115500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.558000e-09 TO=9.705500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.558000e-09 TO=9.705500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.558000e-09 TO=9.705500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.558000e-09 TO=9.705500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.558000e-09 TO=9.705500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.014800e-08 TO=1.029550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.014800e-08 TO=1.029550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.014800e-08 TO=1.029550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.014800e-08 TO=1.029550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.014800e-08 TO=1.029550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.073800e-08 TO=1.088550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.073800e-08 TO=1.088550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.073800e-08 TO=1.088550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.073800e-08 TO=1.088550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.073800e-08 TO=1.088550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.132800e-08 TO=1.147550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.132800e-08 TO=1.147550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.132800e-08 TO=1.147550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.132800e-08 TO=1.147550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.132800e-08 TO=1.147550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.191800e-08 TO=1.206550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.191800e-08 TO=1.206550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.191800e-08 TO=1.206550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.191800e-08 TO=1.206550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.191800e-08 TO=1.206550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.250800e-08 TO=1.265550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.250800e-08 TO=1.265550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.250800e-08 TO=1.265550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.250800e-08 TO=1.265550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.250800e-08 TO=1.265550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.309800e-08 TO=1.324550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.309800e-08 TO=1.324550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.309800e-08 TO=1.324550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.309800e-08 TO=1.324550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.309800e-08 TO=1.324550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.368800e-08 TO=1.383550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.368800e-08 TO=1.383550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.368800e-08 TO=1.383550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.368800e-08 TO=1.383550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.368800e-08 TO=1.383550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.427800e-08 TO=1.442550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.427800e-08 TO=1.442550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.427800e-08 TO=1.442550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.427800e-08 TO=1.442550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.427800e-08 TO=1.442550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.486800e-08 TO=1.501550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.486800e-08 TO=1.501550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.486800e-08 TO=1.501550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.486800e-08 TO=1.501550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.486800e-08 TO=1.501550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.545800e-08 TO=1.560550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.545800e-08 TO=1.560550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.545800e-08 TO=1.560550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.545800e-08 TO=1.560550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.545800e-08 TO=1.560550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.604800e-08 TO=1.619550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.604800e-08 TO=1.619550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.604800e-08 TO=1.619550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.604800e-08 TO=1.619550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.604800e-08 TO=1.619550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.663800e-08 TO=1.678550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.663800e-08 TO=1.678550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.663800e-08 TO=1.678550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.663800e-08 TO=1.678550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.663800e-08 TO=1.678550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.722800e-08 TO=1.737550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.722800e-08 TO=1.737550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.722800e-08 TO=1.737550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.722800e-08 TO=1.737550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.722800e-08 TO=1.737550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.781800e-08 TO=1.796550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.781800e-08 TO=1.796550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.781800e-08 TO=1.796550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.781800e-08 TO=1.796550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.781800e-08 TO=1.796550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.840800e-08 TO=1.855550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.840800e-08 TO=1.855550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.840800e-08 TO=1.855550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.840800e-08 TO=1.855550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.840800e-08 TO=1.855550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.899800e-08 TO=1.914550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.899800e-08 TO=1.914550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.899800e-08 TO=1.914550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.899800e-08 TO=1.914550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.899800e-08 TO=1.914550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.958800e-08 TO=1.973550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.958800e-08 TO=1.973550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.958800e-08 TO=1.973550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.958800e-08 TO=1.973550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.958800e-08 TO=1.973550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.017800e-08 TO=2.032550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.017800e-08 TO=2.032550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.017800e-08 TO=2.032550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.017800e-08 TO=2.032550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.017800e-08 TO=2.032550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.076800e-08 TO=2.091550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.076800e-08 TO=2.091550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.076800e-08 TO=2.091550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.076800e-08 TO=2.091550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.076800e-08 TO=2.091550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.135800e-08 TO=2.150550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.135800e-08 TO=2.150550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.135800e-08 TO=2.150550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.135800e-08 TO=2.150550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.135800e-08 TO=2.150550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.194800e-08 TO=2.209550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.194800e-08 TO=2.209550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.194800e-08 TO=2.209550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.194800e-08 TO=2.209550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.194800e-08 TO=2.209550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.253800e-08 TO=2.268550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.253800e-08 TO=2.268550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.253800e-08 TO=2.268550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.253800e-08 TO=2.268550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.253800e-08 TO=2.268550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.312800e-08 TO=2.327550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.312800e-08 TO=2.327550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.312800e-08 TO=2.327550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.312800e-08 TO=2.327550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.312800e-08 TO=2.327550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.371800e-08 TO=2.386550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.371800e-08 TO=2.386550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.371800e-08 TO=2.386550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.371800e-08 TO=2.386550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.371800e-08 TO=2.386550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.430800e-08 TO=2.445550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.430800e-08 TO=2.445550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.430800e-08 TO=2.445550e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.430800e-08 TO=2.445550e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.430800e-08 TO=2.445550e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=590.0 failures=$&nf"
destroy all
alterparam per=5.8000e-10
reset
tran 1p 2.436000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.436000e-09 TO=2.581000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.436000e-09 TO=2.581000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.436000e-09 TO=2.581000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.436000e-09 TO=2.581000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.436000e-09 TO=2.581000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.016000e-09 TO=3.161000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.016000e-09 TO=3.161000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.016000e-09 TO=3.161000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.016000e-09 TO=3.161000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.016000e-09 TO=3.161000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.596000e-09 TO=3.741000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.596000e-09 TO=3.741000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.596000e-09 TO=3.741000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.596000e-09 TO=3.741000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.596000e-09 TO=3.741000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.176000e-09 TO=4.321000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.176000e-09 TO=4.321000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.176000e-09 TO=4.321000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.176000e-09 TO=4.321000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.176000e-09 TO=4.321000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.756000e-09 TO=4.901000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.756000e-09 TO=4.901000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.756000e-09 TO=4.901000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.756000e-09 TO=4.901000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.756000e-09 TO=4.901000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.336000e-09 TO=5.481000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.336000e-09 TO=5.481000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.336000e-09 TO=5.481000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.336000e-09 TO=5.481000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.336000e-09 TO=5.481000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.916000e-09 TO=6.061000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.916000e-09 TO=6.061000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.916000e-09 TO=6.061000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.916000e-09 TO=6.061000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.916000e-09 TO=6.061000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.496000e-09 TO=6.641000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.496000e-09 TO=6.641000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.496000e-09 TO=6.641000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.496000e-09 TO=6.641000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.496000e-09 TO=6.641000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.076000e-09 TO=7.221000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.076000e-09 TO=7.221000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.076000e-09 TO=7.221000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.076000e-09 TO=7.221000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=7.076000e-09 TO=7.221000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.656000e-09 TO=7.801000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.656000e-09 TO=7.801000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.656000e-09 TO=7.801000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.656000e-09 TO=7.801000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.656000e-09 TO=7.801000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.236000e-09 TO=8.381000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.236000e-09 TO=8.381000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.236000e-09 TO=8.381000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.236000e-09 TO=8.381000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.236000e-09 TO=8.381000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.816000e-09 TO=8.961000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.816000e-09 TO=8.961000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.816000e-09 TO=8.961000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.816000e-09 TO=8.961000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.816000e-09 TO=8.961000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.396000e-09 TO=9.541000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.396000e-09 TO=9.541000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.396000e-09 TO=9.541000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.396000e-09 TO=9.541000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.396000e-09 TO=9.541000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.976000e-09 TO=1.012100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.976000e-09 TO=1.012100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.976000e-09 TO=1.012100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.976000e-09 TO=1.012100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.976000e-09 TO=1.012100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.055600e-08 TO=1.070100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.055600e-08 TO=1.070100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.055600e-08 TO=1.070100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.055600e-08 TO=1.070100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.055600e-08 TO=1.070100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.113600e-08 TO=1.128100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.113600e-08 TO=1.128100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.113600e-08 TO=1.128100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.113600e-08 TO=1.128100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.113600e-08 TO=1.128100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.171600e-08 TO=1.186100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.171600e-08 TO=1.186100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.171600e-08 TO=1.186100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.171600e-08 TO=1.186100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.171600e-08 TO=1.186100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.229600e-08 TO=1.244100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.229600e-08 TO=1.244100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.229600e-08 TO=1.244100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.229600e-08 TO=1.244100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.229600e-08 TO=1.244100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.287600e-08 TO=1.302100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.287600e-08 TO=1.302100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.287600e-08 TO=1.302100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.287600e-08 TO=1.302100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.287600e-08 TO=1.302100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.345600e-08 TO=1.360100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.345600e-08 TO=1.360100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.345600e-08 TO=1.360100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.345600e-08 TO=1.360100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.345600e-08 TO=1.360100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.403600e-08 TO=1.418100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.403600e-08 TO=1.418100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.403600e-08 TO=1.418100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.403600e-08 TO=1.418100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.403600e-08 TO=1.418100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.461600e-08 TO=1.476100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.461600e-08 TO=1.476100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.461600e-08 TO=1.476100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.461600e-08 TO=1.476100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.461600e-08 TO=1.476100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.519600e-08 TO=1.534100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.519600e-08 TO=1.534100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.519600e-08 TO=1.534100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.519600e-08 TO=1.534100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.519600e-08 TO=1.534100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.577600e-08 TO=1.592100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.577600e-08 TO=1.592100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.577600e-08 TO=1.592100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.577600e-08 TO=1.592100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.577600e-08 TO=1.592100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.635600e-08 TO=1.650100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.635600e-08 TO=1.650100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.635600e-08 TO=1.650100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.635600e-08 TO=1.650100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.635600e-08 TO=1.650100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.693600e-08 TO=1.708100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.693600e-08 TO=1.708100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.693600e-08 TO=1.708100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.693600e-08 TO=1.708100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.693600e-08 TO=1.708100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.751600e-08 TO=1.766100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.751600e-08 TO=1.766100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.751600e-08 TO=1.766100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.751600e-08 TO=1.766100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.751600e-08 TO=1.766100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.809600e-08 TO=1.824100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.809600e-08 TO=1.824100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.809600e-08 TO=1.824100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.809600e-08 TO=1.824100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.809600e-08 TO=1.824100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.867600e-08 TO=1.882100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.867600e-08 TO=1.882100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.867600e-08 TO=1.882100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.867600e-08 TO=1.882100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.867600e-08 TO=1.882100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.925600e-08 TO=1.940100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.925600e-08 TO=1.940100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.925600e-08 TO=1.940100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.925600e-08 TO=1.940100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.925600e-08 TO=1.940100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.983600e-08 TO=1.998100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.983600e-08 TO=1.998100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.983600e-08 TO=1.998100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.983600e-08 TO=1.998100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.983600e-08 TO=1.998100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.041600e-08 TO=2.056100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.041600e-08 TO=2.056100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.041600e-08 TO=2.056100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.041600e-08 TO=2.056100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.041600e-08 TO=2.056100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.099600e-08 TO=2.114100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.099600e-08 TO=2.114100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.099600e-08 TO=2.114100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.099600e-08 TO=2.114100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.099600e-08 TO=2.114100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.157600e-08 TO=2.172100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.157600e-08 TO=2.172100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.157600e-08 TO=2.172100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.157600e-08 TO=2.172100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.157600e-08 TO=2.172100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.215600e-08 TO=2.230100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.215600e-08 TO=2.230100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.215600e-08 TO=2.230100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.215600e-08 TO=2.230100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.215600e-08 TO=2.230100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.273600e-08 TO=2.288100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.273600e-08 TO=2.288100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.273600e-08 TO=2.288100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.273600e-08 TO=2.288100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.273600e-08 TO=2.288100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.331600e-08 TO=2.346100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.331600e-08 TO=2.346100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.331600e-08 TO=2.346100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.331600e-08 TO=2.346100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.331600e-08 TO=2.346100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.389600e-08 TO=2.404100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.389600e-08 TO=2.404100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.389600e-08 TO=2.404100e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.389600e-08 TO=2.404100e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.389600e-08 TO=2.404100e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=580.0 failures=$&nf"
destroy all
alterparam per=5.7000e-10
reset
tran 1p 2.394000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.394000e-09 TO=2.536500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.394000e-09 TO=2.536500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.394000e-09 TO=2.536500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.394000e-09 TO=2.536500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.394000e-09 TO=2.536500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.964000e-09 TO=3.106500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.964000e-09 TO=3.106500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.964000e-09 TO=3.106500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.964000e-09 TO=3.106500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.964000e-09 TO=3.106500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.534000e-09 TO=3.676500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.534000e-09 TO=3.676500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.534000e-09 TO=3.676500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.534000e-09 TO=3.676500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.534000e-09 TO=3.676500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.104000e-09 TO=4.246500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.104000e-09 TO=4.246500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.104000e-09 TO=4.246500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.104000e-09 TO=4.246500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.104000e-09 TO=4.246500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.674000e-09 TO=4.816500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.674000e-09 TO=4.816500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.674000e-09 TO=4.816500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.674000e-09 TO=4.816500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.674000e-09 TO=4.816500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.244000e-09 TO=5.386500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.244000e-09 TO=5.386500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.244000e-09 TO=5.386500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.244000e-09 TO=5.386500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.244000e-09 TO=5.386500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.814000e-09 TO=5.956500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.814000e-09 TO=5.956500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.814000e-09 TO=5.956500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.814000e-09 TO=5.956500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.814000e-09 TO=5.956500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.384000e-09 TO=6.526500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.384000e-09 TO=6.526500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.384000e-09 TO=6.526500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.384000e-09 TO=6.526500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.384000e-09 TO=6.526500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.954000e-09 TO=7.096500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.954000e-09 TO=7.096500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.954000e-09 TO=7.096500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.954000e-09 TO=7.096500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.954000e-09 TO=7.096500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.524000e-09 TO=7.666500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.524000e-09 TO=7.666500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.524000e-09 TO=7.666500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.524000e-09 TO=7.666500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.524000e-09 TO=7.666500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.094000e-09 TO=8.236500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.094000e-09 TO=8.236500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.094000e-09 TO=8.236500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.094000e-09 TO=8.236500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.094000e-09 TO=8.236500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.664000e-09 TO=8.806500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.664000e-09 TO=8.806500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.664000e-09 TO=8.806500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.664000e-09 TO=8.806500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.664000e-09 TO=8.806500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.234000e-09 TO=9.376500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.234000e-09 TO=9.376500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.234000e-09 TO=9.376500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.234000e-09 TO=9.376500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.234000e-09 TO=9.376500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.804000e-09 TO=9.946500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.804000e-09 TO=9.946500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.804000e-09 TO=9.946500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.804000e-09 TO=9.946500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.804000e-09 TO=9.946500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.037400e-08 TO=1.051650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.037400e-08 TO=1.051650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.037400e-08 TO=1.051650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.037400e-08 TO=1.051650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.037400e-08 TO=1.051650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.094400e-08 TO=1.108650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.094400e-08 TO=1.108650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.094400e-08 TO=1.108650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.094400e-08 TO=1.108650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.094400e-08 TO=1.108650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.151400e-08 TO=1.165650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.151400e-08 TO=1.165650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.151400e-08 TO=1.165650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.151400e-08 TO=1.165650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.151400e-08 TO=1.165650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.208400e-08 TO=1.222650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.208400e-08 TO=1.222650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.208400e-08 TO=1.222650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.208400e-08 TO=1.222650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.208400e-08 TO=1.222650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.265400e-08 TO=1.279650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.265400e-08 TO=1.279650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.265400e-08 TO=1.279650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.265400e-08 TO=1.279650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.265400e-08 TO=1.279650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.322400e-08 TO=1.336650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.322400e-08 TO=1.336650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.322400e-08 TO=1.336650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.322400e-08 TO=1.336650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.322400e-08 TO=1.336650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.379400e-08 TO=1.393650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.379400e-08 TO=1.393650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.379400e-08 TO=1.393650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.379400e-08 TO=1.393650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.379400e-08 TO=1.393650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.436400e-08 TO=1.450650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.436400e-08 TO=1.450650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.436400e-08 TO=1.450650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.436400e-08 TO=1.450650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.436400e-08 TO=1.450650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.493400e-08 TO=1.507650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.493400e-08 TO=1.507650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.493400e-08 TO=1.507650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.493400e-08 TO=1.507650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.493400e-08 TO=1.507650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.550400e-08 TO=1.564650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.550400e-08 TO=1.564650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.550400e-08 TO=1.564650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.550400e-08 TO=1.564650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.550400e-08 TO=1.564650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.607400e-08 TO=1.621650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.607400e-08 TO=1.621650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.607400e-08 TO=1.621650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.607400e-08 TO=1.621650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.607400e-08 TO=1.621650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.664400e-08 TO=1.678650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.664400e-08 TO=1.678650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.664400e-08 TO=1.678650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.664400e-08 TO=1.678650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.664400e-08 TO=1.678650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.721400e-08 TO=1.735650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.721400e-08 TO=1.735650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.721400e-08 TO=1.735650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.721400e-08 TO=1.735650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.721400e-08 TO=1.735650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.778400e-08 TO=1.792650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.778400e-08 TO=1.792650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.778400e-08 TO=1.792650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.778400e-08 TO=1.792650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.778400e-08 TO=1.792650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.835400e-08 TO=1.849650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.835400e-08 TO=1.849650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.835400e-08 TO=1.849650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.835400e-08 TO=1.849650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.835400e-08 TO=1.849650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.892400e-08 TO=1.906650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.892400e-08 TO=1.906650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.892400e-08 TO=1.906650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.892400e-08 TO=1.906650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.892400e-08 TO=1.906650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.949400e-08 TO=1.963650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.949400e-08 TO=1.963650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.949400e-08 TO=1.963650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.949400e-08 TO=1.963650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.949400e-08 TO=1.963650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.006400e-08 TO=2.020650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.006400e-08 TO=2.020650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.006400e-08 TO=2.020650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.006400e-08 TO=2.020650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.006400e-08 TO=2.020650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.063400e-08 TO=2.077650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.063400e-08 TO=2.077650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.063400e-08 TO=2.077650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.063400e-08 TO=2.077650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.063400e-08 TO=2.077650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.120400e-08 TO=2.134650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.120400e-08 TO=2.134650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.120400e-08 TO=2.134650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.120400e-08 TO=2.134650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.120400e-08 TO=2.134650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.177400e-08 TO=2.191650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.177400e-08 TO=2.191650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.177400e-08 TO=2.191650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.177400e-08 TO=2.191650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.177400e-08 TO=2.191650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.234400e-08 TO=2.248650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.234400e-08 TO=2.248650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.234400e-08 TO=2.248650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.234400e-08 TO=2.248650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.234400e-08 TO=2.248650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.291400e-08 TO=2.305650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.291400e-08 TO=2.305650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.291400e-08 TO=2.305650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.291400e-08 TO=2.305650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.291400e-08 TO=2.305650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.348400e-08 TO=2.362650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.348400e-08 TO=2.362650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.348400e-08 TO=2.362650e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.348400e-08 TO=2.362650e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.348400e-08 TO=2.362650e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=570.0 failures=$&nf"
destroy all
alterparam per=5.6000e-10
reset
tran 1p 2.352000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.352000e-09 TO=2.492000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.352000e-09 TO=2.492000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.352000e-09 TO=2.492000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.352000e-09 TO=2.492000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.352000e-09 TO=2.492000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.912000e-09 TO=3.052000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.912000e-09 TO=3.052000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.912000e-09 TO=3.052000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.912000e-09 TO=3.052000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.912000e-09 TO=3.052000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.472000e-09 TO=3.612000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.472000e-09 TO=3.612000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.472000e-09 TO=3.612000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.472000e-09 TO=3.612000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.472000e-09 TO=3.612000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=4.032000e-09 TO=4.172000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=4.032000e-09 TO=4.172000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=4.032000e-09 TO=4.172000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.032000e-09 TO=4.172000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.032000e-09 TO=4.172000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.592000e-09 TO=4.732000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.592000e-09 TO=4.732000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.592000e-09 TO=4.732000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.592000e-09 TO=4.732000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.592000e-09 TO=4.732000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.152000e-09 TO=5.292000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.152000e-09 TO=5.292000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.152000e-09 TO=5.292000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.152000e-09 TO=5.292000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.152000e-09 TO=5.292000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.712000e-09 TO=5.852000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.712000e-09 TO=5.852000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.712000e-09 TO=5.852000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.712000e-09 TO=5.852000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.712000e-09 TO=5.852000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.272000e-09 TO=6.412000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.272000e-09 TO=6.412000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.272000e-09 TO=6.412000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.272000e-09 TO=6.412000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.272000e-09 TO=6.412000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.832000e-09 TO=6.972000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.832000e-09 TO=6.972000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.832000e-09 TO=6.972000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.832000e-09 TO=6.972000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.832000e-09 TO=6.972000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.392000e-09 TO=7.532000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.392000e-09 TO=7.532000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.392000e-09 TO=7.532000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.392000e-09 TO=7.532000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.392000e-09 TO=7.532000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.952000e-09 TO=8.092000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=7.952000e-09 TO=8.092000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=7.952000e-09 TO=8.092000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.952000e-09 TO=8.092000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.952000e-09 TO=8.092000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.512000e-09 TO=8.652000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.512000e-09 TO=8.652000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.512000e-09 TO=8.652000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.512000e-09 TO=8.652000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.512000e-09 TO=8.652000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=9.072000e-09 TO=9.212000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.072000e-09 TO=9.212000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=9.072000e-09 TO=9.212000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.072000e-09 TO=9.212000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.072000e-09 TO=9.212000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.632000e-09 TO=9.772000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.632000e-09 TO=9.772000e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.632000e-09 TO=9.772000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.632000e-09 TO=9.772000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.632000e-09 TO=9.772000e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.019200e-08 TO=1.033200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.019200e-08 TO=1.033200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.019200e-08 TO=1.033200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.019200e-08 TO=1.033200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.019200e-08 TO=1.033200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.075200e-08 TO=1.089200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.075200e-08 TO=1.089200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.075200e-08 TO=1.089200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.075200e-08 TO=1.089200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.075200e-08 TO=1.089200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.131200e-08 TO=1.145200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.131200e-08 TO=1.145200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.131200e-08 TO=1.145200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.131200e-08 TO=1.145200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.131200e-08 TO=1.145200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.187200e-08 TO=1.201200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.187200e-08 TO=1.201200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.187200e-08 TO=1.201200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.187200e-08 TO=1.201200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.187200e-08 TO=1.201200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.243200e-08 TO=1.257200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.243200e-08 TO=1.257200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.243200e-08 TO=1.257200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.243200e-08 TO=1.257200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.243200e-08 TO=1.257200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.299200e-08 TO=1.313200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.299200e-08 TO=1.313200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.299200e-08 TO=1.313200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.299200e-08 TO=1.313200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.299200e-08 TO=1.313200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.355200e-08 TO=1.369200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.355200e-08 TO=1.369200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.355200e-08 TO=1.369200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.355200e-08 TO=1.369200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.355200e-08 TO=1.369200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.411200e-08 TO=1.425200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.411200e-08 TO=1.425200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.411200e-08 TO=1.425200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.411200e-08 TO=1.425200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.411200e-08 TO=1.425200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.467200e-08 TO=1.481200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.467200e-08 TO=1.481200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.467200e-08 TO=1.481200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.467200e-08 TO=1.481200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.467200e-08 TO=1.481200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.523200e-08 TO=1.537200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.523200e-08 TO=1.537200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.523200e-08 TO=1.537200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.523200e-08 TO=1.537200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.523200e-08 TO=1.537200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.579200e-08 TO=1.593200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.579200e-08 TO=1.593200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.579200e-08 TO=1.593200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.579200e-08 TO=1.593200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.579200e-08 TO=1.593200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.635200e-08 TO=1.649200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.635200e-08 TO=1.649200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.635200e-08 TO=1.649200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.635200e-08 TO=1.649200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.635200e-08 TO=1.649200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.691200e-08 TO=1.705200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.691200e-08 TO=1.705200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.691200e-08 TO=1.705200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.691200e-08 TO=1.705200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.691200e-08 TO=1.705200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.747200e-08 TO=1.761200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.747200e-08 TO=1.761200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.747200e-08 TO=1.761200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.747200e-08 TO=1.761200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.747200e-08 TO=1.761200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.803200e-08 TO=1.817200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.803200e-08 TO=1.817200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.803200e-08 TO=1.817200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.803200e-08 TO=1.817200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.803200e-08 TO=1.817200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.859200e-08 TO=1.873200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.859200e-08 TO=1.873200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.859200e-08 TO=1.873200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.859200e-08 TO=1.873200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.859200e-08 TO=1.873200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.915200e-08 TO=1.929200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.915200e-08 TO=1.929200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.915200e-08 TO=1.929200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.915200e-08 TO=1.929200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.915200e-08 TO=1.929200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.971200e-08 TO=1.985200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.971200e-08 TO=1.985200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.971200e-08 TO=1.985200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.971200e-08 TO=1.985200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.971200e-08 TO=1.985200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.027200e-08 TO=2.041200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.027200e-08 TO=2.041200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.027200e-08 TO=2.041200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.027200e-08 TO=2.041200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.027200e-08 TO=2.041200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.083200e-08 TO=2.097200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.083200e-08 TO=2.097200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.083200e-08 TO=2.097200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.083200e-08 TO=2.097200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.083200e-08 TO=2.097200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.139200e-08 TO=2.153200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.139200e-08 TO=2.153200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.139200e-08 TO=2.153200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.139200e-08 TO=2.153200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.139200e-08 TO=2.153200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.195200e-08 TO=2.209200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.195200e-08 TO=2.209200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.195200e-08 TO=2.209200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.195200e-08 TO=2.209200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.195200e-08 TO=2.209200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.251200e-08 TO=2.265200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.251200e-08 TO=2.265200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.251200e-08 TO=2.265200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.251200e-08 TO=2.265200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.251200e-08 TO=2.265200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.307200e-08 TO=2.321200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.307200e-08 TO=2.321200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.307200e-08 TO=2.321200e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.307200e-08 TO=2.321200e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.307200e-08 TO=2.321200e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=560.0 failures=$&nf"
destroy all
alterparam per=5.5000e-10
reset
tran 1p 2.310000e-08
let nf = 0
meas tran m AVG v(q0) FROM=2.310000e-09 TO=2.447500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.310000e-09 TO=2.447500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.310000e-09 TO=2.447500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.310000e-09 TO=2.447500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.310000e-09 TO=2.447500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.860000e-09 TO=2.997500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=2.860000e-09 TO=2.997500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.860000e-09 TO=2.997500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.860000e-09 TO=2.997500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.860000e-09 TO=2.997500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=3.410000e-09 TO=3.547500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=3.410000e-09 TO=3.547500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=3.410000e-09 TO=3.547500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=3.410000e-09 TO=3.547500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=3.410000e-09 TO=3.547500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=3.960000e-09 TO=4.097500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=3.960000e-09 TO=4.097500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=3.960000e-09 TO=4.097500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=3.960000e-09 TO=4.097500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=3.960000e-09 TO=4.097500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=4.510000e-09 TO=4.647500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=4.510000e-09 TO=4.647500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=4.510000e-09 TO=4.647500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=4.510000e-09 TO=4.647500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=4.510000e-09 TO=4.647500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=5.060000e-09 TO=5.197500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.060000e-09 TO=5.197500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.060000e-09 TO=5.197500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=5.060000e-09 TO=5.197500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=5.060000e-09 TO=5.197500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=5.610000e-09 TO=5.747500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=5.610000e-09 TO=5.747500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=5.610000e-09 TO=5.747500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=5.610000e-09 TO=5.747500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=5.610000e-09 TO=5.747500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.160000e-09 TO=6.297500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.160000e-09 TO=6.297500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.160000e-09 TO=6.297500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.160000e-09 TO=6.297500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=6.160000e-09 TO=6.297500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=6.710000e-09 TO=6.847500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=6.710000e-09 TO=6.847500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=6.710000e-09 TO=6.847500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=6.710000e-09 TO=6.847500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=6.710000e-09 TO=6.847500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=7.260000e-09 TO=7.397500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=7.260000e-09 TO=7.397500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=7.260000e-09 TO=7.397500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=7.260000e-09 TO=7.397500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.260000e-09 TO=7.397500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=7.810000e-09 TO=7.947500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=7.810000e-09 TO=7.947500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=7.810000e-09 TO=7.947500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=7.810000e-09 TO=7.947500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=7.810000e-09 TO=7.947500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=8.360000e-09 TO=8.497500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=8.360000e-09 TO=8.497500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=8.360000e-09 TO=8.497500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=8.360000e-09 TO=8.497500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=8.360000e-09 TO=8.497500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=8.910000e-09 TO=9.047500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=8.910000e-09 TO=9.047500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=8.910000e-09 TO=9.047500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=8.910000e-09 TO=9.047500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=8.910000e-09 TO=9.047500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=9.460000e-09 TO=9.597500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=9.460000e-09 TO=9.597500e-09
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=9.460000e-09 TO=9.597500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=9.460000e-09 TO=9.597500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=9.460000e-09 TO=9.597500e-09
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.001000e-08 TO=1.014750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.001000e-08 TO=1.014750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.001000e-08 TO=1.014750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.001000e-08 TO=1.014750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.001000e-08 TO=1.014750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.056000e-08 TO=1.069750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.056000e-08 TO=1.069750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.056000e-08 TO=1.069750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.056000e-08 TO=1.069750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.056000e-08 TO=1.069750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.111000e-08 TO=1.124750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.111000e-08 TO=1.124750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.111000e-08 TO=1.124750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.111000e-08 TO=1.124750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.111000e-08 TO=1.124750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.166000e-08 TO=1.179750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.166000e-08 TO=1.179750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.166000e-08 TO=1.179750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.166000e-08 TO=1.179750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.166000e-08 TO=1.179750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.221000e-08 TO=1.234750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.221000e-08 TO=1.234750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.221000e-08 TO=1.234750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.221000e-08 TO=1.234750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.221000e-08 TO=1.234750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.276000e-08 TO=1.289750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.276000e-08 TO=1.289750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.276000e-08 TO=1.289750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.276000e-08 TO=1.289750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.276000e-08 TO=1.289750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.331000e-08 TO=1.344750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.331000e-08 TO=1.344750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.331000e-08 TO=1.344750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.331000e-08 TO=1.344750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.331000e-08 TO=1.344750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.386000e-08 TO=1.399750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.386000e-08 TO=1.399750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.386000e-08 TO=1.399750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.386000e-08 TO=1.399750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.386000e-08 TO=1.399750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.441000e-08 TO=1.454750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.441000e-08 TO=1.454750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.441000e-08 TO=1.454750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.441000e-08 TO=1.454750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.441000e-08 TO=1.454750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.496000e-08 TO=1.509750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.496000e-08 TO=1.509750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.496000e-08 TO=1.509750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.496000e-08 TO=1.509750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.496000e-08 TO=1.509750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.551000e-08 TO=1.564750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.551000e-08 TO=1.564750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.551000e-08 TO=1.564750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.551000e-08 TO=1.564750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.551000e-08 TO=1.564750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.606000e-08 TO=1.619750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.606000e-08 TO=1.619750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.606000e-08 TO=1.619750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.606000e-08 TO=1.619750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.606000e-08 TO=1.619750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.661000e-08 TO=1.674750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.661000e-08 TO=1.674750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.661000e-08 TO=1.674750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.661000e-08 TO=1.674750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.661000e-08 TO=1.674750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.716000e-08 TO=1.729750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.716000e-08 TO=1.729750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.716000e-08 TO=1.729750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.716000e-08 TO=1.729750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.716000e-08 TO=1.729750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.771000e-08 TO=1.784750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.771000e-08 TO=1.784750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.771000e-08 TO=1.784750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.771000e-08 TO=1.784750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.771000e-08 TO=1.784750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.826000e-08 TO=1.839750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q1) FROM=1.826000e-08 TO=1.839750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.826000e-08 TO=1.839750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.826000e-08 TO=1.839750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.826000e-08 TO=1.839750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.881000e-08 TO=1.894750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.881000e-08 TO=1.894750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.881000e-08 TO=1.894750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.881000e-08 TO=1.894750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=1.881000e-08 TO=1.894750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=1.936000e-08 TO=1.949750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.936000e-08 TO=1.949750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=1.936000e-08 TO=1.949750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=1.936000e-08 TO=1.949750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.936000e-08 TO=1.949750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=1.991000e-08 TO=2.004750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=1.991000e-08 TO=2.004750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=1.991000e-08 TO=2.004750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=1.991000e-08 TO=2.004750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=1.991000e-08 TO=2.004750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.046000e-08 TO=2.059750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.046000e-08 TO=2.059750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.046000e-08 TO=2.059750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.046000e-08 TO=2.059750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(qc) FROM=2.046000e-08 TO=2.059750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.101000e-08 TO=2.114750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.101000e-08 TO=2.114750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.101000e-08 TO=2.114750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.101000e-08 TO=2.114750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.101000e-08 TO=2.114750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.156000e-08 TO=2.169750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.156000e-08 TO=2.169750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q2) FROM=2.156000e-08 TO=2.169750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q3) FROM=2.156000e-08 TO=2.169750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.156000e-08 TO=2.169750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q0) FROM=2.211000e-08 TO=2.224750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.211000e-08 TO=2.224750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.211000e-08 TO=2.224750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.211000e-08 TO=2.224750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.211000e-08 TO=2.224750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(q0) FROM=2.266000e-08 TO=2.279750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q1) FROM=2.266000e-08 TO=2.279750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q2) FROM=2.266000e-08 TO=2.279750e-08
let nf = nf + (m gt 0.18)
meas tran m AVG v(q3) FROM=2.266000e-08 TO=2.279750e-08
let nf = nf + (m lt 1.62)
meas tran m AVG v(qc) FROM=2.266000e-08 TO=2.279750e-08
let nf = nf + (m lt 1.62)
echo "SWEEP per_ps=550.0 failures=$&nf"
destroy all
.endc
.end
