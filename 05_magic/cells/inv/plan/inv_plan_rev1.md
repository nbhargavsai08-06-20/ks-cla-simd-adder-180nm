# Step 5C: INV plan, revision 1 (for approval; nothing drawn)

**Bhargav Sai N, 2025102032.** New file. `inv_plan.md`, `make_inv_plan.py`, `inv_stick.png` and `inv_plan_dimensioned.png` (rev 0) are kept unchanged. **Where this file and rev 0 differ, this file wins.**

Files for this revision (same folder):

| File | Contents |
|---|---|
| `make_inv_plan_rev1.py` | Generator: rectangle table, cut generation, 69 automatic geometry checks, both figures |
| `inv_plan_rev1_dimensioned.png` | To-scale plan. Every rectangle is numbered, and the generated contact cuts are drawn as black squares |
| `inv_stick_rev1.png` | Stick diagram, now showing the metal1 input |
| `inv_plan_rev1_checks.txt` | Output of the checks: **69 checks, 0 FAIL** on the *plan* geometry |

**This is not a DRC result.** Only Magic's DRC log on the drawn cell counts.

Unchanged from rev 0:
- Wn = 10 λ, Wp = 20 λ, L = 2 λ
- H = 94 λ, W = 24 λ
- wells, rails and ties
- pin order `in out vdd gnd`
- AS/AD/PS/PD hand calculations (rev 0 §5)

## How Magic represents contacts (the basis for all three corrections)

| Fact | Tech-file evidence |
|---|---|
| A contact tile is a stacked type: `ndc` = ndiff + metal1, `pdc` = pdiff + metal1, `pc` = poly + metal1. The tile itself contains the lower layer and the metal. | contact section L148 (`pc poly metal1`), L151 (`ndc ndiff metal1`), L152 (`pdc pdiff metal1`) |
| Touching tiles of connected types are one net. Diffusion and its contacts connect (L491); poly, gates and pc connect (L492). | connect section L491, L492 |
| On the mask, active (CAA) is the **union** of diffusion, transistor and contact tiles. | cifoutput L641 `layer CAA diff,ndiff,…,nfet,…,ndc/a,…,pdc/a` |
| Cuts are **generated inside** each contact tile with `squares 09 18 36` (scalefactor 9 per λ): 1 λ border, 2 λ cut, 4 λ separation. So the cut is always enclosed by 1 λ of the tile's own diffusion/poly and metal1. | L649–650 (ndc cuts), L653–654 (pdc), L661–662 (pc), L657 (CPG includes `pc/a`) |
| E0 evidence [Meas]: E0 used rev-0-style geometry, with ndiff abutting ndc and pc abutting the gate. It passed DRC with 0 errors, and the extraction put both gates on net `in` and the source/drain on the correct nets. | `05_magic/e0/run2/e0_inv_C.mag`, `.ext`, `e0_check.log` |

So rev 0 was electrically and mask-equivalent under Magic's own rules. Rev 1 still adopts all three corrections, for three reasons:
- The drawing intent becomes explicit: continuous diffusion, a real poly overlap, and a defined metal pin.
- The poly contact gains extra margin.
- The input gets a landing pad that can later take a metal2 via.

## C1: diffusion and contact geometry

**Change:** each device's diffusion is drawn as **one continuous rectangle** covering source, channel and drain. The contacts are then painted on top of it. In Magic, painting `ndc` over `ndiff` replaces that area with the contact type, so the mask active area is the full rectangle (L641).

| # | Layer | x1 | y1 | x2 | y2 |
|---|---|---|---|---|---|
| 3 | ndiff | 6 | 11 | 18 | 21 |
| 4 | pdiff | 6 | 43 | 18 | 63 |
| 5 / 6 | ndc | 6 / 14 | 11 | 10 / 18 | 21 |
| 7 / 8 | pdc | 6 / 14 | 43 | 10 / 18 | 63 |

Checks:

| Check | Value | Minimum | Rule line |
|---|---|---|---|
| Contact tiles inside the continuous diffusion | yes (all 4) | n/a | L641 |
| Contact tile width | 4 | 4 | "Diffusion contact width < 4" L12946–12947 |
| Cuts per contact (generated) | ndc 2, pdc 3, ties 1 | ≥ 1 | L650, L654 |
| Diffusion enclosure of every cut | 1 | 1 | L650/L654 border; generic-contact analogue "Poly,Diffusion overlap of GC contact < 1 (Mosis #5.2)" L13291–13292 |
| Metal1 enclosure of every cut | 1 | 1 | contact tile includes metal1 (L151–152) |
| Gate to contact tile | 1 (so gate to cut = 2) | 1 | "N-Transistor,P-Transistor spacing to Diffusion contact < 1 (Mosis #6.4)" L13393–13394 |
| Diffusion past the gate | 5 | 4 | "N-Diffusion,P-Diffusion overhang of Transistor < 4 (Mosis #3.4)" L13175 |
| Contact to contact, same diffusion | 4 | 2 | "Diffusion contact spacing < 2 (Mosis #6.3)" L13330–13331 |
| p-tie to ndiff / n-tie to pdiff | 4 / 24 | 4 | "Diffusion spacing to Diffusion contact < 4 (Mosis #6.5.b)" L13402–13403; L13154, L13157 |

The generated cut positions (λ) are listed in `inv_plan_rev1_checks.txt`. For example, the NMOS source cuts are at (7,12)–(9,14) and (7,18)–(9,20).

AS/AD/PS/PD are unchanged (the S/D length is still 5 λ):
- NMOS: 0.405 µm² / 2.70 µm
- PMOS: 0.81 µm² / 4.50 µm

## C2: poly contact overlap

**Change:** a **poly landing pad** joins the gate and surrounds the poly contact. The contact sits fully on poly instead of touching the gate at one edge.

| # | Layer | x1 | y1 | x2 | y2 | |
|---|---|---|---|---|---|---|
| 11 | poly | 11 | 8 | 13 | 66 | gate (unchanged) |
| 12 | poly | **6** | **34** | **13** | **40** | **new pad**, overlapping the gate column by its full 2 λ width (x = 11..13) |
| 13 | pc | 7 | 35 | 11 | 39 | unchanged; now inside the pad |

Checks:

| Check | Value | Minimum | Rule line |
|---|---|---|---|
| pc inside poly (pad) | yes | n/a | pc = poly + metal1 L148; connect L492 |
| Poly pad beyond the pc tile (left, top, bottom) | 1 | design margin | n/a |
| **Poly enclosure of the pc cut** (pad + gate) | **2** (left/top/bottom), 3 (right) | 1 | CCP `squares 09 18 36` L661–662 |
| Pad overlap of the gate column | 2 (the full gate width) | n/a | same net; "Poly spacing to Poly contact < 4 … touching_ok (Mosis #5.5.b)" L13318–13319 |
| pc tile size | 4 × 4 | 4 | "Poly contact width < 4 (Mosis #5.1)" L12925–12926 |
| pc to diffusion contact (pdc above) | 4 | 2 | "pc/a … spacing to ndc/a, … pdc/a … < 2 (Mosis #6.7)" L13405–13406 |
| pc to diffusion | 4 | 1 | "Diffusion spacing to Poly contact < 1 (Mosis #6.5.b)" L13399–13400 |
| Poly pad to pdiff/pdc (above) | 3 | 1 | "Poly spacing to Diffusion < 1 (Mosis #3.5)" L13177–13178 |
| Poly pad to ndiff/ndc (below) | 13 | 1 | L13177–13178 |
| Pad makes no extra transistor | does not overlap diffusion | n/a | n/a |

Small side effect: the pad adds poly area to net `in`. Extraction will capture that capacitance [to be measured, not estimated].

## C3: metal1 input landing pad

**Change:** an explicit metal1 pad over the poly contact carries the `in` port label.

