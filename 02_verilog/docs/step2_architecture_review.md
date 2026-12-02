# Step 2 (pre-implementation): Architecture Review and Frozen Equations
Bhargav Sai N, 2025102032 · VLSI Design Course Project

Status: **for your review. No Verilog written yet.** This file answers your six review points. It also lists **corrections to my own earlier documents**, which I found while re-deriving everything (section 7).

Sources re-read directly for this review, not from summaries:
- `Project_handout.pdf`, Part I.9–I.11 and Part II.1–II.4. I rendered the page images, because text extraction drops the fraction bar in the fmax formula.
- `01_literature_review/lit_review_and_architecture.md` (Step 1) and `02_verilog/docs/step2_module_hierarchy_proposal.md`.
- Weste & Harris 4e: §11.2.2 (PDF pp. 461–485), §10.2.2–10.2.3 (eqs. 10.1, 10.2, 10.7), §4.4.3 (FO4 rule of thumb, PDF p. 185 = book p. 158).
- P1, Wang et al. TVLSI 2008: all 5 pages, including Tables II–IV and Figs. 9–10, read from the rendered page images.
- P11, Zimmermann & Fichtner JSSC 1997: abstract, Section III (Tables II–IV), and Section V.
- Also re-checked: P5 Zlatanovici, P12 Ko, P16 Wang/Kang ANT/DPANL, P18 Yuan & Svensson, P19 DFR.

**Every equation in sections 1–3 and 5 was checked by brute-force script**, which evaluates the gates exactly as written (including the inverted signals) against `a + b + cin`:
- 4-bit CLA: all 512 input combinations → **0 mismatches**.
- SIMD 8-bit, both modes: all 2 × 131,072 combinations → **0 mismatches**.
These are Boolean/logic checks only, not timing (see section 4).

---

## 1. Frozen prefix indexing convention: five elements, Cin at index 0

I agree with your preference, and it's now **frozen**. It is exactly W&H's convention in Fig. 11.14/§11.2.2.3 (G0:0 = Cin, P0:0 = 0), so our report can cite it directly.

### 1.1 Index map (prefix index j = operand bit + 1)

| Prefix index j | Element | G_j:j | P_j:j |
|---|---|---|---|
| 0 | carry-in | Cin | 0 |
| 1 | operand bit 0 | a0·b0 | a0 ⊕ b0 |
| 2 | operand bit 1 | a1·b1 | a1 ⊕ b1 |
| 3 | operand bit 2 | a2·b2 | a2 ⊕ b2 |
| 4 | operand bit 3 | a3·b3 | a3 ⊕ b3 |

In Verilog: `g[4:0]`, `p[4:0]`, with `g[0] = cin`, `p[0] = 1'b0`, and `g[j] = a[j-1] & b[j-1]`, `p[j] = a[j-1] ^ b[j-1]` for j = 1..4. **The Verilog index equals the prefix index**, so no mental offset is needed when reading the code.

### 1.2 Stage equations (positive logic)

Group operator (W&H eq. 11.5): G_i:j = G_i:k + P_i:k · G_k-1:j and P_i:j = P_i:k · P_k-1:j.
A **black cell** computes both G and P. A **gray cell** computes only G, because its group already reaches index 0.

| Level | Cell | Output | Equation |
|---|---|---|---|
| 1 (span 1) | gray | G1:0 | G1:1 + P1:1 · G0:0 |
| 1 | black | G2:1, P2:1 | G2:2 + P2:2·G1:1 ; P2:2·P1:1 |
| 1 | black | G3:2, P3:2 | G3:3 + P3:3·G2:2 ; P3:3·P2:2 |
| 1 | black | G4:3, P4:3 | G4:4 + P4:4·G3:3 ; P4:4·P3:3 |
| 2 (span 2) | gray | G2:0 | G2:1 + P2:1 · G0:0 |
| 2 | gray | G3:0 | G3:2 + P3:2 · G1:0 |
| 2 | black | G4:1, P4:1 | G4:3 + P4:3·G2:1 ; P4:3·P2:1 |
| 3 (span 4) | gray | G4:0 | G4:1 + P4:1 · G0:0 |

