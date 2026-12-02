# Step 3: Vivado synthesis of the registered adders

Bhargav Sai N, 2025102032

All figures here come from the real Vivado v2026.1 (win64, build 6511674) and XSim runs on 6 Nov 2026. The report files they come from are listed next to each table. Anything that is an estimate is labelled as one.

## 1. Setup

| Item | Value |
|---|---|
| Device | xc7s50csga324-1 (Spartan-7, RealDigital Boolean board) |
| Speed grade | **-1, provisional until Bhargav confirms it** |
| Tops | `cla4_reg`, `simd_adder8_reg` |
| RTL | used in place from `02_verilog/rtl/`; nothing copied or changed |
| Constraint | `constraints/clk_10ns.xdc`: `create_clock -name clk -period 10.000 -waveform {0.000 5.000} [get_ports clk]` |
| Flow | non-project batch: `scripts/synth.tcl`, launched by `scripts/run_step3.bat` |

The constraint file holds only the clock. No pin (LOC), IOSTANDARD, input-delay or output-delay constraints were written, because none of them are defined by the project yet (see Section 6).

RTL files read for each top:

- **Common:** `dff_bank.v`, `pg_block4.v`, `prefix_ks4.v`, `sum_block4.v`, `cla4_core.v`.
- **`cla4_reg`:** the common files plus `cla4_reg.v`.
- **`simd_adder8_reg`:** the common files plus `carry_gate.v`, `simd_adder8_core.v` and `simd_adder8_reg.v`.

## 2. Resource utilisation (FPGA)

Sources: `<top>/reports/utilization.rpt` and `cells.txt`.

| Resource | cla4_reg | simd_adder8_reg |
|---|---|---|
| Slice LUTs | 4 | 14 |
| LUT primitives (before LUT combining) | 6 (4 LUT5, 2 LUT3) | 16 (7 LUT5, 5 LUT6, 3 LUT4, 1 LUT3) |
| Flip-flops (FDRE) | **14** (expected 14: 9 in + 5 out) | **28** (expected 28: 18 in + 10 out) |
| Bonded IOB | 15 / 210 (10 IBUF, 5 OBUF) | 29 / 210 (19 IBUF, 10 OBUF) |
| BUFG | 1 | 1 |
| F7/F8 muxes, BRAM, DSP | 0 | 0 |

How to read these numbers:

- **Flip-flops.** Both flip-flop counts match the RTL exactly. Each FDRE has CE tied high and R tied low, because the RTL has no reset.
- **LUT counts.** "Slice LUTs" is lower than the number of LUT primitives because Vivado packs two small LUTs into one 6-input LUT site (LUT combining).
- **FPGA ≠ ASIC.** These are FPGA LUT and flip-flop counts. They are **not** transistor counts or silicon area, and they must not be compared with the 180 nm CMOS design. The ASIC area will come from the MAGIC layout in a later step.

## 3. Timing (10 ns clock, post-synthesis estimate)

Sources: `timing_summary.rpt`, `timing_setup_paths.rpt`, `timing_hold_paths.rpt`.

| Metric | cla4_reg | simd_adder8_reg |
|---|---|---|
| WNS (setup) | 7.664 ns | 6.469 ns |
| WHS (hold) | 0.139 ns | 0.144 ns |
| WPWS (pulse width) | 4.500 ns | 4.500 ns |
| Failing endpoints | 0 of 5 | 0 of 10 |
| Worst setup path | `u_in_reg/q_reg[5]` → `u_out_reg/q_reg[2]` | `u_in_reg/q_reg[1]` (A[1]) → `u_out_reg/q_reg[6]` (Sum[6]) |
| Data path delay | 2.185 ns (logic 0.901, route 1.284) | 3.380 ns (logic 1.149, route 2.231) |
| Logic levels | 2 (LUT5, LUT3) | 4 (LUT5, LUT6, LUT5, LUT4) |
| Rough T_min = 10 − WNS (**estimate**) | ≈ 2.34 ns | ≈ 3.53 ns |

