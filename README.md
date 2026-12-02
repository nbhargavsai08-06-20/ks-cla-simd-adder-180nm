# 4-Bit Kogge-Stone CLA & 8-Bit SIMD-Reconfigurable Adder (TSMC 180 nm & FPGA)

VLSI Design course project, Monsoon 2026, IIIT Hyderabad.
**Bhargav Sai N (2025102032)** · Instructor: Prof. Abhishek Srivastava

The project has three parts:

- **Part I:** a registered 4-bit Kogge-Stone carry look-ahead adder in TSMC 180 nm static CMOS with TSPC flip-flops. It was simulated in NGSPICE, laid out in MAGIC, extracted, and simulated again post-layout.
- **Part II:** an 8-bit SIMD-reconfigurable adder made from two 4-bit CLAs and a carry-gating cell, compared against a plain 8-bit adder.
- **Part III:** structural and behavioural Verilog for both adders, synthesised in Vivado and tested on a Spartan-7 (`xc7s50csga324-1`) board with an HDMI display.

📄 **Final report:** [`report/Bhargav Sai N, 2025102032.pdf`](report/Bhargav%20Sai%20N%2C%202025102032.pdf) (46 pages, follows the handout question order)

<p align="center">
  <img src="08_report_screens/magic_gui/07_cla4_top_gui.png" width="720" alt="Full CLA4 layout in MAGIC">
  <br><em>Full registered CLA4 layout in MAGIC (788 × 470 λ, DRC 0)</em>
</p>

## Repository Structure

| Path | Contents | Handout question |
|---|---|---|
| [`given_by_prof/`](given_by_prof/) | Unchanged course files: `Project_handout.pdf`, `TSMC_180nm.txt` (BSIM3 models), `SCN6M_DEEP.09.tech27` (MAGIC tech file) | all |
| [`report/`](report/) | Final report PDF; `source/` holds the HTML source and the diagram scripts | all |
| [`01_literature_review/`](01_literature_review/) | Literature review and the choice of architecture | I.1 |
| [`02_verilog/`](02_verilog/) | `rtl/` structural Verilog (9 modules), `tb/` testbenches, `sim/` logs, `behavioral/` behavioural CLA4 and SIMD8 with a comparison testbench | III.1 |
| [`03_vivado/`](03_vivado/) | Synthesis of both designs: reports, schematics, post-synthesis simulation | III.2 |
| [`04_spice/`](04_spice/) | Pre-layout NGSPICE: `inverter/`, `gates/` (NAND2, NOR2, AOI21, OAI21, XOR2, XNOR2), `flipflop/tspc/` (setup, hold, t<sub>CQ</sub>), `cla4/` (full circuit), `simd8/` (Part II) | I.2–I.4, I.6, II |
| [`05_magic/`](05_magic/) | MAGIC layouts and post-layout NGSPICE: `cells/` (every standard cell), `step5i_blocks/` (P/G, carry, sum), `step5g_cla4/` (full CLA4 + undervolting report), `step5h_simd8/` (Part II layouts, carry-gating cell, penalty analysis), `docs/` | I.5, I.7–I.11, II.1–II.4 |
| [`06_rca_baseline/`](06_rca_baseline/) | Ripple-carry adder baseline used to justify Kogge-Stone | I.1 |
| [`07_report_figs/`](07_report_figs/) | Gate-level diagram of the CLA4 | I.1, I.2 |
| [`08_report_screens/`](08_report_screens/) | Figures taken straight from the tools: MAGIC GUI screenshots, ngspice plots, GTKWave views | figures |
| [`09_part3_fpga/`](09_part3_fpga/) | FPGA implementation (v5): `p3v5/` RTL, constraints, scripts, testbenches; `build_v5/` bitstreams and Vivado reports; `photos/` board and HDMI results | III.2 |
| [`10_stick_diagrams/`](10_stick_diagrams/) | Stick diagrams of every cell (INV, NAND2, NOR2, AOI21, OAI21, XOR2, XNOR2, TSPC11, carry gate) | I.5, II.2 |
| [`docs/`](docs/) | Consolidated results table (Parts I and II) | |
| [`tools/`](tools/) | Scripts used to capture the MAGIC window screenshots and ngspice plot images | |

## Circuit & Architecture Highlights

- **4-bit CLA (`cla4_core`, `cla4_reg`):** radix-2 Kogge-Stone prefix tree with C<sub>in</sub> as prefix element 0, so the tree has five elements. Built from static CMOS NAND2 / NOR2 / AOI21 / OAI21 cells. The XOR2 / XNOR2 cells are 10-transistor compound gates (AOI21 / OAI21 fed by NOR2 / NAND2). The bit-0 g̅ NAND is shared between the generate and the XOR.
- **Flip-flop:** 11-transistor true single-phase clock (TSPC) DFF, the 9T Yuan-Svensson stage plus an output inverter. All inputs, including C<sub>in</sub>, are registered (14 DFFs for the CLA4).
- **8-bit SIMD adder (`simd_adder8_core`, `simd_adder8_reg`):** two CLA4s joined by a 6-transistor carry-gating cell (NAND2 + INV, dual-rail carry). Mode 0 is one 8-bit adder; mode 1 is two independent 4-bit adders. It is compared with a directly wired baseline (`baseline_adder8_core`).
- **Speed-up over ripple carry:** the Kogge-Stone t<sub>pd</sub> is 13.5 % lower than a 4-bit RCA, and the clock rises from 1.408 to 1.515 GHz (+7.6 %) (see [`06_rca_baseline/`](06_rca_baseline/)).
- **FPGA:** the 4-bit and 8-bit designs run on the Boolean board with switches, LEDs and seven-segment displays. They are also shown on an HDMI monitor, with all four modes tested on hardware.