Totals: 4 gray + 4 black cells, 3 levels = ⌈log2 5⌉. P1:0, P2:0, P3:0, and P4:0 are never needed, since P0:0 = 0 makes them 0.

### 1.3 Final carry mapping and sums

| Signal | Prefix term | Meaning |
|---|---|---|
| c0 | G0:0 = Cin | carry into operand bit 0 |
| c1 | G1:0 | carry into operand bit 1 (out of bit 0) |
| c2 | G2:0 | carry into operand bit 2 |
| c3 | G3:0 | carry into operand bit 3 |
| c4 = Cout | G4:0 | carry out of bit 3 |

Sums: **s_k = P_(k+1):(k+1) ⊕ c_k** for k = 0..3, i.e. s0 = p1⊕Cin, s1 = p2⊕c1, s2 = p3⊕c2, s3 = p4⊕c3, where p_j is the prefix-index propagate from 1.1.

Brute-force check: `{c4, s3..s0}` equals a + b + Cin for all 512 cases.

---

## 2. Complete polarity table (transistor-level plan, derived signal by signal)

You were right not to trust "AOI/OAI alternate, so polarity works out". It does **not** work out automatically. The level-skipping signal **Cin** is needed in *both* polarities. Here is the derivation.

### 2.1 The two inverting cell types

With true inputs, the group equation maps to AOI21 + NAND2 and produces **complemented** outputs:
- Ḡ_i:j = AOI21 = ¬(G_i:k + P_i:k·G_k-1:j)
- P̄_i:j = NAND2(P_i:k, P_k-1:j)

With complemented inputs, De Morgan gives G = ¬(Ḡ_i:k · (P̄_i:k + Ḡ_k-1:j)). That maps to OAI21 + NOR2 and produces **true** outputs:
- G_i:j = OAI21(A = Ḡ_i:k ; B = P̄_i:k, C = Ḡ_k-1:j), where OAI21(A;B,C) = ¬(A·(B+C))
- P_i:j = NOR2(P̄_i:k, P̄_k-1:j)

**Rule:** every input to an AOI/NAND stage must be true, and every input to an OAI/NOR stage must be complemented. Each connection below is checked against this rule.

### 2.2 Chosen level polarities

| Level | Gate family | Input polarity | Output polarity |
|---|---|---|---|
| L0 (PG) | NAND2, XNOR2 | true (a, b from DFFs) | **complemented** (ḡ, p̄) |
| L1 | OAI21 / NOR2 | complemented | **true** |
| L2 | AOI21 / NAND2 | true | **complemented** |
| L3 | OAI21 | complemented | **true** |

Why L0 outputs complemented: ḡ = NAND2(a,b) is a single fast gate, whereas true g would need NAND + INV. Then three alternating levels end with **true Cout** (c4), which goes straight to the output DFF.

### 2.3 Every signal

