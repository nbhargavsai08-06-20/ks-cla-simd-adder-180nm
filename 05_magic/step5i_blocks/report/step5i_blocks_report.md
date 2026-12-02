# Step 5I: separate layouts and simulations of the PG, carry and sum blocks (Part I Q3 / Q5)

Bhargav Sai N, 2025102032. Nov 23, 2026. Tools: Magic 8.3.105, Netgen 1.5.133, ngspice-45.2 (WSL). Process: TSMC 180 nm BSIM3v3.2 (`TSMC_180nm.txt`, models CMOSN/CMOSP), lambda = 0.09 um, VDD = 1.8 V, 27 C.

## 1. What was done

The handout asks for the layout and simulation of each block of the adder, not only the full adder. The full registered CLA4 (Step 5G) was already drawn and verified. For this step the three combinational blocks were cut out of that same placement, so each block layout is exactly what sits in the full adder:

| Block | Cells (instance names from Step 5G) | Function |
|---|---|---|
| PG (generate/propagate) | XG1-XG4 (NAND2), XP1-XP4 (NOR2), XCI (INV) | g-bar_i = NAND(a_i, b_i), p-bar_i = NOR(a_i, b_i), cin-bar |
| Carry (Kogge-Stone prefix) | XG10, XG21, XP21, XG32, XP32, XG43, XP43, XG20, XG30, XG41, XP41, XG40 (AOI21/OAI21/NAND2/NOR2) | group generate/propagate, c2-bar, c3-bar, c4, g10 |
| Sum | XS0n/o ... XS3n/o (XOR2/XNOR2 built from AOI21/OAI21 + NAND2/NOR2) | s_i = p_i XOR c_i |

How each block was made (script `scripts/gen_blocks.py`, run `run1`):
- Cells and their routing were copied from the Step 5G placement (`data_rev1/place_5f_g18.json` and the Step 5G paint list). Only route shapes of nets that touch the block's cells were kept, clipped to the block's rows; contacts were kept only when fully inside.
- Wells and VDD/GND rails were painted continuously across the block. Two-row blocks got a metal-2 GND strap with vias so both GND rails are one net.
- Every block input/output was labelled as a port. The block cells are the same `.mag` files as in the CLA (md5 checked, `run1/lib/lib_copies.md5`).
- Each block was then run through Magic DRC, extraction (devices + parasitic C), Netgen LVS against a reference netlist written from the schematic, and pre/post-layout ngspice.

## 2. Layout results [Sim]

| Block | Size (lambda) | Size (um) | Area (um^2) | Transistors | Extracted C lines | DRC | LVS |
|---|---|---|---|---|---|---|---|
| PG | 602 x 94 | 54.18 x 8.46 | 458.4 | 42 | 137 | 0 errors | Circuits match uniquely |
| CARRY | 631 x 188 | 56.79 x 16.92 | 960.9 | 64 | 236 | 0 errors | Circuits match uniquely |
| SUM | 536 x 153 | 48.24 x 13.77 | 664.3 | 40 | 110 | 0 errors | Circuits match uniquely |

The three blocks add up to 146 transistors, the combinational core of the CLA4 (the other 164 of the 310 in Step 5G are the 14 TSPC flip-flops and the handout load inverters). Block bounding boxes include the routing channel they own, so their areas overlap slightly and do not add to the full CLA4 area (2999.9 um^2).

Evidence: `run1/status.log`, `run1/magic/<blk>_top_drc.log`, `run1/lvs/<blk>/<blk>_lvs.out`, and the collected extract in `08_report_screens/tool_logs/drc_lvs_evidence.md`.

