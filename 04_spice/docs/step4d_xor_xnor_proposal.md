# Step 4D: XOR2 and XNOR2 topology and sizing proposal

Bhargav Sai N, 2025102032

**Status: proposal only.** No NGSPICE simulation has been run for XOR2 or XNOR2, and no netlist exists. This document contains **no delay, power or area results**.

**Labels used in this document:**

- **[Design]** is a proposal or decision.
- **[Derived]** is arithmetic on geometry, such as gate widths and input capacitance in λ.
- **[Prev-Sim]** is a simulated number from Steps 4A–4C about a *different* gate. Such numbers are quoted only as component background, never as an XOR/XNOR result.

**Sources read for this proposal (unchanged):**

- `02_verilog/docs/step2_architecture_review.md` §2 (polarity plan) and §8 item 2
- `02_verilog/docs/notes_01_pg_block4.md` §5
- `02_verilog/docs/notes_03_sum_block4.md` §3
- `02_verilog/rtl/pg_block4.v`, `02_verilog/rtl/sum_block4.v`
- `04_spice/step4_inverter_fo4.md`, `04_spice/gates/step4b_nand2_nor2.md`, `04_spice/gates/aoi21/aoi21_report.md`, `04_spice/gates/oai21/oai21_report.md`
- W&H [B1]: Sec. 11.7.4 and Fig. 11.59 (p. 471), Sec. 9.2.1.2 and Fig. 9.4, Table 4.2

---

## 1. What the CLA actually needs (from the frozen polarity plan)

| Use | Function | Inputs available | Polarity of inputs | Output needed | Feeds |
|---|---|---|---|---|---|
| L0 propagate, j = 1..4 | p̄_j = **XNOR2**(a_{j−1}, b_{j−1}) | a, b from the input DFFs | true only (TSPC gives Q, not Q̄) | complemented p̄ | L1 OAI21 / NOR2 inputs **and** a sum gate |
| s0 | **XNOR2**(p̄1, Cin) | p̄1; Cin (C̄in also exists, from the INV in row 4) | p̄1 single-rail | true s0 | 20λ/10λ load inverter |
| s1 | **XNOR2**(p̄2, c1) | p̄2; c1 = G1:0 from the L1 OAI21 | both single-rail | true s1 | load inverter |
| s2 | **XOR2**(p̄3, c̄2) | p̄3; c̄2 = Ḡ2:0 from the L2 AOI21 | both single-rail | true s2 | load inverter |
| s3 | **XOR2**(p̄4, c̄3) | p̄4; c̄3 = Ḡ3:0 from the L2 AOI21 | both single-rail | true s3 | load inverter |

That makes **6 XNOR2 instances** (4 at L0 plus s0, s1) and **2 XOR2 instances** (s2, s3) per 4-bit CLA.

**The key constraint.** Almost every XOR/XNOR input is available in one polarity only. Step 2 already flagged this as an open point (review §8 item 2: "static XOR/XNOR gates need both polarities of at least one input"). Any topology that needs Ā and B̄ must add local inverters.

## 2. Candidate topologies compared [Design]

All candidates are taken from W&H Fig. 11.59 (p. 471), "Static 2-input XOR designs". The book notes that XNOR designs are similar.

| # | Topology | Transistors | Needs Ā, B̄? | Restoring and full swing? | Logic depth, input to output | Verdict |
|---|---|---|---|---|---|---|
| T1 | Gate level, 3 NAND2 + … (Fig. 11.59a) | 12–16 | no | yes | 3 stages | rejected: too deep |
| **T2** | **Compound gate: OAI21 fed by NAND2 (XNOR), or its dual AOI21 fed by NOR2 (XOR).** This is Fig. 11.59(b) without its output inverter. | **10** (6 if the NAND2 already exists) | **no** | yes | 1 stage (direct pins) or 2 stages (through the NAND/NOR) | **recommended** |
| T3 | Complementary CMOS 8T plus 2 input inverters (Fig. 11.59c; 11.59d is the same circuit with shared contacts) | 12 | yes (local INVs) | yes | 1 stage (true literal) or 2 stages (through the INV) | alternative (Section 7, D1) |
| T4 | XOR2 (T2 or T3) followed by an INV to make XNOR2 | 12–14 | n/a | yes | 2–3 stages | rejected (see below) |
| T5 | Transmission-gate XOR (Fig. 11.59e) | 8 incl. INVs | yes | the TG part is not restoring | 1 stage plus INV | rejected |
| T6 | "Invertible inverter" 6T (Fig. 11.59f) | 6 | yes (one input) | **not restoring** (W&H) | 1 stage plus INV | rejected |
| T7 | 4T pass gate (Fig. 11.59g) | 4 | no | **no full swing** (W&H) | 1 | rejected |

