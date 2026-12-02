# Step 4F (proposal only): pre-layout NGSPICE simulation of the registered 4-bit CLA (`cla4_reg`)

**Bhargav Sai N, 2025102032.** Course VLSI project, Part I, TSMC 180 nm.

**Status: nothing has been simulated and no netlist has been written for Step 4F.** This file is the only new file. Every existing file is unchanged; this was checked against an md5 snapshot of all 340 files taken before writing.

**Labels used in this document:**

| Label | Meaning |
|---|---|
| **[Prev-Sim]** | A number measured in NGSPICE in Steps 4A–4E, quoted from that step's report. It applies to the conditions of that step (usually FO1), not to the CLA. |
| **[Res]** | A Step 4E sweep result at 1 ps resolution (last pass / first fail). |
| **[Derived]** | Arithmetic on [Prev-Sim] values or on gate widths. No new simulation. |
| **[Est]** | An engineering estimate, low confidence. It is only used to plan the simulations and will be replaced by [Sim]. |
| **[Unknown]** | To be measured in Step 4F. No value is claimed. |
| **[Design]** | A design statement or proposal. |
| **[Decision]** | Needs your approval (Section 11). |

---

## 1. Existing files inspected

| File | What I used from it |
|---|---|
| `Project_handout.pdf` (Part I) | Fig. 1(i)–(iii); the 20λ/10λ sum load; items I.6, I.9, I.10, I.11 (the t_pd,max vector, f_max = 1/(t_pd,max + t_setup + t_hold), PDP) |
| `01_literature_review/lit_review_and_architecture.md` | Static CMOS Kogge-Stone (Candidate B), TSPC primary |
| `02_verilog/docs/step2_architecture_review.md` §1–4, §8 | Frozen five-element indexing, polarity table §2.3 (rows 1–16), sum gates §2.4, stage counts §2.5, timing definitions §4 |
| `02_verilog/docs/notes_06_cla4_reg.md` | Register packing, one-edge latency, no reset (Q3) |
| `02_verilog/rtl/{pg_block4, prefix_ks4, sum_block4, cla4_core, cla4_reg, dff_bank}.v` | Signal equations and the gate-mapping comments for every net |
| `04_spice/step4_inverter_fo4.md`, `inverter/inverter_tb.sp`, `inverter/fo4_tb.sp` | Unit INV 10/20λ, include convention, FO1/FO4 numbers |
| `04_spice/gates/step4b_nand2_nor2.md`, `nand2/nand2_tb.sp`, `nor2/nor2_tb.sp` | NAND2 (N 20λ series, P 20λ), NOR2 (N 10λ, P 40λ series), pin order |
| `04_spice/gates/aoi21/aoi21_report.md`, `aoi21_tb.sp`; `oai21/oai21_report.md`, `oai21_tb.sp` | AOI21/OAI21 netlists, sizes, inner/outer pins, per-pin delays |
| `04_spice/docs/step4d_xor_xnor_proposal.md` (D1–D6) | T2 XNOR2/XOR2, shared ḡ NAND (D2), pin rule D3 |
| `04_spice/gates/step4d_xor_xnor_report.md`, `xnor2/xnor2_tb.sp`, `xor2/xor2_tb.sp`, `xnor2/l0_shared_tb.sp` | `xnor2c` / `xor2c` netlists, the shared L0 pair, realistic p̄ loads |
| `04_spice/flipflop/tspc/tspc_report.md`, `step4e_polarity_correction.md`, `step4e_tspc_open_decisions.md`, `tspc_func_tb.sp` | `tspc11` netlist, tCQ, setup, hold, power, the limits of validity |

**Include convention (unchanged):** every netlist uses `.include` with a relative path to the root `TSMC_180nm.txt` (models `CMOSN` / `CMOSP`). For a testbench in `04_spice/cla4/` that is `.include ../../TSMC_180nm.txt`. Before the first run I will verify on your PC that the path resolves to `C:\Sem 3\vlsi_pro\TSMC_180nm.txt` and that its md5 is still `b67f9cb3…`. `SCN6M_DEEP.09.tech27` is not an NGSPICE file and is never included.

---

## 2. Approved architecture summary (frozen, not changed here)

```
 A[3:0],B[3:0],Cin ──► 9 × tspc11 (input register) ──► cla4_core ──► 5 × tspc11 (output register) ──► Sum[3:0], Cout
                              ▲                                              ▲
 CLK ─────────────────────────┴──────────────────────────────────────────────┘   (one ideal clock, zero skew)
```

- **Indexing:** five prefix elements, index 0 = Cin (G0:0 = Cin, P0:0 = 0, never used). Index j = 1..4 = operand bit j−1.
- **Latency:** the input register captures at edge k. The output register captures the result at edge k+1 (Step 2, `cla4_reg.v`).
- **Polarity plan (Step 2 §2.2):** L0 NAND2/XNOR2 → complemented; L1 OAI21/NOR2 → true; L2 AOI21/NAND2 → complemented; L3 OAI21 → true c4.
- **Final carries:** c1 and c4 true; c̄2 and c̄3 complemented. Sum gates: s0, s1 XNOR2; s2, s3 XOR2. All four sums are true.
- **Flip-flop:** 11T TSPC (`tspc11` = [P18] 9T + unit output INV). True Q. No Q̄ (qb9 must not be used as a logic output; `step4e_polarity_correction.md`). No reset.
- **C̄in:** one separate unit inverter after the Cin register (Step 2 §2.3 row 4, confirmed in Step 4E).
- **L0 sharing (D2):** p̄_j = OAI21(a, b; ḡ_j) reuses ḡ_j = NAND2(a, b). The NAND is not duplicated.

