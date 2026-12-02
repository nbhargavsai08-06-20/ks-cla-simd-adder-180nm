# Step 3: Vivado synthesis plan and waveform evidence
Bhargav Sai N, 2025102032 · Step 3 (Part III groundwork + mid-evaluation "post-synthesis analysis")

Status: **plan only. Nothing has been synthesised and no post-synthesis result exists yet.** Waiting for your review and the approvals in section 6.

---

## 1. Vivado installation findings

How I checked: my shell on your PC is a Linux VM, so it **cannot run Windows programs**. I could only look at folders and files. Findings:

| Item | Finding | Evidence |
|---|---|---|
| Install location | `C:\AMDDesignTools\2026.1\` (contains `Vivado`, `Vitis`, `data`, …) | folder listing |
| Version | **Vivado v2026.1 (64-bit)** | install folder name; header of `C:\Users\nbhar\project_2\project_2.xpr` ("Product Version: Vivado v2026.1 (64-bit)"); `runme.log` of its synth and impl runs |
| `vivado` command | present: `Vivado\bin\vivado.bat` (and `vivado`) | file listing of `Vivado\bin` |
| Simulator | present: `xsim.bat`, `xvlog.bat`, `xelab.bat`, `xvhdl.bat` in `Vivado\bin` | file listing |
| Spartan-7 device support | installed: `data\parts\xilinx\spartan7\...\xc7s50\` with package folders `csga324`, `fgga484`, `ftgb196` | folder listing |
| Working flow on this PC | `project_2` (switch_led / binary_counter) went through synthesis **and** implementation, and produced `switch_led.bit` | `project_2.runs\impl_1\switch_led.bit` exists |

**Not verified yet:** that the binaries actually start, and that `bin` is on your PATH. Please run this once in a Windows terminal and tell me the output:
```
C:\AMDDesignTools\2026.1\Vivado\bin\vivado.bat -version
C:\AMDDesignTools\2026.1\Vivado\bin\xsim.bat -version
```

**Verilog compatibility.** All RTL is plain Verilog-2001/2005: `` `timescale ``, `` `default_nettype none/wire ``, `wire`/`assign`, one `always @(posedge clk)` (in `dff_bank`), named parameter and port connections. There is no `initial`, `$display`, delay (`#`) or SystemVerilog in any `rtl/` file. All of this is standard synthesizable Verilog that Vivado reads. Checked here: both tops elaborate on their own with Icarus (`iverilog -g2005 -Wall -s cla4_reg …` and `-s simd_adder8_reg …`, exit 0, no warnings, no testbench files). **Vivado acceptance itself is only confirmed when Vivado elaborates the sources (first action of the synthesis step).**

## 2. FPGA device identification

| Item | Value | Source | Status |
|---|---|---|---|
| Board | RealDigital Boolean board | `context.txt` | given |
| Device | XC7S50, package CSGA324 | `context.txt` ("The FPGA part number is XC7S50-CSGA324") | given |
| Speed grade | **-1** | `project_2.xpr`: `<Option Name="Part" Val="xc7s50csga324-1"/>`; same part string in 5 project files | found, **needs your confirmation** |
| Vivado part string | **`xc7s50csga324-1`** | `project_2.xpr` | proposed |
| Board clock | 100 MHz on pin **F14**, LVCMOS33 | `project_2\…\switch_led.xdc`: `PACKAGE_PIN F14 … clk`, `create_clock -period 10.00`; `context.txt` ("100 MHz onboard clock") | found (only needed for Part III implementation) |

Not found anywhere in the project: the temperature grade letter (C/I) printed on the chip, and a Boolean board file (no board files are installed under `data\boards`, and `project_2` has an empty BoardPart). Neither is needed for synthesis: Vivado's part string `xc7s50csga324-1` is what selects the device. `project_1` uses `xc7vx485tffg1157-1` (a Virtex-7 default) and is ignored.

**Why I trust -1:** `project_2` was built for this board and you said the LED/switch designs worked on it. If you can, confirm by reading the chip marking (e.g. "XC7S50 … CSGA324 … 1C") or the Boolean board reference manual.

## 3. Source hierarchy of the two synthesis targets

All files in `02_verilog/rtl/`, none modified. **No testbench file is part of either hierarchy.**

### 3.1 `cla4_reg` (Part I): 6 source files