**Why the rejected options are out:**

- **T5–T7** are not static complementary CMOS, which the project chose in Step 1. T6 and T7 also fail to restore levels or reach the rails. Two of the sum outputs must drive the specified 20λ/10λ load directly, and every L0 output drives up to 5 gate inputs (Section 6), so non-restoring or non-full-swing outputs are unacceptable. One honest caveat from Step 2 (§6.3, [P11]): Zimmermann & Fichtner found XOR to be one of the exceptions where pass-transistor logic did well. We still stay with static CMOS for robustness and rail-to-rail levels.
- **T4 (XOR plus INV) is not the best XNOR.** It adds a whole stage and 2 transistors to every XNOR path. The polarity plan needs XNORs on the critical L0 node and at s0 and s1, so that stage would land on critical paths. Building XNOR directly (T2, OAI21 form) has the same structure and depth as building XOR directly (T2, AOI21 form).
- **T1** has more stages than T2 for the same function.

**T2 versus T3.** These are the two real contenders.

- **Common ground.** With single-rail inputs, *both* need a second inverting stage on some path: T2 goes through its NAND/NOR, and T3 goes through its local input inverter. This is unavoidable. XOR is binate (non-unate) in each input, and a single static CMOS stage can only realise negative-unate functions, so the complement of at least one input must be made by an extra stage.
- **Transistor count.** T2 uses 10 transistors against 12 for T3. At L0, T2 can **reuse the NAND2 that already computes ḡ_j = NAND2(a, b)** (polarity plan row 1), so the XNOR costs only 6 new transistors per bit. T3 needs 2 new inverters per gate.
- **Input loading [Derived]:** T2 loads each input with 100–110λ and T3 with 90λ (Section 5). That is comparable. T2 adds no internal inverter nodes.
- **Textbook support.** W&H says the second gate-level form (11.59b, which is T2) is "slightly more efficient" than 11.59(a). It gives 11.59(c)/(d) (T3) as the transistor-level standard cell, which assumes both input polarities are available or locally generated.

**Recommendation:** use **T2 for both gates**.

- **XNOR2 = OAI21(A, B; C = NAND2(A, B)).**
- **XOR2 = AOI21(A, B; C = NOR2(A, B)).**

T3 stays as the documented alternative, open as decision D1.

## 3. Proposed XNOR2: OAI21 + NAND2 (T2)

### 3.1 Logic

Y = ¬((A + B) · ¬(A·B)) = ¬(A ⊕ B) = A ⊙ B. The OAI21 used is the Step 4C cell, OAI21(A, B; C) = ¬((A + B)·C), with C driven by x = NAND2(A, B).

| A | B | x = NAND(A,B) | A + B | (A+B)·x | Y |
|---|---|---|---|---|---|
| 0 | 0 | 1 | 0 | 0 | **1** |
| 0 | 1 | 1 | 1 | 1 | **0** |
| 1 | 0 | 1 | 1 | 1 | **0** |
| 1 | 1 | 0 | 1 | 0 | **1** |

### 3.2 Pull-up and pull-down operation

- **Internal NAND2 (node x):** the same topology as Step 4B. When A = B = 1 the series NMOS pull x low; otherwise one of the parallel PMOS pulls x high.
- **Output pull-down** (Y to 0 when A ≠ B): MNC (gate x) in series with MNA || MNB.
  - It conducts only when x = 1 (not both inputs high) **and** at least one input is high. That is exactly A ≠ B.
- **Output pull-up** (Y to 1 when A = B). There are two branches:
  - **A = B = 0:** MPA and MPB in series (gates A, B) conduct.
  - **A = B = 1:** MPC (gate x) conducts, because x = 0.
  - The two branches never conduct at the same time as the pull-down, so the gate is fully complementary and ratioless.

### 3.3 Connection list (one cell: `xnor2c`, ports a, b, y; internal nodes x, n0, n1, p1)

