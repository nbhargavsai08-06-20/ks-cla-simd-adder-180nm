* cla4_power_P2_fop_tb.sp - Step 4F power case P2 at T = 660.0 ps, all supplies separate (Bhargav 2025102032)
* Vector k applied at k*T + 100 ps (T = 660.0 ps), captured at (k+0.5)T, result registered at (k+1.5)T.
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

VCLK clk 0 PULSE(0 {supply} 3.050000e-10 5.000e-11 5.000e-11 2.800000e-10 6.600000e-10)

VA0 a0 0 PWL(0.000000n 0 0.735000n 0 0.785000n {supply} 1.395000n {supply} 1.445000n 0 2.055000n 0 2.105000n {supply} 4.035000n {supply} 4.085000n 0 4.695000n 0 4.745000n {supply} 6.015000n {supply} 6.065000n 0 7.335000n 0 7.385000n {supply} 7.995000n {supply} 8.045000n 0 8.655000n 0 8.705000n {supply})
VA1 a1 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 2.055000n {supply} 2.105000n 0 2.715000n 0 2.765000n {supply} 3.375000n {supply} 3.425000n 0 7.995000n 0 8.045000n {supply} 8.655000n {supply} 8.705000n 0 9.315000n 0 9.365000n {supply})
VA2 a2 0 PWL(0.000000n 0 0.735000n 0 0.785000n {supply} 2.715000n {supply} 2.765000n 0 3.375000n 0 3.425000n {supply} 5.355000n {supply} 5.405000n 0 7.335000n 0 7.385000n {supply} 9.315000n {supply} 9.365000n 0)
VA3 a3 0 PWL(0.000000n {supply} 2.055000n {supply} 2.105000n 0 2.715000n 0 2.765000n {supply} 3.375000n {supply} 3.425000n 0 4.695000n 0 4.745000n {supply} 6.015000n {supply} 6.065000n 0 6.675000n 0 6.725000n {supply} 8.655000n {supply} 8.705000n 0 9.315000n 0 9.365000n {supply})
VB0 b0 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 4.695000n {supply} 4.745000n 0 6.015000n 0 6.065000n {supply} 6.675000n {supply} 6.725000n 0 7.995000n 0 8.045000n {supply})
VB1 b1 0 PWL(0.000000n {supply} 2.055000n {supply} 2.105000n 0 4.035000n 0 4.085000n {supply} 4.695000n {supply} 4.745000n 0 5.355000n 0 5.405000n {supply} 8.655000n {supply} 8.705000n 0)
VB2 b2 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 2.055000n {supply} 2.105000n 0 3.375000n 0 3.425000n {supply} 5.355000n {supply} 5.405000n 0 6.015000n 0 6.065000n {supply} 6.675000n {supply} 6.725000n 0 7.995000n 0 8.045000n {supply} 8.655000n {supply} 8.705000n 0)
VB3 b3 0 PWL(0.000000n 0 0.735000n 0 0.785000n {supply} 2.055000n {supply} 2.105000n 0 3.375000n 0 3.425000n {supply} 4.695000n {supply} 4.745000n 0 6.015000n 0 6.065000n {supply} 6.675000n {supply} 6.725000n 0 7.335000n 0 7.385000n {supply} 8.655000n {supply} 8.705000n 0)
VCIN cin 0 PWL(0.000000n 0 1.395000n 0 1.445000n {supply} 3.375000n {supply} 3.425000n 0 7.995000n 0 8.045000n {supply})

XDUT a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo 0 cla4_reg
* revised F3: handout 20λ/10λ inverter on each registered Sum Q; FO1 measurement load on Cout Q
XLS0 q0 l0 vddl 0 inv
XLS1 q1 l1 vddl 0 inv
XLS2 q2 l2 vddl 0 inv
XLS3 q3 l3 vddl 0 inv
XLCO qc lc vddl 0 inv

