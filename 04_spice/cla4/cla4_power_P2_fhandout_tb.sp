* cla4_power_P2_fhandout_tb.sp - Step 4F power case P2 at T = 558.0 ps, all supplies separate (Bhargav 2025102032)
* Vector k applied at k*T + 100 ps (T = 558.0 ps), captured at (k+0.5)T, result registered at (k+1.5)T.
* Sequence (A,B,Cin per cycle): 1000/0010/0 1101/1010/0 1110/1111/1 0101/0001/1 1011/0001/1 0101/1101/0 0100/1111/0 1101/0100/0 1001/0010/0 0000/1111/0 1000/0010/0 1101/1010/0 1110/1111/1 0101/0001/1 1011/0001/1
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

VCLK clk 0 PULSE(0 {supply} 2.540000e-10 5.000e-11 5.000e-11 2.290000e-10 5.580000e-10)

VA0 a0 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 1.191000n {supply} 1.241000n 0 1.749000n 0 1.799000n {supply} 3.423000n {supply} 3.473000n 0 3.981000n 0 4.031000n {supply} 5.097000n {supply} 5.147000n 0 6.213000n 0 6.263000n {supply} 6.771000n {supply} 6.821000n 0 7.329000n 0 7.379000n {supply})
VA1 a1 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 1.749000n {supply} 1.799000n 0 2.307000n 0 2.357000n {supply} 2.865000n {supply} 2.915000n 0 6.771000n 0 6.821000n {supply} 7.329000n {supply} 7.379000n 0 7.887000n 0 7.937000n {supply})
VA2 a2 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 2.307000n {supply} 2.357000n 0 2.865000n 0 2.915000n {supply} 4.539000n {supply} 4.589000n 0 6.213000n 0 6.263000n {supply} 7.887000n {supply} 7.937000n 0)
VA3 a3 0 PWL(0.000000n {supply} 1.749000n {supply} 1.799000n 0 2.307000n 0 2.357000n {supply} 2.865000n {supply} 2.915000n 0 3.981000n 0 4.031000n {supply} 5.097000n {supply} 5.147000n 0 5.655000n 0 5.705000n {supply} 7.329000n {supply} 7.379000n 0 7.887000n 0 7.937000n {supply})
VB0 b0 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 3.981000n {supply} 4.031000n 0 5.097000n 0 5.147000n {supply} 5.655000n {supply} 5.705000n 0 6.771000n 0 6.821000n {supply})
VB1 b1 0 PWL(0.000000n {supply} 1.749000n {supply} 1.799000n 0 3.423000n 0 3.473000n {supply} 3.981000n {supply} 4.031000n 0 4.539000n 0 4.589000n {supply} 7.329000n {supply} 7.379000n 0)
VB2 b2 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 1.749000n {supply} 1.799000n 0 2.865000n 0 2.915000n {supply} 4.539000n {supply} 4.589000n 0 5.097000n 0 5.147000n {supply} 5.655000n {supply} 5.705000n 0 6.771000n 0 6.821000n {supply} 7.329000n {supply} 7.379000n 0)
VB3 b3 0 PWL(0.000000n 0 0.633000n 0 0.683000n {supply} 1.749000n {supply} 1.799000n 0 2.865000n 0 2.915000n {supply} 3.981000n {supply} 4.031000n 0 5.097000n 0 5.147000n {supply} 5.655000n {supply} 5.705000n 0 6.213000n 0 6.263000n {supply} 7.329000n {supply} 7.379000n 0)
VCIN cin 0 PWL(0.000000n 0 1.191000n 0 1.241000n {supply} 2.865000n {supply} 2.915000n 0 6.771000n 0 6.821000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.tran 1e-12 8.9280n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-power_P2_fhandout"
meas tran CLKCHK WHEN v(clk)=0.9 RISE=3
wrdata cla4_power_P2_fhandout_tb_waves.txt v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) v(xdut.xcore.cinb) v(xdut.xcore.g10) v(xdut.xcore.c2b) v(xdut.xcore.c3b) v(xdut.xcore.pb1) v(xdut.xcore.pb3) v(xdut.xcore.pb4) v(xdut.xcore.gb1)
* power window: 10 clock periods, rising edge 2 to rising edge 12
meas tran Q_vddi INTEG i(vddi) FROM=1.395000e-09 TO=6.975000e-09
let P_vddi = -1.8*Q_vddi/5.580000e-09
print P_vddi
meas tran Q_vddc INTEG i(vddc) FROM=1.395000e-09 TO=6.975000e-09
let P_vddc = -1.8*Q_vddc/5.580000e-09
print P_vddc
meas tran Q_vddo INTEG i(vddo) FROM=1.395000e-09 TO=6.975000e-09
let P_vddo = -1.8*Q_vddo/5.580000e-09
print P_vddo
meas tran Q_vddl INTEG i(vddl) FROM=1.395000e-09 TO=6.975000e-09
let P_vddl = -1.8*Q_vddl/5.580000e-09
print P_vddl
let pclk = -v(clk)*i(vclk)
meas tran E_clk INTEG pclk FROM=1.395000e-09 TO=6.975000e-09
let P_clk = E_clk/5.580000e-09
print P_clk
let pdat = (-v(a0)*i(va0)) + (-v(a1)*i(va1)) + (-v(a2)*i(va2)) + (-v(a3)*i(va3)) + (-v(b0)*i(vb0)) + (-v(b1)*i(vb1)) + (-v(b2)*i(vb2)) + (-v(b3)*i(vb3)) + (-v(cin)*i(vcin))
meas tran E_dat INTEG pdat FROM=1.395000e-09 TO=6.975000e-09
let P_dat = E_dat/5.580000e-09
print P_dat
let P_dut = P_vddi + P_vddc + P_vddo
print P_dut