| Device | Drain | Gate | Source | Bulk | W (λ) | W (µm) | L (µm) | Role |
|---|---|---|---|---|---|---|---|---|
| MNX1 | x | a | n0 | gnd | 20 | 1.80 | 0.18 | NAND2 series NMOS, inner (next to x) |
| MNX2 | n0 | b | gnd | gnd | 20 | 1.80 | 0.18 | NAND2 series NMOS, outer |
| MPX1 | x | a | vdd | vdd | 20 | 1.80 | 0.18 | NAND2 parallel PMOS |
| MPX2 | x | b | vdd | vdd | 20 | 1.80 | 0.18 | NAND2 parallel PMOS |
| MNC | y | x | n1 | gnd | 20 | 1.80 | 0.18 | OAI21 pull-down, series device next to Y |
| MNA | n1 | a | gnd | gnd | 20 | 1.80 | 0.18 | OAI21 pull-down, parallel pair |
| MNB | n1 | b | gnd | gnd | 20 | 1.80 | 0.18 | OAI21 pull-down, parallel pair |
| MPA | y | a | p1 | vdd | 40 | 3.60 | 0.18 | OAI21 pull-up stack, inner (next to Y) |
| MPB | p1 | b | vdd | vdd | 40 | 3.60 | 0.18 | OAI21 pull-up stack, outer (at VDD) |
| MPC | y | x | vdd | vdd | 20 | 1.80 | 0.18 | OAI21 pull-up, single device |

The OAI21 part is **identical** to the characterised Step 4C cell (same sizes, same A-inner/B-outer order), and the NAND2 part is identical to the Step 4B cell. That keeps the new cell traceable to measured components.

```
                       vdd                          vdd ------+--------+
                    +---+---+                                 |        |
               a -o|MPX1  MPX2|o- b                      b -o| MPB     |
                    +---+---+                                 | p1  x -o| MPC
                        x  ---------------+              a -o| MPA     |
               a --| MNX1                 |                   |        |
                        | n0              |        y ---------+--------+
               b --| MNX2                 |                   |
                        |                 +-------------- x --| MNC
                       gnd                                    | n1
                                                        +-----+-----+
                                                   a --| MNA   b --| MNB
                                                        +-----+-----+
                                                             gnd
```

### 3.4 L0 variant: share the existing ḡ NAND2 [Design]

At L0, x = NAND2(a_{j−1}, b_{j−1}) **is** ḡ_j, which the polarity plan already builds. So:

```
p̄_j = OAI21(A = a_{j-1}, B = b_{j-1}; C = ḡ_j)    -- 6 transistors per bit
```

**Cost:** ḡ_j's fanout rises from 1 (the L1 OAI21 A pin) to 2 (plus this C pin, 40λ). The extra load sits on the NAND2 that is already there.

## 4. Proposed XOR2: AOI21 + NOR2 (T2, dual of the XNOR)

### 4.1 Logic

Y = ¬(A·B + ¬(A + B)) = A ⊕ B. The AOI21 is the Step 4C cell, AOI21(A, B; C) = ¬(A·B + C), with C = z = NOR2(A, B).

| A | B | z = NOR(A,B) | A·B | A·B + z | Y |
|---|---|---|---|---|---|
| 0 | 0 | 1 | 0 | 1 | **0** |
| 0 | 1 | 0 | 0 | 0 | **1** |
| 1 | 0 | 0 | 0 | 0 | **1** |
| 1 | 1 | 0 | 1 | 1 | **0** |

### 4.2 Pull-up and pull-down operation

- **Internal NOR2 (node z):** the same as Step 4B. When A = B = 0 the series PMOS pull z high; otherwise a parallel NMOS pulls it low.
- **Output pull-down** (Y to 0 when A = B). There are two branches:
  - **A = B = 1:** MNA–MNB in series conduct.
  - **A = B = 0:** MNC (gate z) conducts, because z = 1.
- **Output pull-up** (Y to 1 when A ≠ B): MPA || MPB (at VDD) in series with MPC (gate z, next to Y).
  - It conducts only when z = 0 (at least one input high) and at least one of A, B is low. That is exactly A ≠ B.

### 4.3 Connection list (one cell: `xor2c`, ports a, b, y; internal nodes z, q0, n1, p1)

| Device | Drain | Gate | Source | Bulk | W (λ) | W (µm) | L (µm) | Role |
|---|---|---|---|---|---|---|---|---|
| MNZ1 | z | a | gnd | gnd | 10 | 0.90 | 0.18 | NOR2 parallel NMOS |
| MNZ2 | z | b | gnd | gnd | 10 | 0.90 | 0.18 | NOR2 parallel NMOS |
| MPZ1 | z | a | q0 | vdd | 40 | 3.60 | 0.18 | NOR2 series PMOS, inner (next to z) |
| MPZ2 | q0 | b | vdd | vdd | 40 | 3.60 | 0.18 | NOR2 series PMOS, outer |
| MNA | y | a | n1 | gnd | 20 | 1.80 | 0.18 | AOI21 pull-down stack, inner (next to Y) |
| MNB | n1 | b | gnd | gnd | 20 | 1.80 | 0.18 | AOI21 pull-down stack, outer |
| MNC | y | z | gnd | gnd | 10 | 0.90 | 0.18 | AOI21 pull-down, single device |
| MPA | p1 | a | vdd | vdd | 40 | 3.60 | 0.18 | AOI21 pull-up, parallel pair at VDD |
| MPB | p1 | b | vdd | vdd | 40 | 3.60 | 0.18 | AOI21 pull-up, parallel pair at VDD |
| MPC | y | z | p1 | vdd | 40 | 3.60 | 0.18 | AOI21 pull-up, series device next to Y |

