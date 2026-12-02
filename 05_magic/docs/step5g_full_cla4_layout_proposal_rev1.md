# Step 5G rev1: full registered CLA4 layout, revised proposal

Bhargav Sai N, 2025102032. Written 9 Nov 2026. **Proposal only.** Nothing was drawn, no Magic cell was opened or edited, and nothing was extracted, simulated or installed. This file is the only new project file. No existing file, README included, was changed.

This revision answers the five review issues on `05_magic/docs/step5g_full_cla4_layout_proposal.md` (md5 `bfbc3a749ed90f56db7d1a0c3ff1cb6f`, read-only). Everything in Step 5G that is not mentioned here stays as written there.

**Approved decisions that are kept.** None of these is reopened:
- TSPC11 option A (accepted 9 Nov);
- L1–L13 (5F) and T1–T9 (5F-T);
- the CLA4 logic, register count (14), cell library and transistor sizes;
- the five-row bit-sliced floorplan.

The one placement change in this revision (XRCI moved 20 λ to the right, inside the same row) is justified in §5.4. The K1–K7 decisions of Step 5G were never approved, so they are listed again in §8 with their status, together with one new decision, K8 (§5.7).

**Labels**

| Label | Meaning |
|---|---|
| [Meas] | Read from an accepted `.mag` file, a netlist, the tech file or a textbook page |
| [Sim] | Existing ngspice result (4F pre-layout: ngspice-42; 5C–5F-T post-layout cells: WSL ngspice-45.2) |
| [Derived] | Arithmetic on [Meas]/[Sim] values done in this step |
| [Plan check] | Result of the scratch raster checker of §5.6 on the planned rectangles. **It is a rule model, not Magic DRC or extraction.** |
| [Est] | Estimate. Not a result. |
| [Assump] | Assumption, stated where it is used |
| **[Unresolved]** | Cannot be settled from the material available; needs TA confirmation or a later measurement |
| [Lnnnn] | `SCN6M_DEEP.09.tech27`, line nnnn (read in place) |
| [W&H p.n] | Weste & Harris, *CMOS VLSI Design*, 4th ed. [B1], page n |

Coordinates are in λ (1 λ = 0.09 µm). The block origin is its lower-left corner. MX means mirrored about the row's horizontal axis: a local box (x0, y0, x1, y1) in a row with base Y, at instance x X, maps to (X + x0, Y + 94 − y1, X + x1, Y + 94 − y0). Via positions are given as the lower-left corner of the 5 × 5 contact.

---

## 1. Change log against Step 5G