| # | Signal | Level | Gate | Boolean function | Polarity | Fanout (feeds) | Check |
|---|---|---|---|---|---|---|---|
| 1 | ḡ_j (j=1..4) | L0 | NAND2(a_j-1, b_j-1) | ¬(a·b) | compl. | L1 OAI21s | L1 needs compl. ✔ |
| 2 | p̄_j (j=1..4) | L0 | XNOR2(a_j-1, b_j-1) | ¬(a⊕b) | compl. | L1 OAI21s/NOR2s and the sum gates | L1 needs compl. ✔ |
| 3 | Cin | DFF Q | none | Cin | true | L2 gray G2:0 and s0 | L2 needs true ✔ |
| 4 | C̄in | L0 | INV(Cin) | ¬Cin | compl. | L1 gray G1:0 and L3 gray G4:0 | L1 and L3 need compl. ✔ |
| 5 | G1:0 = **c1** | L1 | OAI21(ḡ1 ; p̄1, C̄in) | g1 + p1·Cin | true | L2 G3:0, sum s1 | L2 needs true ✔ |
| 6 | G2:1 | L1 | OAI21(ḡ2 ; p̄2, ḡ1) | g2 + p2·g1 | true | L2 G2:0, L2 G4:1 | ✔ |
| 7 | P2:1 | L1 | NOR2(p̄2, p̄1) | p2·p1 | true | L2 G2:0, L2 P4:1 | ✔ |
| 8 | G3:2 | L1 | OAI21(ḡ3 ; p̄3, ḡ2) | g3 + p3·g2 | true | L2 G3:0 | ✔ |
| 9 | P3:2 | L1 | NOR2(p̄3, p̄2) | p3·p2 | true | L2 G3:0 | ✔ |
| 10 | G4:3 | L1 | OAI21(ḡ4 ; p̄4, ḡ3) | g4 + p4·g3 | true | L2 G4:1 | ✔ |
| 11 | P4:3 | L1 | NOR2(p̄4, p̄3) | p4·p3 | true | L2 G4:1, L2 P4:1 | ✔ |
| 12 | Ḡ2:0 = **c̄2** | L2 | AOI21(G2:1 ; P2:1, Cin) | ¬(G2:1 + P2:1·Cin) | compl. | sum s2 | final carry |
| 13 | Ḡ3:0 = **c̄3** | L2 | AOI21(G3:2 ; P3:2, G1:0) | ¬(G3:2 + P3:2·G1:0) | compl. | sum s3 | final carry |
| 14 | Ḡ4:1 | L2 | AOI21(G4:3 ; P4:3, G2:1) | ¬(G4:3 + P4:3·G2:1) | compl. | L3 G4:0 | L3 needs compl. ✔ |
| 15 | P̄4:1 | L2 | NAND2(P4:3, P2:1) | ¬(P4:3·P2:1) | compl. | L3 G4:0 | ✔ |
| 16 | G4:0 = **c4 = Cout** | L3 | OAI21(Ḡ4:1 ; P̄4:1, C̄in) | G4:1 + P4:1·Cin | **true** | output DFF (and CLA1 in Part II) | ✔ |

Notation: AOI21(A ; B, C) = ¬(A + B·C), OAI21(A ; B, C) = ¬(A·(B + C)).

### 2.4 Final carries into the sum gates

The final carries come out in **mixed polarity**: c1 and c4 are true, c̄2 and c̄3 are complemented. The propagate signals are available only as p̄. Each sum gate is chosen so the output s_k is **true**, using x ⊕ y = x̄ ⊕ ȳ and x ⊕ y = ¬(x̄ ⊕ y):

| Sum | Needed | Available inputs | Gate | Proof |
|---|---|---|---|---|
| s0 | p1 ⊕ Cin | p̄1, Cin | **XNOR2**(p̄1, Cin) | ¬(p̄1⊕Cin) = p1⊕Cin |
| s1 | p2 ⊕ c1 | p̄2, c1 | **XNOR2**(p̄2, G1:0) | ¬(p̄2⊕c1) = p2⊕c1 |
| s2 | p3 ⊕ c2 | p̄3, c̄2 | **XOR2**(p̄3, Ḡ2:0) | p̄3⊕c̄2 = p3⊕c2 |
| s3 | p4 ⊕ c3 | p̄4, c̄3 | **XOR2**(p̄4, Ḡ3:0) | p̄4⊕c̄3 = p4⊕c3 |

All four sums are true polarity, which is what drives the specified 20λ/10λ inverter loads.

### 2.5 Consequences of this derivation, stated openly