.tran 1e-12 10.5600n
.control
run
set curplottitle="Bhargav-2025102032-Step4F-power_P2_fop"
meas tran CLKCHK WHEN v(clk)=0.9 RISE=3
wrdata cla4_power_P2_fop_tb_waves.txt v(clk) v(xdut.qa0) v(xdut.qa1) v(xdut.qa2) v(xdut.qa3) v(xdut.qb0) v(xdut.qb1) v(xdut.qb2) v(xdut.qb3) v(xdut.qcin) v(xdut.s0) v(xdut.s1) v(xdut.s2) v(xdut.s3) v(xdut.c4) v(q0) v(q1) v(q2) v(q3) v(qc) v(xdut.xcore.cinb) v(xdut.xcore.g10) v(xdut.xcore.c2b) v(xdut.xcore.c3b) v(xdut.xcore.pb1) v(xdut.xcore.pb3) v(xdut.xcore.pb4) v(xdut.xcore.gb1)
* power window: 10 clock periods, rising edge 2 to rising edge 12
meas tran Q_vddi INTEG i(vddi) FROM=1.650000e-09 TO=8.250000e-09
let P_vddi = -1.8*Q_vddi/6.600000e-09
print P_vddi
meas tran Q_vddc INTEG i(vddc) FROM=1.650000e-09 TO=8.250000e-09
let P_vddc = -1.8*Q_vddc/6.600000e-09
print P_vddc
meas tran Q_vddo INTEG i(vddo) FROM=1.650000e-09 TO=8.250000e-09
let P_vddo = -1.8*Q_vddo/6.600000e-09
print P_vddo
meas tran Q_vddl INTEG i(vddl) FROM=1.650000e-09 TO=8.250000e-09
let P_vddl = -1.8*Q_vddl/6.600000e-09
print P_vddl
let pclk = -v(clk)*i(vclk)
meas tran E_clk INTEG pclk FROM=1.650000e-09 TO=8.250000e-09
let P_clk = E_clk/6.600000e-09
print P_clk
let pdat = (-v(a0)*i(va0)) + (-v(a1)*i(va1)) + (-v(a2)*i(va2)) + (-v(a3)*i(va3)) + (-v(b0)*i(vb0)) + (-v(b1)*i(vb1)) + (-v(b2)*i(vb2)) + (-v(b3)*i(vb3)) + (-v(cin)*i(vcin))
meas tran E_dat INTEG pdat FROM=1.650000e-09 TO=8.250000e-09
let P_dat = E_dat/6.600000e-09
print P_dat
let P_dut = P_vddi + P_vddc + P_vddo
print P_dut

linearize
let nfail = 0
let nchk = 0
let nfreg = 0
let nfcore = 0
let m = mean(v(xdut.s0)[2112,2277])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[2112,2277])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=2 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[2772,2937])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[2772,2937])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=3 vec=277 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[3432,3597])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[3432,3597])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=4 vec=283 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4092,4257])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4092,4257])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=5 vec=213 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[4752,4917])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[4752,4917])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=6 vec=244 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 core s1 expected=0 measured=$&m"
end
let m = mean(v(q1)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 reg s1 expected=0 measured=$&m"
end
let m = mean(v(xdut.s2)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[5412,5577])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[5412,5577])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=7 vec=77 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[6072,6237])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6072,6237])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=8 vec=41 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[6732,6897])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[6732,6897])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=9 vec=240 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 core s2 expected=0 measured=$&m"
end
let m = mean(v(q2)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 reg s2 expected=0 measured=$&m"
end
let m = mean(v(xdut.s3)[7392,7557])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[7392,7557])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=10 vec=40 reg c4 expected=0 measured=$&m"
end
let m = mean(v(xdut.s0)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8052,8217])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[8052,8217])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=11 vec=173 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[8712,8877])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 core s0 expected=0 measured=$&m"
end
let m = mean(v(q0)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 reg s0 expected=0 measured=$&m"
end
let m = mean(v(xdut.s1)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 core s3 expected=1 measured=$&m"
end
let m = mean(v(q3)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 reg s3 expected=1 measured=$&m"
end
let m = mean(v(xdut.c4)[8712,8877])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 core c4 expected=1 measured=$&m"
end
let m = mean(v(qc)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=12 vec=510 reg c4 expected=1 measured=$&m"
end
let m = mean(v(xdut.s0)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 core s0 expected=1 measured=$&m"
end
let m = mean(v(q0)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 reg s0 expected=1 measured=$&m"
end
let m = mean(v(xdut.s1)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 core s1 expected=1 measured=$&m"
end
let m = mean(v(q1)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 reg s1 expected=1 measured=$&m"
end
let m = mean(v(xdut.s2)[9372,9537])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 core s2 expected=1 measured=$&m"
end
let m = mean(v(q2)[10032,10197])
let bad = m lt 1.62
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 reg s2 expected=1 measured=$&m"
end
let m = mean(v(xdut.s3)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 core s3 expected=0 measured=$&m"
end
let m = mean(v(q3)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 reg s3 expected=0 measured=$&m"
end
let m = mean(v(xdut.c4)[9372,9537])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfcore = nfcore + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 core c4 expected=0 measured=$&m"
end
let m = mean(v(qc)[10032,10197])
let bad = m gt 0.18
let nfail = nfail + bad
let nchk = nchk + 1
let nfreg = nfreg + bad
if bad > 0
  echo "FAILCHK power_P2_fop k=13 vec=277 reg c4 expected=0 measured=$&m"
end
echo "FUNC_RESULT power_P2_fop checks=$&nchk failures=$&nfail registered_failures=$&nfreg core_window_failures=$&nfcore"

.endc
.end
