# Step 5F-T: TSPC11 layout and characterisation report

**Bhargav Sai N, 2025102032.** Report written 9 Nov 2026 from the WSL runs of 8–9 Nov 2026.

## Scope

- Draw and verify `tspc9` and the `tspc11` parent from the approved plan (T1–T9, L13 and fix G1).
- Characterise the cell per proposal §11.4, including the resistance-inclusive clock case f.
- **Case f is the physical-cell result. Case d (ideal clock, C only) is the comparison.**
- The full CLA layout is **not** started.

## Labels

Every number carries one of these labels:

| Label | Meaning |
|---|---|
| [Meas] | read from a Magic, Netgen or extraction output |
| [Sim] | ngspice-45.2 in WSL |
| [Derived] | computed from [Meas] or [Sim] values |
| [Est] | estimate |
| [Assump] | assumption |

## 0. Summary

| Item | Result |
|---|---|
| Cell | `tspc11` = `tspc9` (new 9T, 66 × 94 λ) + accepted INV (md5 ee2d7da1…) at x 66 + metal1 joiner #120 (59,37,70,40). **90 × 94 λ = 68.53 µm²** [Derived] |
| DRC (run 2) | **0 errors** on `tspc9`, `tspc11` and `tspc11_flat` [Meas]; the deliberate-error self-test PASS |
| LVS (Netgen 1.5.133) | **"Circuits match uniquely"** for `tspc9` and for `tspc11` [Meas] |
| Device, port, bulk, stack-order and junction checks | PASS, 0 failed checks; all 11 Step 4E stack positions PASS [Meas] |
| Layout vs plan | PASS for all three cells; contact cuts PASS (50 active, 5 poly) [Meas] |
| Functional, 32-check 4E pattern | **32/32 PASS** in cases a, c, d, f_post_rc and f_hand [Sim] |
| **tCQ, case f (FO1, 50 ps clock)** | **78.06 ps Q↑ / 153.24 ps Q↓** [Sim]. Case d: 75.40 / 145.96. Step 4E schematic: 56.93 / 105.95 |
| **E5 setup/hold, case f** | **t_setup1 −4, t_setup0 67, t_hold0 33, t_hold1 −41 ps** [Sim]. Case d: 4 / 68 / 28 / −43 |
| **§11.4 test 11 stop rule** | **TRIGGERED**: Δ t_setup1 (f − d) = **−8 ps**, which exceeds the 5 ps limit. Δ t_hold0 = **+5 ps**, exactly at the limit. See §6. I stopped here, as the rule requires. |
| Existing files | Every manifest showed all files unchanged: 1111 at layout run 2, 1114 at the characterisation run [Meas] |

## 1. Runs and history

| Run | Folder | Outcome |
|---|---|---|
| 1 | `tspc11/run1_draw` (scripts `tspc_scripts/`) | **1 real DRC error**: "Metal1 width < 3" at {62 40 65 41}, in `tspc11` and `tspc11_flat` [Meas]. LVS and all other checks passed. I stopped and proposed fix G1, which you approved on Nov 8 at 21:16. |
| 2 | `tspc11/run2_draw` (plan `tspc11/plan_rev1/`, scripts `tspc_scripts_rev1/`) | DRC 0 and all checks PASS. Characterisation used `tspc_scripts_rev2/run_tspc_char.sh` (§4.2). |

### Cause of the run 1 error

- The joiner #120 (62,37,70,40) met the tspc9 qb9 strap #47 (40,38,62,41) with a 1 λ offset.
- Magic's width rule also checks the 3 λ square beyond an inside corner. That square (x 59–62, y 37–38) was empty.
- The approved plan checker (`plan_tools/cellplan.py`) tests width with a square-cover method only, so it missed this. **That gap was mine.**

### Fix G1

- The joiner moves to (59,37,70,40).
- Nothing else changes: same net, cell size, devices and cuts.
- A new concave-corner width check, `tspc_scripts_rev1/check_corners_tspc.py`, flags exactly the run 1 corner.
  - It gives **0 false flags** on all 8 accepted, Magic-clean plans.
  - Evidence: `plan_rev1/corner_check_validation.txt`.
  - It now runs before every drawing.