---

## 3. Proposed transistor-level hierarchy [Design]

```
cla4_reg_tb.sp  (testbench, sources, .control, measurements)
 └─ X cla4_reg     subckt cla4_reg  a0..a3 b0..b3 cin clk  s0..s3 cout  +  observable internal ports
     ├─ 9 × tspc11          input register  (VDD_IREG)
     ├─ X cla4_core         subckt cla4_core (VDD_CORE)
     │    ├─ L0: 4 × nand2 (ḡ1..ḡ4) + 4 × oai21 (p̄1..p̄4)        [shared pair, D2]
     │    ├─ 1 × inv (C̄in)
     │    ├─ L1: 4 × oai21 (G1:0, G2:1, G3:2, G4:3) + 3 × nor2 (P2:1, P3:2, P4:3)
     │    ├─ L2: 3 × aoi21 (Ḡ2:0, Ḡ3:0, Ḡ4:1) + 1 × nand2 (P̄4:1)
     │    ├─ L3: 1 × oai21 (G4:0 = c4)
     │    └─ sum: 2 × xnor2c (s0, s1) + 2 × xor2c (s2, s3)
     └─ 5 × tspc11          output register (VDD_OREG)
 loads (testbench, on VDDL): handout 20λ/10λ INV on each sum node; FO1 INV on each output-register Q
```

**Transistor count [Derived]:**

| Block | Count |
|---|---|
| L0: 4 × (NAND2 4T + OAI21 6T) | 40 |
| C̄in INV | 2 |
| L1: 4 × OAI21 + 3 × NOR2 | 24 + 12 = 36 |
| L2: 3 × AOI21 + 1 × NAND2 | 18 + 4 = 22 |
| L3: 1 × OAI21 | 6 |
| Sum: 2 × XNOR2 (10T) + 2 × XOR2 (10T) | 40 |
| **Combinational core** | **146** |
| 14 × tspc11 | 154 |
| **cla4_reg total** | **300** (load inverters excluded) |

**Proposed folder [Decision F1]:** a new folder `04_spice/cla4/` with:
- `lib/cells_4f.sp`: the cell library (Section 4.1);
- `lib/cla4_core.sp` and `lib/cla4_reg.sp`: the two block subcircuits;
- the testbenches, `logs/`, `plots/` and the Step 4F report.

Nothing is written into the folders of Steps 4A–4E.

---

## 4. Gate reuse and polarity mapping

### 4.1 Q1: can the characterised netlists be reused directly as subcircuits?

**Not by `.include`.** Each existing file is a complete testbench: it has its own sources, `.tran`, `.control` and `.meas`. Including one would bring all of that in. So the reuse has to be a **copy of the `.subckt` blocks only**, into a new library file.

**How the copy is made provably identical [Design]:**

1. `cells_4f.sp` holds the `.subckt` text of `nfet`, `pfet`, `inv`, `nand2`, `nor2`, `aoi21`, `oai21`, `xnor2c`, `xor2c` and `tspc11`, copied from the files below. The only edit is that a gate's own size parameter (for example `{wn_g}`) is replaced by the literal value it had in that testbench (for example `{20*lambda}`).

   | Cell | Copied from | Sizes (λ) |
   |---|---|---|
   | `inv` | `gates/nand2/nand2_tb.sp` (the wrapper form of the 4A inverter) | N 10, P 20 |
   | `nand2` | `gates/nand2/nand2_tb.sp` | N 20 + 20 series (a inner), P 20 ∥ 20 |
   | `nor2` | `gates/nor2/nor2_tb.sp` | N 10 ∥ 10, P 40 + 40 series (a inner) |
   | `aoi21` | `gates/aoi21/aoi21_tb.sp` | N a,b 20 series (a inner) ∥ c 10; P a∥b 40 at VDD, c 40 next to y |
   | `oai21` | `gates/oai21/oai21_tb.sp` | N a∥b 20 at GND, c 20 next to y; P a,b 40 series (a inner) ∥ c 20 |
   | `xnor2c` | `gates/xnor2/xnor2_tb.sp` | NAND2 (20/20) + OAI21 (as above) |
   | `xor2c` | `gates/xor2/xor2_tb.sp` | NOR2 (10/40) + AOI21 (as above) |
   | `tspc11` | `flipflop/tspc/tspc_func_tb.sp` | Step 4E E3 sizes |

2. **Textual check:** a script compares every device line of the library with the source file, after the literal size substitution, and must report 0 differences.
3. **Regression check:** each library cell is run once in a copy of its original FO1 stimulus. The worst delays must match the published value to 0.01 ps:
   - INV 27.36 / 31.31 ps;
   - NAND2 30.10 / 47.21 ps;
   - NOR2 46.68 / 44.07 ps;
   - AOI21 45.89 / 59.29 ps;
   - OAI21 46.21 / 60.13 ps;
   - XNOR2 83.29 / 75.46 ps;
   - XOR2 93.32 / 96.33 ps;
   - TSPC tCQ 56.93 / 105.95 ps.

   All of these are [Prev-Sim].

**One harmless difference, stated openly:** the Step 4E `tspc11` uses `nfet`/`pfet` wrappers without the `ldiff` terms. Steps 4B–4D use wrappers with `AD = AS = W·ldiff`, and `ldiff = 0` in Run 1. With `ldiff = 0` both give AD = AS = PD = PS = 0, so the two forms are electrically identical. I will use the Steps 4B–4D wrapper for every cell, with `ldiff = 0`. The regression check above proves the identity.

**No ideal gate, behavioural source or `B`-element is used anywhere in the circuit.** Ideal sources appear only as supplies, the clock and the primary data inputs.

