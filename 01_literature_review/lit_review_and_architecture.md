# Step 1: Literature Review and Architecture Proposal
Bhargav Sai N, 2025102032 · VLSI Design Course Project (Monsoon 2026)

Status: **draft for Bhargav to review**. Nothing here is final until you agree with it.

---

## 1. What the handout actually asks for (the constraints that drive the design)

| Constraint | Where it comes from | Why it matters for the architecture |
|---|---|---|
| 180 nm TSMC models, VDD = 1.8 V, Ln = Lp, λ = 0.09 µm | Handout, instructions 2 and 3 | Same node as our main benchmark paper [P1], so we can compare raw numbers fairly |
| Inputs registered, outputs registered, result must be ready by the next rising edge | Fig. 1(i), 1(iii) | The adder must finish in **one cycle**. This matters a lot for domino logic (section 3) |
| Each sum bit drives a 20λ/10λ inverter | Part I intro | This is the load we size the sum gates for |
| Any logic style allowed (static, dynamic, mix) | Part I intro | The style choice is ours to justify |
| Speed is first priority, then minimize power and area without hurting speed. PDP and EDP must be reported | Prof's guidance via TAs (context.txt) | We pick the fastest robust option, then trim power and area |
| Two 4-bit CLAs plus a carry-gating cell form the 8-bit SIMD adder | Part II | The 4-bit block should expose its carry-out in a form that makes the gating cell cheap |
| fmax = 1 / (tpd,max + tsetup + thold) | Part I.10 | The DFF's setup and hold count directly against our fmax, so the DFF choice matters as much as the adder |

---

## 2. Literature survey (grouped by idea)

### 2.1 Adder architecture (what to compute, and in how many levels)

| Ref | Paper | Key takeaway for us |
|---|---|---|
| [B1] | Weste & Harris, *CMOS VLSI Design* 4e, §11.2.2 (pp. 434–458) | Carry-ripple, CLA, and tree (prefix) adders under one PG framework. Table 11.3 compares logic levels and fanout. Kogge-Stone gives the lowest delay (log2N levels, fanout 2). The book also says careful optimization of a particular architecture matters more than which tree you pick. |
| [P2] | Brent & Kung, "A regular layout for parallel adders", IEEE TC 1982 | Carry computation is a **prefix problem** with an associative operator (g,p)∘(g',p'). This is the theory behind all tree CLAs and gives a regular, layout-friendly structure. |
| [P3] | Han & Carlson, "Fast area efficient VLSI adders", ARITH-8 1987 | Hybrid of Kogge-Stone and Brent-Kung: one extra level for half the cells. Matters for wide adders, not much at 4 bits. |
| [P4] | Comparative analysis of Ladner-Fischer and Han-Carlson adders | At 8 bits on FPGA, Han-Carlson beat Ladner-Fischer in area, delay, and power. FPGA-synthesis results only, so a weak source for transistor-level claims. |
| [P5] | Zlatanovici, Kao, Nikolić, "Energy-delay optimization of 64-bit CLAs (240 ps, 90 nm)", JSSC 2009 | Design guidelines. Kogge-Stone (lowest lateral fanout) is fastest, Ladner-Fischer lowest power. **For delay targets longer than about 12.5 FO4, static CMOS uses less power than domino.** |
| [P6] | Nagendra, Irwin, Owens, "Area-time-power tradeoffs in parallel adders", IEEE TCAS-II 1996, and [P7] "Power-delay characteristics of CMOS adders", IEEE TVLSI 1994 | Uniform static-CMOS comparison of RCA, CLA, and others. **Sizing transistors only as much as needed** gives most of the speed without the power. This is the method we will follow. |
| [P8] | Hwang & Fisher, "Ultrafast compact 32-bit CMOS adders in multiple-output domino logic", JSSC 1989 | Introduces MODL. One of its two adders is **three-way dynamically reconfigurable**, which makes it direct prior art for our Part II. |
| [P9] | Wang & Jullien, "Fast adders using enhanced multiple-output domino logic", JSSC 1997 | EMODL CLA trees. Fast, but dynamic. |
| [P10] | Osorio et al., "New high-speed multioutput carry look-ahead adders", IEEE TCAS-II | 8-bit Manchester carry chain split into two 4-bit chains in multi-output domino. Supports keeping carry chains at 4 bits. |

