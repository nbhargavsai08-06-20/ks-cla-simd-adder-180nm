# Step 5G delay diagnosis (why post-layout tpd = 666.62 ps)

Bhargav Sai N, 2025102032. Nov 9, 2026. New files only, all in `05_magic/step5g_cla4/diag/`. No cell, layout, tech file or earlier result is changed or resized.

## Run (WSL)

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/step5g_cla4/diag/scripts/run_diag.sh"
```

- It writes only to `diag/run1/`, and refuses to start if that folder exists.
- It first md5-checks the five inputs: the run2 extracted netlist, the run2 tpd-screen testbench, and the 4F lib files.
- It then runs 19 short ngspice jobs (about 10 s each, 4 in parallel) and writes `diag/run1/diag_report.txt` and `status.log`.
- At the end it compares the md5 of every project file against the start.

## What is simulated

Every variant uses the Step 5G tpd-screen testbench (`run2/sim/post/cla4_tpdscreen_tb.sp`) unchanged, with these exceptions:
- the DUT;
- the saved nodes (every core net);
- the stop time 26.2 ns, with output stored from 21.9 ns.

The simulation still starts at 0 with the same 1 ps maximum step. The transition is k = 5 (S2_fwd, A/B/Cin 1101/0001/1 → 1001/0110/1), which gives the 666.62 ps worst case.

| Variant | DUT |
|---|---|
| pre | Step 4F schematic `cla4_reg`, ldiff = 0 (no junction or wire C) |
| full | extracted netlist exactly as is (check: must give 666.62 ps) |
| bare | extracted devices, AD/AS/PD/PS = 0, no C (check: must equal pre) |
| junc | extracted junction areas and perimeters only |
| wire | extracted wiring C only |
| ko_<net> | full, minus all parasitics of one net (its junctions and every C touching it) |
| ko_coreint | full, minus the parasitics of all 44 core-cell internal stack nodes |

## Definitions (same as Step 4F `analyze_trans.py`)

- **tpd** = the last 50 % crossing of the core output, minus the 50 % crossing of the latest-switching input-register Q.
- **Stage delay** = the 50 % crossing of a gate output, minus the 50 % crossing of its latest-switching input.
- **Slew** = 20–80 %.
- The extraction is C only (0 resistors), so there is no separate interconnect delay. Wire C appears as extra gate delay.

`nodecap_*.txt` are hand-model [Est] capacitance tables, not simulation results.
