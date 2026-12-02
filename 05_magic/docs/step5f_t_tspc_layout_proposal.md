# Step 5F-T: TSPC flip-flop layout proposal (TSPC11 = new 9T cell + accepted INV)

**Bhargav Sai N, 2025102032.** Step 5F-T, 8 Nov 2026. **Proposal only. Nothing has been drawn.**

**This step created exactly one file, this document.**
- No Magic, Netgen or ngspice run was made.
- No existing file was changed, including the Step 5F proposal, the accepted cells, all READMEs and both technology files.
- The plan checks in §9 ran in a container scratch folder, using the existing plan tools read-only. Their scripts are **not** project files. The full rectangle table is in §5, so the plan can be rebuilt from this document alone.

**Labels used in this document:**
- **[Plan check]**: computed by the existing plan checker (`05_magic/cells/plan_tools/cellplan.py`, md5 8f3c76bb…) on the rectangle table. This is not Magic DRC, and not extraction.
- **[Meas]**: read from an existing file (md5 given).
- **[Derived]**: arithmetic on [Meas] or [Plan check] values.
- **[Est]**: an estimate, to be replaced by a measured value after drawing.
- **[Assump]**: an assumption.

No DRC, LVS or extraction result is claimed anywhere in this document.

---

## 0. Summary

1. **Two corrections to Step 5F** (§1):
   - "14 of the 39 blocks" is right but was not explained: 39 = 25 `cla4_core` instances + 14 registers. The 29 in §3.1 of 5F counts each composite sum gate as two layout cells.
   - R3's 584 λ is the sum of the cell widths. The 590 λ extent includes three 2 λ gaps between bit slices. Those gaps would be DRC errors if left empty, so every gap inside a row must be filled with rail and well filler (new decision L13).
2. **TSPC11 layout = two cells:**
   - **`tspc9`**, a new 9-transistor cell (66 × 94 λ). It holds the three dynamic stages and keeps the Step 4E stack order exactly.
   - **The accepted INV**, unchanged (24 × 94 λ, md5 ee2d7da1). It is the output stage: MPO 20 / MNO 10 = INV 20/10.
   - They are joined in a parent cell `tspc11` by one metal1 joiner, qb9 → INV `in`.
   - Total **90 × 94 λ = 8.10 × 8.46 µm = 68.5 µm²** [Plan check]. Step 5F estimated 96 λ.
3. **Plan result for the full 90 × 94 λ assembly** [Plan check]:
   - 84 rule checks, 0 FAIL
   - 0 same-layer notches
   - 55 contact cuts (42 in `tspc9` + 13 in the INV)
   - 11 of 11 devices match `.subckt tspc11` in `cells_4f.sp` (gate, source/drain nets, bulk, W, L)
   - the stack order matches §3
4. **The clock reaches both clock columns over one poly bridge** under the GND rail, so there is one clk pin and no metal2 inside the cell.
   - Cost: about 0.35–0.51 kΩ of poly between the two clock columns.
   - That gives about 3–5 ps of internal clock skew [Est]. This is the main new risk (§10).
5. **Characterisation after drawing** (§11) repeats the whole Step 4E set on the extracted cell:
   - functional 32/32
   - tCQ in the nominal, 200 ps slew and 140 λ load cases, plus the two real loads from 5F (100 λ, 190 λ)
   - setup0/setup1/hold0/hold1 with 1 ps resolution and the same E5 (+10 % tCQ) criterion
   - internal-node checks
   - power
6. **Decisions T1–T9** (§13) need your approval before anything is drawn.

---

## 1. Corrections to the Step 5F proposal (requested items 2 and 3)

The 5F document (`05_magic/docs/step5f_cla4_layout_proposal.md`, md5 ddce7de8…) is read-only, so the corrections are recorded here.

### 1.1 "It is 14 of the 39 blocks" (5F §1, item 3)

**Netlist instance counts** [Meas, counted in `04_spice/cla4/lib/`]:
- `cla4_reg.sp`, `.subckt cla4_reg`: 15 instances = 14 × `tspc11` + 1 × `cla4_core`.
- `cla4_core.sp`, `.subckt cla4_core`: 25 instances, as follows.

| Level | Instances | Count |
|---|---|---|
| L0 | XG1–XG4 nand2, XP1–XP4 oai21 | 8 |
| C̄in | XCI inv | 1 |
| L1 | XG10, XG21, XG32, XG43 oai21; XP21, XP32, XP43 nor2 | 7 |
| L2 | XG20, XG30, XG41 aoi21; XP41 nand2 | 4 |
| L3 | XG40 oai21 | 1 |
| Sums | XS0, XS1 xnor2c; XS2, XS3 xor2c | 4 |
| **Total** | | **25** |

**So "39 blocks" = 25 core netlist instances + 14 registers** [Derived]. The 14 registers are the ones without a layout, which is what "14 of the 39" meant.

**How this reconciles with the totals in 5F §3.1:**
- §3.1 counts layout cells, not netlist instances.
- Each composite sum (xnor2c, xor2c) is built from two accepted cells (NAND2 + OAI21, or NOR2 + AOI21). So the 4 sum instances become 8 layout cells.
- Core layout cells: 25 − 4 + 8 = **29** (7 NAND2, 5 NOR2, 5 AOI21, 11 OAI21, 1 INV). This is the "29 cell instances = 146 T" of 5F §3.1.

| Count | Core | Registers | Loads | Total |
|---|---|---|---|---|
| Netlist instances (sums as 1) | 25 | 14 | 5 | 44 |
| Layout cells, TSPC11 as one block | 29 | 14 | 5 | **48** |
| Layout cells with this proposal (TSPC11 = tspc9 + inv) | 29 | 28 (14 tspc9 + 14 inv) | 5 | 62 |
| Transistors | 146 | 154 | 10 | **310** |

**Corrected wording for 5F §1 item 3:** "It is 14 of the 39 netlist blocks (25 core instances + 14 registers; the 25 become 29 layout cells, because each composite sum is two cells)."

### 1.2 R3 width: 584 λ against the 590 λ extent (5F §4.1)

**584 λ is the sum of the R3 cell widths** [Derived]:
- 4 NAND2 × 32 + 4 OAI21 (L0) × 42 + 4 OAI21 (L1) × 42 + 3 NOR2 × 32 + 1 INV × 24
- = 128 + 168 + 168 + 96 + 24 = 584 λ

**590 λ is the extent of the placement** (x 48–638) [Derived from the 5F placement script]:
- Bits 3, 2 and 1 each hold NAND2 + OAI21 + OAI21 + NOR2 = 148 λ.
- But they start on the 150 λ slice grid (x 48, 198, 348, 498).
- That leaves a **2 λ empty gap** after bits 3, 2 and 1 (x 196–198, 346–348, 496–498).
- Bit 0 (NAND2 + OAI21 + G10 OAI21 + XCI INV = 140 λ) runs from x 498 to 638 and ends the row.
- So 584 + 3 × 2 = 590 λ, and the two numbers agree.