### 2.2 Logic style (how to build each gate)

| Ref | Paper | Key takeaway for us |
|---|---|---|
| [P11] | Zimmermann & Fichtner, "Low-power logic styles: CMOS versus pass-transistor logic", JSSC 1997 | CPL is the best pass-transistor style, but **complementary static CMOS is better than CPL in almost every respect**, especially for power-delay and robustness. This is our main reason not to use pass-transistor logic. |
| [P12] | Ko, Balsara, Lee, "Low-power design techniques for high-performance CMOS adders", IEEE TVLSI 1995 | Single-rail domino is fastest, but burns about 2–3× the power of the best static family. Shows the speed/power trade the TAs warned about. |
| [P13] | Allam & Elmasry, "DyCML", JSSC 2001 | Current-mode logic has a low swing and good EDP, but needs a reference/current source and differential routing. Too risky for a hand-drawn Magic layout. |
| [P14] | Chong et al., "Constant Delay (CD) logic style", IEEE TVLSI 2013 | Very fast, but needs a timing window and has contention current. Research-grade, and hard to verify robustly in our timeframe. |
| [P15] | Frustaci et al., "Designing high-speed adders in power-constrained environments", TCAS-II 2009 | Data-driven dynamic logic (D3L) on a Kogge-Stone tree. Lower EDP than domino, still dynamic. |
| [P16] | Wang et al., ANT / dual-path all-N logic CLAs (TCAS-II 2000, TCAS-I 2003, TVLSI 2005) | Dynamic all-N-transistor logic reaching 1–1.85 GHz, but needs **pipelining (2+ cycles per add)** and careful clocking. |
| [P17] | Hybrid logical effort, hybrid full adders (GDI, 11-T) | Low transistor count, but degraded swing and weak drive. Not suited to speed-first. |
| [B1] | Weste & Harris §9.2 (circuit families), §4.4–4.5 (logical effort) | Static CMOS is the robust default. Logical effort is our sizing method. Static full adders are about 2–3 FO4, domino about 1.5 FO4 (§11.2.1). |

### 2.3 Flip-flops (sequencing overhead)

| Ref | Source | Key takeaway |
|---|---|---|
| [P18] | Yuan & Svensson, "High-speed CMOS circuit technique", JSSC vol. 24 no. 1, 1989 | Origin of **TSPC** (true single-phase clock) logic. One clock, no clock inversion, so no clock-overlap problems, and 200+ MHz in 3 µm. Very low clock-to-Q. |
| [B1] | Weste & Harris §10.3.1–10.3.2 (conventional latches and flip-flops), §10.3.11 (TSPC), §10.4.2 (characterizing setup, hold, clk-to-Q) | TG master-slave flip-flop is the robust static baseline. TSPC is faster but dynamic (it needs a minimum clock frequency and is sensitive to slow clock edges). §10.4.2 is exactly the method for Part I.4. |

### 2.4 Reconfigurable / SIMD adders (Part II)

| Ref | Source | Key takeaway |
|---|---|---|
| [B2] | Hennessy & Patterson, *Computer Architecture: A Quantitative Approach* 5e, Ch. 4 (§4.3 SIMD extensions for multimedia) | Motivation: a wide adder is split into sub-words by **breaking the carry chain** at sub-word boundaries. This is the handout's citation. |
| [P19] | "A design methodology for CLAs with reconfigurability" (DFR) | A 64-bit CLA reconfigured into 2×32, 4×16, or 8×8. Area overhead about 4.7% with a small delay penalty. This is a published penalty number we can put next to ours. |
| [P20] | "A prefix-based reconfigurable adder"; "A low-area low-power dynamically reconfigurable 64-bit adder"; RAP-CLA (reconfigurable approximate CLA) | Different gating placements (inside the prefix tree vs. on the inter-block carry). RAP-CLA is approximate, so only loosely related. |

### 2.5 Main benchmark (the paper we aim to beat)

**[P1] C.-C. Wang et al., "A Low Power High-Speed 8-Bit Pipelining CLA Design Using Dual-Threshold Voltage Domino Logic", IEEE TVLSI vol. 16 no. 5, May 2008.**
- **TSMC 0.18 µm, VDD = 1.8 V**, which is our exact node and supply.
- 8-bit CLA, clock 1 GHz, **result appears after 2 clock cycles (about 2 ns latency)**. 882 transistors.
- Needs dual-Vt devices and reverse body bias, which our model file does not give us.