Both designs meet every setup, hold and pulse-width check at 10 ns.

These timing figures come with three caveats:

- **Not post-route.** This is post-synthesis timing. Nothing is placed yet, so the route delays are Vivado's estimates, and the numbers will change after implementation.
- **T_min is a rough figure.** The "T_min" row is a register-to-register estimate only. It is not a measured maximum frequency.
- **Nibble boundary.** The worst path in `simd_adder8_reg` runs from bit 1 to Sum[6], so it crosses the nibble boundary through the carry gate. That is the expected critical path in 8-bit mode.

## 4. Post-synthesis functional simulation (XSim)

Sources: `<top>/sim/xsim.log`, `xvlog.log`, `xelab.log`.

Each design's netlist was simulated with its own new testbench:

| Design | Netlist | Testbench |
|---|---|---|
| cla4_reg | `<top>/netlist/<top>_postsynth_funcsim.v` (written by `write_verilog -mode funcsim`) | `tb/tb_cla4_reg_postsynth.v` |
| simd_adder8_reg | `<top>/netlist/<top>_postsynth_funcsim.v` (written by `write_verilog -mode funcsim`) | `tb/tb_simd_adder8_reg_postsynth.v` |

The simulation also used the Xilinx `glbl.v` and the `unisims_ver` library.

| Design | Result |
|---|---|
| cla4_reg | **PASS**: 512/512 exhaustive results, 527/527 checks, 0 failures (Sum 0, Cout 0), latency 1 rising edge |
| simd_adder8_reg | **PASS**: 262,144/262,144 exhaustive results, 262,169/262,169 checks, 0 failures (Sum 0, Cout 0, cout0 0), latency 1 rising edge |

The xvlog, xelab and xsim logs contain no warnings or errors. The synthesised netlists therefore behave the same as the RTL on every input combination, including both `simd_mode` values.

**Why new testbenches were needed.** In a Xilinx netlist, `glbl.v` holds GSR for the first 100 ns and every flip-flop powers up at INIT = 0. The netlist never shows X, so testbenches that wait for X and then check the first result fail on it. When I emulated GSR on the old `tb_cla4_reg`, it gave 9 errors. The new testbenches behave differently:

- They hold A = B = Cin = 0 through GSR.
- Their first check is at t = 116 ns.
- They never expect X.

Apart from these points, the checks are the same as in the Step 2 testbenches. Those testbenches were not edited.

## 5. Synthesis messages and DRC

Sources: `<top>/logs/synth_<top>.log`, `drc.rpt`.

**Synthesis log** (each design): 1 warning, 0 critical warnings, 0 errors. The warning is:

- `Synth 8-7129 Port p[0] in module prefix_ks4 is either unconnected or has no load`. This is expected. Index 0 of the 5-element prefix carries Cin, so p[0] is never used (a Step 2 design decision).

**DRC:**

- **NSTD-1 and UCIO-1 (critical warnings).** No IOSTANDARD and no LOC are set on the I/O ports. They do not affect synthesis or timing, but they will block bitstream generation. They need the board XDC, which belongs to Part III.
- **CFGBVS-1 (warning).** CFGBVS/CONFIG_VOLTAGE is not set. This is also a Part III item.

**Hierarchy.** Vivado's cross-boundary optimisation dissolved `cla4_core` and `simd_adder8_core`. The netlist contains only `dff_bank`, `dff_bank__parameterized0` and the top. The adder logic was mapped into LUTs, and those LUT cells are named under `u_in_reg/...`. The Kogge-Stone gate structure therefore does not survive on the FPGA: synthesis implements the same Boolean function in LUTs. The gate-level structure matters for the CMOS (NGSPICE/MAGIC) part, not for this one.

## 6. Unresolved items (not invented)

