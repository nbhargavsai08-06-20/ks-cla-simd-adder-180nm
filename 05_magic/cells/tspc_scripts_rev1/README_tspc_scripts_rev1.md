# tspc_scripts_rev1: TSPC11 run 2 with the approved fix G1 (Bhargav Sai N, 2025102032)

Created 8 Nov 2026 after Bhargav approved fix **G1** (21:16), following `05_magic/cells/tspc11/run1_draw/`.

## Why run 2

The real Magic results from run 1 (`tspc11/run1_draw/status.log`) were:

- **DRC** [Meas]:
  - tspc9: 0 errors.
  - tspc11 and tspc11_flat: 1 error each, `Metal1 width < 3 (Mosis #7.1)` at {62 40 65 41}.
- **Cause:** the qb9 joiner #120 (62,37,70,40) met the tspc9 qb9 strap #47 (40,38,62,41) with a 1 λ offset, so the square x 59–62, y 37–38 was empty.
  - Magic checks width at concave corners. The plan checker in `plan_tools/cellplan.py` (left unchanged) tests width by covering squares only, so it missed this.
- **Fix G1 (approved):** the joiner becomes **(59,37,70,40)**, 3 λ further left. Nothing else changes: same net (qb9), same cell size (90 × 94 λ), same devices and cuts.
  - The plan check gives 84 rules, 0 FAIL.
  - The new corner check shows 0 errors with G1. It flagged exactly this corner in the run 1 plan.
  - The corner check also shows 0 false flags on the 8 Magic-clean accepted plans.
- **Run 1 also passed:**
  - LVS ("Circuits match uniquely") on both cells.
  - Device, stack-order and junction checks.
  - Cuts, and the flat layout against the plan.
- **Run 1 also showed two script-side issues, fixed here:**
  1. **Parent port labels:** Magic stored the 6 labels of the parent `tspc11` on `space`, because the parent has no metal1 under them (the metal1 is in the subcells). The flat cell has them on metal1.
  2. **RC extraction:** `extresist all` printed "Couldn't find def corresponding to box" and wrote 0 resistors. For comparison, Magic's lumped clk resistance in `.sim` was 732 Ω [Meas], against 530.6 Ω from the hand calculation to the MP1B gate [Derived].

## Differences from `../tspc_scripts/` (left unchanged)

| File | Difference |
|---|---|
| `run_tspc_5ft.sh` | default run `run2`; Magic Tcl and Netgen paths point to `tspc_scripts_rev1/`; reads `tspc11/plan_rev1/`; adds the plan corner check (step 0); prints the RC attempts; `char` is gated on DRC 0 for **all three** cells and the self-test, Netgen match on **both**, and mag vs plan on all three; `f_post_rc` runs only if the RC netlist has a clk resistor (otherwise case f = `f_hand_clkR`) |
| `plan_table_tspc.py` | tspc11 table from `tspc11/plan_rev1/make_tspc11_plan.py`; tspc9 still from `tspc11/plan/` |
| `check_mag_vs_plan_tspc.py` | parent `tspc11`: a label on `space` or metal1 is accepted (name, box and port index must match, noted per label); tspc9 and tspc11_flat still require metal1 |
| `tspc_rc_extract.tcl` | sets box and selection, then tries five extresist forms (shown below) and keeps the first that gives a clk resistor; every attempt is logged |
| `check_corners_tspc.py` | NEW: concave-corner width check (metal1 3, active 3, poly 2, wells 12) on the plan |
| all other files | identical copies |

The five extresist forms tried, in order:

1. tolerance 10, plain
2. tolerance 10, `all`
3. tolerance 1000
4. tolerance 0.1
5. `include clk`

## Run in WSL

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/tspc_scripts_rev1/run_tspc_5ft.sh" layout
#   paste 05_magic/cells/tspc11/run2_draw/status.log for review, then (only after review):
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/tspc_scripts_rev1/run_tspc_5ft.sh" char
```

- The runs write only into `05_magic/cells/tspc11/run2_draw/`.
- The runner refuses to start if that folder already exists.
- Everything else is only read, including:
  - `tspc11/plan/` and `tspc11/run1_draw/`
  - `tspc11/lib/inv.mag`
  - the accepted cells
  - Step 4E
  - both technology files
- Each run writes md5 manifests of every existing project file before and after.
