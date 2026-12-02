# Step 5D: NOR2 layout proposal (for review; nothing drawn)

**Bhargav Sai N, 2025102032.** This is a plan only.
- Nothing has been drawn in Magic, and the accepted INV cell has not been touched.
- The plan checks below are **not** a DRC result. Only Magic's DRC log on the drawn cell counts.

**Labels:**
- **[Rule Lnnnn]:** a value from `SCN6M_DEEP.09.tech27` at line nnnn.
- **[Design]:** a choice proposed here.
- **[Derived]:** arithmetic on the plan.
- **[Plan check]:** a result of the script check.
- **[Sim]:** existing results.

1 λ = 0.09 µm.

Files (this folder):

| File | Contents |
|---|---|
| `make_nor2_plan.py` | Rectangle table, labels, and calls to the shared checker. Run `python3 -B make_nor2_plan.py`. |
| `nor2_plan_checks.txt` | Output: **56 rule checks, 0 FAIL**, 24 cuts, connectivity vs `cells_4f.sp` |
| `nor2_plan_dimensioned.png` | To-scale plan |
| `nor2_stick.png` | Stick diagram (W&H colours) |

The shared checker is in `05_magic/cells/plan_tools/`, the same as for NAND2. Its validation on the accepted INV is in `validate_on_inv.txt`.

## 1. Audit of the characterised NOR2

| Item | Value | Source |
|---|---|---|
| Library cell | `.subckt nor2 a b y vdd gnd` | `04_spice/cla4/lib/cells_4f.sp` L34–41 (md5 a1c8b783…). Copied from `gates/nor2/nor2_tb.sp` (md5 a4e6e924…). |
| Pull-up | `XPB p1 b vdd vdd` and `XPA y a p1 vdd`: **two series pMOS, W = 40 λ = 3.60 µm each**. **A is next to Y** (inner), B is next to VDD (outer). | same |
| Pull-down | `XNA y a gnd gnd` and `XNB y b gnd gnd`: **two parallel nMOS, W = 10 λ = 0.90 µm each** | same |
| L, bulks, pin order | L = 0.18 µm; bulks gnd/vdd; ports **a, b, y, vdd, gnd** | same |
| FO1 conditions (Step 4B) | Identical to NAND2: FO1 unit inverter on VDDL, 50 ps PWL edges, 8 ns pattern ×3, cycle 2 delays, power over 9–25 ns, `.tran 1p 25n`. The testbench differs from `nand2_tb.sp` only in the gate, sizes, truth-table polarity and edge times (diff checked). | `nor2_tb.sp` |
| Pre-layout results [Sim, ngspice-42] | A↑→Y↓ 35.23 ps; A↓→Y↑ 37.82 ps; B↑→Y↓ **46.68 ps** (worst); B↓→Y↑ 44.07 ps. Pavg **13.21 µW**. | `gates/nor2/measurement_summary.txt` |

Audit notes:
- Run 2 (`alterparam ldiff`) also changes the load inverter, as noted for NAND2.
- The pMOS width, 40 λ, is the largest the row template allows: the pMOS zone runs y 43–83 [Step 5C template]. No folding is needed (D4).

## 2. Layout topology [Design]

The row template, the column grid and the pin positions are all the same as NAND2:

| x (λ) | 6–10 | 11–13 | 13/14–18/19 | 19–21 | 22–26 |
|---|---|---|---|---|---|
| nMOS (parallel, y 11–21) | ndc **gnd** | gate **B** | ndc **y** (shared drain) | gate **A** | ndc **gnd** |
| pMOS (series, y 43–83) | pdc **vdd** | gate B | p1, diffusion only (6 λ) | gate A | pdc **y** |

