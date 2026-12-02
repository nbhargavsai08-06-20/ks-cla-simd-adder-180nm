* rca4_power_P2_250M_tb.sp - RCA baseline power case P2 at T = 4000.0 ps, all supplies separate (Bhargav 2025102032)
* Vector k applied at k*T + 100 ps (T = 4000.0 ps), captured at (k+0.5)T, result registered at (k+1.5)T.
* Sequence (A,B,Cin per cycle): 1000/0010/0 1101/1010/0 1110/1111/1 0101/0001/1 1011/0001/1 0101/1101/0 0100/1111/0 1101/0100/0 1001/0010/0 0000/1111/0 1000/0010/0 1101/1010/0 1110/1111/1 0101/0001/1 1011/0001/1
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

VA0 a0 0 PWL(0.000000n 0 4.075000n 0 4.125000n {supply} 8.075000n {supply} 8.125000n 0 12.075000n 0 12.125000n {supply} 24.075000n {supply} 24.125000n 0 28.075000n 0 28.125000n {supply} 36.075000n {supply} 36.125000n 0 44.075000n 0 44.125000n {supply} 48.075000n {supply} 48.125000n 0 52.075000n 0 52.125000n {supply})
VA1 a1 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 12.075000n {supply} 12.125000n 0 16.075000n 0 16.125000n {supply} 20.075000n {supply} 20.125000n 0 48.075000n 0 48.125000n {supply} 52.075000n {supply} 52.125000n 0 56.075000n 0 56.125000n {supply})
VA2 a2 0 PWL(0.000000n 0 4.075000n 0 4.125000n {supply} 16.075000n {supply} 16.125000n 0 20.075000n 0 20.125000n {supply} 32.075000n {supply} 32.125000n 0 44.075000n 0 44.125000n {supply} 56.075000n {supply} 56.125000n 0)
VA3 a3 0 PWL(0.000000n {supply} 12.075000n {supply} 12.125000n 0 16.075000n 0 16.125000n {supply} 20.075000n {supply} 20.125000n 0 28.075000n 0 28.125000n {supply} 36.075000n {supply} 36.125000n 0 40.075000n 0 40.125000n {supply} 52.075000n {supply} 52.125000n 0 56.075000n 0 56.125000n {supply})
VB0 b0 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 28.075000n {supply} 28.125000n 0 36.075000n 0 36.125000n {supply} 40.075000n {supply} 40.125000n 0 48.075000n 0 48.125000n {supply})
VB1 b1 0 PWL(0.000000n {supply} 12.075000n {supply} 12.125000n 0 24.075000n 0 24.125000n {supply} 28.075000n {supply} 28.125000n 0 32.075000n 0 32.125000n {supply} 52.075000n {supply} 52.125000n 0)
VB2 b2 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 12.075000n {supply} 12.125000n 0 20.075000n 0 20.125000n {supply} 32.075000n {supply} 32.125000n 0 36.075000n 0 36.125000n {supply} 40.075000n {supply} 40.125000n 0 48.075000n 0 48.125000n {supply} 52.075000n {supply} 52.125000n 0)
VB3 b3 0 PWL(0.000000n 0 4.075000n 0 4.125000n {supply} 12.075000n {supply} 12.125000n 0 20.075000n 0 20.125000n {supply} 28.075000n {supply} 28.125000n 0 36.075000n 0 36.125000n {supply} 40.075000n {supply} 40.125000n 0 44.075000n 0 44.125000n {supply} 52.075000n {supply} 52.125000n 0)
VCIN cin 0 PWL(0.000000n 0 8.075000n 0 8.125000n {supply} 20.075000n {supply} 20.125000n 0 48.075000n 0 48.125000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 rca4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.tran 1e-12 64.0000n
.control
run
set curplottitle="Bhargav-2025102032-RCAbase-power_P2_250M"
meas tran CLKCHK WHEN v(clk)=0.9 RISE=3
wrdata rca4_power_P2_250M_tb_waves.txt v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) v(xdut.xcore.cinb) v(xdut.xcore.c1) v(xdut.xcore.c2b) v(xdut.xcore.c3) v(xdut.xcore.pb1) v(xdut.xcore.pb3) v(xdut.xcore.pb4) v(xdut.xcore.gb1)
* power window: 10 clock periods, rising edge 2 to rising edge 12
meas tran Q_vddi INTEG i(vddi) FROM=1.000000e-08 TO=5.000000e-08
let P_vddi = -1.8*Q_vddi/4.000000e-08
print P_vddi
meas tran Q_vddc INTEG i(vddc) FROM=1.000000e-08 TO=5.000000e-08
let P_vddc = -1.8*Q_vddc/4.000000e-08
print P_vddc
meas tran Q_vddo INTEG i(vddo) FROM=1.000000e-08 TO=5.000000e-08
let P_vddo = -1.8*Q_vddo/4.000000e-08
print P_vddo
meas tran Q_vddl INTEG i(vddl) FROM=1.000000e-08 TO=5.000000e-08
let P_vddl = -1.8*Q_vddl/4.000000e-08
print P_vddl
let pclk = -v(clk)*i(vclk)
meas tran E_clk INTEG pclk FROM=1.000000e-08 TO=5.000000e-08
let P_clk = E_clk/4.000000e-08
print P_clk
let pdat = (-v(a0)*i(va0)) + (-v(a1)*i(va1)) + (-v(a2)*i(va2)) + (-v(a3)*i(va3)) + (-v(b0)*i(vb0)) + (-v(b1)*i(vb1)) + (-v(b2)*i(vb2)) + (-v(b3)*i(vb3)) + (-v(cin)*i(vcin))
meas tran E_dat INTEG pdat FROM=1.000000e-08 TO=5.000000e-08
let P_dat = E_dat/4.000000e-08
print P_dat
let P_dut = P_vddi + P_vddc + P_vddo
print P_dut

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
  echo "FAILCHK power_P2_250M k=2 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[12800,13800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=2 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[16800,17800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[16800,17800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=3 vec=277 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[20800,21800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[20800,21800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=4 vec=283 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[24800,25800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[24800,25800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=5 vec=213 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[28800,29800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[28800,29800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=6 vec=244 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[32800,33800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[32800,33800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=7 vec=77 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[36800,37800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[36800,37800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=8 vec=41 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[40800,41800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[40800,41800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=9 vec=240 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[44800,45800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[44800,45800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=10 vec=40 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[48800,49800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[48800,49800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=11 vec=173 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[52800,53800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[52800,53800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=12 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[56800,57800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[60800,61800])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[56800,57800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[60800,61800])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_250M k=13 vec=277 reg c4 expected=0 measured=$&m"
end
echo "FUNC_RESULT power_P2_250M checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
