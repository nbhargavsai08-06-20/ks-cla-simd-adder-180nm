# Step 5F: full registered 4-bit CLA layout, proposal

Bhargav Sai N, 2025102032. Written 8 Nov 2026. **Proposal only.** Nothing has been drawn, generated, extracted, simulated or installed, and no existing file was changed. This file is the only new file.

**Labels used**

| Label | Meaning |
|---|---|
| [Meas] | Read from an existing Magic, Netgen or CIF output file of an accepted cell |
| [Sim] | Existing ngspice result (Steps 4A–4F, 5C–5E) |
| [Geo] | Computed in this step from the accepted `.mag` files, which were only read (see §5.2) |
| [Derived] | Arithmetic on the values above |
| [Est] | Estimate. It is not a result, and the real value will come only from the drawn layout. |
| [Assump] | Assumption |
| [TechFile Lnnnn] | `SCN6M_DEEP.09.tech27`, line nnnn (only read) |
| [B1 §x] | Weste and Harris, *CMOS VLSI Design*, 4th ed. |

---

## 1. Summary

1. **The plan is a 5-row, bit-sliced floorplan of about 790 × 490 λ (71 × 44 µm, about 3,130 µm²)** [Est]:
   - input registers in two rows
   - the core in two rows
   - output registers with their handout loads in one row
   - horizontal pitch: a 150 λ bit slice; vertical pitch: the 94 λ row height of the accepted cells
2. **Everything in the core can be built from the accepted cells, with no new transistor-level cell.**
   - The 146-transistor core is 29 instances of accepted cells: 7 NAND2, 5 NOR2, 5 AOI21, 11 OAI21 and 1 INV.
   - XNOR2C and XOR2C are pairs of accepted cells joined by one wire.
   - The 5 handout loads are the accepted INV (exactly 20λ/10λ).
3. **One block cannot be built from the accepted layouts: the TSPC flip-flop.**
   - Step 4E approved TSPC11 as a *schematic*, but it has never been laid out, so there is no accepted TSPC layout.
   - It is 14 of the 39 blocks, and the handout (I.5) requires its layout.
   - I propose a separate TSPC layout step (proposal, then drawing and checks, as for the other cells) before the full CLA (decision L4).
4. **Polarities stay exactly as approved.** The netlist to be laid out is `04_spice/cla4/lib/cla4_reg.sp` + `cla4_core.sp` + `cells_4f.sp`, unchanged. No inverter is added or removed (§3).
5. **Post-layout performance [Est]:**
   - worst tpd about 590–735 ps (pre-layout 490.02 ps [Sim])
   - verified clock frequency about 1.0–1.26 GHz (pre-layout 1.515 GHz [Sim])
   - The longest wire, C̄in at about 64 µm, is on the handout-vector path, so that path may slow down more than the others.
6. **There are 12 decisions for you (L1–L12, §10).** Nothing will be drawn before you approve them.

## 2. Sources read (all read-only)

| Source | What I used |
|---|---|
| `Project_handout.pdf` | I.5 layout of each block; I.7 floorplan with horizontal/vertical pitches; I.8 full layout with extracted netlist and a schematic-vs-post-layout table; I.9 post-layout tpd,max (Cin 0→1, A = 1111, B = 0000); I.10 f_max; I.11 power and PDP; sum bits drive a 20λ/10λ inverter; Part II reuses two CLAs |
| `02_verilog/docs/step2_architecture_review.md` §2 | Polarity table (L0 compl. → L1 true → L2 compl. → L3 true), sum-gate choice |
| `04_spice/cla4/lib/cells_4f.sp`, `cla4_core.sp`, `cla4_reg.sp` | Exact netlist and pin order to lay out |
| `04_spice/cla4/step4f_proposal_rev1_F3.md`, `cla4_report.md` | Loads (F3), pre-layout timing, power, f_op, hold margin |
| `04_spice/flipflop/tspc/tspc_report.md` | TSPC11 topology and timing (tCQ 56.93 / 105.95 ps, setup 46 ps, hold 22 ps) |
| `05_magic/docs/step5a_layout_proposal.md`, `step5b_e0_results.md` | Approved D1–D10, rule table, open items E0-1…E0-6 |
| Accepted cells: `inv`, `nand2`, `nor2` and `aoi21` (run1_draw), `oai21` (run2_draw), with their reports | Cell sizes, pins, rails, extracted results |
| `SCN6M_DEEP.09.tech27` | Metal and via rules, capacitance terms (only read with `grep`/`sed`) |
| `TSMC_180nm.txt` | CJ, CJSW (only read) |

