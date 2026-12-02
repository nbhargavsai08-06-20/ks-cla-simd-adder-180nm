# Step 5D: NAND2 layout proposal (for review; nothing drawn)

**Bhargav Sai N, 2025102032.** This is a plan only.
- Nothing has been drawn in Magic, and the accepted INV cell has not been touched.
- The plan checks below are **not** a DRC result. Only Magic's DRC log on the drawn cell counts.

**Labels:**
- **[Rule Lnnnn]:** a value from `SCN6M_DEEP.09.tech27` at line nnnn.
- **[Design]:** a choice proposed here.
- **[Derived]:** arithmetic on the plan.
- **[Plan check]:** a result of the script check.
- **[Sim]** / **[Meas]:** existing results.

1 λ = 0.09 µm.

Files (this folder):

| File | Contents |
|---|---|
| `make_nand2_plan.py` | Rectangle table, labels, and calls to the shared checker. Run `python3 -B make_nand2_plan.py`. |
| `nand2_plan_checks.txt` | Output: **56 rule checks, 0 FAIL**, 19 cuts, connectivity vs `cells_4f.sp` |
| `nand2_plan_dimensioned.png` | To-scale plan with every rectangle numbered and the generated cuts drawn |
| `nand2_stick.png` | Stick diagram (W&H colours), drawn on the plan's centre lines |

Shared tools, in `05_magic/cells/plan_tools/` (also used by NOR2):
- `cellplan.py`: paint model, rule deck, cut generator, mini-extractor
- `plan_report.py`: report writer and figures
- `validate_on_inv.py` / `.txt`: validation run of the checker

## 1. Audit of the characterised NAND2

| Item | Value | Source |
|---|---|---|
| Library cell | `.subckt nand2 a b y vdd gnd` | `04_spice/cla4/lib/cells_4f.sp` L24–31 (md5 a1c8b783…). Copied from `gates/nand2/nand2_tb.sp` (md5 f402e5c0…, checked identical in Step 4F). |
| Pull-down | `XNA y a n1 gnd` and `XNB n1 b gnd gnd`: **two series nMOS, W = 20 λ = 1.80 µm each**. **A is next to Y** (inner), B is next to GND (outer). | same |
| Pull-up | `XPA y a vdd vdd` and `XPB y b vdd vdd`: **two parallel pMOS, W = 20 λ each** | same |
| L | 2 λ = 0.18 µm (`lch`) | same |
| Bulks | nMOS bulk gnd, pMOS bulk vdd (4-terminal, as INV) | same |
| Pin order | **a, b, y, vdd, gnd**, so `port make` in that order (E0-3) | same |
| FO1 conditions (Step 4B) | VDD 1.8 V, 27 °C. FO1 load = Step 4A unit inverter on its own VDDL. Ideal PWL inputs, 50 ps edges, one input changing at a time. 8 ns pattern ×3. Delays measured in cycle 2 (9–17 ns); power from I(VDD) over 9–25 ns. `.tran 1p 25n`. | `nand2_tb.sp` header and `.control` |
| Pre-layout results to compare against [Sim, ngspice-42] | B↑→Y↓ 30.10 ps; B↓→Y↑ **47.21 ps** (worst); A↑→Y↓ 28.30 ps; A↓→Y↑ 37.63 ps. Pavg **12.06 µW**. | `gates/nand2/measurement_summary.txt` |

Audit notes:
- The 4B testbench has a Run 2 (`alterparam ldiff=0.45u`). That run also changes the **load inverter**, because the load uses the same `nfet`/`pfet` wrappers. It was a sensitivity estimate only, not the reference.
- The testbench defines subckts named `nand2`, `inv`, `nfet` and `pfet`. A post-layout testbench therefore has to drop the schematic `nand2` definition, and rename the load inverter's ports because of `.global Vdd Gnd`, as in the INV (section 6).

## 2. Layout topology [Design]

- **Row template unchanged from the INV:** H = 94 λ, GND rail y 0–8, p-well y 0–37, n-well y 37–94, VDD rail y 86–94. nMOS zone starts at y 11, pMOS zone at y 43. Ties are 4 × 4 at (6,3) and (6,87). Rows are mirrored GND-to-GND.
- **Five columns on one diffusion strip per device type**, with straight vertical gates:

| x (λ) | 6–10 | 11–13 | 13/14–18/19 | 19–21 | 22–26 |
|---|---|---|---|---|---|
| nMOS (series) | ndc **gnd** | gate **B** | n1, diffusion only (6 λ) | gate **A** | ndc **y** |
| pMOS (parallel) | pdc **vdd** | gate B | pdc **y** (shared drain) | gate A | pdc **vdd** |

- **Why vdd | B | y | A | vdd for the pMOS:** the two pMOS share one drain contact on `y`. That gives the output 120 λ² of pMOS junction instead of 200 λ² with two separate drains, so less load on the output. It also keeps both vdd straps straight up to the rail.
- **Why the gates are 6 λ apart:** the pMOS shared contact needs 1 + 4 + 1 λ between the gates [Rule L13393, L12946]. With straight poly the nMOS gets the same spacing. So n1 is 6 λ of contact-free diffusion, more than the 4 λ transistor spacing requires [Rule L13168].
- **Output route:** metal1 runs straight down from the pMOS shared drain (#23, x 14–18). It then turns right **over the nMOS stack** (#24, y 27–31) onto the nMOS drain contact #6.
  - Metal1 over diffusion or gate with no contact is legal and adds no device.
  - It does add some y-to-a and y-to-n1 coupling capacitance, which extraction will capture [to be measured].
- **Inputs:** each input has a poly pad, a 4 × 4 poly contact and a 7 × 6 metal1 pin pad, the same as the approved INV input.
  - B is on the left (x 4–11) and A on the right (x 21–28), both at **y 34–40**, the same height as the INV `in` pin. This makes later routing uniform.
  - The pads leave room for a later 5 × 5 m2 via [Rule L12986].
  - A poly contact **cannot** sit between the gates: it would need 4 λ to the other gate [Rule L13318] in a 6 λ gap. So each contact sits on the outside of its gate.
- **Cell:** 32 × 94 λ = 2.88 × 8.46 µm = **24.36 µm²** [Derived].

![NAND2 plan](nand2_plan_dimensioned.png) ![NAND2 stick](nand2_stick.png)

## 3. Rectangle table (paint in this order)

| # | Layer | x1 | y1 | x2 | y2 | Purpose |
|---|---|---|---|---|---|---|
| 1 | pwell | 0 | 0 | 32 | 37 | p-well |
| 2 | nwell | 0 | 37 | 32 | 94 | n-well |
| 3 | ndiff | 6 | 11 | 26 | 31 | nMOS diffusion (one rectangle) |
| 4 | pdiff | 6 | 43 | 26 | 63 | pMOS diffusion (one rectangle) |
| 5 | ndc | 6 | 11 | 10 | 31 | nMOS source (gnd) |
| 6 | ndc | 22 | 11 | 26 | 31 | nMOS drain (y), next to gate A |
| 7 | pdc | 6 | 43 | 10 | 63 | pMOS source (vdd), B side |
| 8 | pdc | 14 | 43 | 18 | 63 | pMOS shared drain (y) |
| 9 | pdc | 22 | 43 | 26 | 63 | pMOS source (vdd), A side |
| 10 | psc | 6 | 3 | 10 | 7 | p-substrate tie |
| 11 | nsc | 6 | 87 | 10 | 91 | n-well tie |
| 12 | poly | 11 | 8 | 13 | 66 | gate B |
| 13 | poly | 19 | 8 | 21 | 66 | gate A |
| 14 | poly | 6 | 34 | 13 | 40 | B poly pad |
| 15 | pc | 7 | 35 | 11 | 39 | B poly contact |
| 16 | poly | 19 | 34 | 26 | 40 | A poly pad |
| 17 | pc | 21 | 35 | 25 | 39 | A poly contact |
| 18 | m1 | 0 | 0 | 32 | 8 | GND rail |
| 19 | m1 | 0 | 86 | 32 | 94 | VDD rail |
| 20 | m1 | 6 | 8 | 10 | 11 | nMOS source to GND |
| 21 | m1 | 6 | 63 | 10 | 86 | pMOS source (B side) to VDD |
| 22 | m1 | 22 | 63 | 26 | 86 | pMOS source (A side) to VDD |
| 23 | m1 | 14 | 27 | 18 | 43 | output, vertical |
| 24 | m1 | 14 | 27 | 26 | 31 | output, over the nMOS to #6 |
| 25 | m1 | 4 | 34 | 11 | 40 | B pin pad |
| 26 | m1 | 21 | 34 | 28 | 40 | A pin pad |

Ports, in `cells_4f.sp` order, all on m1:

| Port | Label | Rectangle |
|---|---|---|
| 1 | `a` | (21,34)–(28,40) |
| 2 | `b` | (4,34)–(11,40) |
| 3 | `y` | (14,34)–(18,38) |
| 4 | `vdd` | (0,86)–(32,94) |
| 5 | `gnd` | (0,0)–(32,8) |

## 4. Plan checks against the tech file [Plan check, `nand2_plan_checks.txt`]

The checker paints the table on a 1 λ grid using Magic's paint results. In Step 5C this model reproduced Magic's saved `inv.mag` exactly. It then applies the rules transcribed from the tech file, with the line number in every row of the checks file:
- widths
- spacings, with `touching_ok` / `touching_illegal` as written
- well overlaps
- transistor overhangs
- ohmic area

Gaps are measured conservatively as square-corner distances. One exception: a corner-to-corner touch between a gate end and diffusion is allowed. The DRC-clean INV has exactly that corner.

**Result: 56 checks, 0 FAIL.** The tightest values, all at the minimum and none below:

| Check | Plan | Min | Rule |
|---|---|---|---|
| ndiff to pdiff | 12 | 12 | L13117–13118 |
| n-well over pdiff, p-well over ndiff | 6 | 6 | L13120–13124 |
| Well over ties | 3 | 3 | L13126–13130 |
| ndiff/nfet to p-tie | 4 | 4 | L13153, L13186 |
| Gate end-caps | 3 | 3 | L13171–13172 |
| S/D past the outer gate edges | 5 | 4 | L13174–13175 |
| Gate to gate (series stack) | 6 | 4 | L13168–13169 |
| Gate to diffusion contact | 1 | 1 | L13393–13394 |
| Poly to unrelated diffusion | 1 | 1 | L13177–13178 |
| Poly contact to the other gate | 8 | 4 | L13318–13319 |
| Poly contact to diffusion contacts | 4 | 2 | L13405–13406 |
| Diffusion to diffusion contact (ties) | 4 | 4 | L13402–13403 |
| Metal1 spacing: pin pads to output; pin pads to the drain/source contacts above and below | 3 | 3 | L13408–13409 |
| Metal1 width | ≥ 3 | 3 | L12979–12980 |

**How far the checker can be trusted** [Plan check, `plan_tools/validate_on_inv.txt`]:
- On the accepted INV it gives 0 FAIL, the same 13 cuts as Magic, and the same W, AS and PS as Magic's extraction.
- It flagged the named rule in 6 deliberately broken INV copies: metal spacing, end-cap, contact spacing, well overlap, tie spacing and metal width.
- It also reported a mismatch when the a/b labels were swapped on this plan.
- It does **not** model select-layer generation, every corner case of Magic's edge rules, or rules for layers we don't use. Magic DRC remains the pass criterion.

## 5. Contact cuts (generated by `squares 09 18 36`; nothing to draw)

| Tile | Size | Cuts |
|---|---|---|
| ndc #5, #6 | 4 × 20 | 3 each, at y 14, 20, 26 (lower edge) |
| pdc #7, #8, #9 | 4 × 20 | 3 each, at y 46, 52, 58 |
| pc #15, #17 | 4 × 4 | 1 each |
| psc, nsc | 4 × 4 | 1 each |

Total **19 cuts**, every one enclosed by 1 λ of its own diffusion/poly and metal1 [Plan check]. Exact positions are in the checks file.

## 6. Expected extraction and how LVS will be done

**Expected devices**, from the plan's mini-extractor and equal to `cells_4f.sp` with n1 matched by topology [Plan check]:

| Device | Gate | S/D | Bulk | W | L |
|---|---|---|---|---|---|
| nfet (x 11–13) | b | gnd, n1 | gnd | 20 | 2 |
| nfet (x 19–21) | a | n1, y | gnd | 20 | 2 |
| pfet (x 11–13) | b | vdd, y | vdd | 20 | 2 |
| pfet (x 19–21) | a | vdd, y | vdd | 20 | 2 |

**Junction geometry per node** [Derived; perimeter counts every edge including the gate edges, as Magic did for the INV]:

| Node | Area | Perimeter | of which gate edge |
|---|---|---|---|
| gnd (n) | 100 λ² = 0.810 µm² | 50 λ = 4.50 µm | 20 λ |
| n1 (n) | 120 λ² = 0.972 µm² | 52 λ = 4.68 µm | 40 λ |
| y (n) | 100 λ² = 0.810 µm² | 50 λ = 4.50 µm | 20 λ |
| y (p, shared drain) | 120 λ² = 0.972 µm² | 52 λ = 4.68 µm | 40 λ |
| vdd (p, two sources) | 200 λ² = 1.62 µm² | 100 λ = 9.00 µm | 40 λ |

Notes on these numbers:
- **Switching junction on `y`:** 220 λ² = 1.78 µm² in total [Derived]. The schematic had none.
- **Shared nodes:** n1 and the pMOS drain each belong to two devices. How `ext2spice` splits a shared node's area between the two devices is not known yet: it may put it all on one device and 0 on the other. It will be read from the netlist [to be measured]. The **node totals** above are what the comparison script will check.
- **Comparison with the Step 4B Run 2 estimate** (AS = AD = 5 λ·W on every terminal): that estimate gave n1 2 × 100 = 200 λ², and the plan has 120 λ² [Derived]. So the estimate overstated the stack node.
- **E0-6:** BSIM3 splits PS into a sidewall part and a gate-edge part (CJSWG) using W. For a node with two gate edges, that split is part of the open E0-6 check. Any junction-capacitance estimate stays [Est].

**Verification, reusing the validated INV workflow.** These are new files to be written after this plan is approved:
1. A Tcl draw script paints this table in order, then makes the ports `a b y vdd gnd`. It also has a `hand` mode for a cell you draw yourself (D9).
2. DRC runs with the self-test cell, then a `.mag`-vs-plan raster check and a CIF cut check (19 cuts).
3. Extraction runs twice: `ext2spice lvs`, and a version with all capacitors (`cthresh 0`, ngspice format).
4. **LVS** compares the extracted netlist with a reference generated from `cells_4f.sp` L24–31: X wrappers flattened to M lines, `nfet/pfet`, W = 1.8 µm, L = 0.18 µm.
   - Netgen runs with S/D permutation and a 0.1 % W/L tolerance. It must report "Circuits match uniquely".
   - The independent device comparison checks port order, the **gate on the device next to `y` = `a`** (an a/b swap fails), the n1 stack, bulks, W/L, and node junction totals vs section 6.
5. The `nfet/pfet` → `CMOSN/CMOSP` mapping goes into a new netlist, with a diff log (D5).
6. FO1 cases are generated from `nand2_tb.sp` with an audited diff:
   - **a:** 4B testbench, include path only, rerun in ngspice-45.2 (E0-4)
   - **c:** extracted devices only
   - **d:** full extraction
   - **e:** wiring caps ±20 % [Assump]
   - Cases c–e remove the schematic `nand2` subckt, rename the load `inv` ports so they cannot bind to the global `vdd`, add `.meas` of I(VDDL), and run **Run 1 only** (decision N5).
7. md5 of every existing file, before and after.

## 7. Decisions for you

| # | Question | Recommendation |
|---|---|---|
| N1 | Topology: series nMOS gnd\|B\|n1\|A\|y; parallel pMOS with a shared y drain; straight gates 6 λ apart | Accept. It gives the smallest output junction for this sizing, and A is next to y as in `cells_4f.sp`. |
| N2 | Pins a (right) and b (left) at y 34–40, same height as INV `in` | Accept. |
| N3 | Output metal over the nMOS stack (adds some y–a coupling) | Accept. The alternative is a wider cell, about +6 λ. |
| N4 | Who draws (D9 says you draw NAND2) | Same as INV: the scripted draw from this table, plus `hand` mode if you want to draw it yourself and have it checked against the plan. |
| N5 | Post-layout FO1 runs: 4B Run 1 only | Yes. Run 2 was the diffusion estimate, and it also changes the load inverter. Case a still reruns the full 4B testbench unchanged. |