```
cla4_reg                         rtl/cla4_reg.v
├── u_in_reg  : dff_bank #(.WIDTH(9))    rtl/dff_bank.v
├── u_core    : cla4_core                rtl/cla4_core.v
│   ├── u_pg  : pg_block4                rtl/pg_block4.v
│   ├── u_pfx : prefix_ks4               rtl/prefix_ks4.v
│   └── u_sum : sum_block4               rtl/sum_block4.v
└── u_out_reg : dff_bank #(.WIDTH(5))    rtl/dff_bank.v
```
Top-level ports: `clk` (in), `A[3:0]` (in), `B[3:0]` (in), `Cin` (in), `Sum[3:0]` (out), `Cout` (out): 10 inputs + 5 outputs = 15 I/O.
Packing: input `{Cin, B, A}` (9 bits), output `{Cout, Sum}` (5 bits). Flip-flops by construction: 9 + 5 = **14**.

### 3.2 `simd_adder8_reg` (Part II): 8 source files

```
simd_adder8_reg                  rtl/simd_adder8_reg.v
├── u_in_reg  : dff_bank #(.WIDTH(18))   rtl/dff_bank.v
├── u_core    : simd_adder8_core         rtl/simd_adder8_core.v
│   ├── u_cla0 : cla4_core               rtl/cla4_core.v
│   │   ├── u_pg / u_pfx / u_sum         rtl/pg_block4.v, prefix_ks4.v, sum_block4.v
│   ├── u_gate : carry_gate              rtl/carry_gate.v
│   └── u_cla1 : cla4_core               (same files)
└── u_out_reg : dff_bank #(.WIDTH(10))   rtl/dff_bank.v
```
Top-level ports: `clk`, `A[7:0]`, `B[7:0]`, `Cin`, `simd_mode` (in), `Sum[7:0]`, `Cout`, `cout0` (out): 19 inputs + 10 outputs = 29 I/O.
Packing: input `{simd_mode, Cin, B, A}` (18), output `{Cout, cout0, Sum}` (10). Flip-flops by construction: 18 + 10 = **28**.

Parameters: `dff_bank` has one parameter, `WIDTH`, set to 9 / 5 / 18 / 10 as above. No other module has parameters.

Not synthesised in this step: `baseline_adder8_core` (its comparison against the SIMD core is a transistor-level Part II.4 task) and the testbenches.

## 4. Proposed synthesis procedure