The accepted `.mag` md5s match the reports: inv ee2d7da1, nand2 ea01d6a6, nor2 389799cc, aoi21 6331cc81, oai21 436d1e6a [Meas].

## 3. What is laid out: blocks, polarities and interfaces

### 3.1 Block list (from `cla4_reg.sp` / `cla4_core.sp`, unchanged)

| Group | Instances | Built from accepted cells | Width each (λ) |
|---|---|---|---|
| Input registers | RA0–RA3, RB0–RB3, RCI (9 × tspc11) | **No: TSPC not laid out yet** | ≈ 96 [Est] |
| L0 | G1–G4 NAND2 (ḡ), P1–P4 OAI21 (p̄ = XNOR as OAI21(a, b; ḡ)) | yes | 32 / 42 [Meas] |
| C̄in | XCI INV | yes | 24 [Meas] |
| L1 | G10, G21, G32, G43 OAI21; P21, P32, P43 NOR2 | yes | 42 / 32 |
| L2 | G20, G30, G41 AOI21; P41 NAND2 | yes | 42 / 32 |
| L3 | G40 OAI21 (c4) | yes | 42 |
| Sums | XS0, XS1 = xnor2c (NAND2 + OAI21); XS2, XS3 = xor2c (NOR2 + AOI21) | yes, as 2-cell composites (§3.3) | 74 each |
| Output registers | RS0–RS3, RCO (5 × tspc11) | **No: TSPC** | ≈ 96 [Est] |
| Handout loads | 5 × INV 20λ/10λ on VDDL (4 handout, 1 Cout FO1 [Assump, F3]) | yes: the accepted INV is exactly 20λ/10λ | 24 |

**Totals** [Derived]:
- core: 7 NAND2 + 5 NOR2 + 5 AOI21 + 11 OAI21 + 1 INV = 29 cell instances = **146 T**
- registers: 14 × 11 = 154 T, so **300 T**
- loads: 10 T
- **The extracted netlist must contain 310 devices.**

### 3.2 Polarity and pin rules that the layout must keep

- **Every signal keeps the polarity in the Step 2 table:**
  - ḡ_j and p̄_j are complemented
  - G/P at L1 are true
  - c̄2, c̄3, Ḡ4:1 and P̄4:1 are complemented
  - c4 is true
  - s0–s3 are true, and so are the register Q outputs
- **No buffer, inverter or repeater is added on any net.** A long wire (C̄in, §6.3) stays a wire. The option of duplicating the C̄in inverter would change the netlist, so it is only offered as decision L9 and is not part of the plan.
- **Pin assignment is part of the approved design** (Steps 4B–4D measured inner and outer inputs separately):
  - Every instance connects exactly as `cla4_core.sp` lists, including which signal goes on pin a (inner, next to Y) and which on pin b.
  - For example, the late carry goes on pin a of every sum gate, and P̄4:1 goes on pin a of G40.
  - LVS alone cannot confirm this, so the independent per-instance check in §8.3 is required.
- **TSPC11** keeps the 4E transistor order:
  - MP1A (d) at VDD, MP1B (clk) next to x
  - MN2A (x) next to y, MN2B (clk) at GND
  - MN3A (clk) next to qb9, MN3B (y) at GND
  - output inverter MPO 20 / MNO 10
  - Q is the true output. qb9 is dynamic and drives nothing but the output inverter.

### 3.3 Composite sum blocks (XNOR2C, XOR2C)

`cells_4f.sp` defines xnor2c as NAND2(a, b) → x, then OAI21(a, b; c = x), and xor2c as NOR2 → z, then AOI21. Their sizes are exactly the accepted NAND2/OAI21 and NOR2/AOI21 [Derived: device-by-device against `cells_4f.sp`].

So each composite is laid out as **the two accepted cells abutted, plus a top-level wire x (or z) from the first cell's y to the second cell's c, plus the shared a and b inputs.** Neither cell changes.

These are new hierarchical blocks, so they get their own DRC, LVS and FO1 comparison against Step 4D, as handout I.5 asks for each block (§8.1). Their internal x/z node now carries real wiring (about 4 µm [Est]), which Step 4D did not model.

## 4. Floorplan (decision L1)

### 4.1 Recommended: option B, five rows, bit-sliced

