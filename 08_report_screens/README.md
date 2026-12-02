# Report figures from the tools (Part I and Part II)

Bhargav Sai N, 2025102032. Made Nov 23, 2026.

Every picture here was produced **by the design tool itself**, not redrawn in Python:
- **Layouts:** Magic 8.3.105's own `plot pnm` render of the final `.mag` file (Magic colours and layers, no labels).
- **Waveforms:** ngspice-45.2's own `hardcopy` plot of the simulation `.raw` file, titled "Bhargav 2025102032 - ...". The `.svg` is what ngspice wrote; the `.png` next to it is the same image converted for the report.
- **Verilog waveforms:** GTKWave renders of the Icarus VCDs (saved views `.gtkw` alongside).
- **DRC/LVS and testbench results:** text copied verbatim from the tool logs (`tool_logs/`).

Plot titles follow the handout rule: name-roll-question, e.g. "Bhargav-2025102032-Q9: ...". Files ending `_annotated` are the same ngspice plot with the 50 % points and measured delay marked on top.

Overlay plots use ngspice's plot names: **tran1 = pre-layout (schematic), tran2 = post-layout (extracted)**, same input.

To take a real window screenshot yourself (window frame visible), double-click `OPEN_FOR_SCREENSHOT.bat`, pick a layout (m0..m12), GTKWave view (g0..g3) or ngspice plot (n), then press Win+Shift+S.

## Part I

| Report section | Figure |
|---|---|
| Verilog (Step 2) | `part1/verilog_gtkwave/01_cla4_reg_latency.png`, `04_carry_gate_truth_table.png`; results `tool_logs/verilog_results.md` |
| INV + FO4 (pre) | `part1/spice_prelayout/01_inv_fo1.png`, `02_inv_fo4.png` |
| NAND2, NOR2, AOI21, OAI21 truth tables (pre) | `part1/spice_prelayout/03_*_tt.png` |
| XOR2 / XNOR2 (pre) | `part1/spice_prelayout/04_xor2_tt.png`, `04_xnor2_tt.png`, `05_xor2_simsw.png` (simultaneous switching) |
| TSPC flip-flop (pre) | `part1/spice_prelayout/06_tspc_func.png`, `07_tspc_tcq.png` |
| CLA4 schematic delay vectors | `part1/spice_prelayout/08_cla4_tpd_vectors.png` |
| Cell layouts | `part1/magic_render/01_inv ... 06_tspc11, 06b_tspc9` |
| Full CLA4 layout | `part1/magic_render/07_cla4_top_magic_plot.png` |
| Block layouts (Q3/Q5) | `part1/magic_render/08_block_pg`, `09_block_carry`, `10_block_sum` |
| Cells pre vs post | `part1/spice_postlayout/01_inv_pre_vs_post.png`, `02_*_pre_vs_post.png`, `03_tspc_tcq_pre_vs_post.png`, `04_tspc_func_post.png` |
| CLA4 post-layout (Q8) | `part1/spice_postlayout/05_cla4_post_func.png` |
| Q9 critical path | **`06_cla4_critical_pre_vs_post_annotated.png`** (own worst vector, b0 -> s2: 485.2 -> 666.6 ps), **`07_cla4_handout_vector_post_annotated.png`** (handout vector, C0 -> S3 595.3 ps) |
| Q7 floor plan + pitches | `05_magic/docs/q7_floorplan/cla4_floorplan_q7.png`, text in `05_magic/docs/step5_q7_q10_note.md` |
| Q10 fmax (corrected formula value) | `05_magic/docs/step5_q7_q10_note.md` |
| Blocks pre vs post | `part1/spice_blocks/{pg,carry,sum}_worst_pre_vs_post.png`, `carry_worst_pre_vs_post_annotated.png` |
| RCA baseline (speed-up) | `part1/spice_rca_baseline/01_rca4_func.png` |
| DRC / LVS proof | `tool_logs/drc_lvs_evidence.md` |

## Part II

| Report section | Figure |
|---|---|
| SIMD8, baseline, carry-gate layouts | `part2/magic_render/01_simd8_top`, `02_base8_top`, `03_carry_gate` |
| Handout vector (A=FF, B=00, Cin 0-1-0), post-layout | `part2/spice_postlayout/simd8_handout_wave.png`, `base8_handout_wave.png` |
| DRC / LVS proof | `tool_logs/drc_lvs_evidence.md` (SIMD8, baseline, carry-gate sections) |

## Kept elsewhere (already in the right step folder)

- Stick diagrams: see `PROJECT_INDEX.md` (your hand-drawn scans go in the report too).
- Gate-level diagram of the CLA4: `07_report_figs/gate_level/`.
- Undervolting plots: `05_magic/step5g_cla4/undervolt_report/`.
- Vivado (FPGA, Part III) screenshots: `03_vivado/screenshots/`.

`_test/` holds pipeline tests only (not for the report).