### Two script-side fixes in run 2 (no geometry change)

1. **Parent labels.** The parent `tspc11` stores its 6 port labels on `space`, because the parent has no metal1 under them. The rev 1 check accepts `space` there. The flat cell still needs metal1, and it has metal1.
2. **extresist call.** In run 1, `extresist all` printed "Couldn't find def corresponding to box" and wrote 0 resistors. Rev 1 sets the box first. The first form tried, `extresist tolerance 10 ; extresist`, gave **38 resistors, 5 on clk** [Meas].

## 2. Layout verification, run 2

All values below are [Meas]; logs are in `run2_draw/`.

| Check | Result | Log |
|---|---|---|
| Self-test (deliberate 1 λ poly) | DRC engine flagged 1 error → PASS | `magic/tspc_drc_selftest.log` |
| DRC, tspc9 / tspc11 / tspc11_flat | 0 / 0 / 0 | `magic/*_drc.log` |
| Plan corner check, tspc9 / tspc11 | PASS / PASS | `verify/plan_corners_*.log` |
| Layout vs plan, tspc9 / tspc11 parent / tspc11_flat | PASS / PASS (2 instances: tspc9 at 0 0, inv at 66 0, no rotation; parent paint = joiner only) / PASS | `verify/mag_vs_plan_*.log` |
| Cuts, tspc9 / tspc11_flat | 38 + 4 / 50 + 5, equal to the plan | `verify/cif_cuts_*.log` |
| INV copy md5, before and after Magic | ee2d7da176a5fc067a2bf66c89c11ea9 (unchanged) | `status.log` |
| Netgen tspc9 / tspc11 | "Circuits match uniquely" (exit 0) | `lvs/*_lvs_netgen.out` |
| Device / port / bulk / junction checks, tspc9 and tspc11 | PASS, 0 failed checks; ports d clk q qb9 vdd gnd; one unique internal-net map (s1 s2 s3 x y) | `verify/device_compare_*.log` |
| Stack order (4E) | All 11 PASS. Examples: MP1B clk gate next to x; MN2A x gate next to y; MN2B clk at GND; MN3A clk next to qb9; MN3B y at GND | `status.log` |

### Extracted capacitance per net

| Net | C (fF) |
|---|---|
| y | 1.864 |
| clk | 1.701 |
| qb9 | 1.631 |
| x | 0.887 |
| q | 0.557 |
| d | 0.450 |
| s2 | 0.031 |
| s1, s3 | 0 (diffusion only) |

- Source: `verify/cap_totals.log`. These are the coupling and wiring caps; junction capacitance enters through AS/AD/PS/PD.
- Extraction style: `TSMC0.18um(tsmc18)from:t11b`.

## 3. Clock resistance

The clock reaches the two stage-1 clock gates (column 2) through the poly bridge #25 under the GND rail (T3(a)).

| clk pin → gate | Magic extresist [Meas] | Hand model, plan + tech file in place [Derived] |
|---|---|---|
| MP2 (stage 2 precharge, column 4) | 74.7 Ω | 84.0 Ω |
| MN3A (stage 3, column 4) | 128.6 Ω | 137.8 Ω |
| **MN2B (stage 1→2, column 2)** | **351.9 Ω** | 368.9 Ω |
| **MP1B (stage 1, column 2)** | **513.6 Ω** | 530.6 Ω |

- The topology is the same in both models.
- The difference is at most 17 Ω. Most of it is the 10.8 Ω pc-contact resistance (tech file L13962) included in the hand model.
- Total extracted R per net: clk 582.9 Ω, y 214.1 Ω, d 178.7 Ω, qb9 147.6 Ω, x 75.3 Ω, gnd 25.3 Ω, vdd 24.8 Ω, q 16.1 Ω [Meas].

## 4. Simulation cases

### 4.1 Case definitions

