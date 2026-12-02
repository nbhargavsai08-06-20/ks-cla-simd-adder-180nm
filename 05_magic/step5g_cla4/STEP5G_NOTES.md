# Step 5G: full CLA4 layout, run notes (all revisions in one file)

Bhargav Sai N, 2025102032. The five separate notes files (base, rev1 to rev4) are merged here unchanged and in order. Together they record every problem met during the build and how it was fixed, which is useful for the report and the viva.

---

## Step 5G: full registered CLA4 layout, run notes

Bhargav Sai N, 2025102032. Nov 9, 2026. This folder holds new files only. Nothing outside `05_magic/step5g_cla4/` is written.

### What is built

- Top cell `cla4_top`, 788 × 470 λ, 48 instances, from `data/place_5f_g18.json` (rev1 placement, R5 n-well gap g = 18 λ) [Derived].
- Parent routing from `data/route_optC.json` (Option C). The 32 AOI21/OAI21 a/c pins land as parent metal2 on the cell pm12c (the K9 case E solution), so the parent has no m2c over a cell contact [Plan check].
- Child cells are md5-checked copies (in `<run>/lib`) of the accepted INV, NAND2, NOR2 and TSPC11 (+TSPC9) and the verified AOI21/OAI21 `run3_pm12c` variants. The accepted files are only read.
- Ports (order): a0 a1 a2 a3 b0 b1 b2 b3 cin clk q0 q1 q2 q3 qc vddi vddc vddo vddl gnd.

### Plan check before Magic [Plan check]

`gen/plan_check_gen_variant.log` uses the real pm12c variant cells (`scripts/plan_check/`). It reports m1/m2/m3 width and spacing 0/0/0, corner spacing 0/0/0, stacked vias 0, shorts 0, opens 0 (63 nets), and parent m2c on a cell contact 0. `gen/plan_check_route_optC.log` is the same check on the route itself.

### K2 (n-well spacing): PROVISIONAL

- The loaded deck only gives the 6 λ n-well rule (L13091). It has no explicit different-potential n-well spacing rule [Meas, tech file].
- As a conservative assumption, the layout uses 18 λ between the VDDO and VDDL n-wells in R5 (MOSIS SCMOS rule 1.2, different potential) [Assump]. All other different-supply gaps are larger.
- `scripts/check_wells.py` checks this on the flattened layout. It requires different-supply gaps ≥ 18 λ and same-supply gaps ≥ 6 λ.
- **This spacing is NOT TA-approved.** The layout stays provisional until the TA answers Q1–Q3.

### Stages (each needs the previous one to PASS)

| Stage | What it does |
|---|---|
| build | Magic paint, DRC (hierarchical and flattened, with self-test), extraction, LVS (Netgen vs the 310-device flat reference), port/probe checks, K2 well check |
| sim | Post-layout 512-vector functional runs (4), targeted critical-path tpd and tpd screen, hold; pre-layout tpd rerun with the same ngspice |
| fmax | Coarse period sweep (1100→700 ps), fine sweep, then a 512-vector confirmation |
| power | P1/P2 at 250 MHz and at the confirmed f_op |
| report | `<run>/step5g_results.md`, the tables vs Step 4F |

Testbenches are the Step 4F ones with only these edits (`scripts/make_sims.py`):
- DUT = extracted `cla4_top`;
- load INVs come from the layout (vddl port);
- probe paths `xdut.<net>`.