```
 x (λ):  0    48        198        348        498        648     748
         |Cout|  bit 3   |  bit 2   |  bit 1   |  bit 0   |  Cin  |
 ═════════════════════════════════ GND ═══════════════════════════════  y 470
 R1  (VDDI, flipped)   RA3        RA2        RA1        RA0       RCI    input registers a, cin
 ───────────────────────────────── VDDI (shared) ─────────────────────  y 376
 R2  (VDDI)            RB3        RB2        RB1        RB0               input registers b
 ═════════════════════════════════ GND (shared) ══════════════════════  y 282
 R3  (VDDC, flipped)   G4 P4      G3 P3      G2 P2      G1 P1             L0 (NAND2 + OAI21)
                       G43 P43    G32 P32    G21 P21    G10 XCI           L1 (+ C̄in inverter)
 ───────────────────────────────── VDDC (shared) ─────────────────────  y 188
 R4  (VDDC)       G40  XS3 G41 P41 XS2 G30   XS1 G20    XS0               sums, L2, L3
 ═════════════════════════════════ GND (shared) ══════════════════════  y 94
 R5  (VDDO, flipped)  RCO|L  RS3|L  RS2|L  RS1|L  RS0|L                  output registers, each with its
 ───────── VDDO segments, with separate VDDL islands under each load ───  y 0    load INV (L) on VDDL
```

**Rows and rails:**
- Every row is 94 λ tall, the height of all five accepted cells [Meas]. Rows abut, and alternate rows are flipped vertically (a Magic instance transform; the cell files are not changed).
- **Every shared rail joins rows on the same supply:**
  - GND between R1/R2, R3/R4 and R4/R5
  - VDDI between R1 and R2
  - VDDC between R3 and R4
- So VDDI, VDDC, VDDO and VDDL stay separate nets, as in Step 4F (decision L2).

**Row contents** (cells only) [Derived from the placement script, §5.1]:

| Row | Content | Cell width used | Extent (λ) |
|---|---|---|---|
| R1 | RA3–RA0 + RCI | 5 × 96 = 480 | 0–746 |
| R2 | RB3–RB0 | 384 | 0–621 |
| R3 | 8 L0 cells, 7 L1 cells, XCI | 584 | 48–638 |
| R4 | 4 sums (8 cells), G20, G30, G41, P41, G40 | 496 | 3–572 |
| R5 | 5 TSPC + 5 INV islands (TSPC, 6 λ well gap, INV) | 600 | 0–726 |

**Bit slice, per column of 150 λ:**
- R3: NAND2 32 + OAI21 42 + OAI21 42 + NOR2 32 = **148 λ**. This sets the pitch.
- R4: sum 74 + up to 74 of L2/L3 cells. Bit 3: XS3 74 + G41 42 + P41 32 = 148.
- G40 sits in the narrow Cout column (48 λ), next to the Cout register.

**Size** [Est]:
- Cells span 748 × 470 λ.
- Add about 20 λ on each side (clock spine, power straps) and about 10 λ top and bottom (pin stubs).
- That gives **≈ 788 × 490 λ = 70.9 × 44.1 µm ≈ 3,130 µm²**.
- Cell area is 239,136 λ² = 1,937 µm² (core 822, registers about 1,023, loads 91), so utilisation is about 62 % [Derived from the estimates].

**Pitches (handout I.7)** [Est until drawn]:

| Pitch | Value | Source |
|---|---|---|
| Vertical (row) | **94 λ = 8.46 µm** | cell height [Meas] |
| Horizontal (bit slice) | **150 λ = 13.5 µm** | set by the L0+L1 cells of one bit [Derived] |
| Register pitch inside a row | ≈ 96 λ | TSPC width [Est] |
| Routing pitch | 8 λ for metal2 and metal3 | §5.3 [Derived] |

### 4.2 Alternative: option A, four rows

- All 9 input registers in one row (about 880 λ wide); L0+L1, L2+L3+sums and output registers in the other three.
- Same area within about 5 % [Est], but a long, thin shape (about 900 × 400 λ). The bit slice would no longer line up with the register pitch.
- I recommend B: shorter qa/qb drops, a clear bit-slice pitch for I.7, and a near-square block that Part II can place twice.

### 4.3 Hierarchy (decision L7)

| Cell | Contents | Why |
|---|---|---|
| `cla4_core` | R3 + R4 | **Part II reuses the core twice** (`simd_adder8_reg` registers the 8-bit inputs and outputs itself), so the core must be a standalone cell |
| `xnor2c_l`, `xor2c_l` | composites (§3.3) | checked once as blocks |
| `tspc11_l` | TSPC (after its own step) | |
| `cla4_reg` (top) | registers + core + loads + pins | handout I.8 |

## 5. Routing, pins and power

### 5.1 Wire-length estimate [Est]

A placement script (container scratch only, not a project file) places the cells as in §4.1. It uses the pin positions of the accepted cells [Meas], and for the TSPC d ≈ 10, clk ≈ 30, q ≈ 88 λ from its left edge [Est]. It then computes the half-perimeter wire length (HPWL) of all 43 nets.