**What 5F did not state, and must be fixed before drawing the CLA:**
- A 2 λ gap is not legal as an empty space:
  - The GND and VDD metal1 rails would end 2 λ apart, below the metal1 spacing of 3 λ [L13408].
  - The n-wells would be 2 λ apart, below the same-potential well spacing of 6 λ [L13091].
- The same applies to every gap inside a row:
  - R4 has a 3 λ gap between G40 (x 3–45) and bit 3 (x 48), which is legal for metal1 but not for the wells.
  - R1, R2 and R5 have wider gaps between registers, where the rails would simply be broken.
- **Proposed fix (decision L13, §13): in the full CLA, every gap inside a row gets filler in the parent cell.** The filler is a metal1 rail piece the height of the rail and n-well/p-well continuation, with no devices. Rails and wells are then continuous across the row.
  - The alternative is to close the R3 gaps by placing at a 148 λ pitch. That would no longer line up with the register pitch and would move every pin column, so I do not recommend it.
- The filler is drawn only in the full CLA step, not now.

### 1.3 Effect of this proposal on the 5F floorplan

- TSPC11 is 90 λ wide, not 96 [Plan check], and its pins move [Plan check]:

| Pin | Step 5F estimate (from the left edge) | This plan |
|---|---|---|
| d | ≈ 10 | 11.5 |
| clk | ≈ 30 | 46.5 |
| q | ≈ 88 | 82 |

- **R5:** each output slot becomes TSPC11 90 + 6 gap + load INV 24 = 120 λ, inside the 150 λ slice. It still fits.
- **R1/R2:** no change to the slice pitch.
- **Register cell area:** 14 × 68.5 = 959 µm², against about 1,023 in 5F [Derived]. So the 5F size estimate (about 3,130 µm²) is if anything slightly high.
- The HPWL and wire-load estimates of 5F §5–6 move by a few λ per register net. I will recompute them in the full CLA proposal update, and do not change them here.

---

## 2. What TSPC11 is, and how it splits into two cells

**Source:** `.subckt tspc11 d clk q qb9 vdd gnd` in `04_spice/cla4/lib/cells_4f.sp` (md5 a1c8b783…, the same on the PC and in the container) [Meas].
- This is the Step 4E circuit: [P18] Yuan & Svensson Fig. 13(a), plus a unit output inverter.
- All L = 2 λ = 0.18 µm.

| Part | Device | Gate | Drain / source | W (λ) | Role |
|---|---|---|---|---|---|
| **9T: new cell `tspc9`** | MP1A | d | s1 / vdd | 40 | stage 1, at VDD |
| | MP1B | clk | x / s1 | 40 | stage 1, next to x |
| | MN1 | d | x / gnd | 10 | stage 1 |
| | MP2 | clk | y / vdd | 20 | stage 2 precharge |
| | MN2A | x | y / s2 | 20 | stage 2, next to y |
| | MN2B | clk | s2 / gnd | 20 | stage 2, at GND |
| | MP3 | y | qb9 / vdd | 20 | stage 3 |
| | MN3A | clk | qb9 / s3 | 20 | stage 3, next to qb9 |
| | MN3B | y | s3 / gnd | 20 | stage 3, at GND |
| **Output stage: accepted INV (reused, unchanged)** | MPO | qb9 | q / vdd | 20 | = INV pMOS 20 |
| | MNO | qb9 | q / gnd | 10 | = INV nMOS 10 |

**Notes on the split:**
- **The 9T part is the only new layout.** Its ports are `d clk qb9 vdd gnd`.
  - x, y and qb9 are dynamic nodes.
  - qb9 is the 9T output (D̄) and, as in 4E, **drives only the output inverter**.
- **The output inverter is the accepted Step 5C INV** (`05_magic/cells/inv/run1_draw/magic/inv.mag`, md5 ee2d7da1…) [Meas].
  - It is unchanged: its W 20/10 equals MPO/MNO [Derived].
  - Its DRC, LVS, junction and FO1 results stay valid as measured in 5C.
  - Only its environment changes: its input is now qb9, and its left neighbour is `tspc9`.
- **TSPC11** = parent cell `tspc11` = one `tspc9` instance at x 0 + one `inv` instance at x 66 + one metal1 joiner (qb9 → INV `in`).
  - Ports: `d clk q qb9 vdd gnd`, in the same order as `cells_4f.sp`.
  - qb9 stays a port only so that the 4E testbenches can probe it. It must not be routed to anything in the CLA.

---

## 3. Transistor order, diffusion strips and stick diagram

### 3.1 Stack order that must be kept (from 4E and 5F §3.2)

- MP1A (d) at VDD; MP1B (clk) next to x
- MN2A (x) next to y; MN2B (clk) at GND
- MN3A (clk) next to qb9; MN3B (y) at GND
- Output inverter MPO 20 / MNO 10

### 3.2 Diffusion strips (one Euler path per strip; all gate columns are vertical poly)

**Columns** (gate centre x in λ):

| Column | x | Gate | Devices |
|---|---|---|---|
| 1 | 12 | d | MP1A, MN1 |
| 2 | 20 | clk | MP1B, MN2B |
| 3 | 28 | x | MN2A only |
| 4 | 46 | clk | MP2, MN3A |
| 5 | 54 | y | MP3, MN3B |
| INV | 78 | qb9 | MPO, MNO |

**Strips** (left to right; contacts in brackets):

| Strip | x (λ) | y (λ) | Sequence | Width |
|---|---|---|---|---|
| P-A | 6–26 | 43–83 | [vdd] · d (MP1A) · s1 · clk (MP1B) · [x] | W 40 |
| P-B | 40–60 | 63–83 | [y] · clk (MP2) · [vdd] · y (MP3) · [qb9] | W 20 |
| N-A1 | 6–14 | 11–21 | [x] · d (MN1) · (joins N-A2 at the gnd contact) | W 10 |
| N-A2 | 14–34 | 11–31 | [gnd] · clk (MN2B) · s2 · x (MN2A) · [y] | W 20 |
| N-B | 40–60 | 11–31 | [qb9] · clk (MN3A) · s3 · y (MN3B) · [gnd] | W 20 |
| INV P | 72–84 | 43–63 | [vdd] · qb9 (MPO) · [q] | accepted cell |
| INV N | 72–84 | 11–21 | [gnd] · qb9 (MNO) · [q] | accepted cell |

**Notes on the strips:**
- N-A1 and N-A2 form one ndiff region, x 6–34. The gnd contact at x 14–18 is shared by MN1 and MN2B.
  - MN1 is 10 λ wide (y 11–21) and MN2B/MN2A are 20 λ (y 11–31), so the region has a step at x 14.
  - This is the same stepped-diffusion technique the accepted AOI21 and OAI21 use.
