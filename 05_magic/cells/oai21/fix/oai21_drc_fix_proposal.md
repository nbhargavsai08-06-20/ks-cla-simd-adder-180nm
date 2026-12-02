# Step 5E OAI21: run1_draw DRC error and proposed geometry fix (for approval; nothing redrawn)

Bhargav Sai N, 2025102032. 8 Nov 2026. You asked me to stop and document before any geometry change, so this file is a proposal only. The approved plan, the run1_draw results and every existing file are unchanged.

## 1. What happened [Meas]

`05_magic/cells/oai21/run1_draw/magic/oai21_drc.log`:

```
box checked (lambda) = 0 0 42 94
drc list count total = 1
RULE | Metal1 spacing < 3 (Mosis #7.2) | 1 box(es) | {35 28 37 34}
```

The DRC self-test passed (1 error on the deliberate violation), so the DRC engine was working. Every other check in the run passed:

| Check | Result |
|---|---|
| Drawn `.mag` vs approved plan | PASS: the cell is exactly the approved geometry, so the error is in the plan, not in the drawing |
| Generated cuts | 30 + 3, as planned |
| Netgen LVS | Circuits match uniquely |
| Device, port, bulk, inner-input and junction checks | 67 PASS, 0 failed |
| FO1 truth table | 8/8 in all 5 cases |
| Existing files | ALL 855 UNCHANGED |

**OAI21 therefore did not pass**, and its run1 timing and power are not final.

## 2. Cause [Derived from the plan geometry]

The error box is a 1 λ wide **notch** at x 34–35, y 28–31. It lies between two metal1 shapes of the **same net y**:

| Shape | Plan rectangle | Coordinates |
|---|---|---|
| nMOS drain contact (ndc, carries metal1) | #9 | x 30–34, y 11–31 |
| Output vertical | #31 | x 35–38, y 24–60 |
| Joiner between them | #30 | x 33–38, y 24–28 |

The joiner fills the gap only up to y 28. Between y 28 and y 31 the contact ends at x 34 and the vertical starts at x 35, which leaves a 1 λ slot. Magic applies "Metal1 spacing ≥ 3" [Rule L13408] **inside one net as well**, so the slot is an error even though both sides are y.

**Why my plan checks missed it:**
- The shared plan checker (`plan_tools/cellplan.py`) measures spacing only between separate shapes. A notch inside one connected shape is outside its scope, so the plan checks reported 0 FAIL. I listed that check as passing in the OAI21 proposal; it was not checking this case.
- The container dry run used a stand-in for Magic, which runs no DRC.
- AOI21 has the mirror-image route but no notch: its joiner (y 43–47) sits at the **start** of the pMOS contact, so nothing of the contact continues beside the vertical. Magic confirmed AOI21 has 0 DRC errors.

## 3. New check, so this cannot recur

**New script:** `gate3_scripts/check_plan_notches.py` (a new file; nothing existing is edited).
- It paints a plan and scans each layer group row by row and column by column for gaps of 1–2 λ between squares of the same group.
- The groups and minimum spacings are metal1 3 [L13408], poly 3 [L13159] and diffusion 3 [L13108].

Results [Plan check]:

| Plan | Gaps found | Agrees with Magic? |
|---|---|---|
| nand2 (approved, Magic DRC 0) | 0 | yes |
| nor2 (approved, Magic DRC 0) | 0 | yes |
| aoi21 (approved, Magic DRC 0) | 0 | yes |
| **oai21 (approved)** | **3 squares: metal1 x 34–35, y 28–31** | **yes, same location as Magic's box** |
| oai21 rev 1 (proposed below) | 0 | to be confirmed by Magic |

This new check is still not Magic DRC. Only Magic's log on the redrawn cell counts.

## 4. Proposed change (needs your approval)

**One rectangle, one number:**

| # | Layer | Approved | Proposed rev 1 |
|---|---|---|---|
| 30 | m1 | (33, 24) – (38, 28) | (33, 24) – (38, **31**) |

The joiner then covers the full height of the slot, and the contact, joiner and vertical form one solid metal1 shape.

**Checks on rev 1** [Plan check], from `oai21/plan_rev1/oai21_plan_checks.txt`:
- 64 rule checks, 0 FAIL, 33 cuts, 6/6 devices. The checks file is byte-identical to the approved plan's.
- New notch check: 0.
- **Spacing to the C pin pad (x 27–32, y 34–40):** 3 λ vertically. At the corner the gap is 1 λ across and 3 λ up, which counts as 3 λ with square corners and 3.16 λ measured directly. Both are ≥ 3 [L13408].
- **Spacing to the n1 strap (x 6–26):** more than 7 λ.

**What it changes** [Derived]:
- It adds 15 λ² (0.12 µm²) of metal1 to net y. Devices, diffusion, junction areas and perimeters, ports, pins and cell size (42 × 94 λ) do not change.
- The y wiring capacitance may change by a few aF. The rerun will measure it.

**Alternative considered:** moving the vertical to x 34–37 would close the slot from the other side. It would also bring the vertical within 2 λ of the C pad (x 32) and break the metal1 spacing there, so I rejected it.

**Files prepared (new, not used by any run yet):** `oai21/plan_rev1/` contains `make_oai21_plan.py` (rev 1), its checks file and its plan and stick figures. The approved `oai21/plan/` folder is untouched.

## 5. How the rerun would be done (after approval)

1. **New script folder:** I would create `05_magic/cells/gate3_scripts_rev1/` as a copy of `gate3_scripts/` with exactly two differences:
   - `plan_table.py` reads `<cell>/plan_rev1/` instead of `<cell>/plan/`
   - the runner writes `run2_draw`
   
   `gate3_scripts/`, `oai21/plan/` and `oai21/run1_draw/` stay untouched.
2. **You run:** `bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts_rev1/run_gate_5e.sh" oai21`
3. **Same full procedure:** DRC with self-test, mag-vs-plan (rev 1), cuts, extraction, Netgen, device/inner/junction checks, FO1 cases a/c/d/e, manifests.
4. **Report:** I write the OAI21 report from run2_draw and keep run1_draw as the documented failed attempt.

**Not affected:** AOI21 (Magic DRC 0; report done) and the accepted INV, NAND2 and NOR2 cells.

## 6. OAI21 run1_draw numbers (NOT final: geometry with 1 DRC error) [Sim]

| | Pre-layout (4C) | run1 post-layout | Change |
|---|---|---|---|
| Worst tp | 60.13 ps | 83.33 ps | +38.6 % |
| Pavg | 18.81 µW | 28.20 µW | |

The fix adds only a little metal to y, so I expect run2 to land close to these numbers [Est]. Only run2 will be reported.
