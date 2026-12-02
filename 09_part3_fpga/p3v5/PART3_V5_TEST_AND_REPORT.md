# Part III v5: hardware test checklist and report text (Bhargav Sai N, 2025102032)

## A. Status (Dec 2, 04:00 IST)
| Item | Status |
|---|---|
| 4 Vivado projects built, timing met (README_V5.md) | done [Impl] |
| Exhaustive sim, CLA4 512 / SIMD8 262,144 vectors, ERR = 0 | done [Sim] |
| CLA4 HDMI on board, all 4 modes OK, monitor + 7-seg + LEDs | done [Meas], Bhargav, Dec 2 03:40 |
| 7-seg halves swapped so left = A B, right = Cout Sum | rebuilt + reprogrammed; Bhargav to confirm 8+8 shows `8 8` left, `1 0` right |
| SIMD8 HDMI on board | **to do**: `PROGRAM_V5_SIMD_HDMI_TOP.bat` |
| Photos for the report | **to do**, save in `09_part3_fpga\photos\` |
| Logic analyser (optional, TA: after endsems) | not started |

## B. Next session (about 15 min)
Plug in the micro-USB (PROG/UART port, power ON) and the HDMI cable to the monitor.

**CLA4** (`PROGRAM_V5_CLA4_HDMI_TOP.bat`)
| # | Do | Expect | Photo |
|---|---|---|---|
| C1 | manual: sw3-0 = 8, sw7-4 = 8 | 7-seg `8 8 | 1 0`, LD4 Cout on, LD3-0 = 0000; screen `8 + 8 + 0 = 10`, decimal 16 | c1_manual_8p8.jpg |
| C2 | manual: A = F, B = 0, hold BTN0 | `F 0 | 1 0`: carry ripples through all 4 bits (worst case) | c2_manual_F01.jpg |
| C3 | BTN3 once (directed) | still picture of the 16 vectors, OK green, LD12 on | c3_directed_still.jpg |
| C4 | BTN2 (slow) | rolling picture, 7-seg changes about 3x per second, LD14 on | c4_directed_rolling.jpg |
| C5 | BTN2, then BTN3 (exhaustive) | OK stays green, LD13 on, LD15 off | c5_exhaustive.jpg |

**SIMD8** (`PROGRAM_V5_SIMD_HDMI_TOP.bat`)
| # | Do | Expect | Photo |
|---|---|---|---|
| S1 | manual: A = sw7-0 = FF, B = sw15-8 = 01, SIMD off | `FF 01 | 1 1 00`: 8-bit sum 0x100, Cout 1 | s1_manual_8bit.jpg |
| S2 | same switches, press BTN1 (SIMD on, LD10) | lanes: low F+1 = 10 (cout0 1), high F+0 = F (Cout 0); 7-seg `FF 01 | 0 1 F0`; screen FIRST/SECOND HALF | s2_manual_simd.jpg |
| S3 | BTN3 (directed) | still picture, both modes in the loop, OK | s3_directed_still.jpg |
| S4 | BTN2 (slow) | rolling picture | s4_rolling.jpg |
| S5 | BTN2, BTN3 (exhaustive, all 2^18 vectors in about 0.26 s at 1 MHz) | OK stays green, LD15 off | s5_exhaustive.jpg |

## C. Report text (Part III), draft
**III.1 Implementation.**
* Both registered adders run on a RealDigital Boolean board (AMD Spartan-7 XC7S50-CSGA324-1, Vivado 2026.1): the 4-bit Kogge-Stone CLA (`cla4_reg`, Part I) and the SIMD 8-bit adder (`simd_adder8_reg`, Part II).
* The DUT RTL is the unchanged Step 2 Verilog, kept intact with DONT_TOUCH.
* There are four Vivado projects: board-only and board + HDMI for each adder.
* The DUT is clocked by a divided adder clock: 1 MHz in FAST mode, about 3 Hz in SLOW mode, so a human can follow every addition.

**III.2 Test method.**
* Three stimulus modes, selected with BTN3:
  * manual (switches, BTN0 = Cin, BTN1 = SIMD mode);
  * a directed loop of 16 vectors (Tables D1/D2: carry chains, all-ones, alternating patterns, both SIMD modes);
  * an exhaustive counter over every input (512 for CLA4, 2^18 for SIMD8).
* An independent golden adder (`A+B+Cin`, or two 4-bit lanes in SIMD mode) is delayed by the DUT's 2-register latency. It is compared with the DUT on every adder clock, and any mismatch latches ERR (LD15, and red ERR on screen).
* A deliberately forced wrong Sum bit in simulation sets ERR. This shows the checker can fail.

**III.3 Outputs.**
* The 7-segment display shows the operands (left) and Cout/Sum (right). The operands are delayed to line up with the result.
* The HDMI port drives a 640x480 rolling-scope screen. It draws CLK, A, B, CIN, (SIMD, CIN1, COUT0), SUM and COUT for 16 adder clocks, and shades the input column and its result column 2 clocks later. This shows the 2-flip-flop latency directly, without an oscilloscope.

**III.4 Results.**
* [Sim] Exhaustive, 0 errors (512 and 262,144 vectors).
* [Impl] Timing met on all four projects. Worst WNS is +4.738 ns at 100 MHz system clock. DUT register-to-register path: 2.904 ns (CLA4), 4.933 ns (SIMD8).
* [Meas] On the board: CLA4 correct in all four modes; SIMD8 pending (photos C1-C5, S1-S5).

**Credit.** The board UI and the screen layout follow a classmate's public repository [C1]. All the Verilog is my own.

[C1] Analytic-Areis, "simd-cla-adder", GitHub, FPGA-Implementation/vivado_projects, accessed Dec 2026.