**Why it's the right benchmark:** it uses our node and voltage, so no scaling tricks are needed, and it's an 8-bit CLA, which is the same width as our Part II. [P16] (0.6 µm ANT, 1 GHz, 2 cycles) is a second comparison point after FO4 normalization (delay ÷ FO4 inverter delay of each process).

**Our target:** compute the full 8-bit sum in **one** cycle with plain single-Vt static CMOS, and get the 8-bit latency well under P1's ~2 ns. The 4-bit CLA's fmax should be at or above 1 GHz. These targets are estimates (section 4) to be confirmed in NGSPICE.

---

## 3. Candidate architectures

The handout's Fig. 1(ii) splits the adder into P/G, CLA, and sum blocks. All three candidates keep that split. They differ only in **how the CLA (carry) block is built**.

### Candidate A: conventional single-level CLA (textbook equations)
c4 = g3 + p3g2 + p3p2g1 + p3p2p1g0 + p3p2p1p0c0, each carry as one complex gate (Mano §4.5, Brown & Vranesic §3.4.1, Hayes Ch. 4).
- Only 1 logic level for carries, **but** c4 needs 5 transistors in series in both pull-up and pull-down. Logical effort and parasitic delay grow roughly linearly with stack height, and p0 fans out to 4 gates.
- W&H §11.2.2.6 notes this is why CLAs are limited to about 4 bits per block.

### Candidate B (recommended): static-CMOS parallel-prefix CLA (Kogge-Stone style, valency 2)
Treat cin as bit 0 (G0 = cin, P0 = 0), as W&H Fig. 11.14 does. The carries G1:0 … G4:0 come out of a small Kogge-Stone tree of gray/black cells (AOI21/OAI21).
- Max stack height 2, fanout ≤ 2, **3 levels** (⌈log2 5⌉).
- **Inverting logic with alternating polarity** (AOI on one row, OAI on the next, W&H footnote 3 on p. 439 and Fig. 11.16(b)) removes every extra inverter. This is the single biggest speed lever in static CMOS.
- Each gate is sized by **logical effort** (W&H §4.5) for the 20λ/10λ sum load, sizing only as much as needed [P6, P7].
- Regular rows of identical cells, which suits Part I.7 (pitches) and stick diagrams.
- For Part II, the 4-bit block's carry-out leaves in **inverted** polarity, so the gating cell is a single 2-input NOR: cin1 = NOR(c4_b, SIMD_MODE). That gives the minimum possible gating penalty.

### Candidate C: domino (Manchester chain / MODL / ANT)
Fastest per gate (about 1.5 FO4 per stage [B1 §11.2.1]; [P8–P10, P16]). Rejected for this project because:
1. **One-cycle framing.** Domino precharges during one clock phase, so its output is only valid during the other half-cycle. With our Fig. 1 registers, the output DFF samples at the next rising edge, when the domino outputs have already precharged. Fixing this needs skew-tolerant multi-phase clocking (W&H §10.5) or a 2-cycle pipeline like [P1] and [P16]. Both break the handout's one-cycle requirement or eat half the cycle.
2. **Monotonic inputs.** DFF outputs can fall during evaluation, which needs dual-rail logic or extra latching.
3. **Power.** 2–3× the power of static CMOS [P12], and [P5] shows domino only pays off below about 12.5 FO4 targets. That's relevant at 64 bits, but our 4-bit block is far below that already in static CMOS.
4. Keepers, charge sharing, and noise budgets (W&H §9.3) make the hand layout and its verification much riskier for a solo student.

**Viva line:** "Domino is faster per gate, but in a 1-cycle registered datapath it gives up half the cycle or needs a pipeline. At 4 bits, static inverting logic sized by logical effort gets us close in latency at much lower PDP."

### DFF choice
- **Primary: TSPC flip-flop** [P18, W&H §10.3.11]. Lowest clk-to-Q and setup, single clock with no clock inverter, and few transistors.
- **Fallback: TG (transmission-gate) master-slave flip-flop** [W&H §10.3.2], if TSPC shows hold or glitch problems in SPICE.
- The choice is decided by measured tsetup + thold + tcq in NGSPICE (Part I.4). We characterize both if time allows, which is also a nice report table.