| Case | DUT netlist |
|---|---|
| a_pre_4e | Step 4E schematic (AS = AD = 0): regression |
| c_post_devices | Extracted devices only, with AS/AD/PS/PD |
| d_post_pex | Devices + all extracted C, ideal clock wire (**ideal-clock comparison**) |
| e_pex_cw_p20 / m20 | Case d with the wiring C × 1.2 / × 0.8 |
| **f_post_rc** | **Case d + all 38 Magic extresist resistors (physical cell)**, see §4.2 |
| f_hand_clkR | Case d + the 7 hand-computed clock-poly resistors (cross-check) |

All cases use the 4E stimulus, `.meas` statements and pass rules without change. TSMC_180nm.txt is included in place. The loads are:

| Load | Made of |
|---|---|
| FO1 | as in 4E |
| 140 λ | the 4E estimate |
| 100 λ (real A/B register) | NAND2 a + OAI21 a |
| 190 λ (real Cin register) | INV + AOI21 b + XNOR2C a |

### 4.2 How the case f DUT is built

The raw Magic RC netlist (`magic_rc/tspc11_rc.spice`) cannot be simulated as it is [Meas, read from the file]:

1. Every bulk is the global substrate name `Gnd`/`Vdd`. Once `.global` is removed, as in all other cases, the bulks would float.
2. After the node split, AS/AD/PS/PD are 0 on most devices. For example, M1000 has ad = as = 0 here, against 2.106p / 0.405p in case d. Case f would lose most of its junction C and look faster than it is.
3. Its C list differs from the C extraction: the x/y wiring caps are missing, and the substrate caps go to `Gnd`, marked `**FLOATING`.

`tspc_scripts_rev2/merge_rc_tspc.py` therefore combines two sources:

- **From case d:** the devices, bulks, W/L, AS/AD/PS/PD and every capacitor.
- **From Magic:** every device terminal moves to the node Magic gave it, and all 38 extracted resistors are added.

Checks, all PASS (`sim/f_post_rc/merge_rc.log`):

- each device matches case d (nets, W, L, type);
- each net's resistors form one connected tree;
- every capacitor lands on an existing node.

Placement assumptions [Assump]:

- Capacitors stay on the net root, as Magic itself places them.
- x and y have no root node in the RC network, so their most-connected node is renamed x / y. This keeps the 4E probes `v(xdut.x)` and `v(xdut.y)` working.

Agreement with the hand-R case [Derived]:

- E5 boundaries: within 2 ps.
- tCQ: within 1.5 ps.

## 5. Results [Sim, ngspice-45.2]

Full tables are in `run2_draw/sim/sim_summary.md`. Plots: `tspc11_tcq_by_load.png` and `tspc11_setup_hold_by_case.png` (this folder).

### 5.1 Clock-to-Q and power, FO1, 50 ps clock (Step 4E conditions)

| Case | tCQ Q↑ | tCQ Q↓ | CLK→qb9 ↓ / ↑ | P_DUT @ 250 MHz |
|---|---|---|---|---|
| a (4E schematic) | 56.93 | 105.95 | 26.73 / 75.37 | 20.874 µW |
| c (devices) | 69.45 (+22.0 %) | 133.51 (+26.0 %) | 30.75 / 94.55 | 29.942 µW |
| d (C, ideal clock) | 75.40 (+32.5 %) | 145.96 (+37.8 %) | 34.07 / 104.40 | 32.499 µW |
| e, wiring C × 1.2 / × 0.8 | 76.59 / 74.22 | 148.43 / 143.48 | | 33.011 / 31.988 µW |
| **f (Magic RC, physical)** | **78.06 (+37.1 %)** | **153.24 (+44.6 %)** | 35.99 / 111.05 | 32.405 µW |
| f_hand | 77.52 | 151.80 | 36.15 / 110.18 | 32.367 µW |