1. **Cin is needed in both polarities**, because it is consumed at L1 (compl.), L2 (true), and L3 (compl.). That costs one inverter (row 4), unless the DFF provides Q̄ (our 9-transistor TSPC gives only Q, so we plan an inverter).
2. **Logic depth, counted in stages:**
   - a/b → p̄3 (XNOR) → G3:2 (OAI) → Ḡ3:0 (AOI) → s3 (XOR) = **4 stages**.
   - a/b → p̄4 → P4:3 (NOR) → P̄4:1 (NAND) → c4 (OAI) = **4 stages**.
   - Handout vector Cin → C̄in (INV) → G1:0 (OAI) → Ḡ3:0 (AOI) → s3 (XOR) = **4 stages**.
   - Cin → C̄in → c4 = **2 stages**.

   So the handout's Cin vector and the a/b-launched paths have the **same stage count**. Which one is actually slowest depends on gate sizes and loads, and **only SPICE can decide** (an XNOR stage is slower than an INV, so I *expect* the a/b path to be slightly slower, but that is an estimate). This corrects my Step 1 claim that Cin "enters late" and is short to s3: that holds only for c4.
3. **Fanout:** p̄2 and p̄3 each drive 4 gate inputs (two L1 cells, one NOR, one sum gate). These are the most heavily loaded internal nodes and will matter for sizing in Step 3.

### 2.6 What the Verilog will contain

The Verilog is **positive logic** (plain `&`, `|`, `^` on true signals, as in the equations in section 1). This is functionally identical to the polarity plan above, and the brute-force check proves both give a+b+Cin. Each `assign` gets a comment naming the transistor gate it becomes (e.g. `// L1 gray cell -> OAI21(gb1; pb1, cinb), true output`). The polarity plan governs the SPICE netlist and layout in Step 3. If you'd rather have the Verilog *mirror the inverted signals exactly* (gb, pb, AOI/OAI expressions), I can do that instead, or provide both and prove them equivalent in the testbench. See Q-B below.

---

## 3. Gating cell: corrected for the frozen polarity

**Correction:** Step 1 and the hierarchy proposal said "c4 leaves inverted, so the gating cell is a single NOR2(c̄4, SIMD_MODE)". Under the frozen polarity above, **c4 = Cout0 is true**, so that statement is wrong. Also, CLA1 needs its carry-in in **both** polarities (row 4 again).

Two valid implementations. Both are logically identical (cin1 = cout0 · ¬SIMD_MODE) and both were brute-force verified:

| | **G-A: separate AND2 cell** | **G-B: dual-rail carry-in port (recommended)** |
|---|---|---|
| CLA4 block | one true `cin` port; the C̄in inverter is inside the CLA4 | two ports `cin`, `cin_b`; the inverter sits outside the CLA4 (for CLA0 it's right after the Cin DFF) |
| SIMD gating cell | cin1 = AND2(cout0, SIMD̄) = NAND2 + INV | cin1_b = NAND2(cout0, SIMD̄); cin1 = INV(cin1_b) |
| Baseline 8-bit (Part II.4) | cout0 wired straight to cin1, as the handout literally says | cin1 = cout0 (wire); cin1_b = INV(cout0) |
| Critical-path stages from cout0 to CLA1's L1 | SIMD: NAND→INV→INV(inside CLA1) = 3. Baseline: INV(inside) = 1. **Penalty ≈ 2 stages** | SIMD: NAND2 = 1. Baseline: INV = 1. **Penalty ≈ NAND2 vs INV, a fraction of a stage** |
| CLA0 and CLA1 identical? | yes | yes (same module, same ports) |
| Matches handout wording? | exactly | yes. The baseline's INV isn't gating logic, it's the polarity driver that every CLA4 input needs (CLA0 has the same one) |

SIMD̄ = INV(SIMD_MODE) is static during operation and off the critical path.

Penalty figures in this table are **stage-count estimates**, not simulations. I recommend **G-B**: speed is the professor's first priority, and it gives a smaller, well-explained delay penalty for Part II.4. **Your decision (Q-A).** This choice doesn't change the Verilog function at all, only the transistor netlist and layout.

---

## 4. Timing definitions (from the handout, re-read from the page image)

### 4.1 What the handout defines
- **t_pd,max (Part I.9):** "the time from the 50% VDD point of the rising C0 edge to the 50% VDD point of the slowest transitioning output bit". Check tpLH and tpHL on S0–S3 and C4, and take the longest.
  - The reference edge is **C0 at the adder input**, and the end point is the **adder output** (sum bits driving their 20λ/10λ loads). So, as written, **t_pd,max is a combinational delay and does *not* include clock-to-Q (t_CQ)** of the input DFF, nor the output DFF.
  - Now that Cin is registered (TA-confirmed), "C0" is the Q output of the Cin DFF, and we measure from that node.
- **f_max (Part I.10):** f_max = **1 / (t_pd,max + t_setup + t_hold)**. I confirmed the fraction bar from the rendered image; the text extraction drops it.

### 4.2 Conventional register-to-register timing (W&H §10.2.2–10.2.3)
- **Setup (max-delay) constraint, eq. 10.1:** T_c ≥ t_pcq + t_pd + t_setup, where t_pcq is the DFF clock-to-Q *propagation* delay.
- **Hold (min-delay) constraint, eq. 10.7:** t_cd ≥ t_hold − t_ccq, where t_cd is the *fastest* (contamination) logic delay and t_ccq is the DFF clock-to-Q contamination delay. **Hold does not limit the clock period at all.** It is pass/fail and independent of frequency.

### 4.3 They differ, so we report both, separately labelled
| Quantity | Handout formula | Conventional |
|---|---|---|
| Period | t_pd,max + t_setup + t_hold | t_pcq + t_pd,max + t_setup |
| Difference | uses t_hold | uses t_pcq instead |

Typically t_pcq > t_hold (hold can even be ≈0 or negative), so the **handout's f_max will usually come out higher** than the conventional one. In the report:
1. f_max (handout definition), as required.
2. f_max (W&H eq. 10.1) alongside it, labelled "conventional register-to-register".
3. The hold check (eq. 10.7) as a separate PASS/FAIL line with its margin, using the shortest path. Our shortest is Cin → C̄in → c4, just 2 stages, so the hold check matters.
4. Finally, a full Fig. 1(i) simulation at the reported f_max, showing correct outputs. That is the real proof it "operates reliably" (I.10).

If the handout's formula vs. the conventional one could cost marks, it's worth one line to the TA: *"For f_max, should we use 1/(t_pd + t_setup + t_hold) exactly as written, or include clock-to-Q?"* We'll report both regardless.

### 4.4 Behavioral vs. transistor-level verification (applies to all of Step 2)
The Verilog simulations in Step 2 are **zero-delay** and prove only that the logic is correct and that results land on the right clock cycle. **No delay, setup/hold, f_max, power, PDP, or EDP number can come from them.** Those come only from NGSPICE (pre-layout in Step 3, post-layout later).

---

## 5. SIMD truth table

**SIMD_MODE definition (active-high, as in the handout):** 0 = one 8-bit addition (8-bit mode); 1 = two independent 4-bit additions (dual 4-bit mode).

Gating equation: **cin1 = cout0 · ¬SIMD_MODE** (in G-B form: cin1_b = NAND2(cout0, ¬SIMD_MODE), cin1 = ¬cin1_b).

### 5.1 Gating cell truth table
| SIMD_MODE | cout0 | cin1 | cin1_b | Meaning |
|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 8-bit mode, no carry crosses |
| 0 | 1 | **1** | 0 | 8-bit mode, carry crosses into the upper half |
| 1 | 0 | 0 | 1 | dual mode, blocked (nothing to block) |
| 1 | 1 | **0** | 1 | dual mode, carry **blocked** |

### 5.2 Lane behavior
| Item | SIMD_MODE = 0 (8-bit) | SIMD_MODE = 1 (dual 4-bit) |
|---|---|---|
| Lower CLA0 inputs | a[3:0], b[3:0], Cin | lane 0: a[3:0], b[3:0], Cin |
| Lower CLA0 result | sum[3:0] | lane-0 sum = sum[3:0] |
| **Lower CLA0 Cout (cout0)** | internal carry c4, fed to CLA1 | lane-0 carry-out. Blocked from CLA1. **Visible outside only if we add a `cout0` port (Q1, still open)** |
| **Upper CLA1 Cin (cin1)** | = cout0 | **forced 0**. Lane 1 has no independent carry-in (the handout gives only one Cin) |
| Upper CLA1 result | sum[7:4] | lane-1 sum = sum[7:4] = a[7:4]+b[7:4]+0 (mod 16) |
| **Overall Cout** | c8 = carry-out of the full 8-bit add | carry-out of **lane 1 only** |
| Reference model (testbench) | {Cout, sum} = a + b + Cin (9-bit result) | {cout0, sum[3:0]} = a[3:0]+b[3:0]+Cin and {Cout, sum[7:4]} = a[7:4]+b[7:4] |

Example, A = 0x0F, B = 0x01, Cin = 0:
- Mode 0: sum = 0x10, Cout = 0. The carry crosses (cout0 = 1, cin1 = 1).
- Mode 1: sum = 0x00, Cout = 0. Lane 0 overflows (cout0 = 1) but cin1 = 0, so lane 1 = 0+0 = 0.

Brute-force check of the full 8-bit structure, both modes, all 131,072 operand/Cin combinations each: 0 mismatches against the reference models above.

---

## 6. Audit of every performance number used so far

Labels: **[Est]** = estimate (our reasoning or rule of thumb), **[Sim]** = simulation result, **[Meas]** = measurement on silicon or hardware. "Ours" means our design; we have **no [Sim] or [Meas] numbers of our own yet**.

### 6.1 Our own numbers (all estimates, none simulated yet)
| Claim (Step 1 §4) | Label | Basis | Status |
|---|---|---|---|
| FO4 ≈ 60–90 ps in 180 nm | [Est] | W&H §4.4.3 (book p. 158) rule of thumb: FO4 (ps) ≈ 1/3 to 1/2 of channel length in nm | OK as an estimate. We'll replace it with our own NGSPICE FO4 measurement in Step 3 |
| PG ≈ 1.5, AOI/OAI ≈ 1.2, XOR ≈ 2, 5-high gate ≈ 4–5 FO4 | [Est] | **My rough guesses, no source** | Keep only as guesses. Should be replaced by a logical-effort calculation (W&H §4.5) or SPICE |
| Candidate A ≈ 8 FO4, Candidate B ≈ 7 FO4 | [Est] | Sum of the guesses above | Weak. Do not cite in the report as a result |
| 4-bit adder ≈ 0.5–0.65 ns, f_max ≈ 1–1.3 GHz | [Est] | Derived from the above | Target only. The report must use SPICE values |
| "Cin enters late, so the handout's vector is short" | [Est] | My Step 1 reasoning | **Corrected in §2.5:** Cin→s3 is also 4 stages |
| Gating penalty G-A ≈ 2 stages, G-B ≈ <1 stage | [Est] | Stage count, §3 | To be measured in Part II.4 |

### 6.2 P1: Wang et al., TVLSI vol. 16 no. 5, May 2008 (verified against the page images)
| Claim | Label | Conditions / source in paper |
|---|---|---|
| TSMC 0.18 µm 1P6M process, VDD = 1.8 V | fact | Sec. III, Table II |
| 8-bit add completes in **2 clock cycles** | design | Sec. II-E, Fig. 6 |
| "Highest System Clock" **1.0 GHz** | **[Sim]** post-layout | Fig. 9 post-layout simulation at 1 GHz, **SS model, 75 °C**; Table II |
| "Input Data Rate" **500 MHz** | [Sim] | Table II. **Correction:** a new addition starts only every 2 cycles, so throughput is 500 M additions/s, not 1 G |
| Latency ≈ 2 ns | **[Est], derived by me** | 2 cycles × 1 ns. Not stated as a number in the paper |
| Avg. power **5.64 mW** (dual-Vt) vs 6.29 mW (single-Vt), 10.3% reduction | [Sim] | Tables II/III, TT model, 25 °C, 500 MHz data rate, random inputs |
| Power **1.03 mW** (dual-Vt) vs 1.17 mW, 12% reduction | **[Meas]** on silicon | Table III, **at 100 MHz data rate only**, Agilent 93000 tester |
| Silicon functional waveforms | [Meas] | Fig. 10. The figure caption gives no frequency; the measured power row is at 100 MHz |
| Area 1.02 × 1.02 mm², 882 transistors | reported | Table II, eq. (2) |
| Uses dual-Vt devices with reverse body bias (V_B = 3 V on the high-Vt pMOS) | design | Sec. II |

**Correction to Step 1:** I wrote "8-bit CLA at 1 GHz" without saying that the 1 GHz is a **post-layout simulation** (SS, 75 °C), and that silicon was only measured at **100 MHz**. The fair statement is: "P1 reports a post-layout-simulated maximum clock of 1 GHz with a 2-cycle latency (≈2 ns, derived) and 500 MHz input data rate; silicon power was measured at 100 MHz." Our comparison against P1 will therefore be **simulation vs. simulation**, which is the honest pairing.

### 6.3 P11: Zimmermann & Fichtner, JSSC vol. 32 no. 7, July 1997 (verified)
| Claim | Label | Conditions |
|---|---|---|
| Complementary CMOS is "superior to CPL in all respects with only few exceptions" (Sec. V) | [Sim] | **0.6 µm** process, Vt = ±0.8 V, HSPICE at **3.3 V and 1.5 V**, 27 °C, 20 MHz, layout-extracted capacitances |
| 32-bit adder: CMOS power-delay product is less than half that of CPL (abstract) | [Sim] | same conditions |
| **Exceptions:** the CPL *full adder* had better delay and PT product at 3.3 V (Table II: PT 0.76 normalized); MUX4 and XOR gates are also exceptions (Sec. III) | [Sim] | same conditions |

**Correction to Step 1:** I wrote "better than CPL in almost every respect, especially power-delay and robustness". That's acceptable, but it should state the conditions (0.6 µm, 3.3/1.5 V) and the **exceptions**. The XOR exception matters for us, since our P and sum blocks are XOR/XNOR gates. Fair report wording: "In 0.6 µm simulations, Zimmermann & Fichtner found complementary CMOS superior to CPL for most gates and for a complete 32-bit adder (PDP < ½), with the full adder, MUX4 and XOR as exceptions."

### 6.4 Other cited numbers, re-checked
| Ref | Claim as written in Step 1 | Label | Verified conditions / correction |
|---|---|---|---|
| P5 Zlatanovici JSSC 2009 | static CMOS uses less power than domino for delay targets above ~12.5 FO4; KS is fastest, LF lowest power | [Sim] (optimization study) | 64-bit adders, 90 nm. ✔ as written |
| P12 Ko et al. TVLSI 1995 | "domino ≈ 2–3× the power of the best static family" | [Sim] | 32-bit CLA, **0.6 µm, 100 MHz**. The paper's words: domino is 12–21% faster than DPL "at the expense of burning 300%–219% power relative to DPL". **Reword to that exact phrasing.** |
| P16 Wang et al. ANT/DPANL | "1–1.85 GHz, needs pipelining (2+ cycles)" | [Sim] | 8-bit ANT (0.6 µm, 1 GHz, 2 cycles); 32-bit ANT (1.25 GHz post-layout); DPANL 32-bit (**TSMC 0.35 µm, 3.3 V, 1.85 GHz post-layout sim**, 2.1 GHz pre-layout; silicon tested for function). **Correction:** "2+ cycles" is only verified for the 8-bit ANT design; I'll say "pipelined dynamic designs" for the others |
| P18 Yuan & Svensson JSSC 1989 | "200+ MHz in 3 µm" | [Meas] + [Sim] | Abstract: >200 MHz feasible in 3 µm; experimental circuits at 200–230 MHz [Meas]; SPICE suggests 400–500 MHz [Sim]. ✔ |
| P19 DFR CLA | "≈4.7% area overhead, small delay penalty" | reported (experimental) | 64-bit reconfigurable CLA: **4.7% area, 2.7% delay penalty**, ≈1.5 ns. The technology name is lost in the PDF text, so I'll check it from the page image before the report |
| W&H §11.2.1 | static full adder 2–3 FO4, domino ≈ 1.5 FO4 | textbook statement | ✔ |

---

## 7. Corrections to my earlier documents (summary)

| # | Where | What was wrong | Corrected in |
|---|---|---|---|
| 1 | Step 1 §3 B, hierarchy proposal §3.7 | "c4 leaves inverted → gating = NOR2(c̄4, SIMD)" | §3 (c4 is true; G-A/G-B options) |
| 2 | Step 1 §4 | "Cin enters late, only 1–2 cells to s3/c4" | §2.5: Cin→s3 = 4 stages, same as a/b paths; Cin→c4 = 2 |
| 3 | Step 1 §4 | "W&H eq. 10.2 uses Tc ≥ tpcq + tpd + tsetup" | that's **eq. 10.1** (10.2 is the rearranged form); §4.2 |
| 4 | Step 1 §2.5 | P1 "1 GHz" not labelled as post-layout simulation; throughput not stated | §6.2 |
| 5 | Step 1 §2.2 | P11 and P12 claims missing conditions and exceptions | §6.3, §6.4 |
| 6 | Step 1 §4 | per-gate FO4 numbers presented without saying they were unsourced guesses | §6.1 |
| 7 | Step 1 §3 C | "domino gives up half the cycle" was too absolute: P1 actually uses all phases of a 2-cycle pipeline | wording to fix: "domino in our 1-cycle registered framing needs multi-phase clocking or a pipeline" |

I have **not** edited the Step 1 file yet. Tell me if you want these corrections applied to it (Q-C).

---

## 8. Remaining uncertainties (honest list)

1. **Which path is truly the worst** (handout Cin vector vs. a/b-launched): same stage count, so SPICE decides (§2.5).
2. **XOR/XNOR transistor topology:** static XOR/XNOR gates need both polarities of at least one input (e.g. the TG-XOR or 12T CMOS XOR). This adds local inverters whose cost isn't in the stage counts above. To be decided in Step 3.
3. **TSPC gives Q only**, so C̄in (and any other complement) comes from an inverter. If we later switch to the TG master-slave fallback, Q̄ is available for free and row 4 disappears.
4. **Handout f_max formula vs. convention** (§4.3): we report both. Optionally confirm with the TA.
5. **Q1 from the hierarchy proposal** (`cout0` output port) is still open. It doesn't affect the equations, only the port list and the DFF count.

---

## 9. Decisions needed from you before I write any Verilog

- **Q-A:** gating implementation for the transistor level: **G-B dual-rail carry-in (recommended)** or G-A separate AND2?
- **Q-B:** Verilog style: **positive-logic `assign`s with gate-mapping comments (recommended)**, or a polarity-exact mirror of §2.3, or both with an equivalence check?
- **Q-C:** apply the §7 corrections to the Step 1 file? (I recommend yes; I'd mark each change.)
- Plus the four open questions from the hierarchy proposal: **Q1** `cout0` port, **Q2** register SIMD_MODE, **Q3** no DFF reset, **Q4** baseline 8-bit Verilog.