- **Total HPWL = 8,203 λ = 738 µm.**
- Expect real routes 1.0–1.4 × HPWL [Assump], so about 740–1,030 µm.

| Net (Step 2 name) | Pins | HPWL | Gate load (λ) [F3/4F, Derived] | Why long |
|---|---|---|---|---|
| **cinb** (C̄in) | XCI → G10.b, G40.b | **710 λ = 63.9 µm** | 120 | Kogge-Stone feeds C̄in to L1 (bit 0) **and** L3 (bit 3): it crosses the whole adder |
| qcin (Cin Q) | RCI → XCI, G20.b, XS0.a | 587 λ = 52.8 µm | 190 | the register is in the Cin column; G20 is in bit 1 |
| g10 (c1) | G10 → G30.a, XS1.a | 410 λ = 36.9 µm | 160 | span of 2 bits |
| g21, p21 | → G20, G41 / P41 | 410 / 403 λ | 110 / 100 | span of 2 bits |
| qa0–qa3 | RA → G.a, P.a | 279 λ each | 100 | 2 rows down |
| pb1–pb4 | P → L1, sums | 215–261 λ | 210–270 | heaviest gate loads |
| c2b, c3b | G20/G30 → XS2/XS3 | 236 λ | 110 | |
| s0–s3, c4 | → output-register D | 124–138 λ | 50 | |
| x0–x3 (in the sums) | composite internal | 46 λ | 40–50 | |
| qs/qco → load | TSPC Q → INV | 22 λ | 30 | |

**Lateral (Kogge-Stone) spans:** at most 2 bit slices, except C̄in at 4. For n = 4 the Kogge-Stone wiring cost is small, as Step 1 expected [B1 §11.2.2.8: Kogge-Stone trades wiring tracks for logic levels].

### 5.2 Pin access on the accepted cells [Geo]

A via from metal1 to metal2 is 5 × 5 λ (m2c width 5 [TechFile L12985–12986]). Several cell pins are smaller: the INV, NAND2 and NOR2 outputs are 4 × 4, and the AOI/OAI output is a 3 λ wide vertical. So I checked, on the accepted `.mag` files (only read), where a 5 × 5 via plus its metal1 patch can sit on each pin. The rules for a legal position:
- inside the cell
- ≥ 3 λ from every other-net metal1 [L13409]
- no 1–2 λ same-net notch (the OAI21 run1 lesson)

| Cell | Pin: legal via positions, nearest one | Non-rail m1 from the left / right cell edge |
|---|---|---|
| INV | in: 42, (5,34)–(10,39); out: 253, (14,27)–(19,32) | 4 / 6 λ |
| NAND2 | a: 14; b: 14; y: 172, **(13,26)–(18,31)**, below the label, because a via on the label would be 2 λ from pad a | 4 / 4 λ |
| NOR2 | a: 42; b: 42; y: 342, (13,25)–(18,30) | 4 / 4 λ |
| AOI21 | a: 12; b: 24; c: **8**; y: 346, (35,30)–(40,35) | 6 / 4 λ |
| OAI21 | a: **6**; b: 12; c: **4**; y: 444, (35,40)–(40,45) | 6 / 4 λ |

**Findings:**
- **Every pin of every accepted cell can take a via, so no cell needs changing.**
- OAI21 c (4 positions) and a (6) are tight. The router must use exactly the listed positions.
- All non-rail metal1 is ≥ 4 λ from the cell edges, and the wells run the full cell width [Meas]. Abutting any two cells should therefore be DRC-clean. This is still an expectation, which the abutment test in §8.1 checks.
- The input pads (5 or 7 λ wide) sit at a 9 λ pitch. Three vias side by side leave 4 λ of metal2 between them, which is exactly the metal2 spacing [L13436]. This was the purpose of the 5 × 6 pads chosen in Step 5E.

### 5.3 Layers and tracks (decision L6)

| Layer | Use | Pitch [Derived] |
|---|---|---|
| metal1 | inside cells only, plus the via patches at the pins and short rail joins | n/a |
| metal2 | vertical: pin drops, row-to-row nets, power straps at both block edges | 8 λ = (5 + 3)/2 + 4 [L12986, L13010, L13436] |
| metal3 | horizontal: lateral Kogge-Stone nets, clock trunks | 8 λ (m3c 5, m3 3/4 [L13016, L13025, L13469]) |
| metal4 | spare (clock spine if metal2/metal3 get crowded) | |