- s1, s2 and s3 are uncontacted internal diffusion between two gates. This keeps their junctions small (§8).
- The two clock columns (2 and 4) are joined by a poly bridge under the GND rail (§6.3).

### 3.3 Stick diagram (not to scale; λ coordinates in §5)

```
 VDD ===========================================================================================  y 86-94 (m1)
        [vdd]--MP1A--s1--MP1B--[x]          [y]--MP2--[vdd]--MP3--[qb9]    |  [vdd]--MPO--[q]
          |     |d         |clk  |            |     |clk         |y    |   |    |     |     |
          |     |          |     |            |     |            |     |   |    |     |     |
   pc d --+-----o          |     +--x--+      |     o pc clk     |     |   |    |     |     |
  (pin)         |          |     |     |  y---+-----------------o pc y |   |    |  in o-----+ q
                |          |     |   pc x     |                        |   |    |     |     | (pin)
                |          |     |     |      |                 qb9 ---+---+--> joiner (m1)
                |          |     |     |      |                            |    |     |     |
        [x]--MN1--[gnd]--MN2B--s2--MN2A--[y]   [qb9]--MN3A--s3--MN3B--[gnd] |  [gnd]--MNO--[q]
                d          clk       x               clk         y          |
 GND ===========================================================================================  y 0-8 (m1)
                          |clk poly bridge, y 3-5, x 19-47 (under the GND rail)|
        <---------------------------- tspc9 (66 λ) ------------------------------>|<-- INV 24 λ -->
```

**Reading the stick diagram:**
- x (MN1 drain, MP1B drain) is metal1. It runs up from the nMOS contact at x 6–10, along a strap at y 24–27, then up x 22–26 to the pMOS contact. It feeds the column-3 poly contact (MN2A gate).
- y (MN2A drain, MP2 drain) is metal1, mainly vertical at x 34–37. It feeds the column-5 poly contact (MP3 and MN3B gates).
- qb9 (MN3A drain, MP3 drain) is metal1. It runs along y 38–41 and x 59–62, then the joiner (x 62–70, y 37–40) takes it to the INV `in` pad.

---

## 4. Dimensions [Plan check] (1 λ = 0.09 µm)

| Item | 9T part `tspc9` (new) | Output INV (accepted, reused) | TSPC11 total |
|---|---|---|---|
| Width × height | 66 × 94 λ | 24 × 94 λ | **90 × 94 λ** |
| Size | 5.94 × 8.46 µm | 2.16 × 8.46 µm | **8.10 × 8.46 µm** |
| Area | 6,204 λ² = 50.25 µm² | 2,256 λ² = 18.27 µm² | **8,460 λ² = 68.53 µm²** |
| Devices | 9 | 2 | 11 |
| Contact cuts | 42 | 13 | 55 |
| Gate columns | 5 (2 of them clk) | 1 | 6 |

**Template, the same as the accepted cells:**
- height 94 λ
- GND rail y 0–8, VDD rail y 86–94 (metal1)
- p-well y 0–37, n-well y 37–94
- nMOS diffusion from y 11, pMOS diffusion up to y 83
- pin pads at y 34–40 (clk is the exception, §6)

**Edge clearances** (for abutment with any other cell; the same rules as the accepted cells):
- Diffusion ≥ 6 λ from both cell edges (`tspc9` diffusion spans x 6–60, W 66).
- Non-rail metal1 ≥ 4 λ from the edges (d pad at x 9, qb9 vertical ends at x 62).
- Poly ≥ 11 λ from the edges.

This is why the cell is 66 and not 64 λ: at 64, the n-well and p-well overlap of the x 60 diffusion was only 4 λ, against the 6 λ rule [L13120–13124]. The plan checker flagged it, and I widened the cell.

---

## 5. Scaled plan

### 5.1 Rectangle table, `tspc9` (W = 66, H = 94; x1 y1 x2 y2 in λ, cell-local)

| # | Layer | x1 | y1 | x2 | y2 | Purpose |
|---|---|---|---|---|---|---|
| 1 | pwell | 0 | 0 | 66 | 37 | p-well |
| 2 | nwell | 0 | 37 | 66 | 94 | n-well |
| 3 | ndiff | 6 | 11 | 14 | 21 | MN1 (W 10): x \| d \| gnd contact |
| 4 | ndiff | 14 | 11 | 34 | 31 | MN2B/MN2A (W 20): gnd \| clk \| s2 \| x \| y |
| 5 | ndiff | 40 | 11 | 60 | 31 | MN3A/MN3B (W 20): qb9 \| clk \| s3 \| y \| gnd |
| 6 | pdiff | 6 | 43 | 26 | 83 | MP1A/MP1B (W 40): vdd \| d \| s1 \| clk \| x |
| 7 | pdiff | 40 | 63 | 60 | 83 | MP2/MP3 (W 20): y \| clk \| vdd \| y \| qb9 |
| 8 | ndc | 6 | 11 | 10 | 21 | x (MN1 drain) |
| 9 | ndc | 14 | 11 | 18 | 21 | gnd (MN1, MN2B source) |
| 10 | ndc | 30 | 11 | 34 | 31 | y (MN2A drain) |
| 11 | ndc | 40 | 11 | 44 | 31 | qb9 (MN3A drain) |
| 12 | ndc | 56 | 11 | 60 | 31 | gnd (MN3B source) |
| 13 | pdc | 6 | 43 | 10 | 83 | vdd (MP1A source) |
| 14 | pdc | 22 | 43 | 26 | 83 | x (MP1B drain) |
| 15 | pdc | 40 | 63 | 44 | 83 | y (MP2 drain) |
| 16 | pdc | 48 | 63 | 52 | 83 | vdd (MP2, MP3 source) |
| 17 | pdc | 56 | 63 | 60 | 83 | qb9 (MP3 drain) |
| 18 | psc | 6 | 3 | 10 | 7 | p-substrate tie |
| 19 | nsc | 6 | 87 | 10 | 91 | n-well tie |
| 20 | poly | 11 | 8 | 13 | 86 | column 1, gate d (MP1A, MN1) |
| 21 | poly | 19 | 3 | 21 | 86 | column 2, gate clk (MP1B, MN2B) |
| 22 | poly | 27 | 8 | 29 | 38 | column 3, gate x (MN2A only) |
| 23 | poly | 45 | 3 | 47 | 86 | column 4, gate clk (MP2, MN3A) |
| 24 | poly | 53 | 8 | 55 | 86 | column 5, gate y (MP3, MN3B) |
| 25 | poly | 19 | 3 | 47 | 5 | clk poly bridge under the GND rail (joins columns 2 and 4) |
| 26 | pc | 10 | 35 | 14 | 39 | d poly contact |
| 27 | pc | 25 | 34 | 29 | 38 | x poly contact (column 3) |
| 28 | pc | 44 | 52 | 48 | 56 | clk poly contact (column 4) |
| 29 | pc | 52 | 44 | 56 | 48 | y poly contact (column 5) |
| 30 | m1 | 0 | 0 | 66 | 8 | GND rail |
| 31 | m1 | 0 | 86 | 66 | 94 | VDD rail |
| 32 | m1 | 14 | 8 | 18 | 11 | gnd contact to rail |
| 33 | m1 | 56 | 8 | 60 | 11 | gnd contact to rail |
| 34 | m1 | 6 | 83 | 10 | 86 | vdd contact to rail |
| 35 | m1 | 48 | 83 | 52 | 86 | vdd contact to rail |
| 36 | m1 | 6 | 21 | 10 | 27 | x: up from the nMOS contact |
| 37 | m1 | 6 | 24 | 26 | 27 | x: strap above the nMOS (the gnd contact ends at y 21) |
| 38 | m1 | 22 | 27 | 26 | 43 | x: vertical to the pMOS contact |
| 39 | m1 | 22 | 34 | 29 | 39 | x: block over the column-3 poly contact |
| 40 | m1 | 9 | 34 | 14 | 40 | **d pin pad, 5 × 6** |
| 41 | m1 | 30 | 28 | 37 | 31 | y: jog right from the nMOS contact |
| 42 | m1 | 34 | 28 | 37 | 66 | y: vertical |
| 43 | m1 | 37 | 45 | 56 | 48 | y: strap to the column-5 poly contact |
| 44 | m1 | 34 | 63 | 44 | 66 | y: jog into the pMOS contact |
| 45 | m1 | 44 | 51 | 49 | 57 | **clk pin pad, 5 × 6** (on the column-4 poly contact) |
| 46 | m1 | 40 | 31 | 44 | 41 | qb9: up from the nMOS contact |
| 47 | m1 | 40 | 38 | 62 | 41 | qb9: horizontal |
| 48 | m1 | 59 | 41 | 62 | 66 | qb9: vertical |
| 49 | m1 | 56 | 63 | 62 | 66 | qb9: join to the pMOS contact |

