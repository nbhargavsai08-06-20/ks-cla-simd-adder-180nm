# Step 5E: OAI21 layout proposal (for review; nothing drawn)

**Bhargav Sai N, 2025102032.** This is a plan only.
- Nothing has been drawn in Magic. The accepted INV, NAND2 and NOR2 cells and every existing file are untouched.
- The plan checks below are **not** a DRC result. Only Magic's DRC log on the drawn cell counts.

**Labels:** [Rule Lnnnn] = value from `SCN6M_DEEP.09.tech27` at line nnnn; [Design] = a choice proposed here; [Derived] = arithmetic on the plan; [Plan check] = result of the script check; [Sim] = existing simulation result; [Est] = estimate; [Assump] = assumption. 1 λ = 0.09 µm.

This cell is the dual of AOI21 (`../../aoi21/plan/aoi21_layout_proposal.md`). It uses the same row template, gate order, pin pads and verification flow, and the nMOS and pMOS roles are swapped. The sections below are complete in themselves.

Files (this folder, all new):

| File | Contents |
|---|---|
| `make_oai21_plan.py` | Rectangle table, labels, and calls to the shared checker. Run `python3 -B make_oai21_plan.py`. |
| `oai21_plan_checks.txt` | Output: **64 rule checks, 0 FAIL**, 33 cuts, 6/6 devices vs `cells_4f.sp`, node areas/perimeters |
| `oai21_plan_dimensioned.png` | To-scale plan, every rectangle numbered, generated cuts drawn |
| `oai21_stick.png` | Stick diagram (W&H colours) on the plan's centre lines |

The shared checker `05_magic/cells/plan_tools/` is reused **unchanged**. Its "Step 5D" titles are relabelled to "Step 5E" at run time by this script.

## 1. Audit of the characterised OAI21 (Step 4C, read-only sources)

| Item | Value | Source |
|---|---|---|
| Function | Y = ¬((A + B)·C) | 4C report |
| Pull-down | (A parallel B) at GND, series C next to Y | `cells_4f.sp` L56–65 (md5 a1c8b783…) = `04_spice/gates/oai21/oai21_tb.sp` (md5 9e9c5129…) |
| nMOS | XNC y c n1 W 20 λ; XNA n1 a gnd W 20 λ; XNB n1 b gnd W 20 λ | same |
| Pull-up | (A series B) parallel C. A next to Y (inner), B next to VDD (outer) | same |
| pMOS | XPA y a p1 W 40 λ; XPB p1 b vdd W 40 λ; XPC y c vdd W 20 λ | same |
| L | 2 λ = 0.18 µm (all) | same |
| Port order | **a b c y vdd gnd** | `.subckt oai21 a b c y vdd gnd` |
| Internal nets | n1 (nMOS node between A‖B and C), p1 (pMOS series node) | same |
| Transistors | 6 | |
| Pre-layout FO1 (Run 1, ldiff 0) | worst tpHL **46.21 ps** (e15, B↑ with A=0, C=1); worst tpLH **60.13 ps** (e12, B↓ with A=0, C=1); Pavg **18.81 µW** | [Sim] `oai21/logs/oai21_tb.log`, ngspice-42 |
| Pre-layout Run 2 (W&H ldiff 5 λ estimate) | worst tpHL 70.08 ps / tpLH 89.05 ps | [Sim] `oai21_report.md` §9, estimate only |
| Truth table | 8/8 PASS | [Sim] |

The worst edges are both on **B**, the outer series pMOS input, as in NOR2. The layout keeps A inner and B outer exactly as simulated.

## 2. Layout topology [Design]

### 2.1 Row template (unchanged from INV/NAND2/NOR2)
- H = 94 λ. GND rail m1 y 0–8, VDD rail m1 y 86–94. p-well y 0–37, n-well y 37–94, both full cell width.
- nMOS zone y 11–31 (all W 20), pMOS zone y 43–83. n-to-p diffusion gap 12 λ [Rule L13117].
- Ties: psc 4 × 4 at (6,3), nsc 4 × 4 at (6,87).
- Explicit bulks: p-well → `gnd`, n-well → `vdd` (E0 variant C).
- Input pins at **y 34–40**, the same height as INV/NAND2/NOR2 and AOI21.

### 2.2 Gate order and diffusion order (Euler paths)
Straight vertical gates in the order **B | A | C**:

| x (λ) | 6–10 | 11–13 | 13–19 | 19–21 | 21–27 | 27–29 | 29–34 |
|---|---|---|---|---|---|---|---|
| nMOS | ndc **n1** | gate B | ndc **gnd** | gate A | ndc **n1** | gate C | ndc **y** |
| pMOS | pdc **vdd** | gate B | **p1** (no contact, 6 λ) | gate A | pdc **y** (shared) | gate C (W 20) | pdc **vdd** |

- **pMOS path vdd–B–p1–A–y–C–vdd:** A and C share the single output region on the p-side (220 λ², against 300 λ² for two separate drains).
- **nMOS path n1–B–gnd–A–n1–C–y:** the parallel pair shares one gnd contact, and n1 at both ends of the pair is joined by a metal1 strap. y is a single W 20 end region next to C.
- **Rejected alternatives** (the same reasoning as AOI21):
  - Order A | B | C would put y at both ends of the pMOS strip.
  - C | A | B is only the mirror image.
  - Broken diffusions cost width and add a y region.
- **W 20 pMOS C:** the pdiff is stepped (rect #5, y 63–83). Gate C then sees exactly W = 20 at the top of the pMOS zone, next to its VDD contact. Below y 63 there is free n-well at x 27–34 for the output route.

### 2.3 Inputs (via-ready pins)
- Each input is a 4 × 4 poly contact on its own gate inside a **5 × 6 metal1 pad**:
  - B pad x 9–14, A pad x 18–23, C pad x 27–32, all at y 34–40.
  - The pc tiles are B (10–14), A (18–22) and C (27–31, with a 2 λ poly pad to the right).
- Pads 5 wide with 4 λ gaps can each take a 5 × 5 m2c [Rule L12985] at legal metal2 spacing 4 [Rule L13435]. This is a hand check: metal2 is not in the plan deck.

### 2.4 Internal node n1, output route, cell size
- **n1 strap** #26: m1 x 6–26, y 28–31, along the top edge of the nMOS. It overlaps both n1 contacts.
  - The shared gnd contact #7 ends at y 25 (3 λ m1 spacing). It has 2 cuts.
  - This leaves y 31–34 free below the pads.
- **Output:**
  - #30 leaves the nMOS drain contact #9.
  - #31 rises at x 35–38, 3 λ right of the C pad.
  - #32 runs left at y 56–60, below the W 20 pMOS C and over gate C, onto the pMOS shared drain contact #11.
- **Cell:** 42 × 94 λ = 3.78 × 8.46 µm = **31.98 µm²** [Derived]. This is the same footprint as AOI21.

![OAI21 plan](oai21_plan_dimensioned.png) ![OAI21 stick](oai21_stick.png)

## 3. Rectangle table (paint in this order; coordinates in λ, x1 y1 x2 y2)

| # | Layer | x1 | y1 | x2 | y2 | Purpose |
|---|---|---|---|---|---|---|
| 1 | pwell | 0 | 0 | 42 | 37 | p-well |
| 2 | nwell | 0 | 37 | 42 | 94 | n-well |
| 3 | ndiff | 6 | 11 | 34 | 31 | nMOS: n1 \| B \| gnd \| A \| n1 \| C \| y |
| 4 | pdiff | 6 | 43 | 26 | 83 | pMOS W 40 part: vdd \| B \| p1 \| A \| y |
| 5 | pdiff | 21 | 63 | 34 | 83 | pMOS W 20 part: y \| C \| vdd (stepped) |
| 6 | ndc | 6 | 11 | 10 | 31 | nMOS n1, left end |
| 7 | ndc | 14 | 11 | 18 | 25 | nMOS shared source (gnd), clears the n1 strap |
| 8 | ndc | 22 | 11 | 26 | 31 | nMOS n1, between A and C |
| 9 | ndc | 30 | 11 | 34 | 31 | nMOS drain (y), next to gate C |
| 10 | pdc | 6 | 43 | 10 | 83 | pMOS source (vdd), B side |
| 11 | pdc | 22 | 43 | 26 | 83 | pMOS shared drain (y), A and C |
| 12 | pdc | 30 | 63 | 34 | 83 | pMOS source (vdd), C side |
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
| 23 | m1 | 14 | 8 | 18 | 11 | gnd to rail |
| 24 | m1 | 6 | 83 | 10 | 86 | vdd (B side) to rail |
| 25 | m1 | 30 | 83 | 34 | 86 | vdd (C side) to rail |
| 26 | m1 | 6 | 28 | 26 | 31 | n1 strap |
| 27 | m1 | 9 | 34 | 14 | 40 | B pin pad |
| 28 | m1 | 18 | 34 | 23 | 40 | A pin pad |
| 29 | m1 | 27 | 34 | 32 | 40 | C pin pad |
| 30 | m1 | 33 | 24 | 38 | 28 | output, join from nMOS drain #9 |
| 31 | m1 | 35 | 24 | 38 | 60 | output, vertical |
| 32 | m1 | 22 | 56 | 38 | 60 | output, horizontal over gate C to pMOS drain #11 |

**Labels / ports** (`port make` in this order, E0-3):

| Port | Label box | Layer |
|---|---|---|
| a | (18,34)–(23,40) | m1 |
| b | (9,34)–(14,40) | m1 |
| c | (27,34)–(32,40) | m1 |
| y | (35,40)–(38,46) | m1 |
| vdd | (0,86)–(42,94) | m1 |
| gnd | (0,0)–(42,8) | m1 |

All contact tiles have even lengths, so every cut sits on the integer λ grid. This is checked in `oai21_plan_checks.txt`.

## 4. Plan checks [Plan check, `oai21_plan_checks.txt`]: NOT a Magic DRC result

- **Result:** 64 rule checks, **0 FAIL**. Every rectangle paints as intended.
- **Deck:** the same transcribed tech-file deck (L12883–L13409) and conservative Chebyshev gaps as NAND2/NOR2/AOI21.

Tightest values (at the minimum, deliberately):

| Check | Plan | Min | Rule |
|---|---|---|---|
| n-diff to p-diff | 12 | 12 | L13117 |
| Well overlap of diffusion (both) | 6 | 6 | L13120, L13123 |
| Poly overhang of gate | 3 | 3 | L13171 |
| pc to other poly | 4 | 4 | L13318 |
| Diffusion to diffusion contact | 4 | 4 | L13402 |
| Metal1 spacing (n1 strap to pads, pads to pMOS contacts, gnd contact to strap, C pad to output, output to vdd contact #12) | 3 | 3 | L13408 |
| nfet/pfet to tie | 4 | 4 | L13186, L13189 |

**Not covered by the deck:** metal2 (hand check in 2.3). The checker's sensitivity on this 3-gate geometry was shown with the AOI21 mutations; the deck and code are identical. **Authority:** Magic DRC on the drawn cell.

## 5. Contact cuts (generated by `squares 09 18 36`; nothing to draw)

| Tile | Cuts |
|---|---|
| psc / nsc ties | 1 + 1 |
| ndc n1 left / gnd / n1 mid / y | 3 / 2 / 3 / 3 |
| pdc vdd (B side) / y / vdd (C side) | 7 / 7 / 3 |
| pc b / a / c | 1 / 1 / 1 |
| **Total** | **33** = **30 CCA** (incl. ties) + **3 CCP** [Plan check] |

## 6. Expected extraction, junctions and LVS

### 6.1 Devices (expected after the nfet/pfet → CMOSN/CMOSP rename, D5)

| Ref | Type | g | s/d | bulk | W / L (λ) | W / L (µm) |
|---|---|---|---|---|---|---|
| XNC | nfet | c | n1, y | gnd | 20 / 2 | 1.80 / 0.18 |
| XNA | nfet | a | gnd, n1 | gnd | 20 / 2 | 1.80 / 0.18 |
| XNB | nfet | b | gnd, n1 | gnd | 20 / 2 | 1.80 / 0.18 |
| XPA | pfet | a | p1, y | vdd | 40 / 2 | 3.60 / 0.18 |
| XPB | pfet | b | p1, vdd | vdd | 40 / 2 | 3.60 / 0.18 |
| XPC | pfet | c | vdd, y | vdd | 20 / 2 | 1.80 / 0.18 |

- **Internal nets:** the plan's p-side internal net "n2" maps to p1. Internal nets are matched by permutation.
- **Inner-input check:** in the pMOS series pair, **a** must touch y and **b** must touch vdd. In the nMOS, **c** must touch y. LVS alone cannot catch an A/B swap.

### 6.2 Diffusion nodes [Plan check] vs the Step 4C Run 2 estimate [Est]

Perimeters include the gate edge.

| Node | Plan area λ² (µm²) | Plan perim λ (µm) | of which gate edge λ | 4C Run 2 estimate area / perim λ |
|---|---|---|---|---|
| y (n) | **100** (0.810) | 50 (4.50) | 20 | 100 / 50 |
| y (p) | **220** (1.782) | 92 (8.28) | 60 | 300 / 140 |
| n1 (n) | 220 (1.782) | 102 (9.18) | 60 | 300 / 150 |
| p1 (p) | 240 (1.944) | 92 (8.28) | 80 | 400 / 180 |
| gnd (n) | 120 (0.972) | 52 (4.68) | 40 | rail |
| vdd (p) | 300 (2.430) | 140 (12.60) | 60 | rail |

- **Output:**
  - The p-side is 27 % below the estimate because A and C share one region.
  - The n-side equals the estimate: it is a single W 20 end region, and C is the only nMOS on y.
- **n1** carries the C-series discharge path, so it matters for falling outputs on C edges.
- **Prediction (qualitative [Est] only):** post-layout delay between Run 1 and Run 2 plus wiring.
- **ext2spice convention:** full AS/PS on the first terminal of each node, so the comparisons use **node sums**.

### 6.3 Post-layout verification procedure

This is identical to AOI21 §6.3, through the new `05_magic/cells/gate3_scripts/` set (`gate_scripts/` stays untouched):

1. Run `bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts/run_gate_5e.sh" oai21` in WSL. It writes only `05_magic/cells/oai21/run1_draw/...`.
2. Tcl draw from the table. DRC count + self-test. `.mag` against this plan. CIF cuts **30 CCA + 3 CCP**.
3. Extract, then ext2spice lvs/pex, then the model rename into new files with a diff.
4. Netgen "Circuits match uniquely". Device compare, the inner-input check (pMOS a–y / b–vdd, nMOS c–y), and junction node sums against 6.2.
5. FO1 from the 4C testbench `04_spice/gates/oai21/oai21_tb.sp` (read-only; `.tran 1p 49n`, power window 17–49 ns, 10 edges):
   - **a:** full 4C tb. It must reproduce the 4C log.
   - **c:** devices only.
   - **d:** all extracted caps (the result).
   - **e:** wiring ×1.2 / ×0.8.
   - c/d/e run Run 1 only. The original `TSMC_180nm.txt` is included in place.
6. Write the report `05_magic/cells/oai21/report/step5e_oai21_report.md`. The manifest must show every pre-step file and both tech files unchanged.

## 7. Open uncertainties carried forward (explicit)

1. **t11b vs T64H:**
   - Wiring caps come from Magic's `TSMC0.18um(tsmc18)from:t11b` style. The BSIM3 model is run T64H.
   - The mismatch is an **uncertainty of unknown size, not assumed negligible**.
   - Case e bounds only the wiring part (about ±0.7 % on delay for NAND2/NOR2). Junction capacitance comes from the model via AS/AD/PS/PD and is outside case e.
2. **E0-6 (BSIM3v3.2 gate-edge perimeter), still open:**
   - Magic's PS/PD include the gate-facing edge. Whether the model should exclude it has not been checked against the manual.
   - Gate-edge share of the plan perimeters: y(n) 20/50 = 40 %, y(p) 60/92 = 65 %, n1 60/102 = 59 %, p1 80/92 = 87 % [Derived].
   - The junction part of the post-layout delay therefore carries this question [Assump]. The INV 3.46 fF estimate stays [Est] (C3).
3. **Plan vs Magic:** this is the first time in the project a pc sits directly on a 2 λ gate. Fallback if DRC objects: 1 λ poly widening around the pc, reported openly.

## 8. Decisions for you

| # | Question | Proposal |
|---|---|---|
| O1 | Gate order B \| A \| C; nMOS n1–B–gnd–A–n1–C–y, pMOS vdd–B–p1–A–y–C–vdd; A inner, B outer as in 4C | Accept |
| O2 | Cell 42 × 94 λ (31.98 µm², same as AOI21); pins on 5 × 6 m1 pads at y 34–40, order b–a–c | Accept |
| O3 | Poly contacts directly on the gates (C with a 2 λ pad); fallback 1 λ poly widening | Accept |
| O4 | n1 strap along the top of the nMOS (y 28–31); gnd contact shortened to y 11–25 | Accept |
| O5 | Output route: vertical at x 35–38, horizontal over gate C below the W 20 pMOS; stepped pdiff for the W 20 C pMOS | Accept |
| O6 | Same `gate3_scripts/` set and verification and FO1 plan as AOI21 (a = full 4C tb, c/d/e Run 1 only) | Accept |