Proposed folder for all Vivado work (new, at the project root, keeps FPGA results apart from Verilog, SPICE and Magic): `C:\Sem 3\vlsi_pro\03_vivado\` with `cla4_reg\` and `simd_adder8_reg\` inside (this plan and the GTKWave screenshots already live in `03_vivado\`), each holding the Vivado project, `reports\`, `netlist\` and `screenshots\`. The RTL is **added by reference from `02_verilog\rtl\`** (Vivado's "copy sources into project" option **off**), so there is only one copy of each source.

Same steps for each top:

1. **Create project.** RTL project, part `xc7s50csga324-1`, no board file. Add the 6 (or 8) RTL files from section 3, file type Verilog. Do not add any `tb/` file as a design source.
2. **Set top.** `cla4_reg` (or `simd_adder8_reg`). Check the Sources hierarchy view matches section 3.
3. **Constraint file** (new `.xdc` in the project folder, timing only, no pins):
   ```
   create_clock -name clk -period 10.000 [get_ports clk]
   ```
4. **RTL elaboration.** Open Elaborated Design, capture the RTL schematic (shows our hierarchy: `u_in_reg`, `u_core`, `u_out_reg`). Note any warnings in the Messages tab.
5. **Synthesis.** Default strategy ("Vivado Synthesis Defaults", `-flatten_hierarchy rebuilt`). Record every warning; none is ignored without being explained.
6. **Utilization** (`report_utilization`): Slice LUTs, Slice Registers (FFs), Bonded IOB, BUFG, F7/F8 muxes, CARRY4, DSP, BRAM. Expected by construction: **14 / 28** registers. LUT counts are **not predicted**: they come from the report. Also save `report_utilization -hierarchical` to see LUTs per sub-block.
7. **Timing** (`report_timing_summary` and `report_timing -max_paths 10`): WNS, TNS, WHS, the critical path's start/end points, logic levels and delay split (logic vs net). From WNS the minimum period follows as T_min = 10 ns − WNS (an **estimate**: post-synthesis net delays are Vivado's estimates; post-implementation numbers are more accurate and come in Part III).
8. **Synthesized schematic.** Open Synthesized Design → Schematic; capture the whole design and the critical path (`Highlight` of the worst path).
9. **Export netlist.**
   ```
   write_verilog -mode funcsim -force netlist/<top>_postsynth_funcsim.v
   write_checkpoint -force netlist/<top>_synth.dcp
   ```
10. **Post-synthesis functional simulation** in xsim (section 4.1). Only after it actually passes will I write "post-synthesis netlist functionally matches RTL".

Reports to save (text, in `reports\`): `utilization.rpt`, `utilization_hier.rpt`, `timing_summary.rpt`, `timing_paths.rpt`, `synth_messages` (warnings). Screenshots (you capture): elaborated schematic, synthesized schematic, critical path highlighted, utilization table, timing summary, post-synth waveform.

### 4.1 Rerunning the testbenches on the netlist: a problem to decide on

The existing `tb_cla4_reg.v` and `tb_simd_adder8_reg.v` **cannot be reused unchanged** against a Vivado post-synthesis netlist, for two reasons that are properties of the FPGA, not bugs:
1. **Global Set/Reset (GSR).** Xilinx netlist simulation includes `glbl.v`, which holds every flip-flop at its initial value for the first 100 ns. Our testbenches clock from t = 5 ns, so edges 1–10 would be ignored and the early latency checks would fail.
2. **Initial value 0, not X.** FPGA flip-flops power up to INIT = 0. Our testbenches deliberately check that the outputs are X after edge 1 (no reset in our design; that is correct for the TSPC/ASIC view), so that check fails on the FPGA netlist.

Proposal: two **new** testbench files, `03_vivado/tb/tb_cla4_reg_postsynth.v` and `03_vivado/tb/tb_simd_adder8_reg_postsynth.v`. They keep the same independent arithmetic reference, the same falling-edge driving, the same latency/not-early checks and the same exhaustive streams (512 and 262,144 vectors), but start after GSR is released (> 100 ns) and replace the "X after edge 1" check with "outputs equal INIT (0) before the first valid result". Run with xsim (it has the `unisims` library and `glbl.v` built in). The existing testbenches stay untouched.

### 4.2 What these numbers are and are not

FPGA results (LUTs, flip-flops, IOBs, FPGA path delay) describe how the design maps onto the XC7S50's 6-input LUTs and slice flip-flops. **They are not transistor counts, not ASIC standard-cell area, and not the 180 nm CMOS delay.** Vivado will re-map our Kogge-Stone gates into LUTs, so the FPGA critical path does not follow our gate-level structure. These results go in the report's Part III / FPGA section only, never in the NGSPICE or Magic tables.

## 5. GTKWave screenshot inventory

Captured from the **existing, unchanged** VCD files (their checksums match the copies on your PC; no simulation was rerun). Tool: GTKWave Analyzer v3.3.116, run on my side (Linux), window 1600 × 900. Each PNG has a `.gtkw` save file beside it with the same signals, groups, formats, zoom and markers.

All in `C:\Sem 3\vlsi_pro\03_vivado\gtkwave_screenshots\` (the VCDs themselves stay in `02_verilog\sim\`):

| File | VCD | Window | What it shows |
|---|---|---|---|
| `01_cla4_reg_latency.png` / `.gtkw` | `tb_cla4_reg.vcd` | 0–100 ns | groups: clock, inputs, input register (9 DFF), core, output register (5 DFF); decimal values. Edge 1: outputs X. Marker **e3** (25 ns): 5 + 3 captured into `A_r/B_r`, `core_Sum` becomes 8 immediately. Marker **e4** (35 ns): `Sum` = 8 appears one edge later. Also visible: 15 + 1 → Sum 0, Cout 1 |
| `02_simd_core_modes.png` / `.gtkw` | `tb_simd_adder8_core.vcd` | 0–100 ns | mode/inputs, lane boundary (`cout0`, `cin1`), outputs (hex). Marker **8-bit: pass** (5 ns): 0F + 01, mode 0, cout0 = 1, cin1 = 1, Sum = 10. Marker **dual: block** (65 ns): same operands, mode 1, cout0 = 1 but cin1 = 0, Sum = 00. Marker **dual: 2 carries** (75 ns): FF + 11, mode 1, both Cout and cout0 = 1, Sum = 00 |
| `03_simd_reg_pipeline.png` / `.gtkw` | `tb_simd_adder8_reg.vcd` | 140–260 ns (edges 14–26) | clock + edge count, inputs, input register (18 DFF, incl. `mode_r`), core, output register (10 DFF). Shows `simd_mode` changing at falling edges, `mode_r` changing at the next rising edge together with `A_r/B_r`, and the outputs one edge after that. Markers: **e19 in m0** (0F + 01 mode 0 captured), **e20 out 10** (its result Sum = 10; mode-1 vector captured), **e21 out 00** (mode-1 result Sum = 00). Edges 20–26 are the back-to-back mode-toggle phase |
| `04_carry_gate_truth_table.png` / `.gtkw` | `tb_carry_gate.vcd` | 0–20 ns | `simd_mode`, `cout0`, `cin1`, `exp_cin1`; markers on the 4 rows 00, 01 pass, 10, 11 block. `cin1` is 1 only for row 01. `exp_cin1` updates 1 ns after each input change because the testbench sets it after its `#1` settle time; it is the reference, not the DUT |