The AOI21 part is identical to the Step 4C cell, and the NOR2 part is identical to the Step 4B cell.

```
          vdd                                   vdd --------+--------+
           |                                                |        |
      b -o| MPZ2                                       a -o| MPA b -o| MPB
           | q0                                             +---p1---+
      a -o| MPZ1                                                |
           |                                            z -o| MPC
           z  ------------------------------+                   |
     +-----+-----+                          |      y -----------+-----------+
a --| MNZ1  b --| MNZ2                      |                   |           |
     +-----+-----+                          |              a --| MNA        |
          gnd                               |                   | n1   z --| MNC
                                            +------ z           |           |
                                                           b --| MNB        |
                                                                |           |
                                                       gnd -----+-----------+
```

## 5. Sizing rationale and input capacitance [Design / Derived]

All L = 2λ = 0.18 µm. The reference inverter is Wn = 10λ, Wp = 20λ, an input capacitance of 30λ of gate width.

**Sizing approach.** Every sub-gate uses the **unit-resistance sizing already used and simulated** in Steps 4B and 4C [B1, Sec. 4.4.1 and Fig. 4.22; Sec. 9.2.1.2 and Fig. 9.4]:

- Each series stack of k devices is widened k times.
- Parallel devices keep the inverter width.

So the worst-case pull-up and pull-down of every stage match the reference inverter to first order. This deliberately reuses cells whose behaviour we have measured, rather than introducing new sizes.

**Input loading:**

| Gate, input pin | Gate width loading that input | Relative to INV (30λ) |
|---|---|---|
| XNOR2 (T2), A or B | NAND2 pin 40λ + OAI21 A/B pin 60λ = **100λ** | 3.33× |
| XNOR2 at L0 with shared ḡ NAND, a or b | existing NAND2 40λ + **new** OAI21 pin 60λ = 100λ (60λ new) | 3.33× (2× new) |
| XOR2 (T2), A or B | NOR2 pin 50λ + AOI21 A/B pin 60λ = **110λ** | 3.67× |
| T3 alternative, A or B | own literal (1 NMOS 20λ + 1 PMOS 40λ, AOI22-style unit sizing) 60λ + local INV 30λ = 90λ | 3.0× |

**Internal node loads:** in T2, x (or z) drives only the C pin of the OAI21 (40λ) or AOI21 (50λ).

**Total gate width [Derived, geometry only, not a layout area]:**

| Cell | Total width |
|---|---|
| XNOR2 (T2) | NAND2 80λ + OAI21 180λ = 260λ (180λ new at L0) |
| XOR2 (T2) | NOR2 100λ + AOI21 170λ = 270λ |

**Possible later sizing changes (not part of this proposal; decision D4):**

1. **Shrink the internal NAND2/NOR2.** It drives only one C pin, so it could be made smaller (for example half-width) to cut input loading. This needs simulation first.
2. **Upsize the L0 XNOR's OAI21.** Its output p̄_j drives up to 5 gate inputs (Section 6), not FO1.

## 6. Expected critical paths (qualitative; no numbers claimed) [Design]

### 6.1 Inside each gate

- **Direct path:** an input drives the OAI21/AOI21 A or B pin, so 1 inverting stage.
- **Indirect path:** an input drives the NAND2/NOR2, which drives the C pin, so 2 stages.

Which one sets the worst case for each output edge is for simulation to decide. These facts from earlier steps are relevant:

- **Step 4C [Prev-Sim]:** in the OAI21 and AOI21, the **C pin was the fastest input** and the **outer B pin the slowest**, especially for rising outputs. So the 2-stage indirect path enters the *fast* pin, and the 1-stage direct path's worst case is the slow outer B pin.
- **Step 4B [Prev-Sim]:** NAND2/NOR2 delays depend on which input is inner or outer.

I make **no claim** about XOR/XNOR delay until it is simulated.

### 6.2 In the CLA

The Step 2 stage-count paths (review §2.5) now resolve to transistor stages:

- **a/b → p̄3 → G3:2 → Ḡ3:0 → s3.**
  - The L0 XNOR is 1–2 stages: OAI21 direct, or through the shared ḡ NAND then the OAI21 C pin.
  - The s3 XOR is 1–2 stages, so this path is **4–6 inverting stages** in total.