| Item | Status |
|---|---|
| Input/output delays | `check_timing` reports `no_input_delay` on 9 inputs / `no_output_delay` on 5 outputs (cla4_reg), and 18 / 10 (simd_adder8_reg). The project gives no I/O timing budget, so none were added. The paths from ports to the flip-flops are therefore unconstrained. All register-to-register paths are constrained. |
| Pin LOC / IOSTANDARD | Not defined yet. These are needed for Part III (the board). |
| Speed grade | -1 is provisional. Please confirm it from the board or chip marking. |

## 7. Evidence files

All paths below are relative to `03_vivado/`.

**For each top (`cla4_reg/`, `simd_adder8_reg/`):**

- `logs/synth_<top>.log`
- `reports/`:
  - `utilization.rpt`, `utilization_hier.rpt`
  - `timing_summary.rpt`, `timing_setup_paths.rpt`, `timing_hold_paths.rpt`
  - `check_timing.rpt`, `clocks.rpt`, `drc.rpt`
  - `cells.txt`
- `netlist/<top>_postsynth_funcsim.v`, `netlist/<top>_synth.dcp`
- `sim/`:
  - `xvlog.log`, `xelab.log`, `xsim.log`
  - `tb_<top>_postsynth.vcd` (XSim temporary files were removed on 6 Nov; `run_step3.bat` recreates them)
- `schematic/<top>_synth_schematic.pdf` and `.svg`: exported by `scripts/run_schematics.bat` (GUI-mode `write_schematic`, because batch mode cannot export a schematic). The log is `logs/export_schematics.log`, and it has no errors.

**`screenshots/`:**

| File | What it is |
|---|---|
| `cla4_reg_utilization.png`, `simd_adder8_reg_utilization.png` | Renderings of the real `utilization.rpt` text |
| `cla4_reg_timing.png`, `simd_adder8_reg_timing.png` | Renderings of the real timing-summary and worst-path report text |
| `cla4_reg_postsynth_xsim_wave.png` | XSim VCD viewed in GTKWave, 90–250 ns. Markers show GSR release, the 5+3 vector going in, and Sum = 8 one edge later. |
| `simd_adder8_reg_postsynth_xsim_wave.png` | XSim VCD viewed in GTKWave, 240–360 ns. Shows simd_mode toggling with the outputs one edge later. |
| `*_postsynth_xsim_wave.gtkw` | GTKWave save files. Open them from `screenshots/` to reproduce the waveform views. |
| `cla4_reg_synth_schematic.png`, `simd_adder8_reg_synth_schematic.png` | Vivado's own schematic PDF, converted to PNG (rotated upright, cropped). Shows the IBUF/OBUF/BUFG cells, the input `dff_bank` (FDREs with the LUTs packed inside it) and the output `dff_bank__parameterized0`. cla4_reg: 9 + 5 FDREs and 6 LUTs. |

**Scripts and testbenches:**

- `constraints/clk_10ns.xdc`
- `scripts/synth.tcl`, `scripts/run_step3.bat`
- `scripts/export_schematics.tcl`, `scripts/run_schematics.bat`
- `tb/tb_cla4_reg_postsynth.v`, `tb/tb_simd_adder8_reg_postsynth.v`

## 8. Run history

1. **Run 1 failed.** `read_xdc` split the path at the space in "Sem 3". Fixed by passing the path as `read_xdc [list ...]`.
2. **Run 2 failed.** `report_cell_usage` is not a valid command in this Vivado version. I removed it, wrapped `report_drc` in a `catch`, and made the .bat skip XSim when no netlist exists. The backup logs from these failed runs were deleted after Step 3 was reviewed.
3. **Run 3 completed** both designs, with the results above.

## 9. Files left unchanged

No existing project file was edited, moved or deleted. This covers:

- `02_verilog` (RTL, testbenches, logs, VCDs, docs, README)
- the technology files in the project root

A checksum snapshot of the existing files was compared before and after Step 3. All new files are inside `03_vivado/`.
