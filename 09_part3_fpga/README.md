# Part III: FPGA implementation (Bhargav Sai N, 2025102032)

Both registered adders from Part I/II (`cla4_reg`, `simd_adder8_reg`, unchanged Step 2 RTL in `02_verilog/rtl`) run at **100 MHz** on a RealDigital **Boolean** board (Spartan-7 `xc7s50csga324-1`). An on-chip test wrapper checks every clock against a golden adder, and the board's **HDMI** port shows a live dashboard and waveforms on any monitor (no DSO needed). Full test guide: [PART3_HARDWARE_GUIDE.md](PART3_HARDWARE_GUIDE.md).

## How to run (Windows PC)
| Double-click | Does |
|---|---|
| `RUN_PART3_BUILD.bat` | Vivado batch: synth, place, route, bitstreams for both designs + XSim testbench |
| `PROGRAM_CLA4.bat` | programs the 4-bit CLA design (Part I) |
| `PROGRAM_SIMD8.bat` | programs the SIMD 8-bit adder design (Part II) |

## Controls (both designs)
| Control | Action |
|---|---|
| sw6..sw0 then **BTN3** | load the control word: sw1-0 stimulus (00 manual, 01 directed loop, 1x exhaustive), sw3-2 rate (00 10 ns, 01 1 µs, 10 10 µs, 11 0.5 s per vector), sw5-4 logic-analyser group, sw6 fault injection |
| BTN0 | reset the self-check counters |
| Manual CLA4 | A = sw3-0, B = sw7-4, Cin = sw8 |
| Manual SIMD8 | A = sw7-0, B = sw15-8, BTN1 toggles Cin, BTN2 toggles mode (RGB1 blue = SIMD mode) |
| LEDs | LD15 / green = PASS, LD14 / red = ERR (7-seg off) |

## HDMI screen (640×480, 60 Hz)
* **Top: dashboard.** Stimulus and rate, then A, B and SUM in hex and binary, CIN, COUT (and MODE, COUT0 for SIMD8), plus the addition in decimal. In auto modes it steps through the 16 captured vectors once per second, and that column is highlighted in the waveforms. In manual mode it shows the current switches.
* **Bottom: waveforms.** 16 aligned records from an on-chip capture buffer, triggered on vector 0. CLA4 shows A, B, CIN, SUM, S3-S0, COUT. SIMD8 shows A, B, CIN, MODE, SUM, COUT0, CIN1, COUT. At rate 00 the 16 columns are 16 consecutive 10 ns clocks (at-speed).
* **Self-check line.** Completed sweeps, error count, PASS/FAIL.

Expected screens (simulated): `hdmi_sim_frames/v4_*.png`.

## Folder map
| Path | Contents |
|---|---|
| `rtl/fpga_cla4_top.v`, `rtl/fpga_simd8_top.v` | board tops: stimulus, golden checker, LEDs, PmodA, HDMI |
| `rtl/p3_common.v` | 2-FF sync, debounce, rate generator, 7-seg driver (unused in v4) |
| `rtl/p3_scope.v`, `rtl/p3_font.vh` | capture buffer + dashboard/waveform renderer, 5×7 font |
| `rtl/p3_dvi_tx.v` | TMDS 8b/10b encoders, OSERDESE2 10:1, MMCM 25/125 MHz |
| `constraints/boolean_part3.xdc` | pins from the RealDigital master XDC |
| `scripts/build.tcl`, `scripts/program.tcl` | Vivado non-project flow, programming |
| `tb/tb_part3_q1.v` + `scripts/plot_part3_q1.py` | **Q1 behavioural simulations** -> `results/3.1`, `3.2`, `3.3` |
| `tb/tb_fpga_tops.v` | 16-check testbench of the board tops (16/16 PASS) |
| `tb/tb_hdmi_frame.v`, `tb/tb_tmds.v` | renders a full HDMI frame; independent TMDS decoder check |
| `results/` | Q1 plots + CSV data |
| `build/` | current bitstreams and Vivado reports (v4); older builds in `build_v1_noHDMI/`, `build_v2_HDMI_full/` |

## Results
| | CLA4 | SIMD8 |
|---|---|---|
| Q1 behavioural sim, directed vectors | 16/16 PASS (`results/3.1`) | 16/16 PASS (`results/3.2`) |
| Registered latency | 2 clocks (`results/3.3`) | 2 clocks |
| Board-top testbench | 16/16 PASS (both designs) | |
| Vivado post-route | see guide Section 7 | |
