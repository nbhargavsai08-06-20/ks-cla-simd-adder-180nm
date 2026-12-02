* cla4_glitch_tb.sp - Step 4F static-hazard (glitch) settling of the 5 worst screened transitions, 1 ps (Bhargav 2025102032)
* Vector k applied at k*T + 100 ps (T = 4000.0 ps), captured at (k+0.5)T, result registered at (k+1.5)T.
* Sequence (A,B,Cin per cycle): 0011/1111/0 0011/1111/0 0110/0001/1 0011/1111/0 0110/0010/1 1111/1000/1 0110/0010/1 0010/0110/1 1001/1110/1 0010/0110/1 0110/1100/0 0110/1010/1 0110/1100/0 1010/0110/1 0101/1010/1 1010/0110/1 1010/0110/1 1010/0110/1
.include ../../given_by_prof/TSMC_180nm.txt
.include lib/cells_4f.sp
.include lib/cla4_core.sp
.include lib/cla4_reg.sp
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

VA0 a0 0 PWL(0.000000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 16.075000n {supply} 16.125000n 0 20.075000n 0 20.125000n {supply} 24.075000n {supply} 24.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 56.075000n 0 56.125000n {supply} 60.075000n {supply} 60.125000n 0)
VA1 a1 0 PWL(0.000000n {supply} 32.075000n {supply} 32.125000n 0 36.075000n 0 36.125000n {supply} 56.075000n {supply} 56.125000n 0 60.075000n 0 60.125000n {supply})
VA2 a2 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 12.075000n {supply} 12.125000n 0 16.075000n 0 16.125000n {supply} 28.075000n {supply} 28.125000n 0 40.075000n 0 40.125000n {supply} 52.075000n {supply} 52.125000n 0 56.075000n 0 56.125000n {supply} 60.075000n {supply} 60.125000n 0)
VA3 a3 0 PWL(0.000000n 0 20.075000n 0 20.125000n {supply} 24.075000n {supply} 24.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 52.075000n 0 52.125000n {supply} 56.075000n {supply} 56.125000n 0 60.075000n 0 60.125000n {supply})
VB0 b0 0 PWL(0.000000n {supply} 16.075000n {supply} 16.125000n 0)
VB1 b1 0 PWL(0.000000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 20.075000n {supply} 20.125000n 0 24.075000n 0 24.125000n {supply} 40.075000n {supply} 40.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 52.075000n 0 52.125000n {supply})
VB2 b2 0 PWL(0.000000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 16.075000n {supply} 16.125000n 0 28.075000n 0 28.125000n {supply} 44.075000n {supply} 44.125000n 0 48.075000n 0 48.125000n {supply} 56.075000n {supply} 56.125000n 0 60.075000n 0 60.125000n {supply})
VB3 b3 0 PWL(0.000000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 16.075000n {supply} 16.125000n 0 20.075000n 0 20.125000n {supply} 24.075000n {supply} 24.125000n 0 32.075000n 0 32.125000n {supply} 36.075000n {supply} 36.125000n 0 40.075000n 0 40.125000n {supply} 52.075000n {supply} 52.125000n 0 56.075000n 0 56.125000n {supply} 60.075000n {supply} 60.125000n 0)
VCIN cin 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 12.075000n {supply} 12.125000n 0 16.075000n 0 16.125000n {supply} 40.075000n {supply} 40.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 52.075000n 0 52.125000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.save v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) i(vddi) i(vddc) i(vddo) i(vddl) i(vclk) v(xdut.xcore.cinb) v(xdut.xcore.g10) v(xdut.xcore.c2b) v(xdut.xcore.c3b) v(xdut.xcore.pb1) v(xdut.xcore.pb3) v(xdut.xcore.pb4) v(xdut.xcore.gb1)
.tran 1e-12 76.0000n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-glitch"
meas tran CLKCHK WHEN v(clk)=0.9 RISE=3
wrdata cla4_glitch_tb_waves.txt v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) v(xdut.xcore.cinb) v(xdut.xcore.g10) v(xdut.xcore.c2b) v(xdut.xcore.c3b) v(xdut.xcore.pb1) v(xdut.xcore.pb3) v(xdut.xcore.pb4) v(xdut.xcore.gb1)
meas tran L_2_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran L_2_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran L_2_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran L_2_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran L_2_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran L_2_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran GX_2_s0 MAX v(xdut.s0) FROM=1.000000e-08 TO=1.400000e-08
meas tran GN_2_s0 MIN v(xdut.s0) FROM=1.000000e-08 TO=1.400000e-08
meas tran O_2_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran GX_2_s2 MAX v(xdut.s2) FROM=1.000000e-08 TO=1.400000e-08
meas tran GN_2_s2 MIN v(xdut.s2) FROM=1.000000e-08 TO=1.400000e-08
meas tran O_2_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran O_2_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran F_2_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=1.000000e-08 TO=1.400000e-08
meas tran R_2_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran L_3_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran GX_3_s0 MAX v(xdut.s0) FROM=1.400000e-08 TO=1.800000e-08
meas tran GN_3_s0 MIN v(xdut.s0) FROM=1.400000e-08 TO=1.800000e-08
meas tran O_3_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=1.400000e-08 TO=1.800000e-08
meas tran F_3_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=1.400000e-08 TO=1.800000e-08
meas tran R_3_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran GX_3_s2 MAX v(xdut.s2) FROM=1.400000e-08 TO=1.800000e-08
meas tran GN_3_s2 MIN v(xdut.s2) FROM=1.400000e-08 TO=1.800000e-08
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
meas tran L_4_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran O_4_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran F_4_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=1.800000e-08 TO=2.200000e-08
meas tran R_4_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran O_4_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran F_4_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=1.800000e-08 TO=2.200000e-08
meas tran R_4_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran GX_4_s2 MAX v(xdut.s2) FROM=1.800000e-08 TO=2.200000e-08
meas tran GN_4_s2 MIN v(xdut.s2) FROM=1.800000e-08 TO=2.200000e-08
meas tran O_4_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran F_4_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=1.800000e-08 TO=2.200000e-08
meas tran R_4_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran O_4_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=1.800000e-08 TO=2.200000e-08
meas tran F_4_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=1.800000e-08 TO=2.200000e-08
meas tran R_4_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran L_5_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran O_5_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran F_5_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=2.200000e-08 TO=2.600000e-08
meas tran R_5_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran GX_5_s1 MAX v(xdut.s1) FROM=2.200000e-08 TO=2.600000e-08
meas tran GN_5_s1 MIN v(xdut.s1) FROM=2.200000e-08 TO=2.600000e-08
meas tran GX_5_s2 MAX v(xdut.s2) FROM=2.200000e-08 TO=2.600000e-08
meas tran GN_5_s2 MIN v(xdut.s2) FROM=2.200000e-08 TO=2.600000e-08
meas tran GX_5_s3 MAX v(xdut.s3) FROM=2.200000e-08 TO=2.600000e-08
meas tran GN_5_s3 MIN v(xdut.s3) FROM=2.200000e-08 TO=2.600000e-08
meas tran O_5_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran F_5_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=2.200000e-08 TO=2.600000e-08
meas tran R_5_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran L_6_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran O_6_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran F_6_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=2.600000e-08 TO=3.000000e-08
meas tran R_6_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran GX_6_s1 MAX v(xdut.s1) FROM=2.600000e-08 TO=3.000000e-08
meas tran GN_6_s1 MIN v(xdut.s1) FROM=2.600000e-08 TO=3.000000e-08
meas tran GX_6_s2 MAX v(xdut.s2) FROM=2.600000e-08 TO=3.000000e-08
meas tran GN_6_s2 MIN v(xdut.s2) FROM=2.600000e-08 TO=3.000000e-08
meas tran GX_6_s3 MAX v(xdut.s3) FROM=2.600000e-08 TO=3.000000e-08
meas tran GN_6_s3 MIN v(xdut.s3) FROM=2.600000e-08 TO=3.000000e-08
meas tran O_6_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=2.600000e-08 TO=3.000000e-08
meas tran F_6_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=2.600000e-08 TO=3.000000e-08
meas tran R_6_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran L_7_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran L_7_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=3.000000e-08 TO=3.400000e-08
meas tran GX_7_s0 MAX v(xdut.s0) FROM=3.000000e-08 TO=3.400000e-08
meas tran GN_7_s0 MIN v(xdut.s0) FROM=3.000000e-08 TO=3.400000e-08
meas tran GX_7_s1 MAX v(xdut.s1) FROM=3.000000e-08 TO=3.400000e-08
meas tran GN_7_s1 MIN v(xdut.s1) FROM=3.000000e-08 TO=3.400000e-08
meas tran GX_7_s2 MAX v(xdut.s2) FROM=3.000000e-08 TO=3.400000e-08
meas tran GN_7_s2 MIN v(xdut.s2) FROM=3.000000e-08 TO=3.400000e-08
meas tran GX_7_s3 MAX v(xdut.s3) FROM=3.000000e-08 TO=3.400000e-08
meas tran GN_7_s3 MIN v(xdut.s3) FROM=3.000000e-08 TO=3.400000e-08
meas tran GX_7_c4 MAX v(xdut.c4) FROM=3.000000e-08 TO=3.400000e-08
meas tran GN_7_c4 MIN v(xdut.c4) FROM=3.000000e-08 TO=3.400000e-08
meas tran L_8_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran L_8_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran L_8_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran L_8_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran O_8_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran F_8_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=3.400000e-08 TO=3.800000e-08
meas tran R_8_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran GX_8_s1 MAX v(xdut.s1) FROM=3.400000e-08 TO=3.800000e-08
meas tran GN_8_s1 MIN v(xdut.s1) FROM=3.400000e-08 TO=3.800000e-08
meas tran GX_8_s2 MAX v(xdut.s2) FROM=3.400000e-08 TO=3.800000e-08
meas tran GN_8_s2 MIN v(xdut.s2) FROM=3.400000e-08 TO=3.800000e-08
meas tran GX_8_s3 MAX v(xdut.s3) FROM=3.400000e-08 TO=3.800000e-08
meas tran GN_8_s3 MIN v(xdut.s3) FROM=3.400000e-08 TO=3.800000e-08
meas tran O_8_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran F_8_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=3.400000e-08 TO=3.800000e-08
meas tran R_8_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran L_9_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran O_9_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran F_9_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=3.800000e-08 TO=4.200000e-08
meas tran R_9_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran GX_9_s1 MAX v(xdut.s1) FROM=3.800000e-08 TO=4.200000e-08
meas tran GN_9_s1 MIN v(xdut.s1) FROM=3.800000e-08 TO=4.200000e-08
meas tran GX_9_s2 MAX v(xdut.s2) FROM=3.800000e-08 TO=4.200000e-08
meas tran GN_9_s2 MIN v(xdut.s2) FROM=3.800000e-08 TO=4.200000e-08
meas tran GX_9_s3 MAX v(xdut.s3) FROM=3.800000e-08 TO=4.200000e-08
meas tran GN_9_s3 MIN v(xdut.s3) FROM=3.800000e-08 TO=4.200000e-08
meas tran O_9_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=3.800000e-08 TO=4.200000e-08
meas tran F_9_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=3.800000e-08 TO=4.200000e-08
meas tran R_9_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran L_10_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran L_10_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran L_10_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran L_10_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran O_10_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran F_10_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=4.200000e-08 TO=4.600000e-08
meas tran R_10_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran O_10_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran F_10_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=4.200000e-08 TO=4.600000e-08
meas tran R_10_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran GX_10_s2 MAX v(xdut.s2) FROM=4.200000e-08 TO=4.600000e-08
meas tran GN_10_s2 MIN v(xdut.s2) FROM=4.200000e-08 TO=4.600000e-08
meas tran O_10_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran F_10_s3 WHEN v(xdut.s3)=0.9 CROSS=1 FROM=4.200000e-08 TO=4.600000e-08
meas tran R_10_s3 WHEN v(q3)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran O_10_c4 WHEN v(xdut.c4)=0.9 CROSS=LAST FROM=4.200000e-08 TO=4.600000e-08
meas tran F_10_c4 WHEN v(xdut.c4)=0.9 CROSS=1 FROM=4.200000e-08 TO=4.600000e-08
meas tran R_10_c4 WHEN v(qc)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran L_11_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran L_11_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran L_11_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran O_11_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran F_11_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=4.600000e-08 TO=5.000000e-08
meas tran R_11_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran O_11_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran F_11_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=4.600000e-08 TO=5.000000e-08
meas tran R_11_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran GX_11_s2 MAX v(xdut.s2) FROM=4.600000e-08 TO=5.000000e-08
meas tran GN_11_s2 MIN v(xdut.s2) FROM=4.600000e-08 TO=5.000000e-08
meas tran GX_11_s3 MAX v(xdut.s3) FROM=4.600000e-08 TO=5.000000e-08
meas tran GN_11_s3 MIN v(xdut.s3) FROM=4.600000e-08 TO=5.000000e-08
meas tran GX_11_c4 MAX v(xdut.c4) FROM=4.600000e-08 TO=5.000000e-08
meas tran GN_11_c4 MIN v(xdut.c4) FROM=4.600000e-08 TO=5.000000e-08
meas tran L_12_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran L_12_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran L_12_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran O_12_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran F_12_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=5.000000e-08 TO=5.400000e-08
meas tran R_12_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran O_12_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=5.000000e-08 TO=5.400000e-08
meas tran F_12_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=5.000000e-08 TO=5.400000e-08
meas tran R_12_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran GX_12_s2 MAX v(xdut.s2) FROM=5.000000e-08 TO=5.400000e-08
meas tran GN_12_s2 MIN v(xdut.s2) FROM=5.000000e-08 TO=5.400000e-08
meas tran GX_12_s3 MAX v(xdut.s3) FROM=5.000000e-08 TO=5.400000e-08
meas tran GN_12_s3 MIN v(xdut.s3) FROM=5.000000e-08 TO=5.400000e-08
meas tran GX_12_c4 MAX v(xdut.c4) FROM=5.000000e-08 TO=5.400000e-08
meas tran GN_12_c4 MIN v(xdut.c4) FROM=5.000000e-08 TO=5.400000e-08
meas tran L_13_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran L_13_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran L_13_b1 WHEN v(xdut.qb1)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran L_13_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran L_13_cin WHEN v(xdut.qcin)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran O_13_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran F_13_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=5.400000e-08 TO=5.800000e-08
meas tran R_13_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran O_13_s1 WHEN v(xdut.s1)=0.9 CROSS=LAST FROM=5.400000e-08 TO=5.800000e-08
meas tran F_13_s1 WHEN v(xdut.s1)=0.9 CROSS=1 FROM=5.400000e-08 TO=5.800000e-08
meas tran R_13_s1 WHEN v(q1)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran GX_13_s2 MAX v(xdut.s2) FROM=5.400000e-08 TO=5.800000e-08
meas tran GN_13_s2 MIN v(xdut.s2) FROM=5.400000e-08 TO=5.800000e-08
meas tran GX_13_s3 MAX v(xdut.s3) FROM=5.400000e-08 TO=5.800000e-08
meas tran GN_13_s3 MIN v(xdut.s3) FROM=5.400000e-08 TO=5.800000e-08
meas tran GX_13_c4 MAX v(xdut.c4) FROM=5.400000e-08 TO=5.800000e-08
meas tran GN_13_c4 MIN v(xdut.c4) FROM=5.400000e-08 TO=5.800000e-08
meas tran L_14_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran L_14_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran L_14_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran L_14_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran L_14_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran L_14_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran O_14_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
meas tran F_14_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=5.800000e-08 TO=6.200000e-08
meas tran R_14_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran GX_14_s1 MAX v(xdut.s1) FROM=5.800000e-08 TO=6.200000e-08
meas tran GN_14_s1 MIN v(xdut.s1) FROM=5.800000e-08 TO=6.200000e-08
meas tran GX_14_s2 MAX v(xdut.s2) FROM=5.800000e-08 TO=6.200000e-08
meas tran GN_14_s2 MIN v(xdut.s2) FROM=5.800000e-08 TO=6.200000e-08
meas tran GX_14_s3 MAX v(xdut.s3) FROM=5.800000e-08 TO=6.200000e-08
meas tran GN_14_s3 MIN v(xdut.s3) FROM=5.800000e-08 TO=6.200000e-08
meas tran GX_14_c4 MAX v(xdut.c4) FROM=5.800000e-08 TO=6.200000e-08
meas tran GN_14_c4 MIN v(xdut.c4) FROM=5.800000e-08 TO=6.200000e-08
meas tran L_15_a0 WHEN v(xdut.qa0)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran L_15_a1 WHEN v(xdut.qa1)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran L_15_a2 WHEN v(xdut.qa2)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran L_15_a3 WHEN v(xdut.qa3)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran L_15_b2 WHEN v(xdut.qb2)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran L_15_b3 WHEN v(xdut.qb3)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran O_15_s0 WHEN v(xdut.s0)=0.9 CROSS=LAST FROM=6.200000e-08 TO=6.600000e-08
meas tran F_15_s0 WHEN v(xdut.s0)=0.9 CROSS=1 FROM=6.200000e-08 TO=6.600000e-08
meas tran R_15_s0 WHEN v(q0)=0.9 CROSS=LAST FROM=6.600000e-08 TO=7.000000e-08
meas tran GX_15_s1 MAX v(xdut.s1) FROM=6.200000e-08 TO=6.600000e-08
meas tran GN_15_s1 MIN v(xdut.s1) FROM=6.200000e-08 TO=6.600000e-08
meas tran GX_15_s2 MAX v(xdut.s2) FROM=6.200000e-08 TO=6.600000e-08
meas tran GN_15_s2 MIN v(xdut.s2) FROM=6.200000e-08 TO=6.600000e-08
meas tran GX_15_s3 MAX v(xdut.s3) FROM=6.200000e-08 TO=6.600000e-08
meas tran GN_15_s3 MIN v(xdut.s3) FROM=6.200000e-08 TO=6.600000e-08
meas tran GX_15_c4 MAX v(xdut.c4) FROM=6.200000e-08 TO=6.600000e-08
meas tran GN_15_c4 MIN v(xdut.c4) FROM=6.200000e-08 TO=6.600000e-08

meas tran GL_2_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=1.000000e-08 TO=1.400000e-08
meas tran GL_5_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=2.200000e-08 TO=2.600000e-08
meas tran GL_8_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=3.400000e-08 TO=3.800000e-08
meas tran GL_11_s3 WHEN v(xdut.s3)=0.9 CROSS=LAST FROM=4.600000e-08 TO=5.000000e-08
meas tran GL_14_s2 WHEN v(xdut.s2)=0.9 CROSS=LAST FROM=5.800000e-08 TO=6.200000e-08
linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[12800,13800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12800,13800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[12800,13800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12800,13800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=2 vec=278 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=3 vec=243 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=4 vec=294 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=5 vec=399 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=6 vec=294 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=7 vec=354 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=8 vec=489 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=9 vec=354 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=10 vec=198 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=11 vec=422 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=12 vec=198 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=13 vec=362 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=14 vec=421 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[64800,65800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[64800,65800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=15 vec=362 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[72800,73800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[68800,69800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[72800,73800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[68800,69800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[72800,73800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK glitch k=16 vec=362 reg c4 expected=1 measured=$&m"
end
echo "FUNC_RESULT glitch checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