To reopen one on Windows (from `03_vivado\gtkwave_screenshots\`):
```
gtkwave ..\..\02_verilog\sim\tb_simd_adder8_reg.vcd 03_simd_reg_pipeline.gtkw
```
The saved views were made with GTKWave 3.3.116; if your Windows GTKWave is a different version, the signal list and formats load the same way, but the zoom may need one "Zoom Fit" or a manual From/To entry (values in the table above).

Still to capture manually (optional): GTKWave screenshots on your own Windows machine, if the mid-eval wants them from your environment; and later the Vivado screenshots listed in section 4.

## 6. Decisions needed from you before synthesis

| # | Decision | My proposal |
|---|---|---|
| D1 | FPGA part | `xc7s50csga324-1` (from your `project_2`); please confirm the speed grade |
| D2 | Clock constraint | `create_clock -period 10.000` on `clk` (100 MHz, the board oscillator). Only register-to-register paths are timed; input/output paths are left unconstrained in this step (they depend on the Part III board wrapper). If time allows, also try tighter periods to find where WNS becomes negative |
| D3 | Synthesis settings | Vivado defaults, full top-level (with I/O buffers, so Bonded IOB is reported), no pin constraints yet |
| D4 | Folder | new `C:\Sem 3\vlsi_pro\03_vivado\` as in section 4; RTL added by reference, not copied |
| D5 | Post-synthesis testbenches | two new files `03_vivado/tb/tb_cla4_reg_postsynth.v`, `03_vivado/tb/tb_simd_adder8_reg_postsynth.v` (section 4.1), run in xsim |
| D6 | Who runs Vivado | I cannot run Windows Vivado from my Linux shell. Either (a) you run it in the GUI following section 4 while I prepare the `.xdc`, Tcl commands and testbenches (good for viva understanding), or (b) I run it in batch mode on your PC through a remote session, which needs your approval prompt |

## 7. Remaining actions before synthesis can begin

1. You: run the two `-version` commands in section 1 and send the output.
2. You: confirm D1 (speed grade -1).
3. You: decide D2–D6.
4. Me (after approval): create the `03_vivado\` folders, the timing-only `.xdc`, a Tcl script with the exact commands of section 4, and the two post-synthesis testbenches; then synthesis, reports and post-synthesis simulation.

Later, not part of this step (noted so it isn't forgotten): for Part III hardware tests, `simd_adder8_reg` needs 19 inputs, but the board has 16 switches (`context.txt`). That needs a board wrapper (for example on-chip test vectors or buttons), to be designed in Part III.

## 8. Files created in this step

- `03_vivado/step3_vivado_plan.md` (this file)
- `03_vivado/gtkwave_screenshots/` (new folder) with `01_cla4_reg_latency.png/.gtkw`, `02_simd_core_modes.png/.gtkw`, `03_simd_reg_pipeline.png/.gtkw`, `04_carry_gate_truth_table.png/.gtkw`

No existing file was changed; no VCD was modified or regenerated; README not changed.