- Times are in ps; percentages are against case a.
- Most of the increase comes from the extracted devices (diffusion), case c. The C extraction adds about 6–12 ps more.
- The clock R (f vs d) adds **+2.7 ps (Q↑) and +7.3 ps (Q↓)** [Derived].
- Wiring C ± 20 % moves tCQ by at most ± 2.5 ps [Derived].

### 5.2 Clock-to-Q at the real loads, case f (case d in brackets)

| Load | tCQ Q↑ | tCQ Q↓ |
|---|---|---|
| FO1, 200 ps clock | 93.55 (90.90) | 163.30 (155.90) |
| **100 λ, A/B registers** | **98.94** (96.10) | **177.23** (169.76) |
| 140 λ, 4E estimate | 116.42 (113.43) | 192.67 (185.09) |
| **190 λ, Cin register** | **138.91** (135.75) | **209.24** (201.55) |

Times are in ps.

### 5.3 Setup and hold

The E5 criterion is correct capture and tCQ ≤ 1.10 × tCQ,nom, at 1 ps resolution.

| Case | t_setup1 | t_setup0 | t_hold0 | t_hold1 | Aperture t_ar / t_af [Derived] |
|---|---|---|---|---|---|
| a (4E schematic) | 5 | 46 | 22 | −27 | 27 / 19 |
| d (C, ideal clock) | 4 | 68 | 28 | −43 | 32 / 25 |
| e, wiring C × 1.2 | 4 | 68 | 29 | −43 | 33 / 25 |
| e, wiring C × 0.8 | 4 | 67 | 28 | −43 | 32 / 24 |
| **f (Magic RC, physical)** | **−4** | **67** | **33** | **−41** | **29 / 26** |
| f_hand | −4 | 65 | 34 | −40 | 30 / 25 |

- Times are in ps.
- **Case a reproduces the 4E boundaries exactly (5, 46, 22, −27 ps).**
- Functional-only boundaries (correct capture, no tCQ limit) for case f: setup1 −10, setup0 43, hold0 20, hold1 −41 ps.
- The register's binding numbers for the CLA are **t_setup = max(t_setup0, t_setup1) = 67 ps** and **t_hold = max(t_hold0, t_hold1) = 33 ps**, both case f.

### 5.4 Case a regression against the Step 4E logs

- 14 of 16 logs are identical in every key line.
- The other two differ only in three leakage-level `.meas` values, in the 7th significant digit:
  - func `qb_e18_hi`: 3.313051e-08 vs 3.313050e-08 V;
  - hold1_coarse `qbhi`: 5.348547e-08 vs 5.348546e-08 V, and 5.348810e-08 vs 5.348809e-08 V.
- The likely cause is the solver version: the 4E logs came from ngspice-42 and this run used ngspice-45.2 [Assump].
- Every RES, NOMINAL and PASS/FAIL line and every boundary is identical.

## 6. Stop rule (§11.4 test 11) and the hold impact

| Quantity | Case d | Case f | Δ (f − d) | Limit | Outcome |
|---|---|---|---|---|---|
| t_setup1 | 4 ps | −4 ps | **−8 ps** | \|Δ\| ≤ 5 ps | **exceeded** |
| t_hold0 | 28 ps | 33 ps | **+5 ps** | \|Δ\| ≤ 5 ps | at the limit |

### Mechanism [Derived]

- The two stage-1 clock gates (MP1B and MN2B, column 2) sit 352–514 Ω from the pin. The stage-2 and stage-3 clock gates sit 75–129 Ω from it.
- So stage 1 sees each clock edge a few ps later. CLK→qb9 grows by +1.9 ps (fall) and +6.7 ps (rise) from d to f.
- After the rising edge, stage 1 therefore keeps sampling d slightly longer. Data can arrive later and still be captured (setup1 falls by 8 ps), and it must be held longer (hold0 rises by 5 ps).
- The hand-R case shows the same shift (−8 / +6 ps), so this is the clock bridge, not a merge artefact.
- The direction helps setup and costs hold. setup0, the binding setup value, hardly changes (68 → 67 ps).

### What it means for the registered CLA (first-order check, ideal clock between registers) [Derived]