### 4.2 Q2: are the polarities compatible? Yes; full net-by-net mapping

**Pin conventions of the existing cells (from the netlists):**
- `aoi21 a b c y` computes y = ¬(a·b + c). `oai21 a b c y` computes y = ¬((a + b)·c).
- So **Step 2's notation maps as follows:** Step 2 writes AOI21(A ; B, C) = ¬(A + B·C) and OAI21(A ; B, C) = ¬(A·(B + C)). Step 2's single input A goes on the **cell pin `c`**. Step 2's pair B, C goes on cell pins `a`, `b`.
- In every cell, `a` is the **inner** (faster) input of the series stack and `b` the outer.

**Pin-assignment rule proposed [Decision F2]:**
- Inside each pair, the signal I expect to arrive **later** goes on the inner pin `a` (AOI21/OAI21 reports §"pin assignment"; D3 for the sum gates).
- The single input is fixed by the logic function, so it cannot be moved.

| # | Net | Cell | Pin a (inner) | Pin b (outer) | Pin c | Output polarity | Rule check (Step 2 §2.1) | Why this pin order [Est] |
|---|---|---|---|---|---|---|---|---|
| 1 | ḡ_j, j=1..4 | nand2 | A[j−1] | B[j−1] | — | compl. | true in | D3: a on A, b on B |
| 2 | p̄_j, j=1..4 | oai21 | A[j−1] | B[j−1] | ḡ_j | compl. (= ¬(a⊕b)) | — (L0 pair, D2) | D3 |
| 3 | C̄in | inv | Cin_r | — | — | compl. | — | — |
| 5 | G1:0 = c1 | oai21 | p̄1 | C̄in | ḡ1 | true | compl. in ✔ | p̄ (XNOR, heavy load) later than C̄in (INV) |
| 6 | G2:1 | oai21 | p̄2 | ḡ1 | ḡ2 | true | ✔ | p̄ later than ḡ |
| 7 | P2:1 | nor2 | p̄2 | p̄1 | — | true | ✔ | symmetric; p̄2 has the larger load |
| 8 | G3:2 | oai21 | p̄3 | ḡ2 | ḡ3 | true | ✔ | as row 6 |
| 9 | P3:2 | nor2 | p̄3 | p̄2 | — | true | ✔ | symmetric |
| 10 | G4:3 | oai21 | p̄4 | ḡ3 | ḡ4 | true | ✔ | as row 6 |
| 11 | P4:3 | nor2 | p̄4 | p̄3 | — | true | ✔ | symmetric |
| 12 | Ḡ2:0 = c̄2 | aoi21 | P2:1 | Cin_r | G2:1 | compl. | true in ✔ | P2:1 (2 stages) later than Cin (register) |
| 13 | Ḡ3:0 = c̄3 | aoi21 | G1:0 | P3:2 | G3:2 | compl. | ✔ | both L1; G1:0 carries the handout Cin path |
| 14 | Ḡ4:1 | aoi21 | G2:1 | P4:3 | G4:3 | compl. | ✔ | both L1; the carry signal on the inner pin |
| 15 | P̄4:1 | nand2 | P4:3 | P2:1 | — | compl. | ✔ | symmetric |
| 16 | G4:0 = c4 | oai21 | P̄4:1 | C̄in | Ḡ4:1 | true | compl. in ✔ | P̄4:1 (3 stages) later than C̄in |
| s0 | s0 | xnor2c | Cin_r | p̄1 | — | true (¬(p̄1⊕Cin) = p1⊕Cin) | Step 2 §2.4 ✔ | D3 literally (carry on a). Note: here the carry is Cin, which probably arrives **earlier** than p̄1 [Est] |
| s1 | s1 | xnor2c | G1:0 | p̄2 | — | true | ✔ | D3 |
| s2 | s2 | xor2c | Ḡ2:0 | p̄3 | — | true (p̄3⊕c̄2 = p3⊕c2) | ✔ | D3 |
| s3 | s3 | xor2c | Ḡ3:0 | p̄4 | — | true | ✔ | D3 |