Layout pictures (Magic's own `plot pnm` render, not redrawn):
- `08_report_screens/part1/magic_render/08_block_pg_magic_plot.png`
- `08_report_screens/part1/magic_render/09_block_carry_magic_plot.png`
- `08_report_screens/part1/magic_render/10_block_sum_magic_plot.png`

## 3. Simulation setup

- Testbenches: `run1/sim/<blk>_{pre,post}_tb.sp` (generator `scripts/make_block_tbs.py`).
- Pre-layout = the same cells from the schematic library (`04_spice/cla4/lib/cells_4f.sp`). Post-layout = the extracted block (all devices with AS/AD/PS/PD + extracted capacitors, `run1/verify/<blk>_top_sim_pex.spice`).
- Inputs: ideal PWL sources, 50 ps edges, one new input combination every T = 1 ns. The input sequence is the same 512-operating-point order used for the full CLA4 (`vectors_512.json`), decoded into the signals each block actually sees (for example the carry block gets g-bar, p-bar and cin-bar exactly as the PG block would produce them).
- Load: every block output drives one unit inverter (on a separate VDDL supply so its power is not counted), the same FO1 convention as the cell reports.
- Solver: `.options method=gear`, `.tran 1p 512.1n 0 10p`.
- Checks: every output is compared at the end of every cycle against a Python logic model (`scripts/blockmodel.py`). Delay = 50 % of the input edge to 50 % of the output edge, for every output that switches. Power = average supply current x 1.8 V over 512 ns.

## 4. Simulation results [Sim]

| Block | Checks | Fails pre / post | Worst delay pre (ps) | Worst delay post (ps) | Change | Mean delay pre / post (ps) | Avg power pre / post (uW) |
|---|---|---|---|---|---|---|---|
| PG | 4608 | 0 / 0 | 102.38 (pb3, vector 437) | 149.15 (pb2, vector 389) | +45.7 % | 56.23 / 80.24 | 139.6 / 216.8 |
| CARRY | 2048 | 0 / 0 | 219.85 (c4, vector 350) | 318.34 (c4, vector 350) | +44.8 % | 97.83 / 144.63 | 199.8 / 306.1 |
| SUM | 2048 | 0 / 0 | 96.77 (s2, vector 154) | 133.32 (s3, vector 189) | +37.8 % | 67.34 / 95.31 | 115.7 / 180.6 |

How to read this:
- **All blocks are functionally correct before and after layout** (0 failures in every check).
- **The carry block is the slowest** (318 ps post-layout, on c4). That is expected: c4 goes through the deepest prefix path (g1 -> G21 -> G41 -> G40 -> c4, plus cin through G10). Its worst case is vector 350, (A,B,Cin) = (0,1,0) -> (1,15,1), where cin and every propagate change together so the whole prefix tree switches.
- PG and sum blocks are one gate level each (sum = XOR/XNOR, 2 levels inside), so they are about 100 to 150 ps.
- **Post-layout is 38 to 46 % slower**, the same range as the full CLA4 (+36.0 %, 490.0 -> 666.6 ps) and the single cells (INV +24.6 %, NAND2/NOR2 +29 to +35 %). The extra delay comes mostly from drain/source junction capacitance (AS/AD/PS/PD now real) and then from wire capacitance.
- **Post-layout power is 53 to 56 % higher** at the same switching activity, for the same reason (more capacitance charged every cycle).
- The block delays do not simply add up to the CLA4 worst delay, because the full-adder number also includes the flip-flop clk-to-Q, the real fan-out between blocks, and a different (targeted) worst vector.

Waveforms (ngspice's own `hardcopy` plots, title "Bhargav 2025102032 - ..."; tran1 = pre-layout, tran2 = post-layout, same input):
- `08_report_screens/part1/spice_blocks/pg_worst_pre_vs_post.png`
- `08_report_screens/part1/spice_blocks/carry_worst_pre_vs_post.png`
- `08_report_screens/part1/spice_blocks/sum_worst_pre_vs_post.png`

## 5. Files

| What | Where |
|---|---|
| Generator, build, sim and analysis scripts | `05_magic/step5i_blocks/scripts/` (`run_blocks.sh build|sim run1`) |
| Block .mag files (open in Magic from `run1/magic`) | `run1/magic/{pg,carry,sum}_top.mag` (+ `.gds`) |
| LVS | `run1/lvs/<blk>/` |
| Extracted netlists | `run1/magic/<blk>_top_{lvs,pex}.spice`, `run1/verify/` |
| Testbenches, logs, waves, results | `run1/sim/` (`block_results.json`) |

## 6. Limits

- Inputs are ideal 50 ps ramps, not driven by the previous block; the in-context numbers are the full CLA4 results (Step 5G).
- n-well spacing uses the conservative 18 lambda (K2, see `05_magic/docs/step5_closeout_K2_E0-6_Q11.md`).
