# gate3_scripts: Step 5E AOI21 / OAI21 implementation scripts (Bhargav Sai N, 2025102032)

New folder, approved decisions A6 / O6. The Step 5D folder `../gate_scripts/` is **not changed**; these files are derived from it.

**Run in WSL, one cell at a time** (AOI21 first; OAI21 only after the AOI21 results are accepted):

    bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts/run_gate_5e.sh" aoi21
    bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts/run_gate_5e.sh" oai21

Each run writes only `05_magic/cells/<cell>/run1_draw/` (`magic/ verify/ lvs/ sim/`, `status.log`, `env.log`, `md5_before.txt`, `md5_after.txt`) and refuses to start if that folder exists. It reads in place, never copying or changing: `TSMC_180nm.txt`, `SCN6M_DEEP.09.tech27`, the approved plan `<cell>/plan/make_<cell>_plan.py` (parsed with `ast`, not run), `04_spice/gates/<cell>/<cell>_tb.sp` + its log, `04_spice/cla4/lib/cells_4f.sp`.

| File | Origin | Change vs gate_scripts |
|---|---|---|
| `run_gate_5e.sh` | run_gate_5d.sh | cells aoi21/oai21, 4C testbench, gate3 script names, md5 also of the proposal and the accepted NAND2/NOR2 cells |
| `gate_draw_verify.tcl`, `write_tcl_table.py`, `plan_table.py`, `check_mag_vs_plan_gate.py`, `check_cif_cuts_gate.py`, `make_ref_netlist_gate.py`, `map_models_gate.py`, `netgen_setup.tcl`, `spice_parse.py` | same names | labels "Step 5D" -> "Step 5E" only (logic identical) |
| `compare_gate3.py` | compare_gate.py | 6 ports, 2 internal nets (mapped by the unique assignment that matches every device), inner-input checks per cell (AOI21: nMOS a-y / b-gnd, pMOS c-y; OAI21: pMOS a-y / b-vdd, nMOS c-y), junction nodes mapped by diffusion type |
| `ext_cap_totals_gate3.py` | ext_cap_totals_gate.py | port c not counted as an internal net |
| `make_fo1_tbs_gate3.py` | make_fo1_tbs_gate.py | 4C testbench (3 inputs, power window 17-49 ns), cases a_pre_4c / c / d / e |
| `summarize_fo1_gate3.py` | summarize_fo1_gate.py | edge list read from the 4C log (10 edges), waveforms with A, B, C |

Dry-run in the container (stand-in magic writing synthetic outputs from the plan, dummy level-1 models, never the TSMC file): both cells ran end to end; a deliberate A/B swap made the inner-input check FAIL for both cells. Dry-run numbers mean nothing and are not reported.
