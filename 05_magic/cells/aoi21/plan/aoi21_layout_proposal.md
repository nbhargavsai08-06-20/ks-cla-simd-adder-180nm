# Step 5E: AOI21 layout proposal (for review; nothing drawn)

**Bhargav Sai N, 2025102032.** This is a plan only.
- Nothing has been drawn in Magic. The accepted INV, NAND2 and NOR2 cells and every existing file are untouched.
- The plan checks below are **not** a DRC result. Only Magic's DRC log on the drawn cell counts.

**Labels:** [Rule Lnnnn] = value from `SCN6M_DEEP.09.tech27` at line nnnn; [Design] = a choice proposed here; [Derived] = arithmetic on the plan; [Plan check] = result of the script check; [Sim] = existing simulation result; [Est] = estimate; [Assump] = assumption. 1 λ = 0.09 µm.

Files (this folder, all new):

| File | Contents |
|---|---|
| `make_aoi21_plan.py` | Rectangle table, labels, and calls to the shared checker. Run `python3 -B make_aoi21_plan.py`. |
| `aoi21_plan_checks.txt` | Output: **64 rule checks, 0 FAIL**, 40 cuts, 6/6 devices vs `cells_4f.sp`, node areas/perimeters |
| `aoi21_plan_dimensioned.png` | To-scale plan, every rectangle numbered, generated cuts drawn |
| `aoi21_stick.png` | Stick diagram (W&H colours) on the plan's centre lines |

The shared checker `05_magic/cells/plan_tools/` (validated on the INV, used for NAND2/NOR2) is reused **unchanged**. It prints "Step 5D" in its titles, so this script relabels its own outputs to "Step 5E" at run time without editing `plan_tools`.

## 1. Audit of the characterised AOI21 (Step 4C, read-only sources)

| Item | Value | Source |
|---|---|---|
| Function | Y = ¬(A·B + C) | 4C report |
| Pull-down | (A series B) parallel C. A next to Y (inner), B next to GND (outer) | `cells_4f.sp` L44–53 (md5 a1c8b783…) = `04_spice/gates/aoi21/aoi21_tb.sp` (md5 807e8d33…) |
| nMOS | XNA y a n1 W 20 λ; XNB n1 b gnd W 20 λ; XNC y c gnd W 10 λ | same |
| Pull-up | (A parallel B) at VDD, series C next to Y (W&H Fig 9.4) | same |
| pMOS | XPA p1 a vdd W 40 λ; XPB p1 b vdd W 40 λ; XPC y c p1 W 40 λ | same |
| L | 2 λ = 0.18 µm (all) | same |
| Port order | **a b c y vdd gnd** | `.subckt aoi21 a b c y vdd gnd` |
| Internal nets | n1 (nMOS series node), p1 (pMOS node between A‖B and C) | same |
| Transistors | 6 | |
| Pre-layout FO1 (Run 1, ldiff 0) | worst tpHL **45.89 ps** (e12, B↑ with A=1, C=0); worst tpLH **59.29 ps** (e15, B↓ with A=1, C=0); Pavg **18.69 µW** | [Sim] `aoi21/logs/aoi21_tb.log`, ngspice-42 |
| Pre-layout Run 2 (W&H ldiff 5 λ estimate) | worst tpHL 69.13 ps / tpLH 87.12 ps | [Sim] same log, estimate only |
| Truth table | 8/8 PASS | [Sim] |

The worst edges are both on **B** (the outer series input), as in NAND2. The layout keeps A inner and B outer exactly as simulated.

## 2. Layout topology [Design]

### 2.1 Row template (unchanged from INV/NAND2/NOR2)
- H = 94 λ. GND rail m1 y 0–8, VDD rail m1 y 86–94. p-well y 0–37, n-well y 37–94, both full cell width.
- nMOS zone starts at y 11, pMOS zone y 43–83 (Wp max 40). n-to-p diffusion gap 12 λ [Rule L13117].
- p-substrate tie psc 4 × 4 at (6,3); n-well tie nsc 4 × 4 at (6,87), both inside the rails. Rows mirror GND-to-GND.
- Explicit bulks: the nMOS bulk is the p-well tied to `gnd`, the pMOS bulk the n-well tied to `vdd` (E0 variant C, as for the accepted cells).
- Input pins at **y 34–40**, the same height as the INV `in` and the NAND2/NOR2 pins.

### 2.2 Gate order and diffusion order (Euler paths)
Straight vertical gates in the order **B | A | C** (left to right), one diffusion strip per type:

| x (λ) | 6–10 | 11–13 | 13–19 | 19–21 | 21–27 | 27–29 | 29–34 |
|---|---|---|---|---|---|---|---|
| nMOS | ndc **gnd** | gate B | **n1** (no contact, 6 λ) | gate A | ndc **y** (shared) | gate C (W 10) | ndc **gnd** |
| pMOS | pdc **p1** | gate B | pdc **vdd** | gate A | pdc **p1** | gate C | pdc **y** |

- **nMOS path gnd–B–n1–A–y–C–gnd:** A and C share the single output region. The output gets one n-junction (110 λ²) instead of two.
- **pMOS path p1–B–vdd–A–p1–C–y:** the parallel pair shares one vdd contact. p1 appears at both ends of the pair and is joined by a metal1 strap. y is a single end region next to C.
- **Rejected alternatives:**
  - Order A | B | C: the nMOS path becomes y–A–n1–B–gnd–C–y. That puts y at both ends, so it has two output regions plus a strap, which means more output capacitance.
  - Order C | A | B: this is the mirror image of B | A | C with no gain.
  - Separate (broken) diffusions: these need extra width and add an extra end region on y.
- **W 10 nMOS C:** the ndiff is stepped (rect #4, y 11–21). Gate C then sees exactly W = 10 and stays clear of the W 20 strip above y 21. The overlap of #3 and #4 at x 21–26 is the shared y region.

### 2.3 Inputs (via-ready pins)
- Each input is a 4 × 4 poly contact **on its own gate** (no separate poly stub) inside a **5 × 6 metal1 pin pad**:
  - B pad x 9–14, A pad x 18–23, C pad x 27–32, all at y 34–40.
  - The pc tiles are B (10–14), A (18–22) and C (27–31). C sits flush with the left edge of its gate with a 2 λ poly pad to the right.
- **Why 5 wide, not 7 as in NAND2:**
  - Three gates at an 8 λ pitch leave no room for 7 λ pads.
  - A later m2c via is 5 × 5 [Rule L12985–12986]. Metal2 spacing is 4 [Rule L13435].
  - Pads 5 wide with 4 λ gaps can each take a via with legal metal2 spacing.
  - The earlier draft (4 × 4 pads at pitch 8) could not take a via at all, so it was changed before this proposal.
- A pc cannot sit between two gates: it needs 4 λ to the other poly [Rule L13318] in a 6 λ gap. So each pc sits on its gate.

### 2.4 Internal node p1, output route, cell size
- **p1 strap** #26: m1 x 6–26, y 43–46, along the bottom edge of the pMOS. It overlaps both p1 contacts.
  - The shared vdd contact #10 therefore starts at y 49 (3 λ m1 spacing). It has 6 cuts instead of 7.
  - The strap leaves y 40–43 free above the pin pads (3 λ spacing).
- **Output:**
  - #30 runs from the nMOS shared drain contact #7, right over gate C and above the W 10 nMOS (y 24–28).
  - #31 rises at x 35–38, 3 λ right of the C pad.
  - #32 joins it to the pMOS drain contact #12 (x 30–34) at y 43–47.
  - Metal1 over gate C adds no device. It adds some y–c coupling, which extraction will capture.
- **Cell:** 42 × 94 λ = 3.78 × 8.46 µm = **31.98 µm²** [Derived]. This is 2 λ wider than the 40 λ draft because of the via-ready pads.

![AOI21 plan](aoi21_plan_dimensioned.png) ![AOI21 stick](aoi21_stick.png)

## 3. Rectangle table (paint in this order; coordinates in λ, x1 y1 x2 y2)

| # | Layer | x1 | y1 | x2 | y2 | Purpose |
|---|---|---|---|---|---|---|
| 1 | pwell | 0 | 0 | 42 | 37 | p-well |
| 2 | nwell | 0 | 37 | 42 | 94 | n-well |
| 3 | ndiff | 6 | 11 | 26 | 31 | nMOS W 20 part: gnd \| B \| n1 \| A \| y |
| 4 | ndiff | 21 | 11 | 34 | 21 | nMOS W 10 part: y \| C \| gnd (stepped) |
| 5 | pdiff | 6 | 43 | 34 | 83 | pMOS: p1 \| B \| vdd \| A \| p1 \| C \| y |
| 6 | ndc | 6 | 11 | 10 | 29 | nMOS source (gnd), B side |
| 7 | ndc | 22 | 11 | 26 | 29 | nMOS shared drain (y), A and C |
| 8 | ndc | 30 | 11 | 34 | 21 | nMOS source (gnd), C side |
| 9 | pdc | 6 | 43 | 10 | 83 | pMOS p1, left end |
| 10 | pdc | 14 | 49 | 18 | 83 | pMOS shared source (vdd), clears the p1 strap |
| 11 | pdc | 22 | 43 | 26 | 83 | pMOS p1, between A and C |
| 12 | pdc | 30 | 43 | 34 | 83 | pMOS drain (y), next to gate C |
| 13 | psc | 6 | 3 | 10 | 7 | p-substrate tie |
| 14 | nsc | 6 | 87 | 10 | 91 | n-well tie |
| 15 | poly | 11 | 8 | 13 | 86 | gate B |
| 16 | poly | 19 | 8 | 21 | 86 | gate A |
| 17 | poly | 27 | 8 | 29 | 86 | gate C |
| 18 | pc | 10 | 35 | 14 | 39 | B contact (centred on gate) |
| 19 | pc | 18 | 35 | 22 | 39 | A contact (centred on gate) |
| 20 | pc | 27 | 35 | 31 | 39 | C contact (2 λ pad to the right) |
| 21 | m1 | 0 | 0 | 42 | 8 | GND rail |
| 22 | m1 | 0 | 86 | 42 | 94 | VDD rail |
| 23 | m1 | 6 | 8 | 10 | 11 | gnd (B side) to rail |
| 24 | m1 | 30 | 8 | 34 | 11 | gnd (C side) to rail |
| 25 | m1 | 14 | 83 | 18 | 86 | vdd to rail |
| 26 | m1 | 6 | 43 | 26 | 46 | p1 strap |
| 27 | m1 | 9 | 34 | 14 | 40 | B pin pad |
| 28 | m1 | 18 | 34 | 23 | 40 | A pin pad |
| 29 | m1 | 27 | 34 | 32 | 40 | C pin pad |
| 30 | m1 | 22 | 24 | 38 | 28 | output, horizontal over gate C |
| 31 | m1 | 35 | 24 | 38 | 47 | output, vertical |
| 32 | m1 | 33 | 43 | 38 | 47 | output, join to pMOS drain #12 |

**Labels / ports** (`port make` in this order, E0-3):

| Port | Label box | Layer |
|---|---|---|
| a | (18,34)–(23,40) | m1 |
| b | (9,34)–(14,40) | m1 |
| c | (27,34)–(32,40) | m1 |
| y | (35,30)–(38,36) | m1 |
| vdd | (0,86)–(42,94) | m1 |
| gnd | (0,0)–(42,8) | m1 |

All contact tiles have even lengths, so every generated cut sits on the integer λ grid. This is checked: there are no half-λ cut coordinates in `aoi21_plan_checks.txt`.

## 4. Plan checks [Plan check, `aoi21_plan_checks.txt`]: NOT a Magic DRC result

- **Result:** 64 rule checks, **0 FAIL**. The paint model reports every rectangle painting as intended.
- **Deck:** the rules are transcribed from the tech file (L12883–L13409, the metal1-and-below deck, the same one used for NAND2/NOR2). Distances are conservative square-corner (Chebyshev) gaps.

Tightest values (at the minimum, deliberately):

| Check | Plan | Min | Rule |
|---|---|---|---|
| n-diff to p-diff | 12 | 12 | L13117 |
| Well overlap of diffusion (both) | 6 | 6 | L13120, L13123 |
| Poly overhang of gate (gnd end, vdd end) | 3 | 3 | L13171 |
| pc to other poly | 4 | 4 | L13318 |
| Diffusion to diffusion contact | 4 | 4 | L13402 |
| Metal1 spacing (pads to strap, pads to contacts, C pad to output vertical) | 3 | 3 | L13408 |
| nfet/pfet to tie | 4 | 4 | L13186, L13189 |
| Poly to diffusion (at the gate ends) | 1 | 1 | L13177 |

**Not covered by the deck:**
- **Metal2:** the via spacing argument in 2.3 is a hand check on [Rule L12985, L13435].

**Mutation test** (done in scratch; the plan was not changed):

| Mutation | Result |
|---|---|
| Output vertical moved to x 34 | 1 FAIL |
| p1 strap moved to y 42 | 1 FAIL |
| C pc moved onto the A side | 2 FAIL |
| C pad shifted 1 λ left | PASS (correct: legal in metal1 and only a metal2 issue, so the m2 rule stays a hand check) |

**Authority:** only Magic DRC on the drawn cell counts.

## 5. Contact cuts (generated by `squares 09 18 36`; nothing to draw)

| Tile | Cuts |
|---|---|
| psc / nsc ties | 1 + 1 |
| ndc gnd (B side) / y / gnd (C side) | 3 / 3 / 2 |
| pdc p1 left / vdd / p1 mid / y | 7 / 6 / 7 / 7 |
| pc b / a / c | 1 / 1 / 1 |
| **Total** | **40** = **37 CCA** (active, incl. ties) + **3 CCP** (poly) [Plan check] |

The CIF cut check of the drawn cell must reproduce 37 + 3.

## 6. Expected extraction, junctions and LVS

### 6.1 Devices (expected in `aoi21.spice` after the nfet/pfet → CMOSN/CMOSP rename, D5)

| Ref | Type | g | s/d | bulk | W / L (λ) | W / L (µm) |
|---|---|---|---|---|---|---|
| XNA | nfet | a | n1, y | gnd | 20 / 2 | 1.80 / 0.18 |
| XNB | nfet | b | gnd, n1 | gnd | 20 / 2 | 1.80 / 0.18 |
| XNC | nfet | c | gnd, y | gnd | 10 / 2 | 0.90 / 0.18 |
| XPA | pfet | a | p1, vdd | vdd | 40 / 2 | 3.60 / 0.18 |
| XPB | pfet | b | p1, vdd | vdd | 40 / 2 | 3.60 / 0.18 |
| XPC | pfet | c | p1, y | vdd | 40 / 2 | 3.60 / 0.18 |

- **Internal nets:** the plan's mini-extractor names the p-side internal net n2 and maps it to p1. Magic will give its own name; the comparison maps internal nets by permutation, as for NAND2/NOR2.
- **Inner-input check:** the transistor of **a** must touch y and the one of **b** must touch gnd (nMOS series pair).
  - In the pMOS, **c** must touch y.
  - If A/B were swapped, LVS would still match because the inputs look equivalent topologically, so this check is required.

### 6.2 Diffusion nodes [Plan check] vs the Step 4C Run 2 estimate [Est]

Perimeters include the gate edge, as Magic writes them.

| Node | Plan area λ² (µm²) | Plan perim λ (µm) | of which gate edge λ | 4C Run 2 estimate area / perim λ |
|---|---|---|---|---|
| y (n) | **110** (0.891) | 52 (4.68) | 30 | 150 / 80 |
| y (p) | **200** (1.620) | 90 (8.10) | 40 | 200 / 90 |
| n1 (n) | 120 (0.972) | 52 (4.68) | 40 | 200 / 100 |
| p1 (p) | 440 (3.564) | 182 (16.38) | 120 | 600 / 270 |
| gnd (n) | 150 (1.215) | 80 (7.20) | 30 | rail |
| vdd (p) | 240 (1.944) | 92 (8.28) | 80 | rail |

- **Output:**
  - The n-side is 27 % below the estimate because A and C share one region.
  - The p-side equals the estimate, since it is a single W 40 end region. It cannot be shared because C is the only pMOS on y.
- **p1** is the largest internal node (two end-type regions plus a middle region). Its charge sits on the C-series path, so it affects the rising output (tpLH) for C edges.
- **Prediction:** post-layout delay should land between Run 1 and Run 2 plus wiring. This is a qualitative [Est] only; the drawn cell decides.
- **ext2spice convention:** it puts each node's full AS/PS on the first terminal that touches it and 0 on the others. The checks therefore compare **node sums**, as accepted for NAND2/NOR2.

### 6.3 Post-layout verification procedure (same workflow as the approved Step 5D run)

**Workflow:** the Step 5D scripts in `05_magic/cells/gate_scripts/` are hard-wired for 2 inputs (ports `a b y vdd gnd`, the 4B edges and window). They stay **untouched**. A **new** set `05_magic/cells/gate3_scripts/` (new files, derived from them) will be written for AOI21/OAI21, with these differences:

| Item | gate_scripts (5D) | gate3_scripts (5E) |
|---|---|---|
| Ports | a b y vdd gnd | **a b c y vdd gnd** |
| Reference netlist | cells_4f.sp nand2/nor2 | cells_4f.sp **aoi21/oai21** (read-only) |
| Inner-input check | one series stack | AOI21: nMOS a–y / b–gnd, pMOS c–y. OAI21: pMOS a–y / b–vdd, nMOS c–y |
| Expected cuts | 19 / 24 | AOI21 **37 CCA + 3 CCP**, OAI21 **30 + 3** |
| FO1 testbench source | 4B `<cell>_tb.sp` | 4C `04_spice/gates/<cell>/<cell>_tb.sp` (read-only), `.tran 1p 49n`, Run 2 block removed for c/d/e |
| Power window | 9–25 ns | **17–49 ns** (as in 4C) + check `iddl_avg` |
| Delay edges | 4 | the 10 measured 4C edges (e01 … e15) |
| Waves | v(a) v(b) v(y) | v(a) v(b) v(c) v(y) i(vdd) |

**Run:** in WSL, Bhargav runs `bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts/run_gate_5e.sh" aoi21`. It writes only `05_magic/cells/aoi21/run1_draw/{magic,verify,lvs,sim}`, `status.log` and `md5_before/after`. The steps:
1. Draw from the rectangle table via Tcl. Run DRC (count) plus the DRC self-test (deliberate violation must be caught).
2. Compare the `.mag` against this plan, rectangle by rectangle.
3. Run the CIF cut count check (37 + 3).
4. Extract with `extract all`, then `ext2spice` twice: lvs (no caps) and pex (all caps, `cthresh 0`). Rename nfet/pfet to CMOSN/CMOSP into new files, with a diff.
5. Run Netgen against the cells_4f.sp subckt. The pass criterion is "Circuits match uniquely".
6. Run the device compare script (type, W, L, bulk, terminals), the inner-input check, and junction node sums against the table in 6.2.
7. FO1, all with the original `TSMC_180nm.txt` included in place:
   - **a:** full 4C testbench (Run 1 + Run 2). It must reproduce the 4C log.
   - **c:** devices only.
   - **d:** extracted with all caps (the post-layout result).
   - **e:** d with wiring caps ×1.2 and ×0.8.
   - c/d/e run Run 1 only.
8. Summary tables and pre/post waveform figure. Then the report `05_magic/cells/aoi21/report/step5e_aoi21_report.md`.

**Safety:** the manifest check must show every pre-step file and both tech files unchanged.

## 7. Open uncertainties carried forward (explicit)

1. **t11b vs T64H:**
   - Magic's extraction style is `TSMC0.18um(tsmc18)from:t11b`. The BSIM3 model file is from run T64H.
   - The wiring capacitances therefore come from a different fabrication run than the transistor model. The size of this mismatch is **unknown and not assumed negligible**.
   - Case e (wiring ±20 %) bounds only the wiring part. For NAND2/NOR2 that part moved the delay by about ±0.7 %. Junction capacitance comes from the model (AS/AD/PS/PD), not from t11b, so it is outside case e.
2. **E0-6 (BSIM3v3.2 gate-edge perimeter), still open:**
   - Magic's PS/PD include the edge that faces the gate. Whether this model should exclude it (CJSWG handling) has not been checked against the manual.
   - Gate-edge share of the plan perimeters: y(n) 30/52 = 58 %, y(p) 40/90 = 44 %, n1 40/52 = 77 %, p1 120/182 = 66 % [Derived].
   - The junction share of the post-layout delay (84 % for NAND2) therefore carries this question [Assump]. The INV 3.46 fF estimate stays [Est] (C3).
3. **Plan vs Magic:** the poly contact painted directly on a 2 λ gate has not been drawn before in this project.
   - INV/NAND2/NOR2 used a separate poly stub.
   - Fallback if Magic DRC objects: a 1 λ poly widening around the pc (legal by the same spacings). This would be reported, not hidden.

## 8. Decisions for you

| # | Question | Proposal |
|---|---|---|
| A1 | Gate order B \| A \| C; nMOS gnd–B–n1–A–y–C–gnd, pMOS p1–B–vdd–A–p1–C–y; A inner, B outer as in 4C | Accept |
| A2 | Cell 42 × 94 λ (31.98 µm²); pins a, b, c on 5 × 6 m1 pads at y 34–40 (pitch 9, m2c-ready), order b–a–c left to right | Accept |
| A3 | Poly contacts placed directly on the gates (C with a 2 λ pad to the right); fallback 1 λ poly widening if DRC objects | Accept |
| A4 | p1 strap along the bottom of the pMOS (y 43–46); vdd contact shortened to y 49–83 | Accept |
| A5 | Output route: m1 over gate C above the W 10 nMOS, vertical at x 35–38; stepped ndiff for the W 10 C transistor | Accept |
| A6 | New script set `gate3_scripts/` (new files; `gate_scripts/` untouched), and the verification and FO1 plan in 6.3 (a = full 4C tb, c/d/e Run 1 only) | Accept |
| A7 | After approval, draw AOI21 first, then OAI21 in the same run session; nothing else after them | Accept |