### Commands (WSL)

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g.sh" build
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g.sh" sim
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g.sh" fmax
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g.sh" power
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g.sh" report
```

- The status of every stage goes to `05_magic/step5g_cla4/run1/status.log`.
- An optional second argument names a new run (for example `run2`). A run folder that already exists is never reused.
- Each stage compares md5s of every existing project file before and after.

### Known uncertainties

- K2 is provisional (above).
- The cap data come from run t11b, while the model lot is T64H.
- The E0-6 BSIM3 gate-edge check is open.

---

## Step 5G rev1: fixes after build run1

Bhargav Sai N, 2025102032. Nov 9, 2026. run1 stays as it was. Everything below is new files only.

### What run1 showed [Meas]

1. **Metal1 width errors.** DRC reported 15 "Metal1 width < 3 (Mosis #7.1)" errors. The count is the same hierarchical and flattened. Each one is at a spot where a parent metal1 stub meets a cell metal1 shape with only a 1 λ diagonal overlap. A 3×3 square cannot pass from one shape to the other.
   - The plan width check covered every pixel with some 3×3 window, so it missed this.
   - The new `scripts/plan_check/neckcheck.py` finds exactly 15 such sites on the run1 layout (`gen_rev1/neck_check_run1_layout.log`). That matches Magic's 15, and the 12 listed boxes are at the same places.
2. **Extracted netlist.** With `ext2spice hierarchy off`, Magic still wrote the child cells as subcircuit calls with no definitions. The model-name step therefore found 0 transistors.
3. **Netgen.** It could not read the reference netlist, because the path `/mnt/c/Sem 3/...` contains a space.

### Fixes

| Problem | Fix | Where |
|---|---|---|
| 15 metal1 necks | 15 parent metal1 3×3 fills, each the smallest square that removes its neck, stays on its own net and keeps a gap of at least 3 λ to other nets. Plan check after the fills: width/space 0, corner 0, neck 0, shorts 0, opens 0 [Plan check] | `scripts/plan_check/neckfix.py`, `data_rev1/`, `gen_rev1/` (`plan_check_gen_rev1.log`) |
| Hierarchical netlist | `ext2spice subcircuit off` + `subcircuit top on`. Netlists from the flattened cell are also written as a fallback, and the runner uses them only if the first netlist still has `X` lines | `scripts/build_cla4_rev1.tcl` |
| Netgen path | Netgen reads local copies (`layout.spice`, `reference.spice`, `setup.tcl`) in `<run>/lvs` | `scripts/run_step5g_rev1.sh` |
| Diagnostics | Extraction feedback (the 312 run1 warnings) is logged, and DRC logs list up to 60 boxes per rule | `scripts/build_cla4_rev1.tcl` |

No cell, placement, port, label or route track changed. Area is unchanged at 788 × 470 λ. K2 stays PROVISIONAL at 18 λ.

### Command (WSL)

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g_rev1.sh" build
```

This writes `05_magic/step5g_cla4/run2/`. Later stages (`sim`, `fmax`, `power`, `report`) use the same script.

---

## Step 5G rev2: fmax sweep fix after run2

Bhargav Sai N, 2025102032. Nov 9, 2026. New files only. Nothing in run2 is changed. Its FMAX_PASS (1100 ps) is NOT valid and is not used.

### What run2 showed [Meas, ngspice-45.2 logs]

- The period sweep ran 17 periods in one netlist, using `alterparam per=` and `reset`.
- 7 of those re-runs aborted with `Timestep too small ... trouble with node "vcin#branch"`, at about 7.8 to 8.5 ns into the run:
  - coarse: 1075, 1025, 975, 925, 875, 825 and 775 ps;
  - fine: 2 aborted re-runs.
- After an abort, every later measurement window lies beyond the end of the simulation. That is why those periods show 77 to 80 "failures" and why the result alternated every 25 ps.
- The first run of each file never aborted. Neither did any standalone testbench: functional, tpd, hold or the T = 1100 confirm runs.
- The 4F sweep, run on ngspice-42, did not have this problem.

### Valid sweep data so far (runs that did not abort)

| Period (ps) | Result |
|---|---|
| 1100, 1050, 1000, 950 | 0 failures |
| 900 | 3 failures |
| 850 | 11 failures |
| 800 | 26 failures |

So the real limit lies between 900 and 950 ps.