**Congestion** [Est]:
- At most **10 nets** cross any vertical cut through the logic band (R3 + R4).
- That band has 188 / 8 = 23 metal3 tracks, so it is about 43 % full.
- Each bit slice has 150 / 8 = 18 metal2 tracks.
- Even the busiest slice (bit 3, 28 pins in R3 + R4) fits, because vertical tracks can be reused above and below each pin.
- **No congestion problem is expected.** The pin vias, not the tracks, are the tight constraint (§5.2).

### 5.4 Pins (decision L11)

| Signal | Position | Layer |
|---|---|---|
| a3–a0, b3–b0, cin | top edge, above their columns | metal2 |
| q3–q0 (Sum Q), qc (Cout Q) | bottom edge (they also drive the on-block loads) | metal2 |
| clk | left edge | metal3 |
| GND, VDDI, VDDC, VDDO, VDDL | metal2 straps on the left and right edges | metal2 |

For Part II, the `cla4_core` cell keeps its ports on its edges. Cin enters on the right and c4 leaves on the left, so the two cores and the gating cell can sit in a line.

### 5.5 Clock (decision L8)

**Route:**
- one metal3 trunk over the R1/R2 boundary (9 clock pins)
- one metal3 trunk in R5 (5 pins)
- joined by a vertical spine on the left edge
- width 6 λ

**Estimates** [Est]:
- length ≈ 2,300 λ ≈ 207 µm
- wire capacitance 25–42 fF on top of 1,400 λ × 0.150 fF/λ ≈ 210 fF of clock gates (+12–20 %)
- R ≈ 0.08 Ω/□ × 383 □ ≈ 31 Ω [TechFile resist metal3 80 mΩ/□]
- Elmore skew ≲ 4 ps. The pre-layout hold margin is 120.6 ps [Sim], so hold stays safe. Post-layout hold is still checked (§8.4).

**No clock buffer.** There is no clock buffer cell, and adding one would change the design. So, as in Step 4F, the ideal clock source drives the clk pin, and the clock net's own wiring is extracted.

### 5.6 Power [Est]

**Rails:**
- metal1, 8 λ per cell. Shared rails are 16 λ (two 8 λ rails side by side).
- Same-net rails are joined by metal2 straps at both block edges.
- Example: the VDDC rail is 750 λ long and 16 λ wide, so 3.75 Ω end to end, and about 0.94 Ω at mid-span with both ends strapped.
- At a few mA of switching peak that is ≲ 10 mV. RC extraction of the full block will check this (§8.2).

**VDDL islands (R5):**
- Each load INV sits on its own VDDL rail segment, with a ≥ 6 λ n-well gap to the neighbouring TSPC.
- Otherwise the touching n-wells would short VDDO to VDDL in extraction.
- The deck has only the same-potential well spacing (6 λ [L13091]) and no different-potential rule. I use 6 λ as a minimum and treat this as an uncertainty (§9).
- GND is continuous.

## 6. Post-layout parasitics and critical paths (all [Est] unless marked)

### 6.1 What the accepted cells measured

| Cell | Worst tp pre → post, FO1 | Increase | Junction share | Output wiring |
|---|---|---|---|---|
| INV | 29.34 → 36.55 ps | +24.6 % | 82 % | n/a |
| NAND2 | 47.21 → 60.92 ps | +29.0 % | 84 % | 0.910 fF |
| NOR2 | 46.68 → 62.97 ps | +34.9 % | 89 % | 0.812 fF |
| AOI21 | 59.29 → 82.27 ps | +38.8 % | 88 % | 1.054 fF |
| OAI21 | 60.13 → 83.30 ps | +38.5 % | 87 % | 0.951 fF |

All values [Sim]/[Meas] from the cell reports.

**Inside a cell, most of the slowdown comes from the junctions.** At FO1 the load is only 30 λ (≈ 4.5 fF). In the CLA most nodes carry 100–270 λ (15–41 fF), so the same junctions are a smaller fraction there. Inter-cell wiring is new, and the cell runs did not include it.

### 6.2 Inter-cell wire capacitance [Est]

**Basis:**
- Gate capacitance 1.67 fF/µm for TSMC 180 nm [B1 Table 8.5, Cg (delay)], which is **0.150 fF per λ of gate width** [Derived].
- Wire: **0.12–0.20 fF/µm**.
  - 0.20 fF/µm is the W&H figure for tight-pitch metal [B1 §6.2.2].
  - 0.12 fF/µm is my reading of the tech file's metal2 area + perimeter terms for a 3 λ wire with no neighbours [TechFile L14040 and the metal2 `perimc` line].
- Route length = HPWL × 1.0–1.4 [Assump].

**Result:** total inter-cell wiring is about **89–207 fF** over 43 nets.