linearize
let nfail = 0
let nchk = 0
let m = mean(v(xdut.s0)[1786,1925])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2344,2483])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[1786,1925])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2344,2483])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[1786,1925])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2344,2483])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[1786,1925])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2344,2483])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[1786,1925])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2344,2483])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=2 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2344,2483])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[2902,3041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2344,2483])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2902,3041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2344,2483])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2902,3041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2344,2483])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[2902,3041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2344,2483])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[2902,3041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=3 vec=277 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[2902,3041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3460,3599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2902,3041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[3460,3599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[2902,3041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3460,3599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2902,3041])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[3460,3599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2902,3041])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3460,3599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=4 vec=283 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3460,3599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4018,4157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[3460,3599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4018,4157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[3460,3599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4018,4157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[3460,3599])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4018,4157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[3460,3599])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4018,4157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=5 vec=213 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4018,4157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4576,4715])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4018,4157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4576,4715])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4018,4157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4576,4715])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4018,4157])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4576,4715])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4018,4157])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4576,4715])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=6 vec=244 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4576,4715])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5134,5273])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4576,4715])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[5134,5273])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[4576,4715])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5134,5273])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4576,4715])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5134,5273])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4576,4715])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5134,5273])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=7 vec=77 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5134,5273])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5692,5831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5134,5273])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5692,5831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5134,5273])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5692,5831])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5134,5273])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[5692,5831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5134,5273])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[5692,5831])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=8 vec=41 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[5692,5831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6250,6389])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5692,5831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6250,6389])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[5692,5831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[6250,6389])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[5692,5831])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6250,6389])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[5692,5831])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6250,6389])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=9 vec=240 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6250,6389])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[6808,6947])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[6250,6389])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6808,6947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6250,6389])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6808,6947])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6250,6389])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6808,6947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6250,6389])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6808,6947])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=10 vec=40 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6808,6947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6808,6947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6808,6947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6808,6947])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[7366,7505])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[6808,6947])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=11 vec=173 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7366,7505])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[7924,8063])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7924,8063])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7924,8063])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7924,8063])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7366,7505])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[7924,8063])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=12 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[7924,8063])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8482,8621])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[7924,8063])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8482,8621])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7924,8063])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8482,8621])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[7924,8063])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8482,8621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[7924,8063])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8482,8621])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
if bad > 0
  echo "FAILCHK power_P2_fhandout k=13 vec=277 reg c4 expected=0 measured=$&m"
end
echo "FUNC_RESULT power_P2_fhandout checks=$&nchk failures=$&nfail"

.endc
.end