**Labels:**
- `d` (9, 34, 14, 40)
- `clk` (44, 51, 49, 57)
- `qb9` (59, 48, 62, 54)
- `vdd` (0, 86, 66, 94)
- `gnd` (0, 0, 66, 8)

### 5.2 Parent cell `tspc11` (W = 90, H = 94)

| Item | Placement | Notes |
|---|---|---|
| `tspc9` instance | x 0, no transform | §5.1 |
| `inv` instance | x 66, no transform | Accepted `inv.mag`, unchanged (md5 ee2d7da1). In TSPC11 coordinates its features are: in pad m1 (70, 34, 77, 40), pc (73, 35, 77, 39), poly column x 77–79, out m1 (80, 21, 84, 43), ties at x 72–76 |
| **qb9 joiner, m1** | **(62, 37, 70, 40)**, in the parent | qb9 horizontal (#47, y 38–41) → INV in pad (x 70). 3 λ tall. A first try at y 38–41 failed metal1 spacing (2 λ diagonal to the INV vdd pdc at (72, 43)) [Plan check], so it was lowered to y 37–40 |
| Labels in the parent | `d`, `clk`, `q` (80, 28, 84, 32), `qb9`, `vdd`, `gnd` | port order `d clk q qb9 vdd gnd` |

**Abutment at x 66:**
- The rails and wells of the two cells meet edge to edge, on the same nets.
- Facing features are far apart: the nearest diffusions are `tspc9` at x 60 and the INV at x 72, 12 λ apart.

### 5.3 Scaled ASCII plan of TSPC11 (generated from the rectangle table)

Each character is 1 λ wide and 2 λ tall, so the picture keeps roughly the true aspect ratio. y increases upward; the row label is the lower y of the 2 λ pair. The x ruler marks every 10 λ.

**Active layers:**

| Symbol | Meaning |
|---|---|
| n / p | ndiff / pdiff |
| N / P | nMOS / pMOS channel (poly over diffusion) |
| # | poly |
| C | poly contact |
| X | diffusion contact |
| S | substrate or well tie |

```
     0         1         2         3         4         5         6         7         8         
 92 |..........................................................................................|
 90 |......SSSS..............................................................SSSS..............|
 88 |......SSSS..............................................................SSSS..............|
 86 |......SSSS..............................................................SSSS..............|
 84 |...........##......##........................##......##...................................|
 82 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 80 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 78 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 76 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 74 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 72 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 70 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 68 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 66 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX..............................|
 64 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX.................##...........|
 62 |......XXXXpPPppppppPPpXXXX..............XXXXpPPpXXXXpPPpXXXX............XXXXpPPpXXXX......|
 60 |......XXXXpPPppppppPPpXXXX...................##......##.................XXXXpPPpXXXX......|
 58 |......XXXXpPPppppppPPpXXXX...................##......##.................XXXXpPPpXXXX......|
 56 |......XXXXpPPppppppPPpXXXX...................##......##.................XXXXpPPpXXXX......|
 54 |......XXXXpPPppppppPPpXXXX..................CCCC.....##.................XXXXpPPpXXXX......|
 52 |......XXXXpPPppppppPPpXXXX..................CCCC.....##.................XXXXpPPpXXXX......|
 50 |......XXXXpPPppppppPPpXXXX...................##......##.................XXXXpPPpXXXX......|
 48 |......XXXXpPPppppppPPpXXXX...................##......##.................XXXXpPPpXXXX......|
 46 |......XXXXpPPppppppPPpXXXX...................##.....CCCC................XXXXpPPpXXXX......|
 44 |......XXXXpPPppppppPPpXXXX...................##.....CCCC................XXXXpPPpXXXX......|
 42 |......XXXXpPPppppppPPpXXXX...................##......##.................XXXXpPPpXXXX......|
 40 |...........##......##........................##......##......................##...........|
 38 |..........CCCC.....##........................##......##.................#CCCC##...........|
 36 |..........CCCC.....##....CCCC................##......##.................#CCCC##...........|
 34 |..........CCCC.....##....CCCC................##......##.................#CCCC##...........|
 32 |...........##......##......##................##......##......................##...........|
 30 |...........##.nnnnnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX.................##...........|
 28 |...........##.nnnnnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX.................##...........|
 26 |...........##.nnnnnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX.................##...........|
 24 |...........##.nnnnnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX.................##...........|
 22 |...........##.nnnnnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX.................##...........|
 20 |......XXXXnNNnXXXXnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX............XXXXnNNnXXXX......|
 18 |......XXXXnNNnXXXXnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX............XXXXnNNnXXXX......|
 16 |......XXXXnNNnXXXXnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX............XXXXnNNnXXXX......|
 14 |......XXXXnNNnXXXXnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX............XXXXnNNnXXXX......|
 12 |......XXXXnNNnXXXXnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX............XXXXnNNnXXXX......|
 10 |......XXXXnNNnXXXXnNNnnnnnnNNnXXXX......XXXXnNNnnnnnnNNnXXXX............XXXXnNNnXXXX......|
  8 |...........##......##......##................##......##......................##...........|
  6 |......SSSS.........##........................##.........................SSSS..............|
  4 |......SSSS.........############################.........................SSSS..............|
  2 |......SSSS.........############################.........................SSSS..............|
  0 |..........................................................................................|
     0         1         2         3         4         5         6         7         8         
```

**Metal1:** `=` is metal1, `X` is a contact (it is metal1 too).

```
     0         1         2         3         4         5         6         7         8         
 92 |==========================================================================================|
 90 |======XXXX==============================================================XXXX==============|
 88 |======XXXX==============================================================XXXX==============|
 86 |======XXXX==============================================================XXXX==============|
 84 |......====......................................====....................====..............|
 82 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 80 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 78 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 76 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 74 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 72 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 70 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 68 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 66 |......XXXX............XXXX..............XXXX....XXXX....XXXX............====..............|
 64 |......XXXX............XXXX........======XXXX....XXXX....XXXX==..........====..............|
 62 |......XXXX............XXXX........======XXXX....XXXX....XXXX==..........XXXX....XXXX......|
 60 |......XXXX............XXXX........===......................===..........XXXX....XXXX......|
 58 |......XXXX............XXXX........===......................===..........XXXX....XXXX......|
 56 |......XXXX............XXXX........===.......=====..........===..........XXXX....XXXX......|
 54 |......XXXX............XXXX........===.......XXXX=..........===..........XXXX....XXXX......|
 52 |......XXXX............XXXX........===.......XXXX=..........===..........XXXX....XXXX......|
 50 |......XXXX............XXXX........===.......=====..........===..........XXXX....XXXX......|
 48 |......XXXX............XXXX........===......................===..........XXXX....XXXX......|
 46 |......XXXX............XXXX........==================XXXX...===..........XXXX....XXXX......|
 44 |......XXXX............XXXX........==================XXXX...===..........XXXX....XXXX......|
 42 |......XXXX............XXXX........===......................===..........XXXX....XXXX......|
 40 |......................====........===...======================..................====......|
 38 |.........=XXXX........=======.....===...=================================XXXX...====......|
 36 |.........=XXXX........===XXXX.....===...====..................===========XXXX...====......|
 34 |.........=XXXX........===XXXX.....===...====..........................===XXXX...====......|
 32 |......................====........===...====....................................====......|
 30 |......................====....XXXX===...XXXX............XXXX....................====......|
 28 |......................====....XXXX===...XXXX............XXXX....................====......|
 26 |......====================....XXXX......XXXX............XXXX....................====......|
 24 |......====================....XXXX......XXXX............XXXX....................====......|
 22 |......====....................XXXX......XXXX............XXXX....................====......|
 20 |......XXXX....XXXX............XXXX......XXXX............XXXX............XXXX....XXXX......|
 18 |......XXXX....XXXX............XXXX......XXXX............XXXX............XXXX....XXXX......|
 16 |......XXXX....XXXX............XXXX......XXXX............XXXX............XXXX....XXXX......|
 14 |......XXXX....XXXX............XXXX......XXXX............XXXX............XXXX....XXXX......|
 12 |......XXXX....XXXX............XXXX......XXXX............XXXX............XXXX....XXXX......|
 10 |......XXXX....XXXX............XXXX......XXXX............XXXX............XXXX....XXXX......|
  8 |..............====......................................====............====..............|
  6 |======XXXX==============================================================XXXX==============|
  4 |======XXXX==============================================================XXXX==============|
  2 |======XXXX==============================================================XXXX==============|
  0 |==========================================================================================|
     0         1         2         3         4         5         6         7         8         
```

---

## 6. Pins and pin access

### 6.1 Pins [Plan check]

| Pin | Layer and box (TSPC11 coordinates) | Side | Load presented (gate W) |
|---|---|---|---|
| d | m1 pad (9, 34, 14, 40), 5 × 6, over the d pc | left | 50 λ (MP1A 40 + MN1 10), as 4E |
| clk | m1 pad (44, 51, 49, 57), 5 × 6, over the column-4 pc | centre, between the nMOS and pMOS rows | 100 λ (MP1B 40, MN2B 20, MP2 20, MN3A 20; the bridge carries the column-2 share, 60 λ) [Derived] |
| q | INV out m1 (80, 21, 84, 43), label (80, 28, 84, 32) | right | output |
| qb9 | m1 (59, 41, 62, 66), label (59, 48, 62, 54) | inside | test probe only; not routed in the CLA |
| vdd / gnd | rails y 86–94 / y 0–8 | full width | — |

**Notes on the pins:**
- **The clk pad is not at y 34–40** like the other pins. Column 4 has its poly contact between the nMOS (to y 31) and pMOS (from y 63) diffusions, and the y and qb9 straps already use y 38–48.
- In the full CLA, the clock spine reaches it by metal2 (vertical) to an m2c on the pad, as 5F L5/L8 planned.

### 6.2 Metal2-contact access [Plan check]

Each candidate 5 × 5 m2c footprint (its metal1 part) was added to the plan and all 84 rules rerun. Every one below passed with 0 FAIL.

| Pin | 5 × 5 m2c positions checked (x1, y1) | Result |
|---|---|---|
| d | (9, 34), (9, 35) | both pass |
| clk | (44, 51), (44, 52) | both pass |
| q | (80, 26), (79, 26), (80, 36) | all pass |

**Check that the test can fail:**
- Three deliberately bad positions were also tried: (76, 23), (9, 29) and (44, 57).
- Each one failed metal1 spacing, against the gnd contact, the x strap and the y jog respectively.
- So the test can fail.
- An exhaustive scan of every position was too slow for the scratch tool and was stopped. The positions above are the ones needed.

**No metal2 or metal3 is drawn inside TSPC11.** Over-the-cell routing on metal2/metal3 (5F L6) is not blocked by anything in the cell.

---

## 7. Wells and substrate ties

- **Wells:**
  - One p-well (y 0–37) and one n-well (y 37–94) span the full 90 λ.
  - Both cells draw the same wells, so they merge at x 66 (same potential: VDD for the n-well, GND for the p-well).
- **Ties** (each subcell keeps its own pair, so TSPC11 has 2 + 2) [Plan check]:

| Cell | p-substrate tie (psc) | n-well tie (nsc) | Farthest device diffusion from its tie |
|---|---|---|---|
| tspc9 | (6, 3)–(10, 7), 1 cut, under the GND rail | (6, 87)–(10, 91), 1 cut, under the VDD rail | x 60, about 50 λ = 4.5 µm [Derived] |
| INV | (72, 3)–(76, 7) | (72, 87)–(76, 91) | 12 λ |

- These are the same tie types and positions as the accepted cells. This gives the explicit bulk convention ("variant C") found in Step 5B E0: nfet bulk = gnd, pfet bulk = vdd, both explicit in the extracted netlist.
- **Optional second tie pair in `tspc9` (decision T6):**
  - The pair would sit near x 56–60, which shortens the farthest distance to about 10 λ.
  - A psc there must keep its spacing to the clk bridge (y 3–5 ends at x 47), so there is room.
  - I recommend adding it only if the DRC run or your latch-up preference asks for it. No rule in the deck sets a maximum tie distance.

---

## 8. Contact cuts and diffusion nodes

### 8.1 Cuts [Plan check]

- These are the cuts that CIF output generates with `squares 09 18 36` (border 1, cut 2, separation 4).
- Every contact tile has enclosure 1.0 by its own diffusion or poly and by metal1.

| Tile type | tspc9 | INV | Notes |
|---|---|---|---|
| ndc | 2 + 2 + 3 + 3 + 3 = 13 | 2 + 2 = 4 | W 10 contacts get 2 cuts, W 20 get 3 |
| pdc | 7 + 7 + 3 + 3 + 3 = 23 | 3 + 3 = 6 | W 40 contacts get 7 cuts |
| pc | 4 × 1 = 4 | 1 | |
| psc / nsc | 1 + 1 | 1 + 1 | |
| **Total** | **42** | **13** | **55** |

The INV count (13) is the same as the accepted cell [Meas, Step 5C].

### 8.2 Diffusion nodes (expected source/drain area and perimeter) [Plan check]

Perimeter counts every edge, including the gate edge, as Magic does.

| Net | Type | Area (λ²) | Area (µm²) | Perimeter (λ) | Perimeter (µm) | of which gate edge (λ) |
|---|---|---|---|---|---|---|
| gnd | n | 260 | 2.106 | 132 | 11.88 | 60 |
| x | n | 50 | 0.405 | 30 | 2.70 | 10 |
| x | p | 200 | 1.620 | 90 | 8.10 | 40 |
| s2 | n | 120 | 0.972 | 52 | 4.68 | 40 |
| y | n | 100 | 0.810 | 50 | 4.50 | 20 |
| y | p | 100 | 0.810 | 50 | 4.50 | 20 |
| s3 | n | 120 | 0.972 | 52 | 4.68 | 40 |
| s1 | p | 240 | 1.944 | 92 | 8.28 | 80 |
| qb9 | n | 100 | 0.810 | 50 | 4.50 | 20 |
| qb9 | p | 100 | 0.810 | 50 | 4.50 | 20 |
| q | n | 50 | 0.405 | 30 | 2.70 | 10 |
| q | p | 100 | 0.810 | 50 | 4.50 | 20 |
| vdd | p | 420 | 3.402 | 192 | 17.28 | 100 |

**Notes on the diffusion nodes:**
- The `gnd` and `vdd` rows include the INV. The `q` rows are the INV's and equal the accepted INV out node [Meas, 5C].
- **The dynamic nodes x, y and qb9** carry junction capacitance that Step 4E did not have, because 4E ran with AS = AD = PS = PD = 0 [Meas, `tspc_tcq_tb.sp` header].
  - After extraction, the model computes this capacitance from these areas and perimeters (the tech file says "MODEL HANDLES THIS").
  - Using the extraction-run (t11b) and model-run (T64H) data together is a **known mismatch of unknown size** (§10).
- These values become the expected AS/PS in the drawn-cell check (§11.2, step 6).

---

## 9. Plan-check results [Plan check, container scratch; Magic is the authority]

| Check | tspc9 alone (66 × 94) | TSPC11 assembly (90 × 94) |
|---|---|---|
| Rule checks (plan deck from the tech file, same deck as the accepted cells) | 76, 0 FAIL | 84, 0 FAIL |
| Same-layer notches (the `check_plan_notches.py` logic, read-only use) | 0 | 0 |
| Cuts | 42 | 55 |
| Devices against `cells_4f.sp` | 9 / 9 OK vs a scratch `tspc9` reference (= `tspc11` minus XMPO/XMNO) | **11 / 11 OK vs `.subckt tspc11`** (lines 102–114, md5 a1c8b783…) |
| Internal net mapping | n5→s1, n2→s2, n4→s3, n1→x, n3→y | the same |
| Stack order (§3.1) | all 6 positions as required | the same, plus MPO/MNO |

**Problems found and fixed during planning (nothing was drawn):**
1. At W = 64, the n-well and p-well overlap of the x 60 diffusions was 4 λ, which failed the 6 λ rule. Fixed by making W = 66.
2. Joiner at y 38–41: metal1 spacing 2 λ (diagonal) to the INV vdd pdc. Fixed by moving it to y 37–40.

**Limits of the plan check (the same as for the accepted cells):**
- It models metal1 and below only.
- It does not compute capacitance.
- Its tie and well model is simplified.
- It caught the OAI21 notch only after `check_plan_notches.py` was added in 5E, which is why that check is run here too.

---

## 10. Estimates and risks [Est unless marked]

### 10.1 Clock poly bridge (the main new feature)

**Poly sheet resistance:** 7.7 Ω/□ [Meas: `resist (poly,…,pc,…,nfet,pfet,fet)/active 7700` mΩ/□, tech file L13951, read in place].

**Path from the clk pad to column 2** (2 λ wide):
- column 4 from y 54 down to the bridge, about 24.5 □
- bridge x 46 → 20, about 13 □
- column 2 up to the gates: about 8 □ to the MN2B centre, or about 29 □ to the MP1B centre

| Quantity | Value [Est] |
|---|---|
| R, clk pad → MN2B gate | ≈ 46 □ × 7.7 ≈ **0.35 kΩ** |
| R, clk pad → MP1B gate centre | ≈ 67 □ × 7.7 ≈ **0.51 kΩ** |
| Column-2 gate load (MP1B 3.6 µm + MN2B 1.8 µm, at about 1.5 fF/µm [Assump]) | ≈ 8 fF |
| Elmore delay, clk pad → column 2 | ≈ **3–5 ps** |
| Extra clk capacitance from the bridge (poly under the GND rail) | < 1 fF |

**Why the skew matters:**
- Stage 1 (MP1B, MN2B) sees the clock about 3–5 ps later than stages 2 and 3 (columns 4 and 5, next to the pad).
- That is small against tCQ (57/106 ps), but **of the order of setup1 (5 ps) and up to a quarter of hold0 (22 ps)**.
- A late clock at MN2B/MP1B delays the end of the stage-1 transparent phase. That would tend to **raise hold0** and leave setup about the same [Est, direction only].
- This is why decision T5 adds an R-extraction check of the clock net, and why setup/hold are re-measured, not assumed.

**Alternative (not recommended for the first pass):**
- A metal1/metal2 clock strap with a second poly contact on column 2.
- Column 2 has no free metal1 space between y 31 and 43 (the x strap is at x 22–26, 1 λ from the column), so this would need a re-plan, not a tweak.
- If the post-layout hold0 or setup1 changes by more than the margin in §11.4, I stop and propose it as a documented fix.

### 10.2 Expected post-layout timing [Est, by analogy with the measured cells]

- The accepted cells grew by +25 % (INV) to +39 % (AOI21/OAI21) in FO1 delay. 82–88 % of that growth came from junction capacitance [Meas, 5C/5E reports].

| Quantity | 4E pre-layout [Meas, 4E report] | Expected post-layout [Est] |
|---|---|---|
| tCQ Q↑ (FO1, 50 ps clock) | 56.93 ps | ≈ 70–80 ps |
| tCQ Q↓ | 105.95 ps | ≈ 130–150 ps (3 stages; y and qb9 gain junction C) |
| t_setup0 / t_setup1 | 46 / 5 ps | direction unknown, ± tens of ps possible; to be measured |
| t_hold0 / t_hold1 | 22 / −27 ps | hold0 may rise (clock skew, §10.1); to be measured |
| In-circuit hold margin (4F) | 120.6 ps [Meas, 4F] | expected to stay ≫ 0; rechecked in the full CLA |

### 10.3 Risk list

| # | Risk | Effect | Mitigation |
|---|---|---|---|
| T-R1 | Dynamic nodes x, y, qb9 gain junction and wiring C | slower stages, more charge sharing at s2/s3 | the internal-node 10 % table of 4E is repeated (§11.4) |
| T-R2 | Clock coupling into x/y/qb9 (the clk poly runs next to the x metal1 at x 22) | glitches on dynamic nodes | waveform check of x, y, qb9 in the functional run; coupling C read from the extracted netlist |
| T-R3 | Poly clock bridge R (§10.1) | 3–5 ps internal skew [Est] | T5 R-check; hold/setup sweeps |
| T-R4 | t11b extraction data vs the T64H model run | unknown error in junction and wiring C. **Not assumed negligible.** | reported as an uncertainty, as for every cell; case e brackets the wiring part only |
| T-R5 | BSIM3 gate-edge perimeter convention (E0-6, still open) | PS may double-count the gate edge | the same open item as for the cells; the §8.2 table gives both totals |
| T-R6 | qb9 accidentally used as logic in the CLA | dynamic node loaded | qb9 is a test port only; the full-CLA LVS will show any connection |
| T-R7 | Accidental write to the accepted `inv.mag` | an accepted cell changed | T8: the INV is used as an md5-checked copy; md5 checked before and after every run |

---

## 11. Verification and characterisation plan (after approval; nothing runs now)

### 11.1 Files and folders (all new, inside `05_magic/`)

| Path | Content |
|---|---|
| `05_magic/cells/tspc11/plan/` | plan script and checks for tspc9 and tspc11 (the §5 tables), plan and stick PNGs |
| `05_magic/cells/tspc11/lib/inv.mag` | md5-identical copy of the accepted INV (ee2d7da1), decision T8 |
| `05_magic/cells/tspc_scripts/` | new script set adapted from `gate3_scripts_rev1/`, which stays untouched; README inside the new folder only |
| `05_magic/cells/tspc11/run1_draw/` | Magic, extraction, Netgen and ngspice outputs and logs |
| `05_magic/cells/tspc11/report/step5f_t_tspc_report.md` | results |

- The existing 4E testbenches are **read** and new testbenches are written beside the run. The 4E files are not changed.
- The models are `.include`d in place, and the tech file is used in place with `-T` from WSL (D1).

### 11.2 Layout checks (Bhargav runs one script in WSL and pastes the status)

1. **Draw** `tspc9` by Tcl from the §5.1 table, then `tspc11` = instances + joiner + labels. Magic saves only these two cells, by name.
2. **DRC:**
   - `tspc9` alone, `tspc11` (hierarchical), and `tspc11` flattened.
   - Count = 0 is required.
   - A deliberate-error self-test must report > 0, as in 5C–5E.
3. **mag vs plan:** every rectangle of the saved `tspc9.mag` matches the §5.1 table (union by layer). The parent holds only the two instances, the joiner and the labels.
4. **CIF cut count:** 42 (tspc9) and 55 (tspc11), with positions as in §8.1.
5. **Extraction:**
   - `extract all` with C extraction of all nodes (D7), then `ext2spice` with hierarchy flattened.
   - Scripted nfet/pfet → CMOSN/CMOSP rename into a new netlist (D5).
6. **Device and junction check:**
   - 11 devices with W/L as in §2.
   - AS/AD/PS/PD per node equal to §8.2.
   - Bulks gnd/vdd explicit.
7. **Netgen LVS:**
   - Extracted `tspc11` against `.subckt tspc11` (`cells_4f.sp`), with the nfet/pfet subckt wrappers flattened.
   - "Circuits match uniquely" is required.
   - Also `tspc9` against the 9T reference.
8. **Inner stack-order check** (LVS cannot see this, because series devices permute), from the extracted terminals:
   - MP1A source on vdd
   - MP1B drain on x
   - MN2A drain on y
   - MN2B source on gnd
   - MN3A drain on qb9
   - MN3B source on gnd
9. **Clock R check (T5):**
   - Magic `extresist` (or a hand-inserted poly R from the drawn lengths, if `extresist` is unsuitable in batch) on the clk net only.
   - Report R from pad → column 2 and the RC delay.
   - Used as a sensitivity case (case f, §11.3), not as the primary result.
10. **File safety:** an md5 manifest of all existing project files before and after. The run must report "all unchanged".

### 11.3 Simulation cases (the same scheme as 5C–5E)

| Case | Netlist |
|---|---|
| a | 4E schematic tspc11 (AS=AD=0). Must reproduce the 4E logs to every printed digit, as a regression |
| c | extracted devices (with AS/AD/PS/PD) only, no wiring C |
| **d** | **extracted devices + all extracted C. This is the post-layout result.** |
| e | d with wiring C × 1.2 and × 0.8 (sensitivity only [Assump]) |
| f | d plus the clk poly R from §11.2 step 9 (sensitivity, T5) |

### 11.4 Characterisation requirements

Everything uses 1.8 V and 27 °C, the T64H models in place, ngspice in WSL, and the 4E stimulus and measurement definitions unchanged.

| # | Test | Conditions (as 4E unless noted) | Reported | Pass criterion |
|---|---|---|---|---|
| 1 | **Functional** | the 4E `tspc_func_tb` pattern, 32 checks | each capture, Q levels | 32 / 32 in cases a, c, d |
| 2 | **Clock-to-Q, nominal** | 50 ps clock edges (10–90 % = 40 ps), FO1 load INV on VDDL, 250 MHz | tCQ Q↑ / Q↓ (50 %–50 %), CLK→qb9 ↓/↑, t_r / t_f of Q | measured; Δ vs 4E reported |
| 3 | **tCQ, slow clock** | 200 ps clock edges, FO1 | as 2 | functional; Δ vs 4E 65.93 / 111.98 ps |
| 4 | **tCQ, 140 λ load** | the 4E 140 λ load (NAND2 A + XNOR2 A cells) | as 2 | Δ vs 4E 95.30 / 145.87 ps |
| 5 | **tCQ, real CLA loads (new)** | 100 λ (A/B registers) and 190 λ (Cin register), from 5F/4F [Derived] | as 2 | feeds the CLA timing budget |
| 6 | **Setup, setup1 (D↑) and setup0 (D↓)** | the 4E method: separate run per point; first edge sets Q opposite; D changes tsu before the 6 ns edge; coarse 10 ps sweep +500 → −200 ps, then **1 ps** across the boundary | E5 last pass / first fail; functional last pass / first fail; min tDQ | **E5: correct capture (Q average over 9.0–9.8 ns above 1.62 V or below 0.18 V) and tCQ ≤ 1.10 × tCQ,nom** (tCQ,nom in the same netlist at tsu = 1 ns) |
| 7 | **Hold, hold0 and hold1** | the 4E method: D changes th after the edge; the old value must be captured and retained; 10 ps then 1 ps | E5 first pass / last fail; functional | same E5 criterion (tCQ,nom at th = 2.5 ns) |
| 8 | **Aperture** | from 6 and 7 | t_ar = t_setup1 + t_hold0; t_af = t_setup0 + t_hold1 | reported |
| 9 | **Internal-node margin** | at each E5 boundary | x, y, qb9 voltages; first point where the node is within 10 % of its rail (the 4E §6 table) | reported; a node that stays mid-rail at a "pass" point is flagged |
| 10 | **Power** | the 4E 8–40 ns window, D toggling; clock-only DUTs (D = 0, D = 1) | DUT power, clock-only power | reported vs 4E 20.87 µW |
| 11 | **Sensitivities** | cases e and f for tests 2, 6 and 7 | Δ tCQ, Δ setup/hold | case f: if \|Δ hold0\| or \|Δ setup1\| > 5 ps, stop and report before the CLA |

**Run order:**
- tests 1–2 in all of cases a/c/d/e
- tests 3–5 in case d
- tests 6–9 in cases a and d (case a must reproduce the 4E boundaries exactly: 5, 46, 22, −27 ps)
- test 11 last

**Report table format:**
- every value labelled [Sim] / [Derived] / [Est]
- the pre-layout 4E column beside the post-layout column, and the % change
- the t11b/T64H uncertainty restated next to every post-layout number

### 11.5 Results passed on to the full CLA (5F)

- tCQ (case d) at the real loads
- setup0/1 and hold0/1 (case d), for the handout f_max (I.10) and the hold check (5F §8 step 5)
- TSPC11 width (90 λ) and pin positions (§6), for the 5F placement update

---

## 12. What is not done in this step

- No geometry drawn, no `.mag`, no scripts saved to the project, no extraction, no simulation.
- No change to the 5F document, the accepted cells, the 4E files, any README or either technology file.
- No change to the CLA floorplan. The §1.3 effects are recorded for the next CLA step.

---

## 13. Decisions requested

| # | Decision | Options | Recommended |
|---|---|---|---|
| T1 | TSPC11 structure | **(a) parent `tspc11` = new `tspc9` + accepted INV + 1 m1 joiner** / (b) one flat new 11T cell | (a): reuses a verified cell for the output stage and keeps the 9T part separate, as you asked |
| T2 | 9T geometry | **§5.1 as planned: 66 × 94 λ, 5 gate columns, the §3.2 strips** / revise | as planned |
| T3 | Clock connection inside the cell | **(a) poly bridge under the GND rail, one clk pin** / (b) re-plan for a metal clock strap to a second pc on column 2 | (a), with the stop rule in §11.4 test 11 |
| T4 | Pins | **d left (9–14, y 34–40), clk centre (44–49, y 51–57), q = INV out (80–84); qb9 test-only port** | as listed |
| T5 | Extraction | **C of all nodes (D7) as the result, plus a clk-net R check as sensitivity case f** / C only | C + clk R check |
| T6 | Substrate ties | **(a) one psc/nsc pair per subcell (4 in TSPC11)** / (b) add a second pair in `tspc9` near x 56–60 | (a); (b) if you prefer tighter latch-up margins |
| T7 | Characterisation | **the full §11.4 set (4E set + real loads 100 / 190 λ), cases a/c/d/e/f** / 4E set only | full set |
| T8 | Source of the INV | **(a) md5-identical copy in `05_magic/cells/tspc11/lib/`** (as 5F L12) / (b) reference the accepted file in place through the Magic search path | (a): the accepted file can never be written by a Magic save |
| T9 | Folders | **§11.1** (`cells/tspc11/…`, `cells/tspc_scripts/`) | as listed |
| L13 | (5F correction) Gaps inside rows | **filler (rail + well, no devices) in every gap in the parent** / 148 λ pitch for R3 | filler |

**After approval, the order of work is:**
1. Write the plan script and scripts into the new folders.
2. You run the one WSL script.
3. Report DRC/LVS/checks.
4. If any geometry change is needed, stop and document it first.
5. Characterise.
6. Report.
7. Stop.

The full CLA is not started until you say so.

---

## References

- [B1] N. H. E. Weste, D. M. Harris, *CMOS VLSI Design*, 4th ed.: §10.4.2 (setup/hold definition used for E5); §10.3.11 (TSPC, web chapter).
- [P18] J. Yuan, C. Svensson, "High-speed CMOS circuit technique," *IEEE JSSC*, 24(1), 1989, Fig. 13(a).
- MOSIS SCMOS rules as encoded in `SCN6M_DEEP.09.tech27` (read in place): L12979 (m1 width), L13091 (well spacing), L13108 (diffusion spacing), L13120–13124 (well overlap), L13159 (poly spacing), L13408 (m1 spacing), L13951 (poly sheet R).
- Project files read (unchanged):
  - `04_spice/cla4/lib/cells_4f.sp` (a1c8b783…), `cla4_core.sp`, `cla4_reg.sp`
  - `04_spice/flipflop/tspc/tspc_report.md` and `tspc_tcq_tb.sp`
  - `05_magic/cells/inv/run1_draw/magic/inv.mag` (ee2d7da1…)
  - `05_magic/cells/plan_tools/` (cellplan.py 8f3c76bb…, plan_report.py 45d5a180…)
  - `05_magic/cells/gate3_scripts/check_plan_notches.py` (948ff289…)
  - `05_magic/docs/step5f_cla4_layout_proposal.md` (ddce7de8…)
