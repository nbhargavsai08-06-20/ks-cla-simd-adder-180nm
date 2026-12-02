# Part III report text, rev 1 (Bhargav Sai N, 2025102032)

Dec 2, 2026. This replaces the status table and section C of `09_part3_fpga/p3v5/PART3_V5_TEST_AND_REPORT.md`, which still say SIMD8 and the photos are pending. The old file is left unchanged.

## Status (final)
| Item | Status |
|---|---|
| Q1 behavioural Verilog (CLA4 + SIMD8), directed + exhaustive sims, annotated waveforms | done [Sim]: `02_verilog/behavioral/` |
| Q1 structural Verilog, exhaustive 512 / 262,144 | done [Sim]: `02_verilog/` |
| Synthesis + implementation, 4 Vivado projects, timing met | done [Impl]: `09_part3_fpga/p3v5/README_V5.md` |
| CLA4 on the board, all modes, 7-segment + LEDs + HDMI monitor | done [Meas], Dec 2 |
| SIMD8 on the board, both SIMD modes, all stimulus modes | done [Meas], Dec 2 |
| Photos | done: 26 files in `09_part3_fpga/photos/` (`PHOTO_INDEX.md`) |

## III.1 Behavioural description and simulation (Q1)
* The behavioural CLA4 (`cla4_behav.v`) is written directly from the handout equations: p = a XOR b, g = a AND b, c(i+1) = g(i) + p(i)c(i), s = p XOR c. The behavioural SIMD8 (`simd_adder8_behav.v`) is two 4-bit additions with the lane carry gated by `~SIMD_MODE`.
* Both keep the same input and output registers as Fig. 1(i), so they can be compared clock by clock with the structural (gate-mapped Kogge-Stone) Verilog that the FPGA and transistor designs use.
* Test vectors: 10 directed vectors per design, chosen for a reason each (full carry chain, the handout worst vectors, the own Part I Q9 worst vector, maximum sums, alternating bits, carry crossing / blocked at the lane boundary in both SIMD modes). Then every input: 512 (CLA4) and 262,144 (SIMD8, both modes).
* Result [Sim]: behavioural = structural = golden A+B+Cin on every clock, 0 errors. Figures: `02_verilog/behavioral/sim/partIII_q1_cla4_behav_vs_struct.png`, `partIII_q1_simd8_behav_vs_struct.png`.

## III.2 FPGA implementation (Q2)
* Board: RealDigital Boolean, AMD Spartan-7 XC7S50-CSGA324-1, Vivado 2026.1. The DUTs are the unchanged structural modules `cla4_reg` and `simd_adder8_reg`, kept with DONT_TOUCH so synthesis cannot merge them into the test logic.
* Four Vivado projects: board-only and board + HDMI for each adder. Timing met in all four (worst WNS +4.738 ns at the 100 MHz system clock).
* The adder clock is divided from 100 MHz: 1 MHz (FAST) or about 3 Hz (SLOW), so a person can follow each addition.

## III.3 How the hardware result is observed
The handout asks for oscilloscope waveforms. This design shows the same information on the board itself, so no scope or logic analyser was used:
* **7-segment display:** operands on the left, Cout and Sum on the right. The operands are delayed to line up with their result.
* **LEDs:** Sum, Cout, the mode indicators and ERR (LD15).
* **HDMI monitor (640x480):** a rolling timing diagram drawn by the FPGA itself: CLK, A, B, CIN, (SIMD, CIN1, COUT0), SUM and COUT for 16 adder clocks. The input column and its result column two clocks later are shaded, so the 2-register latency is visible, as it would be on a scope.
* **Self-check:** an independent golden adder, delayed by the same 2-clock latency, is compared with the DUT on every adder clock. Any mismatch latches ERR. A forced wrong Sum bit in simulation sets ERR, which shows the checker can fail.

## III.4 Hardware test scenarios and results [Meas]
| Test | Design / setting | What it checks | Seen on the board | Photo |
|---|---|---|---|---|
| C0 | CLA4 manual 0+0, 4+4 | basic add | `4 4 | 0 8` | c0a, c0b |
| C1 | CLA4 manual 8+8 | MSB generate, Cout | `8 8 | 1 0` | c1 |
| C2 | CLA4 manual F+0, then F+0+1 (BTN0) | full carry chain (handout worst vector) | `F 0 | 0 F` then `F 0 | 1 0` | c2a, c2 |
| C3 | CLA4 directed loop, FAST | 16 directed vectors at 1 MHz, OK | screen OK, ERR off | c3 |
| C4 | CLA4 directed loop, SLOW | rolling timing diagram, latency | 3+3 = 06, 6+9+1 = 10 | c4 |
| S1 | SIMD8 manual FF+01, SIMD off | 8-bit carry across both CLAs | `FF 01 | 1 1 00` | s1 |
| S2 | SIMD8 same, SIMD on (BTN1) | lane carry blocked | `FF 01 | 0 1 F0` | s2 |
| S3 | SIMD8 directed loop | both modes in the loop | OK | s3 |
| S4 | SIMD8 directed, SLOW | rolling timing diagram | F+F+1 = 1F / F+F = 1E, 0F+01 = 010, OK | s4 |
| S5 | SIMD8 exhaustive (2^18 vectors in about 0.26 s) | every input, both modes | OK throughout, LD15 off | s5 |

Every 7-segment and screen value matched hand calculation, and ERR stayed off in every photo. The CLA4 exhaustive run (C5) was run but not photographed. The simulation covers all 512 inputs.

**Credit.** The board UI and screen layout follow a classmate's public repository [C1]. All the Verilog is my own.

[C1] Analytic-Areis, "simd-cla-adder", GitHub, FPGA-Implementation/vivado_projects, accessed Dec 2026.
