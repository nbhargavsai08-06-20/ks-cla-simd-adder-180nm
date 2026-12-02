# Step 5G: routing-recovery investigation (proposal only)

Bhargav Sai N, 2025102032. Written Nov 9, 2026. Nothing was drawn and no project cell, existing file or tech file was changed.

Labels: [Meas] measured in Magic, [Plan check] result of the plan-model scripts, [Derived] arithmetic from known geometry, [Est] engineering estimate, [Unresolved] not yet known.

## 1. Why this investigation

The K8 one-cell Magic test showed that a parent m2c placed over an AOI21/OAI21 poly contact is illegal. Magic composes the m2c and the pc into a stacked pm12c, and that is flagged both hierarchically and when flattened [Meas]. The rev1 route (route_rev1b) puts 32 parent m2c vias over cell pcs: the a and c pins of all 16 AOI21/OAI21 instances. K8 also showed that the plan checker missed diagonal metal1 spacing at the y = 38 via sites.

## 2. Checker fix (rev2) and its validation

The rev2 checker (rules2.py, cornercheck.py) adds three checks to the rev1 width and spacing checks:

1. **Corner spacing.** Any two different 4-connected metal components closer than s in Chebyshev distance are flagged. This catches diagonal and corner-to-corner gaps.
2. **Same-net notch.** The closing-based check is kept, so it still catches notches.
3. **Contact clearance.** A parent m2c must be at least 1 λ from every cell contact (pc, ndc, pdc, psc, nsc). This is the composition rule seen in K8.

**Validation.** k8_replica.py replays the eight K8 cells. The plan checker flags exactly the cells Magic flagged and passes both controls: 8/8 agree [Plan check vs Meas]. It also flags the metal1 spacing error on exactly the pairs where Magic reported "Metal1 width/spacing <3".

| K8 case | Magic errors [Meas] | rev2 plan | Agree |
|---|---|---|---|
| base | 0 | clean | yes |
| ctrl_y | 0 | clean | yes |
| P1 | 3 | flag | yes |
| P2 | 2 | flag | yes |
| P4 | 3 | flag | yes |
| S0 | 3 | flag | yes |
| G10 | 3 | flag | yes |
| G40 | 2 | flag | yes |

## 3. Recheck of the current route (route_rev1b, md5 d0669d6d)

| Check | Result [Plan check] |
|---|---|
| rev1 width/space m1/m2/m3 | 0 / 0 / 0 |
| shorts / opens (63 nets) | 0 / 0 |
| m1 corner/edge spacing | **550 px**, at **44 vias** (16 of them among the 32 over-pc pins) |
| m2 / m3 corner spacing | 0 / 0 |
| parent m2c touching a cell contact | **32** (all a/c pins of XG*/XS* AOI21/OAI21 instances) |

All 44 reported vias are confirmed. The 28 vias that are not a/c pins can all be fixed by moving the via or adding a short metal1 stub, as route_optC shows below. The 32 a/c pins cannot be fixed this way (section 4).

## 4. Can the a/c pins be reached without changing the cells?

**Search method.** escape_bfs.py does an exhaustive metal1 escape search from each pin pad. It uses a 3 λ brush, allows any Manhattan path, and assumes empty neighbours (best case). It counts every position where a legal 5×5 m2c could land, meaning one that passes width, corner spacing and contact clearance.

| Pin | Reachable brush positions | Legal m2c sites |
|---|---|---|
| AOI21 a / c | 30 / 25 | **0 / 0** |
| OAI21 a / c | 20 / 29 | **0 / 0** |
| AOI21 b, y | 1780, 2456 | 1512, 1822 |
| OAI21 b, y | 1756, 2656 | 1500, 1962 |
| NAND2 a, b | 1740 each | 1494 each |

[Plan check] The a and c pads are boxed in by other-net metal1: the b pad, the n1 strap (OAI) at y28–31, the y pdc at (22,43) and the neighbouring pad. All reachable positions stay inside the pad, and every one of them overlaps or touches the pc. So **metal1 landing-pad extensions, alternative via positions and alternative parent metal routing cannot reach these 32 pins.** Poly or a cell change is the only way in.

## 5. Options

### Option A: poly escape into a new VDDC channel (no cell change)

**Geometry.**
- Parent poly (2 λ) continues each a/c gate past its endcap (local y86), through the VDD rail, into a new channel between R4 and R3. It ends on a parent-native pm12c (5×5), so no contact is composed with a child contact.
- Seven R3/R4 pin pairs overlap in x (XP4/XS3o, XG43/XG41, XP3/XS2o, XG32/XG30, XP2/XS1o, XG21/XG20, XP1/XS0o), so two contact tiers are needed.
- Channel height = 3 + 5 + 4 + 5 + 3 = 20 λ [Derived].

**Area.** H 470 → 490 λ, giving 788 × 490 = 386,120 λ² = 3,127.6 µm². That is **+4.3 % (+127.7 µm²)** [Derived].

**Timing.**
- Each poly extension is about 11–16 λ × 2 λ, roughly 8 squares × 7.7 Ω/□ ≈ 62 Ω, plus about 0.1 fF.
- That gives under 1 ps per stage and **under 3 ps on the 490 ps path** [Est].

**Legality.**
- Parent poly abutting child poly at the endcap, and the split VDDC rail with n-well fill in the channel, both need a Magic one-cell test [Unresolved].
- Not routed: the channel moves rows R1–R3 up 20 λ, so every m2 drop and m3 track above y188 must be rerouted, and the router must learn poly routing [Unresolved].

