# Part III v5: four Vivado projects (Bhargav Sai N, 2025102032)

v5 is the current Part III design. It has the same DUTs as before (`cla4_reg` and `simd_adder8_reg`, unchanged Step 2 RTL), split into four Vivado projects. The control scheme and the screen layout follow the public classmate repository [C1]. All the Verilog is my own.

| Project (`vivado_projects\`) | DUT | Output |
|---|---|---|
| `fpga_cla4_top` | 4-bit KS CLA (Part I) | LEDs + 7-seg + PmodA |
| `fpga_cla4_hdmi_top` | 4-bit KS CLA (Part I) | LEDs + 7-seg + PmodA + **HDMI monitor** |
| `fpga_simd_top` | SIMD 8-bit adder (Part II) | LEDs + 7-seg + PmodA |
| `fpga_simd_hdmi_top` | SIMD 8-bit adder (Part II) | LEDs + 7-seg + PmodA + **HDMI monitor** |

## Run
1. Double-click `BUILD_V5_PROJECTS.bat`. It creates the four `.xpr` projects with `p3v5/scripts/create_projects.tcl`, runs synth, impl and bitstream for each, and copies each `.bit` plus its reports to `build_v5\`. You can open any `.xpr` in the Vivado GUI afterwards.
2. Plug in the board (and the HDMI cable to a monitor for the `_hdmi` versions).
3. Double-click `PROGRAM_V5_<PROJECT>.bat`.

## Controls (all four)
| Button / switch | Action |
|---|---|
| BTN3 | mode: 0 manual -> 1 directed (16-vector loop) -> 2 exhaustive -> 0 |
| BTN2 | FAST (adder clock 1 MHz, still picture) / SLOW (about 3 Hz, rolling picture) |
| BTN1 | SIMD8 only: toggles `simd_mode` in manual mode |
| BTN0 | Cin in manual mode (hold) |
| CLA4 manual | A = sw3-0, B = sw7-4 |
| SIMD8 manual | A = sw7-0, B = sw15-8 |

## Board outputs
* **7-seg** (the physical left display is the board's D0, confirmed on the board Dec 2). CLA4: left = `A B`, right = `Cout Sum`. SIMD8: left = `A B` (2 hex digits each), right = `Cout cout0 Sum`. The inputs shown are the ones that produced the displayed result: they are delayed 2 adder clocks to match the registered DUT.
* **LEDs.**
  * CLA4: LD3-0 Sum, LD4 Cout, LD9 Cin, LD12 DIR, LD13 EXH, LD14 SLOW, LD15 ERR.
  * SIMD8: LD7-0 Sum, LD8 cout0, LD9 Cout, LD10 SIMD, LD11 Cin, LD12 DIR, LD13 EXH, LD14 SLOW, LD15 ERR.
* **ERR** is sticky and is cleared by a mode change. A golden adder (`A+B+Cin`, written independently of the DUT) is compared with the DUT on every adder clock in every mode, after a 3-clock warm-up.
* **PmodA (logic analyser).**
  * CLA4: JA1 sync, JA2-4 / JA7-10 = Sum, Cout, Cin, clk_adder.
  * SIMD8: sync, Sum3, Sum4, Sum7, cout0, Cout, simd, clk_adder.

## Monitor (640x480, 60 Hz), `_hdmi` versions only
* Name / title lines, with **OK** (green) or **ERR** (red) at the top right.
* Timing diagram: one 32 px column per adder clock, 16 columns, newest on the right.
  * CLA4 rows: CLK, A, B, CIN, SUM, COUT.
  * SIMD8 rows: CLK, A, B, CIN, SIMD, CIN1, SUM, COUT0, COUT.
* The inputs of one addition are shaded, and so is its result 2 clocks later, which shows the 2-register latency.
* Bottom of the screen:
  * CLA4: the latest addition as a large equation, plus the same in decimal.
  * SIMD8, SIMD mode: FIRST HALF and SECOND HALF lanes.
  * SIMD8, normal mode: one 8-bit equation.
* FAST mode: the window is locked to vector 0 of the directed loop, so the picture stands still. SLOW mode: the picture rolls.
* Simulated frames: `hdmi_sim_frames/v5_*.png`.

## Files
| Path | Contents |
|---|---|
| `p3v5/rtl/p5_ctrl.v` | buttons (sync + debounce), mode/slow/toggle, adder clock divider (toggle FF + BUFG) |
| `p3v5/rtl/p5_cla4_sys.v`, `p5_simd8_sys.v` | stimulus (manual / Table D1 or D2 ROM / counter), DUT, golden checker, 7-seg, LEDs, PmodA, scope record |
| `p3v5/rtl/p5_roll_scope.v` | capture ring (32 records) + rolling-scope renderer |
| `p3v5/tops/*.v` | the four project tops |
| `p3v5/constraints/boolean_v5_board.xdc`, `boolean_v5_hdmi.xdc` | pins (RealDigital master XDC), `clk_adder` generated clock, clock groups |
| `p3v5/tb/tb_v5_tops.v` | functional checks + HDMI frame dump (iverilog) |
| reused | `rtl/p3_common.v` (sync, debounce, 7-seg), `rtl/p3_dvi_tx.v` (TMDS/OSERDES/MMCM), `rtl/p3_font.vh` |

## Simulation results [Sim] (iverilog 12, `tb_v5_tops.v`)
| Check | CLA4 | SIMD8 |
|---|---|---|
| Exhaustive mode, full sweep | 512/512, ERR = 0 | 262,144/262,144, ERR = 0 |
| Directed loop | ERR = 0 | ERR = 0 |
| Manual | F+9+1 = 0x19 (LEDs Sum 9, Cout 1) | SIMD: 0F+0F+1 -> lanes 1F, 00; non-SIMD: FF+01 = 0x100 |
| Injected wrong Sum bit | ERR = 1, screen shows ERR | ERR = 1 |
| Mode cycling (3 x BTN3) | back to manual | |

## Vivado 2026.1 results [Impl] (xc7s50csga324-1, post-route, reports in `build_v5\<project>\`)
| Project | WNS (ns) | WHS (ns) | LUTs | FFs | Power (W) | DUT reg->reg data path |
|---|---|---|---|---|---|---|
| fpga_cla4_top | +5.539 | +0.122 | 102 | 226 | 0.078 | |
| fpga_cla4_hdmi_top | +5.011 | +0.120 | 787 | 423 | 0.320 | 2.904 ns |
| fpga_simd_top | +5.210 | +0.122 | 140 | 320 | 0.078 | |
| fpga_simd_hdmi_top | +4.738 | +0.107 | 1119 | 537 | 0.321 | 4.933 ns |

These are the build of Dec 2, 03:45 IST, with the 7-seg halves swapped after the board test. The FPGA data path is LUTs and routing, not the 180 nm transistor design, so it is not comparable with the SPICE tpd.

Clocks: `sys_clk` 100 MHz, and `clk_adder` (generated, /100 = 1 MHz in FAST mode). The worst slack is on the 100 MHz system or pixel logic. The adder domain has about 996 ns of slack at 1 MHz.

## Reference
[C1] Analytic-Areis, "simd-cla-adder", GitHub, FPGA-Implementation/vivado_projects (board UI and HDMI rolling-scope layout), accessed Dec 2026.
