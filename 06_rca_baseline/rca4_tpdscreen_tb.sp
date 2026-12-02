* rca4_tpdscreen_tb.sp - RCA baseline re-measurement at 1 ps of the 8 slowest screened transitions, both directions (Bhargav 2025102032)
* Vector k applied at k*T + 100 ps (T = 4000.0 ps), captured at (k+0.5)T, result registered at (k+1.5)T.
* Sequence (A,B,Cin per cycle): 1110/0001/1 1110/0001/1 1100/0010/1 1110/0001/1 1011/1100/1 0110/0000/1 1011/1100/1 0010/0100/1 0110/1001/1 0010/0100/1 1100/0100/1 1000/1111/1 1100/0100/1 1100/1011/1 1101/1000/1 1100/1011/1 1101/0001/1 1001/0110/1 1101/0001/1 1101/1010/1 1001/0100/1 1101/1010/1 1000/0011/0 0011/1100/1 1000/0011/0 1000/0011/0 1000/0011/0
.include ../given_by_prof/TSMC_180nm.txt
.include ../04_spice/cla4/lib/cells_4f.sp
.include lib/rca4_core.sp
.include lib/rca4_reg.sp
.param lambda=0.09u
.param lch={2*lambda}
.param ldiff=0
.param supply=1.8
.temp 27

VDDI vddi 0 {supply}
VDDC vddc 0 {supply}
VDDO vddo 0 {supply}
VDDL vddl 0 {supply}

VCLK clk 0 PULSE(0 {supply} 1.975000e-09 5.000e-11 5.000e-11 1.950000e-09 4.000000e-09)

