* rca4_core.sp - 4-bit static-CMOS RIPPLE-CARRY core, baseline for the Kogge-Stone comparison
* (Bhargav Sai N, 2025102032). Same cells and sizes as Step 4F (cells_4f.sp), same port list as cla4_core.
* Carry chain of inverting gates with alternating polarity [B1, Sec. 11.2.2.1]:
*   c1  = OAI21(c0_bar, p0_bar; g0_bar)      (true)
*   c2b = AOI21(c1, p1; g1)                    (complement)
*   c3  = OAI21(c2b, p2_bar; g2_bar)           (true)
*   c4b = AOI21(c3, p3; g3), c4 = INV(c4b)     (complement, then true)
* The AOI21 stages need true p, g of bits 1 and 3: one INV each (off the carry path).
* The late-arriving carry is on pin a (inner transistor of the series stack), as in Step 4F.
.subckt rca4_core qa0 qa1 qa2 qa3 qb0 qb1 qb2 qb3 qcin s0 s1 s2 s3 c4 vdd gnd
* ---- L0: identical to cla4_core (shared NAND2 g_bar + OAI21 XNOR p_bar)
XG1 qa0 qb0 gb1 vdd gnd nand2
XP1 qa0 qb0 gb1 pb1 vdd gnd oai21
XG2 qa1 qb1 gb2 vdd gnd nand2
XP2 qa1 qb1 gb2 pb2 vdd gnd oai21
XG3 qa2 qb2 gb3 vdd gnd nand2
XP3 qa2 qb2 gb3 pb3 vdd gnd oai21
XG4 qa3 qb3 gb4 vdd gnd nand2
XP4 qa3 qb3 gb4 pb4 vdd gnd oai21
XCI qcin cinb vdd gnd inv
* ---- true p, g for bits 1 and 3 (inputs of the AOI21 stages)
XIP2 pb2 p2t vdd gnd inv
XIG2 gb2 g2t vdd gnd inv
XIP4 pb4 p4t vdd gnd inv
XIG4 gb4 g4t vdd gnd inv
* ---- ripple carry chain
XC1 cinb pb1 gb1 c1  vdd gnd oai21
XC2 c1   p2t g2t c2b vdd gnd aoi21
XC3 c2b  pb3 gb3 c3  vdd gnd oai21
XC4 c3   p4t g4t c4b vdd gnd aoi21
XCO c4b c4 vdd gnd inv
* ---- sums (late carry on pin a, p_bar on pin b), polarity as in cla4_core
XS0 qcin pb1 s0 vdd gnd xnor2c
XS1 c1   pb2 s1 vdd gnd xnor2c
XS2 c2b  pb3 s2 vdd gnd xor2c
XS3 c3   pb4 s3 vdd gnd xnor2c
.ends rca4_core