| # | Item | Step 5G said | Rev1 says | Issue |
|---|---|---|---|---|
| 1 | Different-potential n-well spacing (K2) | 18 λ from recollection of MOSIS rule 1.2, presented as the conservative choice | **[Unresolved] for the DEEP rules.** The only authoritative value found is **SUBM rule 1.2 = 18 λ** [W&H inside back cover]. No DEEP table is available locally, and the deck has no such rule. The layout is **not** called fabrication-safe on the strength of the 6 λ same-potential rule. TA confirmation is requested (Q1, Q2). | 1 |
| 2 | Block width | 788 λ (gap 18) and 694 λ (gap 6) | **W(g) = max(602 + 9g, 686) + 24** for the rev1 placement. g = 18 gives 788 λ (unchanged). g = 6 gives **710 λ**, not 694. The 694 λ figure was correct for the Step 5G placement, but that placement cannot be routed (§5.4). **The final width waits for K2.** | 2 |
| 3 | 5G placement-table consistency | n/a | Rechecked: the 5G R5 table, slot rule and 788 λ agree; every 5G row sums to 788 λ. | 2 |
| 4 | Q → load-INV jumpers | m1 at y 54–60, "about 33 λ" | **All 5 audited from the accepted `.mag` geometry and the MX transform.** Rectangle (X + 84, 54, X + 112, 60), **28 λ long**, 6 λ wide; 33.5 λ is the centre-to-centre distance. The closest other-net metal1 is the load INV's VDDL source contact, **exactly 3 λ** away (= the metal1 spacing). [Plan check]: 0 width and 0 spacing violations, each q connected to its INV input, no other net merged. Legal as proposed. | 3 |
| 5 | Routing | channel model; 33 metal2 conflicts; MID channel 11/11 | **A complete rectangle-level route** (130 pin vias, 116 signal m3c, 52 nets plus the clock and the supply buses). **0 conflicts, 0 width/spacing violations on m1/m2/m3, 0 stacked vias, 0 shorts, 0 opens** [Plan check]. Every one of the 33 5G conflicts is in the table of §5.5 with its fix. The MID band uses 6 track positions and has 4 free; 8 spare tracks in all; metal4 is not used. | 4 |
| 6 | Pin vias | all at the nominal (label) position | 126 of 130 signal pin vias moved to other **legal** positions (§5.1). 79 short parent metal1 stubs (581 λ in all) join a via to its pin where the pad itself has no room; no cell is changed. | 4 |
| 6a | **Via over cell contacts (new finding)** | not considered | The deck composes an m2c painted over a poly or diffusion contact into a stacked contact, and forbids a stacked contact that touches a pc/pdc/ndc or an m2c [L13351–L13378, Mosis #6.3]. **Every nominal input via of 5F/5G sits partly on the pin's poly contact, so it would be illegal.** In rev1, 98 of 130 pin vias and all 14 clock vias are clear of every cell contact. **32 pins cannot be reached any other way:** the a and c inputs of every AOI21 and OAI21. They are **[Unresolved]** until a one-cell Magic DRC test (decision K8, §5.7). | 4 |
| 7 | Metal2 drop width | 3 λ wire between 5 λ vias | **5 λ everywhere.** 3 λ necks between 5 λ contacts left 1 λ same-net notches (299 violation pixels in the checker), which Magic flags as spacing errors. | 4 |
| 8 | XRCI position | x 576–666 (abutting XRB0) | **x 596–686** (+20 λ, same row, 20 λ VDDI filler). This was the only way found to clear the qcin drop from the C̄in output via (5G conflict 24 is a short against XCI's own metal1). W is unchanged at g = 18. | 4 |
| 9 | q_k nets | m2 to both the TSPC q and the INV in | m2 only from the TSPC q to the bottom pin; the INV is fed by the m1 jumper alone | 3, 4 |
| 10 | Wire C | route model 11,974 λ, 129–215 fF | **Routed 9,617 λ (m2 + m3), 103.9–173.1 fF** [Est on a [Plan check] route] | 4 |
| 11 | Hold margin B6 | FO1 tCQ (78.06 ps) used as if it were the in-circuit value | **Withdrawn.** Hold is computed per launching register at its own measured load (§6). | 5 |
| 12 | Timing tables | FO1 and loaded values mixed in one table | Separate tables for measured FO1, 100 λ and 190 λ tCQ. The conventional and handout budgets are separate, and so are the unmeasured items. | 5 |

---

## 2. Issue 1: n-well spacing at different potential (K2)

### 2.1 What the layout needs

- In R5, each output register (TSPC11, n-well and pMOS bulk on **VDDO**) sits next to its load inverter (n-well on **VDDL**) [L2, L3, D6 approved].
- The two supplies are separate nets, both nominally 1.8 V. Their n-wells must not touch, or LVS sees vddo = vddl.
- So R5 has 10 n-well breaks, plus the two row ends. All other rows have one well per supply, and different-supply wells there are 74 λ apart (5G §4.2) [Derived].

### 2.2 Sources searched

| Source | What it says | Status |
|---|---|---|
| `SCN6M_DEEP.09.tech27` DRC section | Well spacing 6 λ **for the same well type, any net** [L13091/L13094, comment "Mosis #1.3"]. **No rule for wells at different potential.** Magic DRC therefore cannot check rule 1.2. | [Meas] |
| W&H 4th ed., inside back cover, "MOSIS SUBM design rules (3 metal, 1 poly with stacked vias & alternate contact rules)" | **Rule 1.1** well width 12 λ; **rule 1.2 "Spacing to well at different potential" = 18 λ**; **rule 1.3 "Spacing to well at same potential" = 6 λ** | [Meas], authoritative for **SUBM** |
| W&H §3.3.3, p.117 | "SCMOS, SUBM, and DEEP, which are progressively more conservative … the conservative DEEP rules could be fabricated on any of the MOSIS processes" | [Meas]. Qualitative only: no DEEP values are given. |
| W&H §3.3 (example micron-rule table) | Rule 1.2 = 0.7 µm | Example for another process. Not used. |
| W&H text before §3.3 | "Where wells are connected to different potentials (say in analog circuits), the spacing rules may differ from equipotential wells" | [Meas] |
| MOSIS SCMOS rule document (DEEP column) | **Not available locally.** There is no network access to fetch it, and fetching it was not part of this step. | **[Unresolved]** |

### 2.3 Conclusion on K2

1. **The DEEP value of rule 1.2 is [Unresolved].** The deck matches the DEEP set (λ = 0.09 µm, 5A audit), but neither the deck nor any local document gives DEEP rule 1.2.
2. **18 λ is the verified SUBM value** [W&H inside back cover]. W&H says DEEP is at least as conservative as SUBM in general. That is not proof that DEEP rule 1.2 is also 18 λ: DEEP rules are larger in λ for some layers.
3. **The 6 λ same-potential rule [L13091] is not enough.** A layout with a 6 λ VDDO/VDDL gap is not claimed to be fabrication-safe. It would pass Magic DRC only because the deck has no rule 1.2.
4. **A second open point (Q2):** VDDO and VDDL are both 1.8 V. Whether MOSIS treats two separately connected 1.8 V wells as "different potential" is a fabrication-policy question. Only the TA (or the MOSIS document) can answer it.
5. **Proposal while K2 is open:**
   - Every drawing step that does not depend on the R5 gap can go ahead after review (§8).
   - The R5 gap g is a single parameter in the placement and routing scripts.
   - If the TA gives a DEEP rule-1.2 value r, then g = max(r, 6) is used and the width follows from §3. **No width is claimed final until then.**
6. **Check at drawing time:** a script measures every VDDO/VDDL n-well gap in the drawn `.mag`, because Magic DRC cannot.

---

## 3. Issue 2: floorplan width, recomputed

### 3.1 Inputs [Meas]

- Cell widths, from the gnd rlabel of each accepted `.mag`: TSPC11 90, INV 24, NAND2 32, NOR2 32, AOI21 42, OAI21 42.
- Edge columns: left 32 λ (GND strap at x 4–12 and clock spine at x 18–24, with 6 λ of clearance to the first cell at 32); right 24 λ (GND strap at W − 20…W − 12, VDDC/VDDI stubs at W − 8…W − 2).

### 3.2 R5 placement as a function of the gap g [Derived]

Each slot is TSPC 90 + g + INV 24 + g = 114 + 2g. Slot i (i = 0 Cout, 1–4 = S3…S0) puts its TSPC at x_i = 32 + i(114 + 2g) and its INV at x_i + 90 + g.

The last INV (i = 4) ends at:

32 + 4(114 + 2g) + 90 + g + 24 = **602 + 9g**.

### 3.3 Row ends in R1–R4 (independent of g) [Derived]

| Row | Last cell | Ends at |
|---|---|---|
| R1 | XRA0 = 530 − 35 = 495, + 90 | 585 |
| R2, 5G | XRCI = XRB0 + 90 = 486 + 90 = 576, + 90 | 666 |
| R2, **rev1** | XRCI = 576 + 20 = 596, + 90 | **686** |
| R3 | XCI 646 + 24 | 670 |
| R4 | XS0o 562 + 42 | 604 |

### 3.4 Width

W(g) = max(602 + 9g, R1–R4 maximum) + 24.

| Case | R5 end | R1–R4 max | W (λ) | W × H (H = 470) |
|---|---|---|---|---|
| 5G placement, g = 18 | 602 + 162 = 764 | 670 | 764 + 24 = **788** | 370,360 λ² = 2,999.9 µm² |
| 5G placement, g = 6 | 602 + 54 = 656 | 670 (R3) | 670 + 24 = **694** ✓ (5G figure confirmed) | 326,180 λ² = 2,642.1 µm² |
| **rev1, g = 18** | 764 | 686 | **788** | 2,999.9 µm² |
| rev1, g = 12 | 710 | 686 | 734 | 2,794.3 µm² |
| rev1, g = 10 | 692 | 686 | 716 | 2,725.8 µm² |
| **rev1, g = 6** | 656 | 686 (R2) | **710** | 2,703.0 µm² |

- With rev1, R5 sets the width when 602 + 9g ≥ 686, i.e. g ≥ 9.33, so g ≥ 10. For 5G the crossover was g ≥ 8 (602 + 9g ≥ 670).
- **The 5G alternative of 694 λ is arithmetically right for the 5G placement.** That placement is not routable without a cell change (§5.4), so for a 6 λ gap the correct figure is now 710 λ.
- **Check of 5G against its own table.** The R5 x-ranges of 5G §4.4 (32–122, 140–164, …, 740–764) follow the slot rule at g = 18. 764 + 24 = 788 equals the stated W. In 5G §4.5 every row's cells plus fillers sum to 788 (R1 360 + 428, R2 450 + 338, R3 584 + 204, R4 496 + 292, R5 570 + 218). No inconsistency was found.
- **Height** is 5 × 94 = 470 λ for any g [Derived].
- **Final width: blocked on K2** (§2.3). 788 λ holds only if g = 18 is confirmed or required.

---

## 4. Issue 3: R5 output-register → load-INV metal1 jumpers

### 4.1 Geometry from the accepted cells [Meas]

R5 base Y = 0, MX, so global y = 94 − local y.

| Shape | Cell (local) | Transformed (global, slot X = TSPC x) |
|---|---|---|
| TSPC11 q label | tspc11 (80, 28, 84, 32) | (X + 80, 62, X + 84, 66) |
| TSPC11 q metal1 strap | (80, 11, 84, 21) ∪ (80, 21, 84, 43) ∪ (80, 43, 84, 63) | x X + 80…84, y 31–83 |
| TSPC11 metal1 right of x 84 | none except the rails (6 λ to the cell edge) | n/a |
| INV in label / pad | inv (4, 34, 11, 40) (pad pieces (4,34,11,35), (4,35,7,39), (4,39,11,40) + pc (7,35,11,39)) | (X + 112, 54, X + 119, 60) with the INV at X + 90 + g = X + 108 |
| INV VDDL source pdc (other net) | (6, 43, 10, 63) | (X + 114, 31, X + 118, 51) |
| INV drain ndc / pdc, out strap | (14, …) | x ≥ X + 122 |
| R5 rails | GND m1 y 86–94 (continuous); VDDO/VDDL m1 y 0–8 (segments) | n/a |

### 4.2 Jumper, per slot [Derived]

Metal1 rectangle (X + 84, 54, X + 112, 60): length 28 λ, width 6 λ (≥ 3 [L12979]). It starts on the q strap's right edge (abutting, same layer) and ends on the left edge of the INV in pad.

| Slot | TSPC (X) | INV x | Jumper (global) | q strap | INV in pad |
|---|---|---|---|---|---|
| Cout | XRCO 32 | XLCO 140 | (116, 54, 144, 60) | x 112–116 | (144, 54, 151, 60) |
| S3 | XRS3 182 | XLS3 290 | (266, 54, 294, 60) | 262–266 | (294, 54, 301, 60) |
| S2 | XRS2 332 | XLS2 440 | (416, 54, 444, 60) | 412–416 | (444, 54, 451, 60) |
| S1 | XRS1 482 | XLS1 590 | (566, 54, 594, 60) | 562–566 | (594, 54, 601, 60) |
| S0 | XRS0 632 | XLS0 740 | (716, 54, 744, 60) | 712–716 | (744, 54, 751, 60) |

### 4.3 Clearances and checks

- **Other-net metal1:**
  - The closest is the INV VDDL source pdc at y 31–51, **3 λ** below the jumper (= metal1 spacing 3 [L13408]): legal with no margin.
  - Next is TSPC internal metal1 at (X + 40…77, 54–55), which is 7 λ away.
- **Rails:** VDD segments y 0–8 (46 λ away) and GND y 86–94 (26 λ away).
- **Wells:** metal1 has no well rule. The jumper crosses the VDDO/VDDL n-well break (X + 90 … X + 108), which is p-well filler. That is allowed.
- **Other routing layers:** the q m2 drop (X + 80…85, y 0–68) and the R5 clock m2 stub (X + 45…48) are on metal2. No via is added under the jumper.
- **[Plan check], R5 with all 5 jumpers:**
  - metal1 width violations 0, spacing violations 0;
  - components 51 → 46: exactly one merge per slot (q with INV in);
  - each q label reaches its INV in label.
- **Self-test:** a jumper with a 2 λ gap gives 12 spacing-violation pixels; a 2 λ-wide jumper gives 56 width-violation pixels. Both are caught.
- **Verdict:** the 5G jumper route is legal as proposed. The length is 28 λ (5G's "about 33 λ" was the centre-to-centre distance). No correction is needed.
- **Dependence on K2:** the jumper length is g + 10 λ. It stays in the same y band for any g ≥ 6, so the check holds for any K2 outcome. It will be re-run once g is fixed.

---

## 5. Issue 4: routing plan, conflicts recomputed and resolved

### 5.1 Method

- **Inputs:** the placement of §5.4 (rev1); the accepted `.mag` metal1 of all 48 instances; the netlists `cla4_core.sp` and `cla4_reg.sp`. All are read-only copies with md5s equal to the PC files.
- **Layers** (L6): metal2 vertical, metal3 horizontal.
  - Every signal pin gets an m2c on its metal1.
  - A metal2 drop, **5 λ wide**, runs from the m2c to the net's track, where an m3c (5 × 5) joins it to a metal3 trunk 3 λ high.
  - Top pins (a, b, cin) and bottom pins (q, qc) are straight metal2 drops to the edge.
- **Rules** [L12979/L12980 m1 3/3; L12985/L12986 m2c 5; L13010/L13436 m2 3/4; L13016 m3c 5; L13025/L13469 m3 3/4]:
  - Magic's m2c and m3c contact types include their metal enclosure, so enclosure is met by construction.
  - No m2c is placed on top of an m3c (no stacked via).
- **Legal via positions** (from `calib.py` and `calib_stub.py`, scratch). A 5 × 5 m2c position, with an optional straight parent metal1 stub of up to 30 λ, is legal for a pin when all of these hold:
  1. the via and stub touch only that pin's metal1 component;
  2. the cell's metal1 plus the via and stub has 0 width and 0 spacing violations;
  3. the number of metal1 components does not change;
  4. **the via is at least 1 λ from every cell contact (pc, ndc, pdc, psc, nsc).** This keeps it out of the stacked-contact rules of §5.7.

  Counts per pin, as "direct / with a stub", under rule 4:

  | Cell | Pin counts |
  |---|---|
  | INV | in 17 / 47, out 93 / 173 |
  | NAND2 | a 14 / 0, b 14 / 0, y 20 / 90 |
  | NOR2 | a 17 / 47, b 17 / 47, y 78 / 220 |
  | AOI21 | **a 0 / 0**, b 0 / 20, **c 0 / 0**, y 94 / 165 |
  | OAI21 | **a 0 / 0**, b 0 / 10, **c 0 / 0**, y 169 / 209 |
  | TSPC11 | d 0 / 60, clk 0 / 15, q 93 / 182 |

  For the AOI21/OAI21 a and c pins, which have no rule-4 site at all, the router falls back to the rule 1–3 set (AOI21 a 14, c 10; OAI21 a 9, c 10). Every such site lies on the pin's own poly contact (§5.7).
- **Search:** a min-conflict router (`router.py`, scratch) chooses one track per net from 37 candidate positions (y 62–404, pitch 9, clock-trunk bands excluded) and one legal via per pin. A conflict is two different-net shapes on one layer closer than 4 λ or touching, or a stacked via.
- **Independent full check:** `verify.py`, scratch, rasterises everything.

### 5.2 Fixed (non-signal) geometry, unchanged from 5G §6 except where noted

| Net | Geometry (global λ) |
|---|---|
| GND | m2 straps (4, 86, 12, 470) and (768, 86, 776, 470); m2c at y 89, 279, 464 on each |
| VDDC / VDDI | m2 stubs (780, 180, 786, 196) / (780, 368, 786, 384) with m2c (781, 185) / (781, 373) |
| VDDO | m3 bus (0, 0, 764, 8); at each TSPC: m2c (X + 30, 1), m2 (X + 30…43, 1…6), m3c (X + 38, 1) |
| VDDL | m3 bus (0, 12, 764, 17); at each INV: m2c (X + 14, 1), m2 riser (X + 15…18, 1…17), m3c (X + 14, 12) |
| clk | spine m2 (18, 28, 24, 428); trunks m3 R1 (18, 422, 549, 428), **R2 (0, 342, 650, 348)** (it also forms the pin; it reaches 650 because RCI moved), R5 (18, 28, 686, 34); m3c at the spine; per register: m2c at local (49, 51), just right of the clk pad and 1 λ clear of its poly contact (44, 52, 48, 56), joined to the pad by a 1 × 5 λ parent metal1 stub, then an m3c on the trunk and a 3 λ m2 stub |

### 5.3 Per-net route table [Plan check geometry; wire C Est]

- Lengths are the sums of the planned metal2 (y extent) and metal3 (x extent) rectangles.
- Wire C = length × 0.09 µm/λ × 0.12–0.20 fF/µm (the 5F §6.2 bracket [Est]). Gate fF is from 5G §5.2.
- Via positions are lower-left corners, "nominal → used". A single value means the nominal position was used.
- The track y is the metal3 trunk centre.

| Net | Class | m3 trunk: track centre y; x span | m2 (λ) | m3 (λ) | Total (λ) | HPWL (λ) | Wire C fF [Est] | Gate fF | Pin vias, lower-left (nominal → used) |
|---|---|---|---|---|---|---|---|---|---|
| cinb | trunk | 208.5; 39–664 | 135 | 625 | 760 | 738.0 | 8.2–13.7 | 18.0 | XCI.out (660,250)→(659,199); XG10.b (613,243)→(608,242); XG40.b (44,128)→(39,129) |
| qcin | trunk | 145.5; 458–686 | 307 | 228 | 535 | 393.0 | 5.8–9.6 | 28.5 | XCI.in (651,243)→(646,239); XG20.b (463,128)→(458,129); XRCI.q (676,308)→(681,293); XS0n.a (552,128)→(557,132); XS0o.a (580,128)→(579,132) |
| p21 | trunk | 100.5; 196–514 | 169 | 318 | 487 | 432.0 | 5.3–8.8 | 15.0 | XG20.a (472,128)→(471,124); XP21.y (509,252)→(509,199); XP41.b (201,128)→(196,125) |
| pb3 | trunk | 217.5; 200–373 | 295 | 173 | 468 | 282.0 | 5.1–8.4 | 40.5 | XG32.a (322,243)→(321,239); XP3.y (297,237)→(296,220); XP32.a (368,243)→(368,248); XP43.b (201,243)→(200,248); XS2n.b (235,128)→(231,131); XS2o.b (271,128)→(266,129) |
| pb2 | trunk | 226.5; 350–527 | 277 | 177 | 454 | 282.0 | 4.9–8.2 | 39.0 | XG21.a (472,243)→(471,239); XP2.y (447,237)→(447,219); XP21.a (518,243)→(522,240); XP32.b (351,243)→(350,248); XS1n.b (385,128)→(380,132); XS1o.b (421,128)→(416,129) |
| g10 | trunk | 154.5; 322–622 | 130 | 300 | 430 | 426.0 | 4.6–7.7 | 24.0 | XG10.y (639,237)→(617,199); XG30.a (322,128)→(322,129); XS1n.a (402,128)→(407,132); XS1o.a (430,128)→(429,132) |
| g21 | trunk | 163.5; 172–485 | 117 | 313 | 430 | 426.0 | 4.6–7.7 | 16.5 | XG20.c (481,128)→(480,129); XG21.y (489,237)→(470,199); XG41.a (172,128)→(172,129) |
| pb4 | trunk | 226.5; 81–227 | 249 | 146 | 395 | 248.0 | 4.3–7.1 | 33.0 | XG43.a (172,243)→(171,239); XP4.y (147,237)→(147,219); XP43.a (218,243)→(222,240); XS3n.b (85,128)→(81,131); XS3o.b (121,128)→(116,129) |
| pb1 | trunk | 217.5; 500–626 | 256 | 126 | 382 | 236.0 | 4.1–6.9 | 31.5 | XG10.a (622,243)→(621,239); XP1.y (597,237)→(596,220); XP21.b (501,243)→(500,248); XS0n.b (535,128)→(530,132); XS0o.b (571,128)→(566,129) |
| c2b | trunk | 118.5; 255–494 | 38 | 239 | 277 | 241.0 | 3.0–5.0 | 16.5 | XG20.y (489,124); XS2n.a (252,128)→(255,123); XS2o.a (280,128)→(279,124) |
| c3b | trunk | 109.5; 107–322 | 53 | 215 | 268 | 241.0 | 2.9–4.8 | 16.5 | XG30.y (339,124)→(317,120); XS3n.a (102,128)→(107,115); XS3o.a (130,128)→(129,124) |
| gb2 | trunk | 253.5; 308–485 | 59 | 177 | 236 | 176.0 | 2.5–4.2 | 21.0 | XG2.y (393,251)→(393,266); XG21.c (481,243)→(480,243); XG32.b (313,243)→(308,243); XP2.c (439,243) |
| gb1 | trunk | 235.5; 458–635 | 56 | 177 | 233 | 176.0 | 2.5–4.2 | 21.0 | XG1.y (543,251)→(545,248); XG10.c (631,243)→(630,239); XG21.b (463,243)→(458,242); XP1.c (589,243)→(589,239) |
| gb3 | trunk | 235.5; 158–335 | 56 | 177 | 233 | 176.0 | 2.5–4.2 | 21.0 | XG3.y (243,251)→(245,248); XG32.c (331,243)→(330,239); XG43.b (163,243)→(158,242); XP3.c (289,243)→(289,239) |
| qa1 | trunk | 262.5; 407–434 | 173 | 27 | 200 | 224.0 | 2.2–3.6 | 15.0 | XG2.a (402,243)→(407,246); XP2.a (430,243)→(429,243); XRA1.q (425,439)→(425,387) |
| qa0 | trunk | 253.5; 557–584 | 164 | 27 | 191 | 224.0 | 2.1–3.4 | 15.0 | XG1.a (552,243)→(557,246); XP1.a (580,243)→(579,243); XRA0.q (575,439)→(575,387) |
| qa2 | trunk | 253.5; 257–284 | 164 | 27 | 191 | 224.0 | 2.1–3.4 | 15.0 | XG3.a (252,243)→(257,246); XP3.a (280,243)→(279,243); XRA2.q (275,439)→(275,387) |
| qa3 | trunk | 253.5; 107–134 | 164 | 27 | 191 | 224.0 | 2.1–3.4 | 15.0 | XG4.a (102,243)→(107,246); XP4.a (130,243)→(129,243); XRA3.q (125,439)→(125,387) |
| p41b | trunk | 118.5; 53–216 | 27 | 163 | 190 | 164.0 | 2.1–3.4 | 9.0 | XG40.a (53,128); XP41.y (209,120)→(211,121) |
| gb4 | trunk | 217.5; 94–185 | 79 | 91 | 170 | 96.0 | 1.8–3.1 | 12.0 | XG4.y (93,251)→(94,199); XG43.c (181,243)→(180,239); XP4.c (139,243)→(138,239) |
| p43 | trunk | 145.5; 158–227 | 97 | 69 | 166 | 179.0 | 1.8–3.0 | 15.0 | XG41.b (163,128)→(158,129); XP41.a (218,128)→(222,131); XP43.y (209,252)→(209,199) |
| g41b | trunk | 100.5; 62–172 | 47 | 110 | 157 | 131.0 | 1.7–2.8 | 6.0 | XG40.c (62,128); XG41.y (189,124)→(167,105) |
| b0 | top | – | 153 | 0 | 153 | 150.0 | 1.7–2.8 | 7.5 | XRB0.d (495,316)→(490,317) |
| b1 | top | – | 153 | 0 | 153 | 150.0 | 1.7–2.8 | 7.5 | XRB1.d (345,316)→(340,317) |
| b2 | top | – | 153 | 0 | 153 | 150.0 | 1.7–2.8 | 7.5 | XRB2.d (195,316)→(190,317) |
| b3 | top | – | 153 | 0 | 153 | 150.0 | 1.7–2.8 | 7.5 | XRB3.d (45,316)→(40,317) |
| qb1 | trunk | 271.5; 381–421 | 100 | 40 | 140 | 101.0 | 1.5–2.5 | 15.0 | XG2.b (385,243)→(381,245); XP2.b (421,243)→(416,243); XRB1.q (416,308)→(416,304) |
| p32 | trunk | 145.5; 308–364 | 80 | 56 | 136 | 170.0 | 1.5–2.4 | 9.0 | XG30.b (313,128)→(308,129); XP32.y (359,252)→(359,199) |
| qb0 | trunk | 262.5; 531–571 | 91 | 40 | 131 | 101.0 | 1.4–2.4 | 15.0 | XG1.b (535,243)→(531,245); XP1.b (571,243)→(566,243); XRB0.q (566,308)→(566,304) |
| qb2 | trunk | 262.5; 231–271 | 91 | 40 | 131 | 101.0 | 1.4–2.4 | 15.0 | XG3.b (235,243)→(231,245); XP3.b (271,243)→(266,243); XRB2.q (266,308)→(266,304) |
| qb3 | trunk | 262.5; 81–121 | 91 | 40 | 131 | 101.0 | 1.4–2.4 | 15.0 | XG4.b (85,243)→(81,245); XP4.b (121,243)→(116,243); XRB3.q (116,308)→(116,304) |
| cin | top | – | 119 | 0 | 119 | 150.0 | 1.3–2.1 | 7.5 | XRCI.d (605,316)→(609,351) |
| c4 | trunk | 73.5; 36–76 | 56 | 40 | 96 | 108.0 | 1.0–1.7 | 7.5 | XG40.y (70,134)→(71,105); XRCO.d (41,55)→(36,59) |
| g32 | trunk | 136.5; 331–346 | 80 | 15 | 95 | 117.0 | 1.0–1.7 | 7.5 | XG30.c (331,128)→(331,129); XG32.y (339,237)→(341,199) |
| g43 | trunk | 136.5; 181–196 | 80 | 15 | 95 | 117.0 | 1.0–1.7 | 7.5 | XG41.c (181,128)→(181,129); XG43.y (189,237)→(191,199) |
| s0 | trunk | 73.5; 599–637 | 56 | 38 | 94 | 123.0 | 1.0–1.7 | 7.5 | XRS0.d (641,55)→(632,59); XS0o.y (597,134)→(599,105) |
| s1 | trunk | 73.5; 449–487 | 56 | 38 | 94 | 123.0 | 1.0–1.7 | 7.5 | XRS1.d (491,55)→(482,59); XS1o.y (447,134)→(449,105) |
| s2 | trunk | 73.5; 299–337 | 56 | 38 | 94 | 113.0 | 1.0–1.7 | 7.5 | XRS2.d (341,55)→(332,59); XS2o.y (297,124)→(299,105) |
| s3 | trunk | 73.5; 149–187 | 56 | 38 | 94 | 113.0 | 1.0–1.7 | 7.5 | XRS3.d (191,55)→(182,59); XS3o.y (147,124)→(149,105) |
| z2 | trunk | 136.5; 246–293 | 30 | 47 | 77 | 55.0 | 0.8–1.4 | 7.5 | XS2n.y (243,119)→(246,119); XS2o.c (289,128)→(288,129) |
| z3 | trunk | 136.5; 98–143 | 29 | 45 | 74 | 55.0 | 0.8–1.3 | 7.5 | XS3n.y (93,119)→(98,120); XS3o.c (139,128)→(138,129) |
| x1 | trunk | 127.5; 394–443 | 22 | 49 | 71 | 54.0 | 0.8–1.3 | 6.0 | XS1n.y (393,120)→(394,120); XS1o.c (439,128)→(438,132) |
| x0 | trunk | 118.5; 557–593 | 33 | 36 | 69 | 54.0 | 0.7–1.2 | 6.0 | XS0n.y (543,120)→(557,105); XS0o.c (589,128)→(588,128) |
| a0 | top | – | 35 | 0 | 35 | 35.0 | 0.4–0.6 | 7.5 | XRA0.d (504,431)→(499,435) |
| a1 | top | – | 35 | 0 | 35 | 35.0 | 0.4–0.6 | 7.5 | XRA1.d (354,431)→(349,435) |
| a2 | top | – | 35 | 0 | 35 | 35.0 | 0.4–0.6 | 7.5 | XRA2.d (204,431)→(199,435) |
| a3 | top | – | 35 | 0 | 35 | 35.0 | 0.4–0.6 | 7.5 | XRA3.d (54,431)→(49,435) |
| q0 | out | – | 16 | 0 | 16 | 97.0 | 0.2–0.3 | 4.5 | XRS0.q (712,63)→(712,11) |
| q1 | out | – | 16 | 0 | 16 | 97.0 | 0.2–0.3 | 4.5 | XRS1.q (562,63)→(562,11) |
| q2 | out | – | 16 | 0 | 16 | 97.0 | 0.2–0.3 | 4.5 | XRS2.q (412,63)→(412,11) |
| q3 | out | – | 16 | 0 | 16 | 97.0 | 0.2–0.3 | 4.5 | XRS3.q (262,63)→(262,11) |
| qc | out | – | 16 | 0 | 16 | 97.0 | 0.2–0.3 | 4.5 | XRCO.q (112,63)→(112,11) |
| **Total (52 nets)** | | | **5070** | **4547** | **9617** | 8920.0 | **103.9–173.1** | 682.5 | |

**Track occupancy** [Plan check]:

| Track centre y | Nets (x span) |
|---|---|
| 73.5 | c4 (36–76), s3 (149–187), s2 (299–337), s1 (449–487), s0 (599–637) |
| 100.5 | g41b (62–172), p21 (196–514) |
| 109.5 | c3b (107–322) |
| 118.5 | p41b (53–216), c2b (255–494), x0 (557–593) |
| 127.5 | x1 (394–443) |
| 136.5 | z3 (98–143), g43 (181–196), z2 (246–293), g32 (331–346) |
| 145.5 | p43 (158–227), p32 (308–364), qcin (458–686) |
| 154.5 | g10 (322–622) |
| 163.5 | g21 (172–485) |
| 208.5 | cinb (39–664) |
| 217.5 | gb4 (94–185), pb3 (200–373), pb1 (500–626) |
| 226.5 | pb4 (81–227), pb2 (350–527) |
| 235.5 | gb3 (158–335), gb1 (458–635) |
| 253.5 | qa3 (107–134), qa2 (257–284), gb2 (308–485), qa0 (557–584) |
| 262.5 | qb3 (81–121), qb2 (231–271), qa1 (407–434), qb0 (531–571) |
| 271.5 | qb1 (381–421) |

- **16 track positions are used. The free positions at or below 271.5 are 64.5, 82.5, 91.5, 172.5, 181.5, 190.5, 199.5 and 244.5.**
- The 5G "MID channel 11/11 full" is no longer true: MID (140–230) uses 6 positions and has 4 free (172.5, 181.5, 190.5, 199.5).
- **Metal4 is not used**; it stays in reserve.

**Totals** [Plan check geometry, Est C]:

| Quantity | Value |
|---|---|
| Signal metal2 | 5,070 λ |
| Signal metal3 | 4,547 λ |
| Signal total | 9,617 λ (865.5 µm). 5G route model: 11,974 λ |
| Parent metal1 stubs | 79 (65 signal + 14 clock), 581 λ; not included in the wire C below (short, [Est] < 4 fF) |
| Signal wire C | 103.9–173.1 fF [Est] against 682.5 fF of gates (+15–25 %) |
| HPWL, 52 signal nets | 8,920 λ. 5G: 8,900 λ; +20 λ from the RCI shift |
| Clock | m2 601 λ + m3 1,849 λ = 2,450 λ (rectangle extents; 5G centre-line model 2,323.5 λ) |
| Vias | 162 m2c and 143 m3c in all; 130 / 116 signal |
| Signal pin vias moved off nominal | 126 of 130, all to legal positions |
| Pin m2c not wholly on existing cell metal1 | 137 of 144 (via metal1 or stub painted in the parent), checked in the metal1 raster |
| Pin m2c touching/overlapping a cell contact | 32 (only the AOI21/OAI21 a and c pins, §5.7) |

**Nets where wiring matters most** [Est]:
- C̄in (cinb): 760 λ, 8.2–13.7 fF on 18.0 fF of gates (+46–76 %), on the handout V1 path;
- qcin 535 λ, 5.8–9.6 fF (+20–34 %);
- p21 487 λ, 5.3–8.8 fF (+35–59 %);
- g21 430 λ, 4.6–7.7 fF (+28–47 %);
- g10 430 λ, 4.6–7.7 fF (+19–32 %).

### 5.4 The XRCI placement change (justified correction)

- **Problem (5G conflict 24):** the RCI q pin (global x 656–661 in 5G) must drop through R3 to the qcin track. In R3 its column runs into the XCI cell (x 646–670), which holds the C̄in output via and its own metal1 strap.
- **Search with RCI fixed:**
  1. All 274 legal TSPC q via positions were tried.
  2. All legal XCI out/in positions were tried.
  3. Every track was tried.
  - Best case after 10 rounds: 3 rectangle conflicts between qcin and cinb (router run 2), and the raster check also found a short through XCI's metal1.
  - The cause: any q column inside 646–670 has to cross XCI's in/out pins on metal2, and with RCI at x 576, every legal q via (local x 76–83) occupies a column within x 652–664.
- **Fix:** move XRCI 20 λ right (x 596–686), within R2.
  - Its q column then falls at x 675–680, outside XCI.
  - A legal q via at (681, 293) with a 5 λ drop reaches track 145.5.
  - The 20 λ gap (576–596) gets VDDI rail and well filler (L13).
- **What it changes:**
  - R2 ends at 686, below the R5 end of 764, so W is unchanged at g = 18.
  - The cin pin moves from x 585 to x 609.
  - The R2 clock trunk is 20 λ longer.
  - qcin HPWL goes from 373 to 393 λ.
- **What it does not change:** cells, logic, register count, row assignment, bit slicing, and decisions L1–L13 and T1–T9.
- It refines the 5G K3 proposal, which was not yet approved.

**Updated R2 placement** [Derived]. Pin centres are the via centres actually used.

| Instance | x0–x1 | Pins (via lower-left, used) |
|---|---|---|
| XRB3 | 36–126 | d → b3 (40, 317) · clk (85, 333) · q → qb3 (116, 304) |
| XRB2 | 186–276 | d → b2 (190, 317) · clk (235, 333) · q → qb2 (266, 304) |
| XRB1 | 336–426 | d → b1 (340, 317) · clk (385, 333) · q → qb1 (416, 304) |
| XRB0 | 486–576 | d → b0 (490, 317) · clk (535, 333) · q → qb0 (566, 304) |
| **XRCI** | **596–686** | d → cin (609, 351) · clk (645, 333) · q → qcin (681, 293) |

**R2 filler:** 0–36, 126–186, 276–336, 426–486, **576–596**, 686–788 (338 λ). Cells 450 + filler 338 = 788.

Every other placement row of 5G §4.4 (R1, R3, R4, R5) is unchanged. The pin positions used are those in the §5.3 table.

**Updated block pins** (5G §5.5, signal pins only):

| Pin | Layer | Box |
|---|---|---|
| a3, a2, a1, a0 | m2 | x 49–54, 199–204, 349–354, 499–504; y 467–470 |
| b3, b2, b1, b0 | m2 | x 40–45, 190–195, 340–345, 490–495; y 467–470 |
| cin | m2 | **x 609–614**; y 467–470 |
| qc, q3, q2, q1, q0 | m2 | x 112–117, 262–267, 412–417, 562–567, 712–717; y 0–3 |
| clk | m3 | x 0–18, y 342–348 |

The supply pins are as in 5G.

### 5.5 Conflict table: the 33 Step 5G conflicts

"Gap after fix" is the smallest other-net distance (metal2/m2c/m3c) between the two nets near the conflict site in the final route.

| # | 5G conflict (nets; type; x; y range) | Fix in rev1 | Result: min. other-net gap after fix (λ) |
|---|---|---|---|
| 1 | qb0 / gb1; adjacent vias, gap 3 λ (< 4); x 535 / 543; y 243–256 | qb0 XG1.b via (535,243)→(531,245); gb1 XG1.y via (543,251)→(545,248); m3 tracks: qb0 track y 262.5, gb1 track y 235.5 | 9 (≥ 4 ✓) |
| 2 | gb1 / pb1; adjacent vias, gap 3 λ (< 4); x 589 / 597; y 156–242 | gb1 XP1.c via (589,243)→(589,239); pb1 XP1.y via (597,237)→(596,220); m3 tracks: gb1 track y 235.5, pb1 track y 217.5 | 8 (≥ 4 ✓) |
| 3 | gb1 / g10; adjacent vias, gap 3 λ (< 4); x 631 / 639; y 218–242 | gb1 XG10.c via (631,243)→(630,239); g10 XG10.y via (639,237)→(617,199); m3 tracks: gb1 track y 235.5, g10 track y 154.5 | 29 (≥ 4 ✓) |
| 4 | gb1 / qcin; same column, overlap 5 λ; x 463 / 463; y 156–170 | gb1 XG21.b via (463,243)→(458,242); qcin XG20.b via (463,128)→(458,129); m3 tracks: gb1 track y 235.5, qcin track y 145.5 | 85 (≥ 4 ✓) |
| 5 | pb1 / p21; adjacent vias, gap 3 λ (< 4); x 501 / 509; y 174–248 | pb1 XP21.b via (501,243)→(500,248); p21 XP21.y via (509,252)→(509,199); m3 tracks: pb1 track y 217.5, p21 track y 100.5 | 11 (≥ 4 ✓) |
| 6 | qb1 / gb2; adjacent vias, gap 3 λ (< 4); x 385 / 393; y 243–256 | qb1 XG2.b via (385,243)→(381,245); gb2 XG2.y via (393,251)→(393,266); m3 tracks: qb1 track y 271.5, gb2 track y 253.5 | 7 (≥ 4 ✓) |
| 7 | gb2 / pb2; adjacent vias, gap 3 λ (< 4); x 439 / 447; y 192–242 | pb2 XP2.y via (447,237)→(447,219); m3 tracks: gb2 track y 253.5, pb2 track y 226.5 | 14 (≥ 4 ✓) |
| 8 | gb2 / g21; adjacent vias, gap 3 λ (< 4); x 481 / 489; y 210–242 | gb2 XG21.c via (481,243)→(480,243); g21 XG20.c via (481,128)→(480,129); g21 XG21.y via (489,237)→(470,199); m3 tracks: gb2 track y 253.5, g21 track y 163.5 | 39 (≥ 4 ✓) |
| 9 | gb2 / g21; same column, overlap 5 λ; x 481 / 481; y 192–214 | gb2 XG21.c via (481,243)→(480,243); g21 XG20.c via (481,128)→(480,129); m3 tracks: gb2 track y 253.5, g21 track y 163.5 | 39 (≥ 4 ✓) |
| 10 | pb2 / p32; adjacent vias, gap 3 λ (< 4); x 351 / 359; y 182–248 | pb2 XP32.b via (351,243)→(350,248); p32 XP32.y via (359,252)→(359,199); m3 tracks: pb2 track y 226.5, p32 track y 145.5 | 20 (≥ 4 ✓) |
| 11 | qb2 / gb3; adjacent vias, gap 3 λ (< 4); x 235 / 243; y 243–256 | qb2 XG3.b via (235,243)→(231,245); gb3 XG3.y via (243,251)→(245,248); m3 tracks: qb2 track y 262.5, gb3 track y 235.5 | 9 (≥ 4 ✓) |
| 12 | gb3 / pb3; adjacent vias, gap 3 λ (< 4); x 289 / 297; y 200–242 | gb3 XP3.c via (289,243)→(289,239); pb3 XP3.y via (297,237)→(296,220); m3 tracks: gb3 track y 235.5, pb3 track y 217.5 | 8 (≥ 4 ✓) |
| 13 | gb3 / g32; adjacent vias, gap 3 λ (< 4); x 331 / 339; y 228–242 | gb3 XG32.c via (331,243)→(330,239); g32 XG30.c via (331,128)→(331,129); g32 XG32.y via (339,237)→(341,199); m3 tracks: gb3 track y 235.5, g32 track y 136.5 | 29 (≥ 4 ✓) |
| 14 | gb3 / g32; same column, overlap 5 λ; x 331 / 331; y 200–232 | gb3 XG32.c via (331,243)→(330,239); g32 XG30.c via (331,128)→(331,129); m3 tracks: gb3 track y 235.5, g32 track y 136.5 | 29 (≥ 4 ✓) |
| 15 | pb3 / g10; same column, overlap 5 λ; x 322 / 322; y 156–224 | pb3 XG32.a via (322,243)→(321,239); g10 XG30.a via (322,128)→(322,129); m3 tracks: pb3 track y 217.5, g10 track y 154.5 | 58 (≥ 4 ✓) |
| 16 | pb3 / p21; same column, overlap 5 λ; x 201 / 201; y 156–178 | pb3 XP43.b via (201,243)→(200,248); p21 XP41.b via (201,128)→(196,125); m3 tracks: pb3 track y 217.5, p21 track y 100.5 | 85 (≥ 4 ✓) |
| 17 | pb3 / p43; adjacent vias, gap 3 λ (< 4); x 201 / 209; y 192–248 | pb3 XP43.b via (201,243)→(200,248); p43 XP43.y via (209,252)→(209,199); m3 tracks: pb3 track y 217.5, p43 track y 145.5 | 11 (≥ 4 ✓) |
| 18 | qb3 / gb4; adjacent vias, gap 3 λ (< 4); x 85 / 93; y 243–256 | qb3 XG4.b via (85,243)→(81,245); gb4 XG4.y via (93,251)→(94,199); m3 tracks: qb3 track y 262.5, gb4 track y 217.5 | 25 (≥ 4 ✓) |
| 19 | gb4 / pb4; adjacent vias, gap 3 λ (< 4); x 139 / 147; y 174–242 | gb4 XP4.c via (139,243)→(138,239); pb4 XP4.y via (147,237)→(147,219); m3 tracks: gb4 track y 217.5, pb4 track y 226.5 | 4 (≥ 4 ✓) |
| 20 | gb4 / g43; adjacent vias, gap 3 λ (< 4); x 181 / 189; y 218–242 | gb4 XG43.c via (181,243)→(180,239); g43 XG41.c via (181,128)→(181,129); g43 XG43.y via (189,237)→(191,199); m3 tracks: gb4 track y 217.5, g43 track y 136.5 | 11 (≥ 4 ✓) |
| 21 | gb4 / g43; same column, overlap 5 λ; x 181 / 181; y 174–224 | gb4 XG43.c via (181,243)→(180,239); g43 XG41.c via (181,128)→(181,129); m3 tracks: gb4 track y 217.5, g43 track y 136.5 | 11 (≥ 4 ✓) |
| 22 | pb4 / g21; same column, overlap 5 λ; x 172 / 172; y 164–214 | pb4 XG43.a via (172,243)→(171,239); g21 XG41.a via (172,128)→(172,129); m3 tracks: pb4 track y 226.5, g21 track y 163.5 | 58 (≥ 4 ✓) |
| 23 | pb4 / p43; same column, overlap 5 λ; x 218 / 218; y 164–196 | pb4 XP43.a via (218,243)→(222,240); p43 XP41.a via (218,128)→(222,131); m3 tracks: pb4 track y 226.5, p43 track y 145.5 | 20 (≥ 4 ✓) |
| 24 | qcin / cinb; same column, overlap 1 λ; x 656 / 660; y 164–255 | **XRCI moved +20 λ (x 576 → 596, §5.4)**; qcin XCI.in via (651,243)→(646,239); qcin XRCI.q via (656,308)→(681,293); cinb XCI.out via (660,250)→(659,199); m3 tracks: qcin track y 145.5, cinb track y 208.5 | 8 (≥ 4 ✓) |
| 25 | g21 / c2b; adjacent vias, gap 3 λ (< 4); x 481 / 489; y 128–152 | g21 XG20.c via (481,128)→(480,129); g21 XG21.y via (489,237)→(470,199); m3 tracks: g21 track y 163.5, c2b track y 118.5 | 4 (≥ 4 ✓) |
| 26 | p21 / p41b; adjacent vias, gap 3 λ (< 4); x 201 / 209; y 128–152 | p21 XP41.b via (201,128)→(196,125); p41b XP41.y via (209,120)→(211,121); m3 tracks: p21 track y 100.5, p41b track y 118.5 | 10 (≥ 4 ✓) |
| 27 | g32 / c3b; adjacent vias, gap 3 λ (< 4); x 331 / 339; y 128–188 | g32 XG30.c via (331,128)→(331,129); g32 XG32.y via (339,237)→(341,199); c3b XG30.y via (339,124)→(317,120); m3 tracks: g32 track y 136.5, c3b track y 109.5 | 9 (≥ 4 ✓) |
| 28 | g43 / g41b; adjacent vias, gap 3 λ (< 4); x 181 / 189; y 128–160 | g43 XG41.c via (181,128)→(181,129); g43 XG43.y via (189,237)→(191,199); g41b XG41.y via (189,124)→(167,105); m3 tracks: g43 track y 136.5, g41b track y 100.5 | 19 (≥ 4 ✓) |
| 29 | g41b / c4; adjacent vias, gap 3 λ (< 4); x 62 / 70; y 128–139 | c4 XG40.y via (70,134)→(71,105); m3 tracks: g41b track y 100.5, c4 track y 73.5 | 4 (≥ 4 ✓) |
| 30 | x0 / s0; adjacent vias, gap 3 λ (< 4); x 589 / 597; y 112–133 | x0 XS0o.c via (589,128)→(588,128); s0 XS0o.y via (597,134)→(599,105); m3 tracks: x0 track y 118.5, s0 track y 73.5 | 6 (≥ 4 ✓) |
| 31 | x1 / s1; adjacent vias, gap 3 λ (< 4); x 439 / 447; y 112–133 | x1 XS1o.c via (439,128)→(438,132); s1 XS1o.y via (447,134)→(449,105); m3 tracks: x1 track y 127.5, s1 track y 73.5 | 15 (≥ 4 ✓) |
| 32 | z2 / s2; adjacent vias, gap 3 λ (< 4); x 289 / 297; y 112–129 | z2 XS2o.c via (289,128)→(288,129); s2 XS2o.y via (297,124)→(299,105); m3 tracks: z2 track y 136.5, s2 track y 73.5 | 19 (≥ 4 ✓) |
| 33 | z3 / s3; adjacent vias, gap 3 λ (< 4); x 139 / 147; y 112–129 | z3 XS3o.c via (139,128)→(138,129); s3 XS3o.y via (147,124)→(149,105); m3 tracks: z3 track y 136.5, s3 track y 73.5 | 19 (≥ 4 ✓) |

**Conflicts that were not in the 5G list, found and fixed while routing:**

| # | Conflict | Fix | Result |
|---|---|---|---|
| N1 | qcin metal2 drop shorted to XCI metal1 through the in/out m2c (5G placement) | XRCI +20 λ (§5.4) | 0 shorts |
| N2 | 299 metal2 spacing-violation pixels: 1 λ same-net notches between 3 λ drops and 5 λ contacts | all drops 5 λ wide | 0 |
| N3 | Neighbouring output/input vias of G20/G21 (p21, g21, c2b) stuck at 3 λ | joint moves of nets that share an instance | 0 |
| N4 | q_k m2 drop also on the load INV input (redundant second path to the pin) | INV input fed by the m1 jumper only | 0 |
| N5 | 123 pin m2c touching or overlapping cell contacts in the first rev1 route (§5.7) | contact-clear sites + 79 metal1 stubs; full reroute | 32 left, all forced (K8) |

### 5.6 Verification of the final route [Plan check]

| Check | Result |
|---|---|
| Rectangle-level conflicts (different-net gap < 4 λ or touching on m2/m3; stacked m2c/m3c) | **0** |
| Raster metal1 width (3) / spacing (3), whole block incl. cells, fillers, jumpers, via metal1 | **0 / 0** |
| Raster metal2 width (3) / spacing (4) | **0 / 0** |
| Raster metal3 width (3) / spacing (4) | **0 / 0** |
| Stacked m2c/m3c | **0** |
| Connectivity (cell labels + per-instance internal components, joined through m2c/m3c) | 510 tags, 121 connected groups: **0 shorts, 0 opens**, 63 nets |
| m2c touching or overlapping a cell contact | **32 pin vias, all on AOI21/OAI21 a/c pins** (29 overlap the pin's own pc, 3 touch it; 11 of them also touch a pdc of the same net). 0 elsewhere, including all clock, supply and other signal vias |

**How the checker works.** Spacing uses a morphological closing, so same-net notches are flagged as Magic would flag them. Width uses an opening.

**Calibration:** each of the 6 accepted cells alone gives 0 violations.

**Mutation self-tests:**

| Mutation | Detected as |
|---|---|
| M1: delete the g21 metal3 trunk | OPEN g21 |
| M3: foreign m2 strip 2 λ from the gb1 drop | 54 m2 spacing pixels |
| M4b: isolated 2 λ-wide m3 sliver | 40 m3 width pixels |
| M5b: m2 bridge between the s1 and x1 drops | SHORT, plus 11 spacing pixels |

**Limits.** These are not Magic DRC, extraction or LVS results.

| Limit | Handling |
|---|---|
| The checker models only metal1–metal3 and the two via types | Rules involving other layers are left to Magic DRC |
| Via-over-contact rules | Checked separately by geometry (row above) against the deck rules of §5.7; the Magic outcome for the 32 forced pins is K8 |
| Spacing is checked with a square (Chebyshev) window, which is stricter than Euclidean distance at corners | n/a |
| Coupling capacitance | not estimated |

**Status:** the routing plan is complete and has zero rectangle conflicts and zero modelled rule violations. **It is not yet recommended for drawing in full.** The 32 AOI21/OAI21 a/c pin vias (§5.7) are an unresolved rule question, and the R5 part depends on K2. The rest of the route is ready.

### 5.7 Vias on cell contacts: a rule found in this revision

**Deck evidence** [Meas, read in place]:

| Rule | Deck line | Content |
|---|---|---|
| Stacked contact types | L147 (`contact` section), L156, L162, L165, L167 | `m2c metal1 metal2`; `pm12c poly metal1 metal2`, `pdm12c pdiff metal1 metal2`, `ndm12c ndiff metal1 metal2`. Magic composes an m2c painted over a pc/pdc/ndc into these types. |
| Partial overlap | L13363 | "pm12c spacing to pc or m2c < 1 (Mosis #6.3)", `touching_illegal` |
| | L13351, L13357 | the same rule for pdm12c (pdc, m2c) and ndm12c (ndc, m2c) |
| | L13366, L13372 | pdm12c to pdc and ndm12c to ndc < 2 |
| | L13378 | "pm12c spacing to pc < 2" |
| Cross-cell overlap | L13830, L13832 | `exact_overlap` for the m1-plane contacts and the m2c family |
| Size | L12985 | m2c width ≥ 5 λ, while every cell pc is 4 × 4 λ, so an m2c can never coincide exactly with a pc |

**Consequence** [Derived, not yet confirmed in Magic]:
- An m2c that overlaps or touches a cell's poly or diffusion contact is expected to be a DRC error.
- **Every nominal input-pin via of 5F §5.2 and 5G §5.3 sits partly on the pin's pc.** So the 5G plan, and my first rev1 route, would have failed DRC on most input pins.
- **Rev1 avoids this for 98 of the 130 signal pins and all 14 clock pins.** It does so with contact-clear sites, using 79 short parent metal1 stubs where needed.
- **The 32 a and c pins of the 11 OAI21 and 5 AOI21 instances have no contact-clear site.**
  - Their pads (x 18–23 and 27–32, y 34–40, local) are boxed in by the neighbouring pc (4 λ away) and by the pdc/ndc columns above and below.
  - A straight stub of up to 30 λ finds no legal exit either.
  - So the only possible via sites are on top of their own pc. That is what the route uses, as the 29 overlap and 3 touch cases.

**Decision K8 (new; needs your approval to test):** this is an unresolved rule question, not something I can settle from the plan. I propose a one-cell Magic DRC test in a scratch folder outside the project, before any CLA drawing. The test uses an md5-checked copy of OAI21 with a parent m2c at the routed a and c sites, then a deliberate-error self-test.

| Test result | What happens |
|---|---|
| 0 errors | The route is legal as planned |
| Errors | The a/c inputs of AOI21/OAI21 cannot be reached on metal2 without changing those two accepted cells (for example a pc-free metal1 landing pad above the gate). **That would reopen an accepted cell, so it would be your decision**, not something I would do. |

This test is the only item in issue 4 that cannot be resolved without running a tool.


---

## 6. Issue 5: timing and hold, separated by load

### 6.1 TSPC11 clock-to-Q, measured on the isolated cell [Sim, 5F-T case f (physical clock R), WSL ngspice-45.2, 50 ps clock edges, lumped real-gate loads, no wire]

| Load on Q | Where it applies in the CLA | tCQ Q↑ (ps) | tCQ Q↓ (ps) | Case d Q↑ / Q↓ |
|---|---|---|---|---|
| FO1 INV, 50 ps clock edge | **output registers RCO, RS3–RS0** (q drives one VDDL INV + the pin wire) | 78.06 | 153.24 | n/a |
| FO1 INV, 200 ps clock edge | output registers, slow-clock check | 93.55 | 163.30 | n/a |
| **100 λ** (L0 NAND2 + OAI21 inputs) | **input registers RA_k, RB_k** | **98.94** | **177.23** | 96.10 / 169.76 |
| 140 λ | none (5F's earlier A/B estimate) | 116.42 | 192.67 | n/a |
| **190 λ** (XCI + G20.b + XS0n.a + XS0o.a) | **Cin register RCI** | **138.91** | **209.24** | 135.75 / 201.55 |

**Setup and hold**, measured with an FO1 INV on q [Sim, 5F-T]:

| Case | setup1 | setup0 | hold0 | hold1 | Binding (setup / hold) |
|---|---|---|---|---|---|
| f | −4 | 67 | 33 | −41 | **67 / 33 ps** |
| d | 4 | 68 | 28 | −43 | 68 / 28 ps |

[Assump] Setup and hold are properties of the D side and change little with the Q load. Not measured at 100/190 λ.

**Not measured yet:**
- tCQ with the real wire. The q nets add 2–9 fF of wire [Est, §5.3]: qa 2.3–4.0, qb 1.2–2.0 and qcin 5.7–9.5 fF on 15–28.5 fF of gates. This raises tCQ.
- In-circuit Q slew.
- The extracted clock skew.
- t_cd of the extracted core.

**For reference only: 4F in-circuit tCQ** with the 4E ideal-clock register, not TSPC11 [Sim]: A/B 82.8–87.4 / 122.5–135.0 ps; Cin 114.7–122.9 / 159.9–163.1 ps.

### 6.2 Core delays [Sim, 4F pre-layout, ideal wiring]

| Quantity | Value | Launching register |
|---|---|---|
| tpd,max, from register Q to output-register D | 490.02 ps (b2 → s3↓) | RB2 (100 λ) |
| tpd, handout V1 | 422.56 ps | RCI (190 λ) |
| t_cd, shortest measured | 50.65 ps (Cin → s0, one gate: XS0o.a) | RCI (190 λ) |
| t_cd from A/B registers | **not measured.** Every A/B → s/c4 path goes through at least an L0 gate and an XS gate (≥ 2 gates) | RA/RB (100 λ) |

### 6.3 Hold margins [Derived: mixed 4F pre-layout core + 5F-T isolated register; not a full-CLA result]

Hold condition: t_ccq + t_cd ≥ t_hold + t_skew. Margin = t_ccq + t_cd − t_hold − t_skew, with t_hold = 33 ps (case f).

- The contamination tCQ is the smaller of Q↑/Q↓ at the launching register's own load. That is Q↑ in every case.
- t_skew is the capture clock arriving later than the launch clock. It is 0.67–0.72 ps by the 5G Elmore model [Est]; the upper value is used.
- The 20 λ longer R2 trunk adds about 0.27 Ω, which changes RCI's arrival by < 0.01 ps [Est].

| # | Launching register (load) | t_ccq | t_cd | Margin | Label |
|---|---|---|---|---|---|
| H1 | RCI, 190 λ (the measured shortest path) | 138.91 | 50.65 | 138.91 + 50.65 − 33 − 0.72 = **155.84 ps** | [Derived] |
| H2 | RA/RB, 100 λ | 98.94 | ≥ 50.65 [Assump: the 1-gate Cin path is a lower bound for the ≥ 2-gate A/B paths] | ≥ 98.94 + 50.65 − 33 − 0.72 = **≥ 115.87 ps** | [Derived on an Assump] |
| H3 | 4F in-circuit form: CLK → first 10 % deviation − t_hold | 142.55 − 33 | | 109.55 ps (4E register, ideal clock) | [Derived, mixed] |

**Withdrawn:** 5G B6 (94.85 ps). It used the FO1 tCQ 78.06 ps for a register that really drives 100–190 λ.

The FO1 value is not the right contamination delay for any launching register in this CLA: the FO1-loaded output registers launch no internal path. Wire on the q nets can only raise t_ccq, so H1 and H2 are conservative with respect to the q-net wire [Assump].

### 6.4 Clock-period budgets, kept separate [Derived, mixed; not full-CLA results]

**(a) Conventional: T ≥ t_pcq + tpd + t_setup.** t_pcq is the slower tCQ (Q↓) at the launching register's own load.

| # | Path | Expression | T | f |
|---|---|---|---|---|
| C1 | A/B launch, worst path | 177.23 (100 λ) + 490.02 + 67 | **734.25 ps** | 1.362 GHz |
| C2 | Cin launch, handout V1 | 209.24 (190 λ) + 422.56 + 67 | **698.80 ps** | 1.431 GHz |
| C3 | 4F in-circuit CLK → D + case-f setup | 622.19 + 67 | 689.19 ps | 1.451 GHz (4E register in the loop; optimistic) |

**(b) Handout I.10 form: T = tpd,max + t_setup + t_hold.** This form has no tCQ term and is reported exactly as the handout defines it.

| # | Expression | T | f |
|---|---|---|---|
| I1 | 490.02 + 67 + 33 | **590.02 ps** | 1.695 GHz |
| I2 | handout vector: 422.56 + 67 + 33 | 522.56 ps | 1.914 GHz |

**Assumptions:**
- [Assump] The 4F tpd values were measured with 4E-register Q waveforms; the TSPC11 Q slew differs.
- [Assump, D6] The isolated-cell tCQ uses lumped gate loads.

**Not claimed:**
- No full-CLA post-layout frequency.
- No full-CLA hold result.
- No worst vector.

These need the extracted CLA and its 512-vector run (5G §9.4). The 5G planning range (conventional 1.02–1.20 GHz [Est]) is kept only as an estimate.

---

## 7. Remaining risks and questions for the TA

| # | Risk | Effect | Handling |
|---|---|---|---|
| R1 | t11b / T64H mismatch | unknown, not assumed negligible | case e (wire C × 1.2 / × 0.8) on the full CLA |
| R2 | **K2 DEEP rule 1.2 unknown** | R5 geometry and the block width cannot be final; Magic DRC cannot check it | Q1/Q2 to the TA; script check of every VDDO/VDDL well gap |
| R3 | E0-6 (PS/PD gate edge) | junction caps may be over-counted | report both totals, as in 5C–5F-T |
| R4 | The plan checker is a model | Magic may flag what the model does not (other layers, via-over-contact) | first Magic DRC of `cla4_core` compared with the plan, before the top cell |
| R5 | Jumper clearance is exactly 3 λ | no margin, but legal | Magic DRC confirms |
| R6 | C̄in wire +46–76 % of its gate load | V1 slows the most | reported; netlist unchanged (L9) |
| R7 | tCQ from the isolated cell with lumped loads | budgets approximate | replaced by extracted in-circuit values |
| R8 | t_cd of A/B paths not measured | H2 is a bound on an assumption | measured in the full-CLA hold race test |
| R9 | Magic writing into accepted cells on save | read-only rule | L12 copies + manifests |
| R10 | **32 AOI21/OAI21 a/c pin vias on their own poly contacts** (§5.7) | Possibly illegal in Magic DRC; if so, metal2 cannot reach those pins without a cell change | K8 one-cell DRC test before any CLA drawing |

**Questions for the TA:**

| # | Question |
|---|---|
| Q1 | What is the MOSIS **SCMOS DEEP** value of rule 1.2 (n-well spacing to a well at a different potential) for this TSMC 0.18 µm deck? SUBM gives 18 λ [W&H]; the deck has only rule 1.3 = 6 λ. |
| Q2 | Do two separately connected n-wells that are both at 1.8 V (VDDO for the output registers, VDDL for the handout load inverters) count as "different potential" for rule 1.2? Or is 6 λ acceptable for this course? |
| Q3 | Since Magic DRC cannot check rule 1.2, is a scripted well-gap check plus a statement in the report acceptable as the verification? |
| Q4 | (Only if the K8 test fails.) Is a via landing directly on a gate's poly contact acceptable in this course flow, or must the cell provide a separate contact-free metal1 landing pad? |

---

## 8. Decision table: ready for drawing or blocked

| Item | Status | Depends on |
|---|---|---|
| K1: R5 well and VDD-rail break (GND and p-well continuous) | **Ready**, once you approve | n/a |
| **K2: VDDO/VDDL n-well gap g** | **Blocked**: [Unresolved] DEEP rule 1.2 | TA (Q1–Q3) |
| Block width W | **Blocked** (788 λ only if g = 18) | K2 |
| K3: register placement incl. **XRCI at 596** (§5.4) | **Ready**, once you approve | n/a |
| R1–R4 placement and L13 fillers (incl. the new R2 576–596 filler) | **Ready** | K3 |
| R5 placement and fillers | **Blocked** | K2 |
| Issue 3 jumpers (§4) | **Ready** for g = 18; re-check if g changes (formula g + 10) | K2 (length only) |
| K4: 9 λ pitch, metal2 vertical / metal3 horizontal, metal4 reserve | **Ready**, once you approve. 0 conflicts [Plan check]. | n/a |
| Routing above R5, except the 32 AOI21/OAI21 a/c vias (all other core nets, register → core, top pins, clock R1/R2) | **Ready** [Plan check 0/0/0] | K4 |
| **K8: the 32 AOI21/OAI21 a/c pin vias on their poly contacts** | **Blocked** [Unresolved]: needs the one-cell Magic DRC test (§5.7), which needs your go-ahead | your approval of the test; then Q4 if it fails |
| Routing in R5 (s_k, c4 drops into R5, q pins, R5 clock, VDDO/VDDL buses) | **Ready for g = 18 only**; re-run the router and checker if g ≠ 18 | K2 |
| Contact clearance of the other 98 signal and 14 clock vias | Clear of every cell contact by ≥ 1 λ [Plan check]; Magic DRC confirms at drawing | drawing stage |
| K5: supply pins | Ready, once you approve | n/a |
| K6: clock (pin, spine, trunks) | Ready, once you approve | n/a |
| K7: LVS reference wrapper + port order | Ready, once you approve | n/a |
| Timing and hold (§6) | Pre-layout budgets only; nothing to draw | extraction + simulation later |

**Recommended next steps after review, if you approve them:**
1. The K8 one-cell via test.
2. The abutment and filler DRC test (5G §9.1 item 1).
3. Then `cla4_core`.

All three are independent of K2. R5 waits for the TA's answer.

---

## 9. Reproducibility and file safety

- **Scratch scripts**, kept in the container scratch folder and not in the project:
  - `place5g.py` (placement; RCI shift as a parameter);
  - `calib.py` (cell calibration, legal via sets);
  - `router.py`, `router2.py` (route; `router2.py` adds the contact-clearance rule and metal1 stubs);
  - `calib_stub.py` (contact-clear via sites with stubs);
  - `verify.py` (raster rule and connectivity check);
  - `mutate.py` (self-tests);
  - `jumper.py` (issue 3);
  - `conflict_table.py`, `summary.py`, `gen_tables.py` (tables).
- **Inputs:** read-only copies of the accepted `.mag` files (md5: inv ee2d7da1…, nand2 ea01d6a6…, nor2 389799cc…, aoi21 6331cc81…, oai21 436d1e6a…, tspc11 da1552f8…, tspc11_flat cb94b03e…) and of the netlists. Their md5s equal the PC files.
- **Route data** (scratch): `route_rev1b.json`, md5 `d0669d6d4898ad38d2bbc2b694a31eda` (the earlier `route_rev1.json`, which put most input vias on poly contacts, is superseded); placement `place_5f_g18.json`, md5 `b01f9edcef97e09de391e4c6a7eeaf0d`. These can be handed over on request, as a new file.
- **Tech-file and textbook lines** were read in place on the PC with `grep`/`sed`. The textbook text was extracted to a temporary file outside the project. The tech file was not copied.
- **File safety:**
  - A whole-project md5 manifest was taken before any rev1 work (1,679 files) and again after this file was saved.
  - The only difference is this new file.
  - No README was changed, and no existing file was modified, renamed, moved, deleted or regenerated.