<p align="center">
  <img src="07_report_figs/gate_level/cla4_gate_level.png" width="720" alt="CLA4 gate-level diagram">
  <br><em>Gate-level diagram of the 4-bit Kogge-Stone CLA</em>
</p>

## Results (TSMC 180 nm, VDD 1.8 V, TT, 27 °C)

### Part I: registered 4-bit CLA

| Quantity | Schematic | Post-layout |
|---|---|---|
| Worst t<sub>pd,max</sub> (own critical vector) | 490.0 ps | **666.6 ps** |
| t<sub>pd</sub>, handout vector (C<sub>0</sub> → S<sub>3</sub>) | 422.6 ps | 595.3 ps |
| f<sub>max</sub>, formula 1/(t<sub>pd</sub> + t<sub>setup</sub> + t<sub>hold</sub>) | 1.792 GHz | 1.304 GHz |
| **f<sub>max</sub>, simulated (all 512 input vectors correct)** | 1.515 GHz | **1.099 GHz** |
| Power @ 250 MHz | 347.5 µW | 525.7 µW |
| Power @ f<sub>max</sub> | 2132.5 µW | 2331.1 µW |
| PDP @ f<sub>max</sub> | 1.045 pJ | 1.554 pJ |
| TSPC setup / hold / t<sub>CQ</sub> (worst edge) | 46 / 22 / 106.0 ps | 67 / 33 / 153.2 ps |
| Transistors / layout area | 300 | 310 / **2999.9 µm²** |

**Undervolting (post-layout):** the design works down to 0.65 V at 49.5 MHz. At 0.9 V the power at 250 MHz falls by 77 %. The best EDP is at 1.2 V. See [`05_magic/step5g_cla4/undervolt_report/`](05_magic/step5g_cla4/undervolt_report/).

### Part II: SIMD-reconfigurable 8-bit adder (post-layout)

| Metric | Baseline 8-bit | SIMD mode 0 | SIMD mode 1 | SIMD penalty |
|---|---|---|---|---|
| Worst t<sub>pd</sub> | 1377.95 ps | 1272.17 ps | 739.70 ps | |
| t<sub>pd</sub>, handout vector | 940.79 ps | 843.98 ps | n/a | **−10.3 %** |
| f<sub>max</sub> (512 vectors) | 649.4 MHz | 694.4 MHz | 1087.0 MHz | |
| Power at the same clock (1540 ps) | 2670.5 µW | 2782.5 µW | 1792.5 µW | **+4.19 %** |
| Transistors / area | 609 / 6243.5 µm² | 626 / 6243.5 µm² | | +2.8 % T, +0 % area |

The delay penalty is negative because the gating NAND2 isolates the lower CLA's carry-out from the upper CLA's carry-in load.

### Part III: Verilog and FPGA

- Behavioural and structural models both equal `A + B + Cin` on all 512 (CLA4) and 262,144 (SIMD8) input combinations, checked with Icarus Verilog.
- Vivado synthesis meets timing. Both designs were tested on the board in all modes (photos in [`09_part3_fpga/photos/`](09_part3_fpga/photos/)).

## Layouts

Every layout passes MAGIC DRC with 0 errors. The standard cells share a fixed 94 λ height with common supply rails (λ = 0.09 µm).

| Layout | Size (λ) | Area (µm²) |
|---|---|---|
| INV | 24 × 94 | 18.27 |
| NAND2 / NOR2 | 32 × 94 | 24.36 |
| AOI21 / OAI21 | 42 × 94 | 31.98 |
| TSPC11 DFF | 90 × 94 | 68.53 |
| Carry-gating cell | 56 × 94 | 42.64 |
| P/G block | | 458.4 |
| Carry block | | 960.9 |
| Sum block | | 664.3 |
| **CLA4 (registered)** | 788 × 470 | **2999.9** |
| SIMD8 / baseline 8-bit | | 6243.5 |

## Running the Simulations

**NGSPICE** (ngspice-42/45): run each testbench from its own folder. The netlists `.include` the models via a relative path to `given_by_prof/TSMC_180nm.txt`.

```bash
cd 04_spice/cla4 && ngspice -b <testbench>.sp
```

**MAGIC** (8.3): open a layout from its cell's `magic/` folder with the course tech file.

```bash
magic -T <relative path>/given_by_prof/SCN6M_DEEP.09.tech27 <cell>.mag
```

**Verilog** (Icarus Verilog 12): see [`02_verilog/README.md`](02_verilog/README.md) and [`02_verilog/behavioral/`](02_verilog/behavioral/).

**FPGA** (Vivado, Windows): run `09_part3_fpga/BUILD_V5_PROJECTS.bat`; details are in [`09_part3_fpga/p3v5/README_V5.md`](09_part3_fpga/p3v5/README_V5.md).

## Notes

- Full NGSPICE waveform dumps (`*.raw`, several GB) and Vivado project/build folders are not included. They are regenerated by the testbenches and build scripts. Each simulation's `.log` keeps its measured numbers.
- Some helper scripts still hold the absolute path of the original working folder (`/mnt/c/Sem 3/vlsi_pro`). Change it to your clone's location.
- `09_part3_fpga/README.md` and `PART3_HARDWARE_GUIDE.md` describe an earlier FPGA flow. The current flow is in `p3v5/`.

## References

The main textbook is N. Weste and D. Harris, *CMOS VLSI Design*, 4th ed. The full reference list is in the final report.