(Row numbers follow Step 2 §2.3. Row 4 of Step 2 is C̄in, shown here as row 3; Cin_r is the Cin register's Q.)

**Check before any timing run [Design]:** the functional test of Section 6.A applies all 512 input combinations. That proves the pin mapping, because a swapped single pin (`c` against `a`/`b`) changes the logic function.

### 4.3 Q3: what additional inverters are needed?

| Inverter | Needed? | Cell | Status |
|---|---|---|---|
| C̄in after the Cin register | **Yes** (Step 2 row 4; Step 4E note) | unit `inv` 10/20λ | characterised in 4A |
| Any other polarity inverter inside the core | **No.** Every connection in §4.2 satisfies the Step 2 rule, and all sums and c4 come out true. | — | — |
| A Q̄ inverter on any register | **No.** All 14 registers need true Q. | — | — |
| Handout load, 20λ/10λ, on each sum bit | **Yes**, as a load (it is not part of the adder) | unit `inv` on VDDL | Placement is [Decision F3] |
| FO1 on each output-register Q | Proposed, so that the output tCQ matches the Step 4E condition | unit `inv` on VDDL | [Decision F3] |

**No transistor-level implementation is missing.** Every cell in the hierarchy has an existing, characterised netlist. The only new things are wiring (the two block subcircuits) and the testbenches.

### 4.4 Q4: how the 14 registers connect [Design]

| Register | D | Q (port of `cla4_reg`, observable) | Q drives |
|---|---|---|---|
| R_A0..R_A3 | primary input A[k] (ideal PWL) | `qa0..qa3` | NAND2 ḡ pin a + L0 OAI21 pin a |
| R_B0..R_B3 | primary input B[k] | `qb0..qb3` | NAND2 ḡ pin b + L0 OAI21 pin b |
| R_CIN | primary input Cin | `qcin` (= "C0") | C̄in INV, AOI21 Ḡ2:0 pin b, s0 XNOR2 pin a |
| R_S0..R_S3 | core s0..s3 | `s0..s3` (registered sum) | FO1 INV |
| R_COUT | core c4 | `cout` | FO1 INV |

- All 14 CLK pins connect to the same ideal clock node. There is no clock buffer and no skew [Assump, ideal clock].
- The 9T node `qb9` of each register is brought out as a port so that it can be probed, but it drives nothing (Step 4E design note).

### 4.5 Node loads in the real circuit [Derived from cell gate widths]

Input pin widths (N + P gate width):
- INV 30λ; NAND2 40λ; NOR2 50λ;
- AOI21 a/b 60λ, c 50λ; OAI21 a/b 60λ, c 40λ;
- `xnor2c` pin 100λ (its NAND2 40 + its OAI21 60); `xor2c` pin 110λ (NOR2 50 + AOI21 60);
- `tspc11` D 50λ (MP1A 40 + MN1 10).

| Node | Drives | Load (λ of gate width) | Compared with what was characterised |
|---|---|---|---|
| A/B register Q | NAND2 40 + OAI21 60 | **100** | between FO1 (30) and the Step 4E "140λ" run (see the note below) |
| Cin register Q | INV 30 + AOI21 60 + XNOR2 100 | **190** | **heavier than any Step 4E case** |
| C̄in | 2 × OAI21 b pin | 120 | = 4 × INV = the 4A FO4 load |
| ḡ1, ḡ2, ḡ3 | OAI c 40 + OAI b 60 + L0 OAI c 40 | 140 | = Step 4D C4 (ḡ2) |
| ḡ4 | OAI c 40 + L0 OAI c 40 | 80 | = Step 4D C1 |
| p̄1 | OAI a 60 + NOR b 50 + XNOR b 100 | 210 | = Step 4D C2 |
| p̄2 | OAI a 60 + NOR a 50 + NOR b 50 + XNOR b 100 | 260 | = Step 4D C4 |
| p̄3 | OAI a 60 + NOR a 50 + NOR b 50 + XOR b 110 | 270 | new |
| p̄4 | OAI a 60 + NOR a 50 + XOR b 110 | 220 | new |
| G1:0 (c1) | AOI a 60 + XNOR a 100 | 160 | new |
| G2:1 | AOI c 50 + AOI a 60 | 110 | new |
| P2:1 | AOI a 60 + NAND b 40 | 100 | new |
| G3:2, G4:3 | AOI c | 50 | new |
| P3:2 | AOI b | 60 | new |
| P4:3 | AOI b 60 + NAND a 40 | 100 | new |
| c̄2, c̄3 | XOR a | 110 | new |
| Ḡ4:1 / P̄4:1 | OAI c / OAI a | 40 / 60 | new |
| s0..s3 (core) | TSPC D 50 + handout INV 30 | 80 | new |
| c4 (core) | TSPC D 50 (+ 30 if F3 adds a load) | 50 or 80 | new |

**Correction to the Step 4E "140λ" input-register load (stated openly).**
- Step 4E E4 took the A/B register load as "L0 NAND2 pin (40λ) + XNOR2 pin (100λ)" = 140λ. That is the load of an XNOR2 **with its own NAND2**.
- With the approved shared L0 pair (D2), the register drives the NAND2 pin (40λ) and only the OAI21 pin of the XNOR (60λ), which is **100λ** [Derived].
- So the Step 4E 140λ tCQ (95.30 / 145.87 ps [Prev-Sim]) is **pessimistic** for A/B, and **optimistic** for Cin (190λ).
- Step 4F does not need a corrected stand-alone number. The full-circuit simulation measures the real tCQ of every register with its real load (Section 7.1). The Step 4E files are not changed. This note is a correction for the report.

---

## 5. Required additional cells

**None.** Every gate exists and is characterised (§4.1, §4.3). The new items are:

1. `cells_4f.sp`: verbatim subcircuit copies with the identity and regression checks (§4.1).
2. `cla4_core.sp`: 146T wiring, exactly the table in §4.2.
3. `cla4_reg.sp`: 14 × `tspc11` + `cla4_core`, as in §4.4.
4. Testbench loads: unit inverters on VDDL (§4.3).

**Sizing [Decision F4]:** all approved sizes are kept, as in Step 4D D4 ("keep the sizes for the first run"). In particular:
- the unit output inverter of the Cin register drives 190λ;
- the unit C̄in inverter drives 120λ;
- the L0 pairs drive 210–270λ.

The results will show whether any of these needs upsizing. Any resize would be a separate, later decision.

---

## 6. Proposed testbenches and stimulus

**Common conditions [Design]:**
- VDD = 1.8 V, `.temp 27` (= TNOM), λ = 0.09 µm, L = 0.18 µm, `ldiff = 0`. There are no diffusion or wiring parasitics, so these are pre-layout results only.
- **Clock:** one ideal `PULSE` with 50 ps ramps (0–100 %), 50 % duty, rising 50 % crossings at T/2, 3T/2, … This is the Step 4E form generalised to period T: `PULSE(0 1.8 {T/2−trc/2} {trc} {trc} {T/2−trc} {T})`.
- **Data inputs:** ideal PWL with 50 ps edges. Each input changes at the falling clock edge, i.e. T/2 before the rising edge that captures it. That leaves the maximum setup margin and puts the change far from the hold window.
- **Supplies, all separate:** `VDD_IREG` (9 input registers), `VDD_CORE` (146T core including C̄in), `VDD_OREG` (5 output registers), `VDDL` (all load inverters), `VCLK` and the data sources.
- **Start-up:** no `.ic` (E6). Cycles 1–2 are discarded, because the register state is unknown until a valid value has passed through both registers.

### A. Functional verification (`cla4_func_tb.sp`)

**Stimulus [Decision F5]:**
- **All 512 combinations** of {A, B, Cin}, not just representative ones. This covers every carry-propagation pattern (including the four-bit ripple A ⊕ B = 1111 with Cin = 1) and every Cin-dependent case. It also proves the pin mapping (§4.2).
- One vector per cycle, at **T = 4 ns (250 MHz)**: the same clock as Step 4E, so the flip-flop works inside its characterised conditions. The total is 514 cycles ≈ 2.06 µs of simulated time.
- **Order:** a fixed pseudo-random permutation (seeded and documented), so that consecutive vectors differ in many bits. Counting order would mostly toggle the LSBs.

**Independent reference:**
- The generator script computes Sum and Cout with integer arithmetic (A + B + Cin) and writes the expected bits into the netlist as check data.
- As an extra cross-check, the same vector file is run through the existing `cla4_reg.v` with iverilog. That uses a read-only file and a new testbench in `04_spice/cla4/`.

**Pass/fail mechanism:**
- For the vector captured at edge k, each of the 5 output-register Qs is averaged over the window [edge k+1 + 0.70T, edge k+1 + 0.95T]. It must be > 1.62 V for an expected 1, or < 0.18 V for an expected 0.
- The same check is made on the 5 core outputs (the D pins of the output registers) just before edge k+1, so a wrong combinational result is told apart from a capture failure.
- Each check prints one line `CHK k bit expected measured pass`, and a summary `FUNC_PASS = n / 5120` per run (512 vectors × 5 outputs × 2 check points).
- **PASS only if every check passes.**
- The plots show annotated waveforms for a readable 16-vector excerpt, including the handout vector.

### B. Combinational propagation delay (`cla4_tpd_tb.sp`)

**Q6: test vectors to expose the worst carry path.** The Step 2 stage counts (§2.5) are equal (4 stages) for the handout Cin path and the a/b-launched paths, so all of them have to be simulated. The targeted transitions, each run in **both directions**, are:

| ID | Transition | What switches | Longest expected path (stages) | Outputs that change |
|---|---|---|---|---|
| **V1** (handout I.9) | A = 1111, B = 0000, Cin 0 → 1 (and 1 → 0) | only Cin | Cin → C̄in → G1:0 → Ḡ3:0 → s3 (4); Cin → Ḡ2:0 → s2 (2); Cin → C̄in → c4 (2) | S 1111 → 0000, C4 0 → 1 |
| **V2** | A = 1111, Cin = 0, B 0000 → 0001 | b0 (bit-0 generate turns on) | b0 → ḡ1 → G1:0 → Ḡ3:0 → s3 (4); b0 → ḡ1 → G2:1 → Ḡ4:1 → c4 (4) | S 1111 → 0000, C4 0 → 1 |
| **V3** | B = 0010, Cin = 0, A 1010 → 1110 | a2 (bit-2 propagate turns on with g2 = 1) | a2 → p̄3 → G3:2 → Ḡ3:0 → s3 (4); a2 → p̄3 → s2 (2) | S 1100 → 0000, C4 0 → 1 |
| **V4** | B = 0000, Cin = 1, A 0111 → 1111 | a3 (MSB propagate) | a3 → p̄4 → P4:3 → P̄4:1 → c4 (4); a3 → p̄4 → G4:3 → Ḡ4:1 → c4 (4) | S 1000 → 0000, C4 0 → 1 |
| **V5** | B = 0000, Cin = 1, A 1110 → 1111 | a0 (bit-0 propagate, all carries ripple) | a0 → p̄1 → G1:0 → Ḡ3:0 → s3 (4); a0 → p̄1 → P2:1 → P̄4:1 → c4 (4) | S 1111 → 0000, C4 0 → 1 |

- The "reverse" of each is the same pair of vectors applied the other way, giving 10 transitions in all.
- **Screening:** the exhaustive functional run (A) also gives 511 random transitions. For every cycle the waveform is written out (`wrdata`) and a Python script finds the last 50 % crossing of each core output after the launching edge. Any transition slower than the worst targeted one is added to the targeted list and re-measured with `.meas`. This screening is supplementary: it is not exhaustive over all 512 × 511 transitions, and the report will say so.

**Measurement points:**
- **Launch:** the 50 % crossing of the register Q that switches (`qcin` for V1, as the handout defines "C0"; `qb0`, `qa2`, `qa3`, `qa0` for V2–V5).
- **End:** the 50 % crossing of each changing core output (s0..s3, c4), at the D pins of the output registers. That node carries the real load: TSPC D + handout inverter.
- Every changing output is measured, both tpLH and tpHL. **t_pd,max = the largest of all of them.**
- Two values are reported separately:
  1. t_pd,max for the **handout vector V1** (I.9 as written);
  2. the **worst t_pd found over V1–V5 and the screening**.

  If (2) > (1), the report says so explicitly, because the handout's hint vector would then not be the true worst case.
- **Clock for these runs:** T = 4 ns, so every path settles well within the cycle and the measurement cannot be disturbed by the next edge.

### C. Register-to-register timing (`cla4_r2r_tb.sp`, `cla4_period_sweep.sp`)

Covered in Section 7.

### D. Hold-time check (`cla4_hold_tb.sp`)

Covered in Section 7.4.

### E. Power (`cla4_power_tb.sp`)

Covered in Section 8.

---

## 7. Timing measurement methodology

### 7.1 Q7: separating input-register clock-to-Q from combinational delay

Every register Q is an explicit port (§4.4), so each launch is split at a real node:

```
 CLK 50 %  ──tCQ,launch──►  register Q 50 %  ──tpd──►  core output (D of output reg) 50 %  ──(setup slack)──►  next CLK 50 %
```

- **tCQ,launch [Unknown]:** CLK 50 % → the Q 50 % of the register that switches, measured in the full circuit with its real load (100λ for A/B, 190λ for Cin).
- **tpd [Unknown]:** that Q 50 % → the core output 50 % (§6.B).
- **Cross-check:** CLK → core output measured directly must equal tCQ + tpd within the time step.
- **The output-register tCQ** (CLK → Sum/Cout Q, FO1) is also measured, so it can be compared with Step 4E (56.93 / 105.95 ps [Prev-Sim]).

### 7.2 The two clock-limit expressions, reported separately

| | Handout I.10 | Conventional (W&H eq. 10.1) |
|---|---|---|
| Expression | f_max = 1 / (t_pd,max + t_setup + t_hold) | T_c ≥ t_pcq + t_pd,max + t_setup |
| Inputs | t_pd,max [Unknown, Sim in 4F]; t_setup = 46 ps, t_hold = 22 ps [Res, Step 4E] | t_pcq = in-circuit worst tCQ of the launching register [Unknown]; t_pd,max; t_setup = 46 ps |
| Meaning | Adder delay plus the flip-flop's sampling aperture (setup + hold). It treats hold as if it consumed cycle time. | The real requirement: the launched data must arrive one setup time before the next edge. |
| Limitations | It **omits clock-to-Q**, which is a real part of every register-to-register path. It **adds t_hold**, which is a min-delay (race) constraint and does not limit the period (W&H eq. 10.7). Here t_pcq (≥ 106 ps [Prev-Sim]) > t_hold (22 ps), so this formula gives a **higher** f_max than the circuit can necessarily achieve. | It ignores clock skew and jitter (ideal clock here), and it uses setup/hold values from Step 4E measured with ideal 50 ps D edges and a 2 ns CLK-high phase (see the risk in §10). |

Both are reported, clearly labelled. The handout's expression is the one the handout requires; the conventional one is explained next to it.

**Planning estimate only [Est, low confidence]:**
- t_pd,max ≈ 450–600 ps. The basis: the realistic p̄ delay of 157–219 ps [Prev-Sim, 4D C2/C4], plus about three gate delays of 80–130 ps at these loads [Est].
- So the handout f_max ≈ 1.5–1.9 GHz [Est], and the conventional f_max ≈ 1.2–1.5 GHz [Est].
- These numbers are given only so that the period sweep range can be chosen. They will not appear as results.

### 7.3 Q8: the most reliable measurement of register-to-register timing

The most reliable method is an **operational period sweep** of the complete `cla4_reg`, because it includes everything that the formulas leave out:
- the real tCQ under real loads;
- the real slews at the output-register D pins (not the ideal 50 ps edges of the Step 4E setup sweep);
- the real CLK-high duration at that frequency.

**Method [Decision F6]:**
1. Stimulus: a sequence of the worst transitions from §6.B (V1–V5 in both directions, plus any slow screening transitions), each preceded by its starting vector, so every worst transition is launched once per sweep point.
2. For each period T, run a transient with that clock and check every captured output with the pass/fail rule of §6.A.
3. Sweep T coarsely (10 ps steps) from about 1.5 ns down to the first failure, then in 1 ps steps across the boundary (as in Step 4E).
4. Report **T_min [Res]** as last pass / first fail, with the resolution, and **f_op = 1/T_min**.
5. Compare: T_min against (t_pcq + t_pd + t_setup) [Derived] and against (t_pd + t_setup + t_hold) [Derived].
6. **Confirmation run:** simulate the full 512-vector sequence at the handout f_max and at f_op. Report PASS or FAIL for each. The handout asks for the f_max "at which your circuit operates reliably" (I.10), and I.6 asks for "the maximum clock speed for which your design operates correctly". If the handout-formula f_max fails in the circuit, the report says so and gives f_op as the frequency that is proven.

### 7.4 Hold-time check and the shortest path (D)

**Correction to Step 2 §2.5 / §4.3 and Step 4E §11 (stated openly).**
- Those documents named Cin → C̄in → c4 (2 stages) as the shortest path.
- The actual shortest path is **Cin_r → s0**: Cin drives pin a of the s0 XNOR2 directly. That is **1 compound gate**, whose direct (non-x) edges took 36.99–59 ps at FO1 [Prev-Sim, 4D].
- Other short paths: a0/b0 → p̄1 → s0 (2), Cin → Ḡ2:0 → s2 (2), Cin → C̄in → c4 (2).

**Hold constraint (W&H eq. 10.7):** t_cd ≥ t_hold − t_ccq = 22 − 57 = −35 ps [Derived from Step 4E, FO1, zero skew].
- So with an ideal, zero-skew clock, **hold cannot fail even for t_cd = 0** [Derived].
- The real Cin register has a 190λ load, so its t_ccq is larger than the FO1 57 ps. That only increases the margin.

**Is a physical contamination-delay measurement still needed?**
- For a PASS verdict with zero skew, no.
- **I still propose to measure it**, because it is cheap and it gives the real skew margin for the report and for later layout:
  1. **t_cd:** the minimum of Cin_r 50 % → s0 50 % (both edges, with p̄1 = 0 and 1), and of a0/b0 → s0 and Cin → c4. All are measured in the full circuit.
  2. **t_ccq:** the fastest in-circuit tCQ of the Cin and A0/B0 registers.
  3. **Hold margin** = t_ccq + t_cd − t_hold [Derived], i.e. the clock skew (capture later than launch) that the design tolerates.
  4. **A race test:** Cin toggles every cycle with A = B = 0, so s0 toggles every cycle on the shortest path. All captured s0 values must be correct over 20 cycles.

---

## 8. Power measurement methodology (E)

**Activity cases [Decision F7]:**

| Case | Stimulus | Purpose |
|---|---|---|
| **P1 (worst-case vector)** | A = 1111, B = 0000, Cin toggles every cycle (V1 up and down) | The handout's critical-path vector: every sum and C4 toggle each cycle |
| **P2 (random)** | 10 fixed pseudo-random vectors (seeded LFSR, listed in the report), repeated | "Average" activity. 10 cycles, matching the Part II(b) convention so Part II can reuse the same vectors |

**Frequencies:**
- At the reported f_max (handout I.11 requires P_avg "at f_max").
- At f_op, if it differs.
- At 250 MHz, as a reference that can be compared with Step 4E.

**Measurement interval:**
- An integer number of clock cycles: cycles 3–12 for P2 (10 cycles) and 10 cycles for P1, after the 2 discarded start-up cycles.
- P_avg = VDD · (1/T_meas) ∫ I_VDD dt, which is the handout formula, computed with `meas ... INTEG` and also `AVG`.

**Reported separately [Design]:**

| Component | Supply | In "DUT"? |
|---|---|---|
| Combinational core (146T, incl. C̄in) | `VDD_CORE` | yes |
| Input registers (9 × tspc11) | `VDD_IREG` | yes |
| Output registers (5 × tspc11) | `VDD_OREG` | yes |
| **DUT total = core + both registers** | sum | — |
| Handout sum loads + FO1 Q loads | `VDDL` | no, load only |
| Net power from the ideal clock source, −avg(v·i) | `VCLK` | no |
| Net power from the ideal data sources | `VA*, VB*, VCIN` | no |

**Not included, and stated in the report:**
- There is **no clock buffer or clock tree**: the 14 clock pins (14 × 100λ = 1400λ [Derived]) are driven by an ideal source.
- A real clock driver would add about C_clk·VDD²·f, which is **not measured** (the same limitation as Step 4E §8).

**Derived from P1 at f_max:**
- PDP = P_avg,DUT × t_pd,max (handout I.11);
- energy per operation = P_avg,DUT × T;
- EDP = P_avg × t_pd² (for later comparison with Part II).

All three are [Derived] from [Sim] values.

---

## 9. Expected outputs and report tables

Every cell below is **[Unknown]** until measured, except where a Step 4E value is quoted as [Res] or [Prev-Sim].

**T1. Library integrity:** cell / source file / textual diff (0 expected) / regression delay against the published [Prev-Sim] value.

**T2. Functional:** vectors / checks / failures / PASS, at 250 MHz and at the confirmation frequencies.

**T3. Register tCQ in circuit:**

| Register | Load (λ) | tCQ Q↑ | tCQ Q↓ | Step 4E reference [Prev-Sim] |
|---|---|---|---|---|
| A/B | 100 | [Unknown] | [Unknown] | FO1 56.93 / 105.95; 140λ 95.30 / 145.87 ps |
| Cin | 190 | [Unknown] | [Unknown] | no characterised case |
| Sum/Cout | FO1 | [Unknown] | [Unknown] | 56.93 / 105.95 ps |

**T4. Propagation delays:** vector × output × direction: tpd (from the register Q) and CLK → output. Rows V1–V5 and both directions. t_pd,max (V1) and t_pd,max (overall) are marked.

**T5. Clock limits:**

| Quantity | Value | Label |
|---|---|---|
| t_setup, t_hold | 46 ps, 22 ps | [Res, Step 4E] |
| t_pd,max (V1 / overall) | [Unknown] | [Sim] |
| t_pcq (in circuit) | [Unknown] | [Sim] |
| f_max, handout = 1/(t_pd,max + t_setup + t_hold) | [Unknown] | [Derived] |
| f_max, conventional = 1/(t_pcq + t_pd,max + t_setup) | [Unknown] | [Derived] |
| T_min from the period sweep | [Unknown] | [Res] |
| 512-vector PASS at each frequency | [Unknown] | [Sim] |

**T6. Hold:** t_cd per short path, t_ccq, margin, race test result.

**T7. Power:** case × frequency × {core, input registers, output registers, DUT total, loads, clock source, data sources}, plus PDP, energy per operation and EDP.

**Plots** (all titled "Bhargav 2025102032", with `set curplottitle` set **after** `run`, because ngspice-42 crashes otherwise):
- functional excerpt;
- the V1 waveform (Cin_r, C̄in, c1, c̄3, s0..s3, c4) with the 50 % markers;
- the worst a/b vector;
- the period-sweep pass/fail chart;
- the supply currents.

**Report:** `04_spice/cla4/cla4_report.md`, with the exact commands, the list of new files, and the md5 verification of the existing files.

---

## 10. Risks, assumptions and unresolved points

| # | Item | Effect | Handling |
|---|---|---|---|
| R1 | **TSPC setup/hold were characterised at 250 MHz with a 2 ns CLK-high phase**, and Step 4E found that the internal y margin depends on CLK-high time. At about 1.5 GHz [Est] CLK-high is only about 330 ps. | t_setup = 46 ps and t_hold = 22 ps may not hold at f_max. | The period sweep (§7.3) tests the real duty cycle. Optional [Decision F8]: rerun the Step 4E setup0/hold0 sweeps at the f_op period, in new files only. |
| R2 | Step 4E setup/hold used ideal 50 ps D edges. The core outputs will have slower edges [Est 100–250 ps]. | The effective setup time may differ. | Covered by the period sweep. |
| R3 | The Cin register's unit output inverter drives 190λ; C̄in drives 120λ. | Slow C0 edges lengthen the handout path. | Measured, not changed (F4). |
| R4 | The handout vector V1 may not be the worst case: the a/b paths go through the heavily loaded p̄ nodes (157–219 ps [Prev-Sim]). | t_pd,max(V1) < t_pd,max(overall) [Est]. | Both are reported (§6.B). |
| R5 | XOR/XNOR simultaneous-switching glitches (4D: down to 0.80 V at FO1, 1.36–1.47 V at real load [Prev-Sim]). | Glitch energy; no capture error expected, because the output registers sample after settling. | Visible in the P2 power numbers and the waveforms. |
| R6 | Pre-layout only: no diffusion, no wiring capacitance (`ldiff = 0`). | Delays and power are optimistic. Step 4D's diffusion estimate was +18 to +41 % [Est-diff]. | Labelled pre-layout. Post-layout comes from MAGIC extraction later (not this step). |
| R7 | Ideal clock: zero skew, zero jitter, no driver for 1400λ. | Optimistic timing and power. | Stated in the report. The hold margin (§7.4) quantifies the skew tolerance. |
| R8 | Start-up state unknown (no reset, no `.ic`). | The first 2 cycles are invalid. | They are discarded and the report says so. |
| R9 | Typical corner only, 27 °C, 1.8 V. | No PVT margin. | Stated. |
| R10 | Run time. The 512-vector run is about 2 µs of a 300-transistor circuit [Est: minutes in the container, ngspice-42]. | — | Run in the container, as in Steps 4A–4E. The commands are given for your WSL. |
| R11 | Placement of the handout 20λ/10λ load in a registered design (F3) is an interpretation. | It changes the sum-node load (50 vs 80λ). | Your decision. |
| A1 | The pin assignment of §4.2 is my estimate of the arrival order. | Small delay differences (inner against outer: 2–10 ps [Prev-Sim, 4C/4D]). | F2. It can be revisited after the delay data. |
| A2 | The Step 2 rule "D3: carry on the inner pin" puts Cin on the inner pin of s0, although Cin probably arrives before p̄1. | Probably a few ps on s0, which is not the critical output [Est]. | Kept as approved; noted. |

---

## 11. Decisions for you

| ID | Decision | My recommendation |
|---|---|---|
| **F1** | Folder and structure | New folder `04_spice/cla4/` with `lib/cells_4f.sp` (verbatim copies + textual and regression checks), `lib/cla4_core.sp`, `lib/cla4_reg.sp`, testbenches, `logs/`, `plots/`, `cla4_report.md`. |
| **F2** | Pin assignment | The table in §4.2: the later signal on the inner pin `a` of every pair; D3 for the sum gates. |
| **F3** | Load placement | (a) **Recommended:** one 20λ/10λ inverter on each **core sum output** (in parallel with the output-register D), where the handout's t_pd is measured; **and** an FO1 inverter on every output-register Q (as in Step 4E). Cout gets the same treatment as the sums, because in Part II it drives CLA1. (b) The 20λ/10λ inverter on the registered Q only. (c) Both places. |
| **F4** | Sizing | Keep every approved size for this run (no upsizing of the Cin register output, C̄in or L0). |
| **F5** | Functional coverage | All 512 input combinations, random order, at 250 MHz, plus the Verilog cross-check. |
| **F6** | f_max method | Report the handout f_max and the conventional one, **plus** an operational period sweep (10 ps then 1 ps) with the 512-vector confirmation run at the reported frequency. |
| **F7** | Power activity | P1 (the handout vector, Cin toggling) and P2 (10 seeded random vectors), at f_max, at f_op and at 250 MHz, with all supplies separate. |
| **F8** | Re-characterise TSPC setup/hold at the f_op period | **Not by default.** Run it only if the period sweep shows the CLK-high-phase effect matters, and then only in new files. |

---

## 12. Recommended execution order (after your approval)

1. **Library:** build `cells_4f.sp`, then run the textual diff and the regression runs (T1). **Stop if any value differs.**
2. **Core wiring check:** build `cla4_core.sp` and run a quick DC/transient sanity check of the bare core with ideal inputs, all 512 vectors, to check the function only (not timing).
3. **Full `cla4_reg`, functional at 250 MHz** (§6.A) and the Verilog cross-check (T2). **Stop if anything fails**, before any timing work.
4. **In-circuit register tCQ** (T3) and **propagation delays V1–V5** in both directions (T4), plus screening of the 511 random transitions.
5. **Hold:** short-path t_cd, t_ccq and the race test (T6).
6. **Clock limits:** the handout and conventional f_max (T5, [Derived]), then the period sweep, coarse then fine, then the 512-vector confirmation runs.
7. **Power** P1 and P2 at the chosen frequencies (T7), PDP and energy per operation.
8. **Plots, `cla4_report.md`, exact commands, new-file list**, then verification on your PC that no existing file (or either technology file) changed.

Then stop for your review. No MAGIC work and no post-layout claims are part of Step 4F.

**References:**
- [B1] N. Weste and D. Harris, *CMOS VLSI Design*, 4th ed.: §10.2.2–10.2.3 (eq. 10.1, 10.7), §10.4.2, §9.2.1.3, Fig. 11.59(b).
- [P18] J. Yuan and C. Svensson, "High-speed CMOS circuit technique," IEEE JSSC 24(1), 1989, Fig. 13(a).
- The project handout, Part I, items 6, 9, 10 and 11.