| Node | Gate load (fF) | Wire (fF) | Wire / gate |
|---|---|---|---|
| **C̄in** | 18.0 | 7.7–17.9 | **+42 to +99 %** |
| Cin Q | 28.6 | 6.3–14.8 | +22 to +52 % |
| p21 / g21 | 15.0 / 16.5 | 4.3–10.3 | +27 to +67 % |
| g10 (c1) | 24.0 | 4.4–10.3 | +18 to +43 % |
| qa_k | 15.0 | 3.0–7.0 | +20 to +47 % |
| c̄2, c̄3 | 16.5 | 2.5–5.9 | +15 to +36 % |
| p̄1–p̄4 | 31.6–40.6 | 2.3–6.6 | +7 to +17 % |
| ḡ1–ḡ3 | 21.0 | 1.8–4.2 | +9 to +20 % |

**Output junction of each driving cell** [Derived, zero-bias upper bound, from the model's CJ/CJSW and the extracted AS/PS]:

| Cell output | Junction (zero bias) |
|---|---|
| INV out | 3.0 fF |
| AOI21 y | 5.8 fF |
| OAI21 y | 5.9 fF |

At the switching bias it is about 0.6–0.7 of this. Each output also has about 1 fF of in-cell wiring [Meas].

### 6.3 Effect on the critical paths [Est]

| Path | Nodes | Wire effect |
|---|---|---|
| **Handout vector V1** (I.9): Cin Q → XCI → C̄in → G10 → c1 → G30 → c̄3 → XS3 → s3 | Cin Q, C̄in, c1, c̄3 | **Has the worst wires.** Pre-layout 422.56 ps [Sim]. |
| **Worst transition found in 4F** (b2 launch): qb2 → G3/P3 → ḡ3/p̄3 → G32 → g32 → G30 → c̄3 → XS3 → s3 | p̄3, ḡ3, g32, c̄3 | Lighter wire effect (mostly heavy p̄ nodes). Pre-layout 490.02 ps [Sim]. |

**Consequence:** after layout the handout vector may close much of its 67.5 ps gap to the worst path. **The worst vector must be searched again on the extracted netlist (§8.4) rather than assumed.**

**Estimated ranges** [Est]:
- **Low end (× 1.20):** about +10–12 % from junctions diluted by the heavy loads, plus about +10 % from wiring at the low bracket.
- **High end (× 1.50):** the FO1 cell increase (+39 %) applied to every gate, plus wiring at the high bracket.

| Quantity | Pre-layout [Sim] | Post-layout [Est] |
|---|---|---|
| tpd,max (overall worst) | 490.02 ps | **≈ 590–735 ps** |
| tpd, handout vector V1 | 422.56 ps | ≈ 510–650 ps |
| Verified clock (512 vectors) | 660 ps → 1.515 GHz | ≈ 790–990 ps → **≈ 1.0–1.26 GHz** |
| Pavg P1 at 250 MHz (DUT) | 347.5 µW | ≈ 420–490 µW (+20–40 %) |
| TSPC tCQ (FO1) | 56.93 / 105.95 ps | +25–40 % (by analogy with the cells; to be measured on the drawn TSPC) |

These are planning numbers only. Every reported number will come from the extracted netlist.

## 7. What cannot be built from the accepted library, and other gaps

| # | Item | Status | Proposed handling |
|---|---|---|---|
| 1 | **TSPC11 layout** | **Not laid out. The only true gap.** | New step 5F-T (decision L4): stick diagram and plan → your approval → draw → the same DRC/LVS/inner-order/junction checks → FO1 tCQ plus setup/hold sweeps on the extracted cell. Recommended form: a new 9-transistor cell plus the accepted INV abutted as the output stage (MPO 20 / MNO 10 = INV 20/10 [Derived]). The 9T part keeps the §3.2 stack order. Estimated width 96 λ (85–110) [Est]: 5 gate columns. |
| 2 | XNOR2C / XOR2C layout | Buildable from accepted cells as composites | Block-level DRC, LVS and FO1 vs Step 4D (§8.1) |
| 3 | Load inverters on VDDL | Accepted INV is the exact size | Separate VDDL rail islands with an n-well gap (§5.6) |
| 4 | Clock buffer / clock tree | None in the library; none in Step 4F | Keep the ideal source at the pin (L8) |
| 5 | Pin access | All 16 cell pins have legal via positions [Geo] | Use the computed positions; a script checks them |
| 6 | Multiple supplies | Rails would short them if shared wrongly | Row order of §4.1; supply-separation check (§8.3) |
| 7 | Part II carry-gating cell | Not part of Part I | Later step; the core cell is reusable (L7) |

**No connection in the netlist is impossible with the accepted cells.** Every pin, net and polarity in `cla4_core.sp` maps onto an existing cell pin.

## 8. Verification plan

The flow follows the accepted cell steps. Every runner writes only into a new run folder, takes md5 manifests of the whole project before and after, and reads both technology files in place.

### 8.1 Before the full CLA (cheap and decisive)

1. **TSPC step (5F-T):** its own proposal and checks, as for the other cells.
2. **Abutment test:** a scratch array of every ordered pair of the 6 cells (INV, NAND2, NOR2, AOI21, OAI21, TSPC), in both orientations. Requirements:
   - Magic DRC = 0
   - a deliberate self-test error is found
3. **Composite blocks** XNOR2C and XOR2C:
   - DRC 0
   - Netgen against `cells_4f.sp` xnor2c/xor2c
   - inner-order checks
   - FO1 with the Step 4D testbenches, cases a/c/d/e as in 5C–5E
4. **Plan checks:** the floorplan and routing are written as a plan table, like the cell plans, and checked by script before Magic:
   - via positions from §5.2
   - metal2/metal3 spacing
   - notch scan, including metal2/metal3
   - net connectivity against the netlist

### 8.2 Physical verification of `cla4_core` and `cla4_reg`

| Check | Pass condition |
|---|---|
| DRC (self-test first) | 0 errors on each hierarchical cell and on the flattened top |
| Plan comparison | painted geometry = plan table |
| CIF cut check | generated cuts = plan |
| Extraction | C-only (`cthresh 0`), plus RC with `extresist` on `cla4_reg` (D7) |
| Netgen LVS vs the reference built from `cla4_reg.sp` + `cla4_core.sp` + `cells_4f.sp` + 5 VDDL loads | "Circuits match uniquely"; 310 devices. The composites and the TSPC are flattened on both sides. |

### 8.3 Independent netlist checks (Netgen cannot see these)

1. **Per-instance pin order:** for every one of the 29 + 14 instances, the terminal set of each series device matches §3.2, for example "G40: pfet on p̄4:1 next to c4". This extends `compare_gate3.py` to the whole netlist.
2. **Bulks:** every nfet bulk is gnd. Every pfet bulk is the correct supply of its row (VDDI, VDDC, VDDO or VDDL). There is no `.global Vdd` substitution (E0-1).
3. **Supply separation:** VDDI, VDDC, VDDO, VDDL and GND are 5 distinct nets, with no device or well shorting them.
4. **Junction sums:** the per-node AS/AD/PS/PD sums equal the sums of the accepted-cell values.
5. **Capacitance tables:** per-net totals from the `.ext` file (aF), against the netlist (0.01 fF rounding, E0-2), and against the §6.2 estimates.
6. **Device count:** 310. Port order a0…a3 b0…b3 cin clk q0…q3 qc plus supplies, matching `cla4_reg.sp`.

### 8.4 Simulation, all in WSL ngspice-45.2 (E0-4)

The pre-layout case is rerun in the same ngspice. Step 4F ran in ngspice-42. The cell steps reproduced their Step 4 logs exactly in 45.2, but this must be shown again for the CLA.

**Cases:**

| Case | Netlist |
|---|---|
| a | pre-layout |
| c | devices only |
| d | C-extracted (the reported post-layout result) |
| e | wiring × 1.2 / × 0.8 |
| f | RC |

**Measurements:**
1. Functional: all 512 vectors, at 250 MHz and at the new f_op. Same chunks and checks as 4F.
2. tpd: handout V1 (I.9) in both directions, V2–V5. **Re-screen all 511 random transitions on the extracted netlist**, then re-measure the 8 slowest at 1 ps. The worst vector is not assumed to stay the same (§6.3).
3. Static-hazard (glitch) screen. It limited f_op before layout.
4. Hold race test, with the real clock wiring (skew from case f).
5. TSPC setup/hold: E5 sweeps on the extracted TSPC (from step 5F-T), then **handout f_max (I.10)** recomputed with post-layout tpd, setup and hold. The conventional limit and the 512-vector period sweep (f_op) are reported separately, as in 4F §7.
6. Power P1/P2 at 250 MHz and at the post-layout f_op. PDP and EDP (I.11).
7. **Schematic vs post-layout table (I.8)** for every quantity above.

## 9. Risks and unresolved assumptions

| # | Risk | Effect | Handling |
|---|---|---|---|
| R1 | **t11b / T64H mismatch:** extraction caps come from fabrication run t11b, the model from T64H | **Unknown size, not assumed negligible.** For the cells, wiring ±20 % moved delay ±0.7 %. In the CLA the wiring share is larger (§6.2), so the sensitivity will be larger. | Case e on the full CLA; report the sensitivity for every headline number |
| R2 | **E0-6 (open):** Magic PS/PD include the gate-facing edge (40–87 % of the cell perimeters) | Junctions may be over-counted. In the cells junctions were 82–89 % of the slowdown. | Check against the BSIM3v3.2 manual before final numbers; until then post-layout numbers carry this [Assump] |
| R3 | **TSPC has no layout** | Blocks the full CLA; dynamic nodes x, y, qb9 are sensitive to clock coupling and charge sharing | Separate step 5F-T; post-layout setup/hold sweeps |
| R4 | Different-potential well spacing is not in the deck | VDDO/VDDL n-wells might be too close for a real process | ≥ 6 λ gap, plus an extraction check that the nets stay separate |
| R5 | Long C̄in wire (64 µm) | The handout path slows most | Reported; duplicating the inverter is offered only as L9 |
| R6 | Simulation runtime and "timestep too small" (4F aborted twice) | Longer post-layout runs, more so with RC | Same chunking; RC runs only on the timing vectors |
| R7 | Ideal clock | No driver power or edge degradation | Stated, as in 4F; clock wiring itself is extracted |
| R8 | Magic writing into accepted cells while saving the top cell | Would break the read-only rule | Decision L12: the top cell uses md5-identical copies in a new library folder, never the accepted files; manifests prove it |
| R9 | Cout load is an FO1 assumption | Cout tCQ only | Kept as in F3 |
| R10 | Schedule: mid-eval 14–16 Nov, report 1 Dec | Full CLA plus all sims is several days of runs | Order in §11 |
| R11 | The estimates in §4–§6 | May be off | Only drawn and extracted values are reported |

## 10. Decisions for you

| # | Decision | Options | Recommended |
|---|---|---|---|
| L1 | Floorplan | **B: 5 rows, bit slice 150 λ** / A: 4 rows, long | B |
| L2 | Supplies | **Keep VDDI/VDDC/VDDO/VDDL separate (as 4F)** / one VDD | Separate: the power breakdown stays comparable with 4F |
| L3 | Load inverters | **Next to each output register, on VDDL islands** / grouped at the row end | Islands (short Q → load wire, as in 4F) |
| L4 | TSPC layout | **Separate step 5F-T first: new 9T cell + accepted INV as output stage** / one new 11T cell | 9T + INV (reuses a verified cell for the output stage) |
| L5 | Sum gates | **Composites of accepted cells** / new merged XNOR/XOR cells | Composites |
| L6 | Layers | **m1 cells, m2 vertical, m3 horizontal, m4 spare** | as listed |
| L7 | Hierarchy | **`cla4_core` as its own cell** (Part II reuse) | yes |
| L8 | Clock | **Ideal source at the pin, no buffer; wiring extracted** / add a buffer (new cell, design change) | Ideal (as 4F) |
| L9 | C̄in long wire | **Keep the netlist** / duplicate XCI near G40 (netlist change; 4F would need rerunning) | Keep |
| L10 | Parasitics | **C everywhere; RC on `cla4_reg` (D7)** | as D7 |
| L11 | Pins | **Inputs top, outputs bottom, clk left, supplies on side straps** | as listed |
| L12 | Accepted cells in the hierarchy | **md5-identical copies in a new `05_magic/cla4/lib/` folder, verified before and after** / reference the run folders directly | Copies (Magic can never write into the accepted files) |

## 11. Proposed order after approval

1. **5F-T TSPC:** stick diagram and plan → approval → draw and verify (FO1 tCQ, setup/hold).
2. **Composites** XNOR2C/XOR2C, plus the abutment test.
3. **Plan table** for `cla4_core` (placement + routes), checked by script, then **your review**.
4. Draw `cla4_core` by Tcl script → DRC, LVS, independent checks → core-level simulation.
5. `cla4_reg` top → DRC, LVS, independent checks → full simulation set (§8.4) → report with the I.7–I.11 tables.

**Mid-evaluation (14–16 Nov):** steps 1–3 at least (all cells done, floorplan with pitches). Steps 4–5 follow.

## 12. File safety

- This document is the only new file: `05_magic/docs/step5f_cla4_layout_proposal.md`.
- No README was changed. No technology or model file was copied or changed (they were only read, with grep and sed). No geometry was drawn and no tool was run on the project.
- The floorplan and pin-access numbers came from short scripts in my container scratch folder. They read copies of the accepted `.mag` files, and nothing was written to the project.
- A before/after md5 manifest of the whole project confirms that the only change is this file.