- The hold condition is t_ccq + t_cd,logic ≥ t_hold.
- I take the Q↑ tCQ as a stand-in for the contamination clock-to-Q t_ccq [Assump]. The fastest measured value, at FO1 / 50 ps clock, is 78 ps. The real loads are slower.
- The Step 4F pre-layout shortest logic path is t_cd = 50.65 ps.
- Hold margin ≈ 78 + 50.65 − 33 ≈ **96 ps**, against **33 ps** needed.
- The setup budget changes by −1 ps (setup0 68 → 67).
- So the 5 ps hold increase is small against the margin. The full CLA post-layout check must confirm this.

### Options (your decision)

| Option | What happens | Cost |
|---|---|---|
| **A (recommended)** | Accept TSPC11 as drawn (T3(a), poly bridge). Quote case f as the cell's values: setup 67 / hold 33 ps; tCQ 78 / 153 ps at FO1, 99 / 177 ps at 100 λ, 139 / 209 ps at 190 λ. Report case d as the ideal-clock comparison. Record the stop-rule trigger and the reasoning above in the final report. | none |
| B | Switch to T3(b): a metal1 clock strap to a second poly contact on column 2. That cuts the stage-1 clock R from about 514 Ω to roughly 100–150 Ω [Est]. It needs a plan rev 2, a new layout run and a new characterisation. | a geometry change: about one more proposal → run → report cycle; the cell width may grow [Est] |

## 7. Uncertainties

- **Extraction-model mismatch (not negligible).**
  - Magic's cap rules come from MOSIS run t11b (`extract style TSMC0.18um(tsmc18)from:t11b`), while the BSIM3 models in TSMC_180nm.txt are from lot T64H.
  - The wiring/coupling C carries this run-to-run uncertainty. I have no data to size it.
  - The ± 20 % wiring-C cases bound its effect on this cell: at most 2.5 ps in tCQ and 1 ps in E5 [Derived].
  - Junction capacitance comes from the BSIM3 model through AS/AD/PS/PD, so the mismatch does not affect it.
- **BSIM3 gate-edge perimeter (E0-6 / C3).** Magic's PS includes the gate edge. Whether this BSIM3 version subtracts it is still unchecked, as in Step 5C, so the junction-C share stays [Est].
- **Case f capacitor placement** [Assump]: the capacitors sit on the net roots, not distributed along the resistors. A distributed RC on the clock would add a little more stage-1 delay. The ideal clock source drives the pin, so the pin-side C does not slow the clock.
- **Container dry runs.** The cloud ngspice-42 check gave identical E5 boundaries, but this report quotes only the WSL ngspice-45.2 results.

## 8. Script note: empty setup/hold lines in `status_char.log`

- The rev 1/rev 2 runner passes the sweep log paths to `make_tspc_followup.py report` unquoted.
- In WSL the path contains a space (`Sem 3`), so the report call failed and its lines were blank. The container dry run had no space, so it did not show this.
- **No simulation was affected.** Every tb.log, `sim_summary.md` and `summary.json` is complete.
- I re-ran the same report script on the PC copies of the logs. Its output is saved as `e5_report_lines_recomputed.txt` (this folder) and matches §5.3 exactly.
- The runner was not changed; it is an existing file.

## 9. Files

New files, all inside `05_magic/`:

- `cells/tspc11/plan_rev1/`
- `cells/tspc_scripts_rev1/`
- `cells/tspc_scripts_rev2/`
- `cells/tspc11/run1_draw/` and `run2_draw/` (run outputs)
- `cells/tspc11/lib/inv.mag` (T8 copy)
- `cells/tspc11/report/` (this report and its 2 plots)

Nothing else was changed:

- no accepted cell, Step 4E file or technology file;
- not the Step 5F or 5F-T proposal, `cells/tspc11/plan/` or `cells/tspc_scripts/`;
- no README.

**Stopped here as instructed.** The full CLA layout is not started, and the stop-rule outcome (§6) needs your decision.