- **The nMOS pair shares one drain contact on `y`.** That gives the output 60 λ² of nMOS junction instead of 100 λ². The two gnd sources drop straight to the rail.
- **The pMOS stack runs vdd | B | p1 | A | y,** so A is next to y as in `cells_4f.sp`.
- **pMOS position:** W = 40 fills the pMOS zone, so the pMOS top is at y 83. That is exactly 4 λ below the n-well tie [Rule L13156, L13189]. The gate end-cap therefore ends at y 86, under the VDD rail metal; that is fine because poly and metal1 are on different layers. It touches the n-tie only corner-to-corner, diagonally 1 λ away, which meets the 1 λ poly-to-diffusion rule [Rule L13177].
- **Output route:** metal1 runs straight up from the shared nMOS drain (#23, x 14–18). It then turns right **over the bottom 4 λ of the pMOS stack** (#24, y 43–47) onto the pMOS drain contact #9.
  - This adds some coupling of y to p1 and y to a [to be measured].
  - It keeps the pin channel free, so the input pins sit at y 34–40, the same as INV and NAND2.
- **Inputs:** each is the INV-style poly pad + pc + 7 × 6 m1 pad. B is on the left, A on the right. A poly contact cannot fit between the gates [Rule L13318].
- **Cell:** 32 × 94 λ = 2.88 × 8.46 µm = **24.36 µm²** [Derived].

![NOR2 plan](nor2_plan_dimensioned.png) ![NOR2 stick](nor2_stick.png)

## 3. Rectangle table (paint in this order)

| # | Layer | x1 | y1 | x2 | y2 | Purpose |
|---|---|---|---|---|---|---|
| 1 | pwell | 0 | 0 | 32 | 37 | p-well |
| 2 | nwell | 0 | 37 | 32 | 94 | n-well |
| 3 | ndiff | 6 | 11 | 26 | 21 | nMOS diffusion (one rectangle) |
| 4 | pdiff | 6 | 43 | 26 | 83 | pMOS diffusion (one rectangle) |
| 5 | ndc | 6 | 11 | 10 | 21 | nMOS source (gnd), B side |
| 6 | ndc | 14 | 11 | 18 | 21 | nMOS shared drain (y) |
| 7 | ndc | 22 | 11 | 26 | 21 | nMOS source (gnd), A side |
| 8 | pdc | 6 | 43 | 10 | 83 | pMOS source (vdd) |
| 9 | pdc | 22 | 43 | 26 | 83 | pMOS drain (y), next to gate A |
| 10 | psc | 6 | 3 | 10 | 7 | p-substrate tie |
| 11 | nsc | 6 | 87 | 10 | 91 | n-well tie |
| 12 | poly | 11 | 8 | 13 | 86 | gate B |
| 13 | poly | 19 | 8 | 21 | 86 | gate A |
| 14 | poly | 6 | 34 | 13 | 40 | B poly pad |
| 15 | pc | 7 | 35 | 11 | 39 | B poly contact |
| 16 | poly | 19 | 34 | 26 | 40 | A poly pad |
| 17 | pc | 21 | 35 | 25 | 39 | A poly contact |
| 18 | m1 | 0 | 0 | 32 | 8 | GND rail |
| 19 | m1 | 0 | 86 | 32 | 94 | VDD rail |
| 20 | m1 | 6 | 8 | 10 | 11 | nMOS source (B side) to GND |
| 21 | m1 | 22 | 8 | 26 | 11 | nMOS source (A side) to GND |
| 22 | m1 | 6 | 83 | 10 | 86 | pMOS source to VDD |
| 23 | m1 | 14 | 21 | 18 | 47 | output, vertical |
| 24 | m1 | 14 | 43 | 26 | 47 | output, over the pMOS to #9 |
| 25 | m1 | 4 | 34 | 11 | 40 | B pin pad |
| 26 | m1 | 21 | 34 | 28 | 40 | A pin pad |

Ports, in `cells_4f.sp` order, all on m1:

| Port | Label | Rectangle |
|---|---|---|
| 1 | `a` | (21,34)–(28,40) |
| 2 | `b` | (4,34)–(11,40) |
| 3 | `y` | (14,26)–(18,30) |
| 4 | `vdd` | (0,86)–(32,94) |
| 5 | `gnd` | (0,0)–(32,8) |

## 4. Plan checks against the tech file [Plan check, `nor2_plan_checks.txt`]

The checker and rule deck are the same as for NAND2, with line numbers in every row. **Result: 56 checks, 0 FAIL.** The tightest values, all at the minimum and none below:

| Check | Plan | Min | Rule |
|---|---|---|---|
| pdiff to n-well tie | 4 | 4 | L13156–13157 |
| pfet to n-well tie | 4 | 4 | L13189–13190 |
| n-well over pdiff, p-well over ndiff | 6 | 6 | L13120–13124 |
| Well over ties | 3 | 3 | L13126–13130 |
| ndiff/nfet to p-tie | 4 | 4 | L13153, L13186 |
| Gate end-caps (bottom 8→11, top 83→86) | 3 | 3 | L13171–13172 |
| Gate to gate (series pMOS) | 6 | 4 | L13168–13169 |
| Gate to diffusion contact | 1 | 1 | L13393–13394 |
| Poly to unrelated diffusion (gate tops vs n-tie, corner) | 1 | 1 | L13177–13178 |
| Poly contact to the other gate | 8 | 4 | L13318–13319 |
| Poly contact to diffusion contacts | 4 | 2 | L13405–13406 |
| Metal1 spacing: pin pads to output; pin pads to the pMOS contacts above | 3 | 3 | L13408–13409 |
| ndiff to pdiff | 22 | 12 | L13117–13118 |

The limits of the checker are the same as stated for NAND2 §4. Magic DRC is the pass criterion.

## 5. Contact cuts (generated; nothing to draw)

| Tile | Size | Cuts |
|---|---|---|
| ndc #5, #6, #7 | 4 × 10 | 2 each, at y 12, 18 |
| pdc #8, #9 | 4 × 40 | **7 each**, at y 44, 50, …, 80 |
| pc ×2, psc, nsc | 4 × 4 | 1 each |

Total **24 cuts**, all with 1 λ enclosure [Plan check].

## 6. Expected extraction and how LVS will be done

**Expected devices** [Plan check; equal to `cells_4f.sp`, with the plan's internal net matched to p1]:

| Device | Gate | S/D | Bulk | W | L |
|---|---|---|---|---|---|
| nfet (x 11–13) | b | gnd, y | gnd | 10 | 2 |
| nfet (x 19–21) | a | gnd, y | gnd | 10 | 2 |
| pfet (x 11–13) | b | vdd, p1 | vdd | 40 | 2 |
| pfet (x 19–21) | a | p1, y | vdd | 40 | 2 |

**Junction geometry per node** [Derived]:

| Node | Area | Perimeter | of which gate edge |
|---|---|---|---|
| gnd (n, two sources) | 100 λ² = 0.810 µm² | 60 λ = 5.40 µm | 20 λ |
| y (n, shared drain) | 60 λ² = 0.486 µm² | 32 λ = 2.88 µm | 20 λ |
| y (p) | 200 λ² = 1.62 µm² | 90 λ = 8.10 µm | 40 λ |
| p1 (p) | 240 λ² = 1.944 µm² | 92 λ = 8.28 µm | 80 λ |
| vdd (p) | 200 λ² = 1.62 µm² | 90 λ = 8.10 µm | 40 λ |

Notes on these numbers:
- **Switching junction on `y`:** 260 λ² = 2.11 µm² in total [Derived].
- **p1** is the largest internal node of any cell so far. It is the reason the outer input B is slow, and the layout will make it slower again.
- **Comparison with the Step 4B Run 2 estimate:** that estimate gave p1 2 × 200 = 400 λ², and the plan has 240 λ² [Derived].
- **Shared nodes:** how `ext2spice` divides a shared node's area between devices will be read from the netlist [to be measured]. The comparison script checks node totals.
- **E0-6** still applies to any junction-capacitance estimate, which stays [Est].

**Verification** is the same INV workflow as NAND2 §6: scripted draw plus `hand` mode, DRC with self-test, `.mag` vs plan, 24-cut CIF check, two extractions, Netgen against `cells_4f.sp` L34–41, the device comparison (which checks that the pMOS next to `y` has gate `a`), the model-name mapping with diff, FO1 cases a/c/d/e from `nor2_tb.sp` Run 1, and md5 before/after.

## 7. Decisions for you

| # | Question | Recommendation |
|---|---|---|
| R1 | Topology: parallel nMOS with a shared y drain; series pMOS vdd\|B\|p1\|A\|y; straight gates 6 λ apart | Accept. A is next to y as in `cells_4f.sp`. |
| R2 | pMOS fills the zone (top at y 83, 4 λ from the n-tie); gate end-cap under the VDD rail | Accept. Every value is at or above its minimum. |
| R3 | Output metal over the bottom 4 λ of the pMOS stack | Accept. It keeps the pins at the common height. The alternative is a wider cell. |
| R4, R5 | Who draws; FO1 runs | Same as NAND2 N4 and N5. |