- **Handout vector Cin → C̄in → G1:0 → Ḡ3:0 → s3** is 4–5 stages: the INV, OAI, AOI, then the XOR (1–2 stages).
- In both paths, the **final XOR/XNOR receives the late carry**, while p̄ has already settled. At the sum gates, the carry is therefore the critical input.

### 6.3 Pin-assignment recommendation [Design]

1. **Sum gates:** put the late carry (c1, c̄2, c̄3 or Cin) on **input A**. A is the inner pin of the OAI21/AOI21 stack and the inner pin of the internal NAND2/NOR2. The early p̄ goes on outer pin B.
2. **L0 XNOR:** a and b arrive at the same time, so the assignment is symmetric. Use a on A and b on B. The ḡ NAND already uses a inner, b outer.

### 6.4 Hazards (to be checked in simulation)

- **At the sum gates,** p̄ is stable when the carry changes. Every transition is then a single-input change, and the compound form is hazard-free for single-input changes. I checked all four single-input transitions of each truth table by hand: the internal node only reinforces the final value.
- **At L0,** a and b come from DFFs clocked on the same edge, so **both inputs can switch together**.
  - Example: 00 → 11. Then A + B = 1 before x = NAND has fallen, so p̄ can **momentarily glitch low**, even though it ends high.
  - T3 has the same kind of hazard, from its input-inverter skew.
  - This doesn't affect register-to-register correctness, because the result is sampled after settling. It does cost glitch power and can propagate a spurious pulse into L1.
  - The simulation step should measure it with a simultaneous-switching test (D5).

## 7. Open decisions for your review

| ID | Decision | My recommendation |
|---|---|---|
| D1 | Topology: T2 compound (OAI21+NAND2 / AOI21+NOR2), or T3 12T complementary with local inverters | **T2** for all 8 instances |
| D2 | Share the existing ḡ NAND2 for the L0 XNOR (p̄ = OAI21(a, b; ḡ)), or give each XNOR its own NAND2 | **Share** (6T per bit; ḡ fanout 1 → 2) |
| D3 | Pin order: late carry on inner pin A (sum gates); a on A and b on B at L0 | **Yes** |
| D4 | Sizing: keep the Step 4B/4C unit-resistance sizes for the first simulation, or resize first | **Keep for the first run.** Consider internal-gate down-sizing and L0 OAI21 up-sizing only after the data. |
| D5 | Test plan for the simulation step | See below |
| D6 | DFF dependence: if the TG master-slave fallback DFF (which gives Q̄) ever replaces TSPC, L0 could use T3 without inverters (8T, single stage) | Note only. TSPC stays primary as agreed, so T2 stands. |

**Proposed test plan (D5)**, using the same conventions as Steps 4B/4C:

- **Folders and loads:** new folders `04_spice/gates/xor2/` and `04_spice/gates/xnor2/`, FO1 reference-inverter load on a separate VDDL, ideal PWL inputs with 50 ps edges.
- **Coverage:**
  - All 4 states.
  - **All 8 single-input edges** (each input rising and falling, with the other input at 0 and at 1). For XOR/XNOR, every single-input edge changes the output.
- **Measurements:**
  - 50 % delays and 10–90 % transition times for every edge.
  - P_avg over whole patterns.
  - Glitch checks on the internal nodes.
  - A **simultaneous A/B switching test** for the hazard in §6.4.
- **Diffusion:** Run 2 with estimated diffusion (W&H Fig. 8.10), labelled as an estimate.
- **Optional extra run:** the L0 XNOR with a realistic load in place of FO1: the L1 OAI21 pin, NOR2 pin, sum NAND2 pin and sum OAI21 pin, as in polarity-plan row 2.

## 8. Nothing simulated, nothing changed

- **No NGSPICE runs and no netlists** were created in this step.
- This is the **only new file**: `04_spice/docs/step4d_xor_xnor_proposal.md`.
- **No existing file was edited**, the technology files included.

**References:** [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design*, 4th ed.:

- Sec. 11.7.4 and Fig. 11.59 (p. 471, static 2-input XOR designs)
- Sec. 9.2.1.2 and Fig. 9.4 (compound gates)
- Sec. 4.4.1, Fig. 4.22 and Table 4.2 (unit-resistance sizing, logical effort)
- Sec. 9.2.1.3 (input ordering)
- Sec. 8.2.3 and Fig. 8.10 (diffusion convention)

[P11] Zimmermann & Fichtner, JSSC 1997 (as cited in Step 2 §6.3).