### Fix

1. `scripts/split_sweep.py` turns the sweep testbench into one standalone testbench per period. Only `.param per` and the `.tran` stop time change. The stimulus, checks and SWEEP line stay byte-identical (checked on the run2 coarse file).
2. `scripts/run_step5g_rev2.sh` runs the following stages:
   - **fmax2:** a coarse sweep (1100 down to 700 ps in 25 ps steps, stopping at the first failure), then a fine sweep (5 ps steps), then the 512-vector confirm. Any aborted run is reported as INVALID and the stage stops, so it is never counted as a pass or a fail.
   - **power2** and **report2:** the same as before, but they read FMAX2_PASS.
   - All output is new: `run2/sim/fmax2`, `sim/power2`, `FMAX2_PASS`, `POWER2_DONE`, `step5g_results_rev2.md`.
3. `scripts/summarize_step5g_rev2.py` is the same report, reading the rev2 outputs.

### Command (WSL)

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g_rev2.sh" all2
```

This runs fmax2, then power2, then report2. Each stage runs only if the previous one passed.

---

## Step 5G rev3: runner naming fix

Bhargav Sai N, 2025102032. Nov 9, 2026. New files only.

### What went wrong in rev2

`run_step5g_rev2.sh all2` stopped before any simulation ran. `make_sims.py sweep` names its output `cla4_<tag>_tb.sp`. rev2 passed the tag `coarse`, so the file was written as `cla4_coarse_tb.sp`, but rev2 then looked for `cla4_sweep_coarse_tb.sp`. My offline mock test reproduced the wrong file name, so it missed this.

Nothing was simulated, and no fmax was claimed. `run2/sim/fmax2` holds only that attempt and is left as it is.

### Fix

- `scripts/run_step5g_rev3.sh` is the same as rev2, with these changes:
  - the tags are `sweep_coarse` and `sweep_fine`;
  - it stops at once if the per-period testbenches were not made;
  - its outputs have new names: `run2/sim/fmax3`, `FMAX3_PASS`, `sim/power3`, `POWER3_DONE` and `step5g_results_rev3.md`.
- `scripts/summarize_step5g_rev3.py` reads those outputs.
- The mock test now uses the real naming rule. It passes all three stages and the abort guard.

### Command (WSL)

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g_rev3.sh" all3
```

---

## Step 5G rev4: 10 ps period grid

Bhargav Sai N, 2025102032. Nov 9, 2026. New files only.

### Finding (rev3) [Meas]

The standalone 1075 ps testbench also aborted in ngspice-45.2, with "Timestep too small" on `vcin#branch`. So the aborts depend on the period value itself, not on the `alterparam` re-runs.

| Periods | Result |
|---|---|
| Every period that aborted so far: 1095, 1085, 1075, 1025, 975, 925, 875, 825, 775 ps | All are odd multiples of 5 ps |
| Every multiple of 10 ps run so far: 1100, 1090, 1080, 1050, 1000, 950, 900, 850, 800, 750, 700 ps, plus the confirm runs at 1100 ps | All ran to the end |

The cause inside ngspice is not proven [Unresolved]. My best guess is that two input breakpoints nearly coincide on the half-picosecond clock times [Est].

### Fix

`scripts/run_step5g_rev4.sh` works on a 10 ps grid. Any abort still stops the stage as INVALID.

| Step | Periods |
|---|---|
| Coarse sweep | 1100 → 700 ps in 50 ps steps |
| Fine sweep | LP−10 → LP−40 ps in 10 ps steps |
| Confirm | T, T+10 and T+20 ps |

So fmax is resolved to 10 ps, the same step the 4F confirm used (650/660 ps). The outputs go to `run2/sim/fmax4`, `FMAX4_PASS`, `sim/power4` and `step5g_results_rev4.md`.

### Command (WSL)

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/scripts/run_step5g_rev4.sh" all4
```