VA0 a0 0 PWL(0.000000n 0 16.075000n 0 16.125000n {supply} 20.075000n {supply} 20.125000n 0 24.075000n 0 24.125000n {supply} 28.075000n {supply} 28.125000n 0 56.075000n 0 56.125000n {supply} 60.075000n {supply} 60.125000n 0 64.075000n 0 64.125000n {supply} 88.075000n {supply} 88.125000n 0 92.075000n 0 92.125000n {supply} 96.075000n {supply} 96.125000n 0)
VA1 a1 0 PWL(0.000000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 40.075000n {supply} 40.125000n 0 92.075000n 0 92.125000n {supply} 96.075000n {supply} 96.125000n 0)
VA2 a2 0 PWL(0.000000n {supply} 16.075000n {supply} 16.125000n 0 20.075000n 0 20.125000n {supply} 24.075000n {supply} 24.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 40.075000n 0 40.125000n {supply} 44.075000n {supply} 44.125000n 0 48.075000n 0 48.125000n {supply} 68.075000n {supply} 68.125000n 0 72.075000n 0 72.125000n {supply} 80.075000n {supply} 80.125000n 0 84.075000n 0 84.125000n {supply} 88.075000n {supply} 88.125000n 0)
VA3 a3 0 PWL(0.000000n {supply} 20.075000n {supply} 20.125000n 0 24.075000n 0 24.125000n {supply} 28.075000n {supply} 28.125000n 0 40.075000n 0 40.125000n {supply} 92.075000n {supply} 92.125000n 0 96.075000n 0 96.125000n {supply})
VB0 b0 0 PWL(0.000000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 16.075000n {supply} 16.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 52.075000n 0 52.125000n {supply} 56.075000n {supply} 56.125000n 0 60.075000n 0 60.125000n {supply} 68.075000n {supply} 68.125000n 0 72.075000n 0 72.125000n {supply} 76.075000n {supply} 76.125000n 0 88.075000n 0 88.125000n {supply} 92.075000n {supply} 92.125000n 0 96.075000n 0 96.125000n {supply})
VB1 b1 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 12.075000n {supply} 12.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 52.075000n 0 52.125000n {supply} 56.075000n {supply} 56.125000n 0 60.075000n 0 60.125000n {supply} 64.075000n {supply} 64.125000n 0 68.075000n 0 68.125000n {supply} 72.075000n {supply} 72.125000n 0 76.075000n 0 76.125000n {supply} 80.075000n {supply} 80.125000n 0 84.075000n 0 84.125000n {supply} 92.075000n {supply} 92.125000n 0 96.075000n 0 96.125000n {supply})
VB2 b2 0 PWL(0.000000n 0 16.075000n 0 16.125000n {supply} 20.075000n {supply} 20.125000n 0 24.075000n 0 24.125000n {supply} 32.075000n {supply} 32.125000n 0 36.075000n 0 36.125000n {supply} 52.075000n {supply} 52.125000n 0 68.075000n 0 68.125000n {supply} 72.075000n {supply} 72.125000n 0 80.075000n 0 80.125000n {supply} 84.075000n {supply} 84.125000n 0 92.075000n 0 92.125000n {supply} 96.075000n {supply} 96.125000n 0)
VB3 b3 0 PWL(0.000000n 0 16.075000n 0 16.125000n {supply} 20.075000n {supply} 20.125000n 0 24.075000n 0 24.125000n {supply} 28.075000n {supply} 28.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 52.075000n 0 52.125000n {supply} 64.075000n {supply} 64.125000n 0 76.075000n 0 76.125000n {supply} 80.075000n {supply} 80.125000n 0 84.075000n 0 84.125000n {supply} 88.075000n {supply} 88.125000n 0 92.075000n 0 92.125000n {supply} 96.075000n {supply} 96.125000n 0)
VCIN cin 0 PWL(0.000000n {supply} 88.075000n {supply} 88.125000n 0 92.075000n 0 92.125000n {supply} 96.075000n {supply} 96.125000n 0)

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 rca4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl) i(vclk) v(xdut.xcore.cinb) v(xdut.xcore.c1) v(xdut.xcore.c2b) v(xdut.xcore.c3) v(xdut.xcore.pb1) v(xdut.xcore.pb3) v(xdut.xcore.pb4) v(xdut.xcore.gb1)
.tran 1e-12 112.0000n
.control
run
set curplottitle="Bhargav-2025102032-RCAbase-tpdscreen"
meas tran CLKCHK WHEN v(clk)=0.9 RISE=3
wrdata rca4_tpdscreen_tb_waves.txt v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) v(xdut.xcore.cinb) v(xdut.xcore.c1) v(xdut.xcore.c2b) v(xdut.xcore.c3) v(xdut.xcore.pb1) v(xdut.xcore.pb3) v(xdut.xcore.pb4) v(xdut.xcore.gb1)
meas tran L_2_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran L_2_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran L_2_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran O_2_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran O_2_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran O_2_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran O_2_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran O_2_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran O_3_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran F_3_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=1.400000e-08 TO=1.800000e-08
meas tran R_3_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran O_3_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran F_3_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=1.400000e-08 TO=1.800000e-08
meas tran R_3_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran O_3_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran F_3_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=1.400000e-08 TO=1.800000e-08
meas tran R_3_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran O_3_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran F_3_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=1.400000e-08 TO=1.800000e-08
meas tran R_3_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran O_3_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran F_3_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=1.400000e-08 TO=1.800000e-08
meas tran R_3_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran L_4_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran L_4_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran L_4_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran L_4_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran L_4_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran GX_4_s0 MAX v(xdut.s0) FROM=1.800000e-08 TO=2.200000e-08
meas tran GN_4_s0 MIN v(xdut.s0) FROM=1.800000e-08 TO=2.200000e-08
meas tran GX_4_s1 MAX v(xdut.s1) FROM=1.800000e-08 TO=2.200000e-08
meas tran GN_4_s1 MIN v(xdut.s1) FROM=1.800000e-08 TO=2.200000e-08
meas tran GX_4_s2 MAX v(xdut.s2) FROM=1.800000e-08 TO=2.200000e-08
meas tran GN_4_s2 MIN v(xdut.s2) FROM=1.800000e-08 TO=2.200000e-08
meas tran O_4_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran F_4_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=1.800000e-08 TO=2.200000e-08
meas tran R_4_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran GX_4_c4 MAX v(xdut.c4) FROM=1.800000e-08 TO=2.200000e-08
meas tran GN_4_c4 MIN v(xdut.c4) FROM=1.800000e-08 TO=2.200000e-08
meas tran L_5_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran O_5_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran F_5_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=2.200000e-08 TO=2.600000e-08
meas tran R_5_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran O_5_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran F_5_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=2.200000e-08 TO=2.600000e-08
meas tran R_5_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran O_5_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran F_5_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=2.200000e-08 TO=2.600000e-08
meas tran R_5_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran O_5_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran F_5_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=2.200000e-08 TO=2.600000e-08
meas tran R_5_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran O_5_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran F_5_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=2.200000e-08 TO=2.600000e-08
meas tran R_5_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran O_6_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran F_6_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=2.600000e-08 TO=3.000000e-08
meas tran R_6_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran O_6_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran F_6_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=2.600000e-08 TO=3.000000e-08
meas tran R_6_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran O_6_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran F_6_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=2.600000e-08 TO=3.000000e-08
meas tran R_6_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran O_6_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran F_6_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=2.600000e-08 TO=3.000000e-08
meas tran R_6_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran O_6_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran F_6_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=2.600000e-08 TO=3.000000e-08
meas tran R_6_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran L_7_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran L_7_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran L_7_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran O_7_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran F_7_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=3.000000e-08 TO=3.400000e-08
meas tran R_7_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran O_7_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran F_7_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=3.000000e-08 TO=3.400000e-08
meas tran R_7_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran O_7_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran F_7_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=3.000000e-08 TO=3.400000e-08
meas tran R_7_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran O_7_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran F_7_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=3.000000e-08 TO=3.400000e-08
meas tran R_7_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran O_7_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran F_7_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=3.000000e-08 TO=3.400000e-08
meas tran R_7_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran L_8_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran L_8_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran L_8_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran L_8_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran O_8_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran F_8_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=3.400000e-08 TO=3.800000e-08
meas tran R_8_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran O_8_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran F_8_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=3.400000e-08 TO=3.800000e-08
meas tran R_8_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran O_8_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran F_8_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=3.400000e-08 TO=3.800000e-08
meas tran R_8_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran GX_8_s3 MAX v(xdut.s3) FROM=3.400000e-08 TO=3.800000e-08
meas tran GN_8_s3 MIN v(xdut.s3) FROM=3.400000e-08 TO=3.800000e-08
meas tran O_8_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran F_8_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=3.400000e-08 TO=3.800000e-08
meas tran R_8_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran O_9_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran F_9_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=3.800000e-08 TO=4.200000e-08
meas tran R_9_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran O_9_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran F_9_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=3.800000e-08 TO=4.200000e-08
meas tran R_9_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran O_9_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran F_9_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=3.800000e-08 TO=4.200000e-08
meas tran R_9_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran GX_9_s3 MAX v(xdut.s3) FROM=3.800000e-08 TO=4.200000e-08
meas tran GN_9_s3 MIN v(xdut.s3) FROM=3.800000e-08 TO=4.200000e-08
meas tran O_9_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran F_9_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=3.800000e-08 TO=4.200000e-08
meas tran R_9_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran L_10_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran L_10_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran L_10_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran GX_10_s0 MAX v(xdut.s0) FROM=4.200000e-08 TO=4.600000e-08
meas tran GN_10_s0 MIN v(xdut.s0) FROM=4.200000e-08 TO=4.600000e-08
meas tran O_10_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran F_10_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=4.200000e-08 TO=4.600000e-08
meas tran R_10_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran O_10_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran F_10_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=4.200000e-08 TO=4.600000e-08
meas tran R_10_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran GX_10_s3 MAX v(xdut.s3) FROM=4.200000e-08 TO=4.600000e-08
meas tran GN_10_s3 MIN v(xdut.s3) FROM=4.200000e-08 TO=4.600000e-08
meas tran O_10_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran F_10_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=4.200000e-08 TO=4.600000e-08
meas tran R_10_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran L_11_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran L_11_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran L_11_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran L_11_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran O_11_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran F_11_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=4.600000e-08 TO=5.000000e-08
meas tran R_11_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran GX_11_s1 MAX v(xdut.s1) FROM=4.600000e-08 TO=5.000000e-08
meas tran GN_11_s1 MIN v(xdut.s1) FROM=4.600000e-08 TO=5.000000e-08
meas tran GX_11_s2 MAX v(xdut.s2) FROM=4.600000e-08 TO=5.000000e-08
meas tran GN_11_s2 MIN v(xdut.s2) FROM=4.600000e-08 TO=5.000000e-08
meas tran O_11_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran F_11_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=4.600000e-08 TO=5.000000e-08
meas tran R_11_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran GX_11_c4 MAX v(xdut.c4) FROM=4.600000e-08 TO=5.000000e-08
meas tran GN_11_c4 MIN v(xdut.c4) FROM=4.600000e-08 TO=5.000000e-08
meas tran L_12_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran L_12_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran L_12_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran L_12_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran O_12_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran F_12_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=5.000000e-08 TO=5.400000e-08
meas tran R_12_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran GX_12_s1 MAX v(xdut.s1) FROM=5.000000e-08 TO=5.400000e-08
meas tran GN_12_s1 MIN v(xdut.s1) FROM=5.000000e-08 TO=5.400000e-08
meas tran GX_12_s2 MAX v(xdut.s2) FROM=5.000000e-08 TO=5.400000e-08
meas tran GN_12_s2 MIN v(xdut.s2) FROM=5.000000e-08 TO=5.400000e-08
meas tran O_12_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran F_12_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=5.000000e-08 TO=5.400000e-08
meas tran R_12_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran GX_12_c4 MAX v(xdut.c4) FROM=5.000000e-08 TO=5.400000e-08
meas tran GN_12_c4 MIN v(xdut.c4) FROM=5.000000e-08 TO=5.400000e-08
meas tran L_13_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran L_13_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran L_13_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran L_13_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran O_13_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran F_13_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=5.400000e-08 TO=5.800000e-08
meas tran R_13_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran GX_13_s1 MAX v(xdut.s1) FROM=5.400000e-08 TO=5.800000e-08
meas tran GN_13_s1 MIN v(xdut.s1) FROM=5.400000e-08 TO=5.800000e-08
meas tran GX_13_s2 MAX v(xdut.s2) FROM=5.400000e-08 TO=5.800000e-08
meas tran GN_13_s2 MIN v(xdut.s2) FROM=5.400000e-08 TO=5.800000e-08
meas tran O_13_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran F_13_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=5.400000e-08 TO=5.800000e-08
meas tran R_13_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran GX_13_c4 MAX v(xdut.c4) FROM=5.400000e-08 TO=5.800000e-08
meas tran GN_13_c4 MIN v(xdut.c4) FROM=5.400000e-08 TO=5.800000e-08
meas tran L_14_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran L_14_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran L_14_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran GX_14_s0 MAX v(xdut.s0) FROM=5.800000e-08 TO=6.200000e-08
meas tran GN_14_s0 MIN v(xdut.s0) FROM=5.800000e-08 TO=6.200000e-08
meas tran O_14_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran F_14_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=5.800000e-08 TO=6.200000e-08
meas tran R_14_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran O_14_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran F_14_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=5.800000e-08 TO=6.200000e-08
meas tran R_14_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran O_14_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran F_14_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=5.800000e-08 TO=6.200000e-08
meas tran R_14_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran GX_14_c4 MAX v(xdut.c4) FROM=5.800000e-08 TO=6.200000e-08
meas tran GN_14_c4 MIN v(xdut.c4) FROM=5.800000e-08 TO=6.200000e-08
meas tran L_15_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran L_15_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran L_15_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran GX_15_s0 MAX v(xdut.s0) FROM=6.200000e-08 TO=6.600000e-08
meas tran GN_15_s0 MIN v(xdut.s0) FROM=6.200000e-08 TO=6.600000e-08
meas tran O_15_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran F_15_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=6.200000e-08 TO=6.600000e-08
meas tran R_15_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran O_15_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran F_15_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=6.200000e-08 TO=6.600000e-08
meas tran R_15_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran O_15_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran F_15_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=6.200000e-08 TO=6.600000e-08
meas tran R_15_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran GX_15_c4 MAX v(xdut.c4) FROM=6.200000e-08 TO=6.600000e-08
meas tran GN_15_c4 MIN v(xdut.c4) FROM=6.200000e-08 TO=6.600000e-08
meas tran L_16_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran L_16_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran L_16_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran O_16_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran F_16_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=6.600000e-08 TO=7.000000e-08
meas tran R_16_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran O_16_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran F_16_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=6.600000e-08 TO=7.000000e-08
meas tran R_16_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran O_16_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran F_16_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=6.600000e-08 TO=7.000000e-08
meas tran R_16_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran GX_16_s3 MAX v(xdut.s3) FROM=6.600000e-08 TO=7.000000e-08
meas tran GN_16_s3 MIN v(xdut.s3) FROM=6.600000e-08 TO=7.000000e-08
meas tran O_16_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran F_16_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=6.600000e-08 TO=7.000000e-08
meas tran R_16_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran L_17_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran L_17_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran L_17_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran L_17_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran O_17_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran F_17_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=7.000000e-08 TO=7.400000e-08
meas tran R_17_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran O_17_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran F_17_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=7.000000e-08 TO=7.400000e-08
meas tran R_17_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran O_17_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran F_17_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=7.000000e-08 TO=7.400000e-08
meas tran R_17_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran O_17_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran F_17_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=7.000000e-08 TO=7.400000e-08
meas tran R_17_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran O_17_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=7.000000e-08 TO=7.400000e-08
meas tran F_17_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=7.000000e-08 TO=7.400000e-08
meas tran R_17_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran L_18_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran L_18_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran L_18_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran L_18_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran O_18_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran F_18_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=7.400000e-08 TO=7.800000e-08
meas tran R_18_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran O_18_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran F_18_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=7.400000e-08 TO=7.800000e-08
meas tran R_18_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran O_18_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran F_18_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=7.400000e-08 TO=7.800000e-08
meas tran R_18_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran O_18_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran F_18_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=7.400000e-08 TO=7.800000e-08
meas tran R_18_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran O_18_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=7.400000e-08 TO=7.800000e-08
meas tran F_18_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=7.400000e-08 TO=7.800000e-08
meas tran R_18_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran L_19_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran L_19_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran L_19_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran O_19_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran F_19_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=7.800000e-08 TO=8.200000e-08
meas tran R_19_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran O_19_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran F_19_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=7.800000e-08 TO=8.200000e-08
meas tran R_19_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran O_19_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran F_19_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=7.800000e-08 TO=8.200000e-08
meas tran R_19_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran GX_19_s3 MAX v(xdut.s3) FROM=7.800000e-08 TO=8.200000e-08
meas tran GN_19_s3 MIN v(xdut.s3) FROM=7.800000e-08 TO=8.200000e-08
meas tran O_19_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=7.800000e-08 TO=8.200000e-08
meas tran F_19_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=7.800000e-08 TO=8.200000e-08
meas tran R_19_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran L_20_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran L_20_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran L_20_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran L_20_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran GX_20_s0 MAX v(xdut.s0) FROM=8.200000e-08 TO=8.600000e-08
meas tran GN_20_s0 MIN v(xdut.s0) FROM=8.200000e-08 TO=8.600000e-08
meas tran O_20_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran F_20_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=8.200000e-08 TO=8.600000e-08
meas tran R_20_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran O_20_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran F_20_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=8.200000e-08 TO=8.600000e-08
meas tran R_20_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran GX_20_s3 MAX v(xdut.s3) FROM=8.200000e-08 TO=8.600000e-08
meas tran GN_20_s3 MIN v(xdut.s3) FROM=8.200000e-08 TO=8.600000e-08
meas tran O_20_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=8.200000e-08 TO=8.600000e-08
meas tran F_20_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=8.200000e-08 TO=8.600000e-08
meas tran R_20_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran L_21_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran L_21_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran L_21_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran L_21_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran GX_21_s0 MAX v(xdut.s0) FROM=8.600000e-08 TO=9.000000e-08
meas tran GN_21_s0 MIN v(xdut.s0) FROM=8.600000e-08 TO=9.000000e-08
meas tran O_21_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran F_21_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=8.600000e-08 TO=9.000000e-08
meas tran R_21_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran O_21_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran F_21_s2 WHEN v(xdut.s2)=0.9 CROSS=1 FROM=8.600000e-08 TO=9.000000e-08
meas tran R_21_s2 WHEN v(q2)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran GX_21_s3 MAX v(xdut.s3) FROM=8.600000e-08 TO=9.000000e-08
meas tran GN_21_s3 MIN v(xdut.s3) FROM=8.600000e-08 TO=9.000000e-08
meas tran O_21_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=8.600000e-08 TO=9.000000e-08
meas tran F_21_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=8.600000e-08 TO=9.000000e-08
meas tran R_21_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran L_22_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran L_22_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran L_22_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran L_22_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran L_22_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran O_22_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran F_22_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=9.000000e-08 TO=9.400000e-08
meas tran R_22_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran O_22_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran F_22_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=9.000000e-08 TO=9.400000e-08
meas tran R_22_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran GX_22_s2 MAX v(xdut.s2) FROM=9.000000e-08 TO=9.400000e-08
meas tran GN_22_s2 MIN v(xdut.s2) FROM=9.000000e-08 TO=9.400000e-08
meas tran GX_22_s3 MAX v(xdut.s3) FROM=9.000000e-08 TO=9.400000e-08
meas tran GN_22_s3 MIN v(xdut.s3) FROM=9.000000e-08 TO=9.400000e-08
meas tran O_22_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=9.000000e-08 TO=9.400000e-08
meas tran F_22_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=9.000000e-08 TO=9.400000e-08
meas tran R_22_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran L_23_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran O_23_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran F_23_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=9.400000e-08 TO=9.800000e-08
meas tran R_23_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran O_23_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran F_23_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=9.400000e-08 TO=9.800000e-08
meas tran R_23_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran GX_23_s2 MAX v(xdut.s2) FROM=9.400000e-08 TO=9.800000e-08
meas tran GN_23_s2 MIN v(xdut.s2) FROM=9.400000e-08 TO=9.800000e-08
meas tran O_23_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran F_23_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=9.400000e-08 TO=9.800000e-08
meas tran R_23_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran O_23_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=9.400000e-08 TO=9.800000e-08
meas tran F_23_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=9.400000e-08 TO=9.800000e-08
meas tran R_23_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_b0 WHEN v(xdut.qb0)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran L_24_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran O_24_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran F_24_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=9.800000e-08 TO=1.020000e-07
meas tran R_24_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=1.020000e-07 TO=1.060000e-07
meas tran O_24_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran F_24_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=9.800000e-08 TO=1.020000e-07
meas tran R_24_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=1.020000e-07 TO=1.060000e-07
meas tran GX_24_s2 MAX v(xdut.s2) FROM=9.800000e-08 TO=1.020000e-07
meas tran GN_24_s2 MIN v(xdut.s2) FROM=9.800000e-08 TO=1.020000e-07
meas tran O_24_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran F_24_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=9.800000e-08 TO=1.020000e-07
meas tran R_24_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=1.020000e-07 TO=1.060000e-07
meas tran O_24_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=9.800000e-08 TO=1.020000e-07
meas tran F_24_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=9.800000e-08 TO=1.020000e-07
meas tran R_24_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=1.020000e-07 TO=1.060000e-07


linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12800,13800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=2 vec=300 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=3 vec=286 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=4 vec=459 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=5 vec=262 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=6 vec=459 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=7 vec=322 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=8 vec=406 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=9 vec=322 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=10 vec=332 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=11 vec=504 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=12 vec=332 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=13 vec=444 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=14 vec=397 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=15 vec=444 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72800,73800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[72800,73800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[72800,73800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[72800,73800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=16 vec=285 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[76800,77800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[76800,77800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[76800,77800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[76800,77800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[72800,73800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[76800,77800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=17 vec=361 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[76800,77800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[80800,81800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[76800,77800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[80800,81800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[76800,77800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[80800,81800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[76800,77800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[80800,81800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[76800,77800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[80800,81800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=18 vec=285 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[80800,81800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[84800,85800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[80800,81800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[84800,85800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[80800,81800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[84800,85800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[80800,81800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[84800,85800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[80800,81800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[84800,85800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=19 vec=429 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[84800,85800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[88800,89800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[84800,85800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[88800,89800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[84800,85800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[88800,89800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[84800,85800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[88800,89800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[84800,85800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[88800,89800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=20 vec=329 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[88800,89800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[92800,93800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[88800,89800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[92800,93800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[88800,89800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[92800,93800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[88800,89800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[92800,93800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[88800,89800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[92800,93800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=21 vec=429 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[92800,93800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[96800,97800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[92800,93800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[96800,97800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[92800,93800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[96800,97800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[92800,93800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[96800,97800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[92800,93800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[96800,97800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=22 vec=56 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[96800,97800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[100800,101800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[96800,97800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[100800,101800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[96800,97800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[100800,101800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[96800,97800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[100800,101800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[96800,97800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[100800,101800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=23 vec=451 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[100800,101800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[104800,105800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[100800,101800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[104800,105800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[100800,101800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[104800,105800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[100800,101800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[104800,105800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[100800,101800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[104800,105800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=24 vec=56 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[104800,105800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[108800,109800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[104800,105800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[108800,109800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[104800,105800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[108800,109800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[104800,105800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[108800,109800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[104800,105800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[108800,109800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK tpdscreen k=25 vec=56 reg c4 expected=0 measured=$&m"
end
echo "FUNC_RESULT tpdscreen checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