### Sum block
Si = Pi ⊕ Ci with a static CMOS XOR. With the polarity scheme above we can use XOR or XNOR depending on which polarity of Ci arrives, so no extra inverter. Each sum gate is sized to drive the 20λ/10λ inverter.

---

## 4. Rough first-cut speed estimate (to be checked in SPICE)

In FO4 units, using W&H §11.2.2.8 eq. 11.19: t ≈ t_pg + ⌈log2N⌉·t_AO + t_xor.

| Path | Candidate A | Candidate B |
|---|---|---|
| a/b → s3 (true worst case once registers are included) | PG (~1.5) + one 5-high complex gate (~4–5) + XOR (~2) ≈ 8 FO4 | PG (~1.5) + 3 × AOI/OAI (~1.2 each) + XOR (~2) ≈ 7 FO4 |
| cin → s3 / c4 (the handout's Part I.9 vector) | through the 5-high gate | only 1–2 cells, because cin enters late in the tree |

FO4 in 180 nm is roughly 60–90 ps; we will measure it ourselves. That puts the 4-bit adder at about 0.5–0.65 ns, plus the DFF overhead, so fmax is around 1–1.3 GHz. **These are only estimates.** Their job is to justify the choice; the real numbers come from NGSPICE in step 3.

**Important viva point:** in a tree CLA, the handout's cin-toggle vector is *not* necessarily the slowest path. We will measure both the handout's vector and the a/b-launched worst case, and report the larger one as tpd,max. This shows we understood the hint instead of just copying it.

**Second point on the fmax formula:** the handout's formula fmax = 1/(tpd + tsetup + thold) leaves out clk-to-Q, while W&H eq. 10.2 uses Tc ≥ tpcq + tpd + tsetup. We report the handout's formula as asked, and the textbook version next to it.

---

## 5. Proposed final architecture (for you to confirm)

```
          ┌──────────┐    ┌───────────────┐    ┌────────────────┐    ┌──────────┐    ┌─────────┐
a[3:0] ──►│ TSPC DFF │──► │  P/G block    │──► │ 3-level KS     │──► │ XOR sum  │──► │TSPC DFF │──► sum[3:0]
b[3:0] ──►│  ×8      │    │ pi = ai⊕bi    │    │ prefix tree    │    │ si=pi⊕ci │    │ ×5      │──► cout
cin ──────┴──────────┘    │ gi = ai·bi    │    │ AOI21/OAI21,   │    │ sized for│    └─────────┘
                          │ (NAND/XOR)    │    │ alternating    │    │ 20λ/10λ  │
                          └───────────────┘    │ polarity       │    │ load     │
                                               └────────────────┘    └──────────┘
Part II: CLA0.c4_b ──► NOR2(c4_b, SIMD_MODE) ──► CLA1.cin
```

Decisions you need to make (reply in the thread):
1. Agree with **Candidate B** (static CMOS Kogge-Stone prefix CLA), or would you rather we also build Candidate A as a comparison? Building A too gives a stronger report, but costs about 1–2 extra days.
2. Agree with **TSPC primary, TG master-slave as fallback**?
3. Is **cin** registered too? Fig. 1(i) only draws DFFs on a and b. I suggest we register cin as well so the path is fully clocked, but check with your TA if you can.

---

## 6. What you should read before the next step (for viva confidence)

1. W&H §11.2.2.1–11.2.2.3 and §11.2.2.6–11.2.2.8 (PG logic, CLA, tree adders): about 25 pages. Be able to draw the 4-bit Kogge-Stone tree from memory.
2. W&H §4.4–4.5 (logical effort). We will use it for every sizing decision.
3. W&H §10.3.1–10.3.2, §10.3.11, §10.4.2 (flip-flops and how setup/hold are measured).
4. Zimmermann & Fichtner [P11], Sections I and VI. This is your "why static CMOS" answer.
5. Wang et al. 2008 [P1], whole paper (it's 5 pages). It's our benchmark.

---

## References (draft list for the report)

**Textbooks**
- [B1] N. H. E. Weste, D. M. Harris, *CMOS VLSI Design: A Circuits and Systems Perspective*, 4th ed., Addison-Wesley.
- [B2] J. L. Hennessy, D. A. Patterson, *Computer Architecture: A Quantitative Approach*, 5th ed., Morgan Kaufmann.
- [B3] M. M. Mano, M. D. Ciletti, *Digital Design*, Global ed., Pearson.
- [B4] S. Brown, Z. Vranesic, *Fundamentals of Digital Logic with Verilog Design*, 3rd ed., McGraw-Hill.
- [B5] J. P. Hayes, *Computer Architecture and Organization*, McGraw-Hill.

**Papers** (all in `Research papers/`)
- [P1] C.-C. Wang et al., "A low power high-speed 8-bit pipelining CLA design using dual-threshold voltage domino logic," IEEE TVLSI, vol. 16, no. 5, pp. 594–598, May 2008.
- [P2] R. P. Brent, H. T. Kung, "A regular layout for parallel adders," IEEE Trans. Computers, vol. C-31, no. 3, 1982.
- [P3] T. Han, D. A. Carlson, "Fast area-efficient VLSI adders," Proc. 8th IEEE Symp. Computer Arithmetic, 1987.
- [P4] Comparative analysis of Ladner-Fischer and Han-Carlson adders, IJSRSET.
- [P5] R. Zlatanovici, S. Kao, B. Nikolić, "Energy-delay optimization of 64-bit carry-lookahead adders with a 240 ps 90 nm CMOS design example," IEEE JSSC, 2009.
- [P6] C. Nagendra, M. J. Irwin, R. M. Owens, "Area-time-power tradeoffs in parallel adders," IEEE TCAS-II, 1996.
- [P7] C. Nagendra, R. M. Owens, M. J. Irwin, "Power-delay characteristics of CMOS adders," IEEE TVLSI, vol. 2, no. 3, Sept. 1994.
- [P8] I. S. Hwang, A. L. Fisher, "Ultrafast compact 32-bit CMOS adders in multiple-output domino logic," IEEE JSSC, vol. 24, 1989.
- [P9] Z. Wang, G. A. Jullien et al., "Fast adders using enhanced multiple-output domino logic," IEEE JSSC, vol. 32, no. 2, Feb. 1997.
- [P10] "New high-speed multioutput carry look-ahead adders," IEEE TCAS-II.
- [P11] R. Zimmermann, W. Fichtner, "Low-power logic styles: CMOS versus pass-transistor logic," IEEE JSSC, vol. 32, no. 7, July 1997.
- [P12] U. Ko, P. T. Balsara, W. Lee, "Low-power design techniques for high-performance CMOS adders," IEEE TVLSI, 1995.
- [P13] M. W. Allam, M. I. Elmasry, "Dynamic current mode logic (DyCML)," IEEE JSSC, 2001.
- [P14] "Constant delay logic style," IEEE TVLSI.
- [P15] F. Frustaci et al., "Designing high-speed adders in power-constrained environments," IEEE TCAS-II, vol. 56, no. 2, Feb. 2009.
- [P16] C.-C. Wang et al., "A 1.0-GHz 0.6-µm 8-bit CLA using PLA-styled all-N-transistor logic," IEEE TCAS-II, vol. 47, 2000; "A 1.25 GHz 32-bit tree-structured CLA using modified ANT logic," IEEE TCAS-I, vol. 50, no. 9, 2003; "A 32-bit CLA using dual-path all-N logic," IEEE TVLSI, vol. 13, no. 8, 2005.
- [P17] Hybrid logical effort for hybrid-logic-style full adders; 11-T hybrid full adder based CLA.
- [P18] J. Yuan, C. Svensson, "High-speed CMOS circuit technique," IEEE JSSC, vol. 24, no. 1, pp. 62–70, Feb. 1989.
- [P19] "A design methodology for carry-lookahead adders with reconfigurability."
- [P20] "A prefix based reconfigurable adder"; "A low-area low-power dynamically reconfigurable 64-bit adder"; "RAP-CLA: a reconfigurable approximate carry look-ahead adder," IEEE TCAS-II.

*Note: a few entries above only have titles. I'll fill in authors, volumes, and pages from the PDFs when we assemble the final report.*