| # | Layer | x1 | y1 | x2 | y2 |
|---|---|---|---|---|---|
| 19 | m1 | **4** | **34** | **11** | **40** |

The pad is 7 × 6 λ, which leaves room for a later 5 × 5 metal2 via (m2c width 5, L12986) without redrawing.

| Check | Value | Minimum | Rule line |
|---|---|---|---|
| Pad covers the pc metal; metal1 enclosure of the cut | yes; 1 | 1 | pc tile metal1 (L148) |
| Pad width (smallest side) | 6 | 3 | "Metal1 width < 3 (Mosis #7.1)" L12980 |
| **Pad to output strap #18** (x = 11 → 14) | **3** | 3 | "Metal1 spacing < 3 (Mosis #7.2)" L13409 |
| Pad to PMOS contacts #7/#8 (y = 40 → 43) | 3 | 3 | L13409 |
| Pad to NMOS contacts #5/#6 | 13 | 3 | L13409 |
| Pad to source straps, rails | ≥ 23 | 3 | L13409 |
| Pad to left cell edge | 4 (a neighbour's nearest metal1 is ≥ 6 from its own edge, so ≥ 10 apart) | 3 | L13409 |

The pad-to-output spacing is exactly at the minimum (3 λ). It cannot grow without moving the output strap or widening the cell. I recommend leaving it at the minimum and letting DRC confirm it.

**Labels / ports (port order 1–4 = `cells_4f.sp`):**

| Port | Label | Layer | Rectangle |
|---|---|---|---|
| 1 | `in` | m1 | (4,34)–(11,40) **(moved to the pad)** |
| 2 | `out` | m1 | (14,28)–(18,32) |
| 3 | `vdd` | m1 | (0,86)–(24,94) |
| 4 | `gnd` | m1 | (0,0)–(24,8) |

## Full rectangle table, rev 1 (paint in this order)

| # | Layer | x1 | y1 | x2 | y2 | Purpose |
|---|---|---|---|---|---|---|
| 1 | pwell | 0 | 0 | 24 | 37 | p-well |
| 2 | nwell | 0 | 37 | 24 | 94 | n-well |
| 3 | ndiff | 6 | 11 | 18 | 21 | nMOS diffusion (continuous) |
| 4 | pdiff | 6 | 43 | 18 | 63 | pMOS diffusion (continuous) |
| 5 | ndc | 6 | 11 | 10 | 21 | nMOS source contact |
| 6 | ndc | 14 | 11 | 18 | 21 | nMOS drain contact |
| 7 | pdc | 6 | 43 | 10 | 63 | pMOS source contact |
| 8 | pdc | 14 | 43 | 18 | 63 | pMOS drain contact |
| 9 | psc | 6 | 3 | 10 | 7 | p-substrate tie |
| 10 | nsc | 6 | 87 | 10 | 91 | n-well tie |
| 11 | poly | 11 | 8 | 13 | 66 | gate |
| 12 | poly | 6 | 34 | 13 | 40 | input poly pad |
| 13 | pc | 7 | 35 | 11 | 39 | input poly contact |
| 14 | m1 | 0 | 0 | 24 | 8 | GND rail |
| 15 | m1 | 0 | 86 | 24 | 94 | VDD rail |
| 16 | m1 | 6 | 8 | 10 | 11 | nMOS source to GND |
| 17 | m1 | 6 | 63 | 10 | 86 | pMOS source to VDD |
| 18 | m1 | 14 | 21 | 18 | 43 | output strap |
| 19 | m1 | 4 | 34 | 11 | 40 | input metal1 pad |

Bounding box: still 24 × 94 λ = 2.16 × 8.46 µm, area 18.27 µm² [Derived from the plan].

## Limits of these checks

The script checks the rules listed above, using a conservative square-corner (Chebyshev) gap. It does **not** model every rule in the tech file (for example select-layer generation or well-edge interactions). Magic's DRC on the drawn cell is the only pass criterion.