**Complexity.** High: new channel, a two-tier contact assignment, the rail split, a new router layer and a full reroute.

### Option C: pm12c variant of AOI21/OAI21 (minimum cell change, quantified, NOT made)

**Change.** In each cell, the a and c pcs (4×4 at (18,35,22,39) and (27,35,31,39)) become 5×5 pm12c stacked contacts at (18,35,23,40) and (27,35,32,40). That is 2 contacts per cell and **4 contact edits in total**. Transistors, poly, diffusion, cell outline and pins are unchanged, and the area change is 0.

**Hand rule check [Derived].**

| Rule | Required | Gap |
|---|---|---|
| pm12c to b pc [L13327] | ≥ 2 | 4 |
| a pm12c to c pm12c (m2 spacing) | ≥ 4 | 4 |
| pm12c to pdc at y43 [L13405] | ≥ 2 | 3 |
| poly spacing | ≥ 3 | ≥ 4 |

The existing m1 pads (18,34,23,40) and (27,34,32,40) already cover the pm12c.

**Route.** route_optC.json (md5 54fb5e1c) treats the 32 pins as cell pm12c and lands parent m2 on them with no parent via:

| Check | Result [Plan check] |
|---|---|
| conflicts | 0 |
| rev1 width/space m1/m2/m3 | 0 / 0 / 0 |
| stacked m2c/m3c | 0 |
| shorts / opens (63 nets) | 0 / 0 |
| corner spacing m1/m2/m3 | **0 / 0 / 0** |
| parent m2c touching a cell contact | **0** (32 pins handled by the cell pm12c) |
| footprint | unchanged, 788 × 470 |
| signal wire m2 / m3 | 5151 / 4559 λ (rev1b 5070 / 4547, so +81 / +12 λ) |
| vias | 130 m2c + 116 m3c (same counts as rev1b) |
| pins moved vs rev1b | 67 via sites; 19 nets changed track |

**Timing.** About 0 ps. The gate cap is unchanged; the extra wire is about 93 λ ≈ 8.4 µm over 52 nets, so about 0.3 fF in total; the pm12c's slightly larger poly/m1 area adds well under 0.1 fF per pin [Est].

**Work needed if chosen.**
1. New cell copies (for example aoi21/run3_pm12c, oai21/run3_pm12c). The accepted run1/run2 files stay untouched.
2. Bhargav reruns DRC, LVS and extraction, plus the 4C FO1 regression, in WSL with the existing scripts on the new copies.
3. A one-cell K9 Magic test confirming that parent m2 over the child's pm12c is clean both hierarchically and flattened [Unresolved].
4. Re-quote the AOI21/OAI21 post-layout numbers.

### Rejected options

| Option | Why rejected |
|---|---|
| Parent pm12c exactly over the child pc | pc is 4×4 but pm12c needs width 5, and exact overlap across cells is required [L13830/L13832], so this is impossible |
| Poly escape on the GND side | needs two channels (+26 λ or more), worse than A |
| Widening the cells to open a metal1 escape | changes every AOI/OAI cell more than C and costs width (at least +8 λ per cell) [Est] |
| Metal1 pad extension / via moves / parent re-route only | 0 legal sites (section 4) |

## 6. Comparison

| | A: poly escape channel | C: pm12c cell variant |
|---|---|---|
| Accepted cells | unchanged | new variant needed (accepted files stay untouched; the variant replaces them in the CLA) |
| Legality status | [Unresolved]: not routed, needs a Magic test | [Plan check] clean route; needs a Magic K9 test |
| Routing complexity | high (channel, 2 tiers, poly routing, full reroute) | low (route already done) |
| Area | +4.3 % (3,127.6 µm²) | 0 (2,999.9 µm²) |
| Critical-path timing | under +3 ps [Est] | about 0 ps [Est] |
| Re-verification | full new route check + Magic test | 2 cells DRC/LVS/FO1 + Magic test |

**Recommendation: Option C.** It is the only option already shown clean, it costs no area or speed (speed is the professor's top priority), and its extra work is limited to two small cells.

## 7. Decisions requested

- **RR1.** Choose Option C (recommended) or Option A.
- **RR2.** If C: approve creating the two new cell variants in new folders and running their DRC/LVS/FO1. Bhargav runs these in WSL.
- **RR3.** Approve the K9 one-cell Magic test (scratch folder outside the project, same rules as K8).
- **RR4.** Adopt the rev2 checker (corner + contact clearance) as the plan check of record.

K2 stays blocked pending the TA (Q1–Q3). The full CLA layout is not started.

## 8. Files (new only)

All scripts are in `05_magic/docs/step5g_routing_recovery/scripts.zip`, plus the md5 list. They read read-only copies of the accepted .mag files (path `U` in geom.py).

| File | Purpose |
|---|---|
| rules2.py | corner-spacing rule |
| k8_replica.py | K8 replay (8/8) |
| cornercheck.py | full-block corner check |
| escape_bfs.py | exhaustive pin-escape search |
| calib_stub2.py | legal via/stub sites with rev2 rules |
| router3.py | router (OPTC=1 for Option C) |
| verify2.py | verify + corner + contact clearance |
| route_optC.json | Option C route |
| escape_bfs.json, legal_stub2.json | search results |
