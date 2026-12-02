# Part III: FPGA implementation and hardware test guide

Bhargav Sai N, 2025102032. Board: RealDigital **Boolean** (AMD Spartan-7 **XC7S50-CSGA324**, part string `xc7s50csga324-1`). Vivado 2026.1.

This folder answers handout Part III Q2: "Perform Verilog synthesis and implement both the circuits (Part-I & II) on FPGA. Submit the hardware experimental results ... Clearly explain the test scenarios used in hardware validation." Q1 (behavioural Verilog + simulations) was done in Step 2 (`02_verilog`) and Step 3 (`03_vivado`).

Labels: **[Sim]** = simulated, **[Impl]** = Vivado post-route report, **[Meas]** = measured on the board (you fill these in), **[Assumed]** = not verified yet.

---

## 0. What is already done (software side)

| Item | File | Status |
|---|---|---|
| Board wrapper for the 4-bit CLA (Part I) | `rtl/fpga_cla4_top.v` | done |
| Board wrapper for the SIMD 8-bit adder (Part II) | `rtl/fpga_simd8_top.v` | done |
| Shared board blocks (2-FF sync, debounce, rate generator, 7-seg scanner) | `rtl/p3_common.v` | done |
| Pin + timing constraints (both tops) | `constraints/boolean_part3.xdc` | done |
| Wrapper testbench (16 checks) | `tb/tb_fpga_tops.v` | **16/16 PASS** in iverilog 12 and in Vivado XSim on your PC [Sim] |
| Synth + place + route + bitstream script | `scripts/build.tcl`, `RUN_PART3_BUILD.bat` | built, timing met, DRC 0 (Section 7) |
| HDMI logic scope (own design) | `rtl/p3_dvi_tx.v`, `rtl/p3_scope.v`, `rtl/p3_font.vh` | TMDS check 0 failures, frames rendered in `hdmi_sim_frames/` [Sim] |
| Programming script (USB-JTAG) | `scripts/program.tcl`, `PROGRAM_CLA4.bat`, `PROGRAM_SIMD8.bat` | ready, needs the board |

The adders under test are the **unchanged** Step 2 RTL (`02_verilog/rtl/cla4_reg.v`, `simd_adder8_reg.v` and their sub-modules), read in place. Only test logic was added around them. The DUT instance carries `DONT_TOUCH` so Vivado cannot merge it with the golden model.

### Pin sources (nothing guessed)

* Switches, LEDs, buttons, RGB, 7-segment, servo pins, clock F14: RealDigital "Boolean constraints file" (master XDC) [R1].
* Pmod A pins: RealDigital Boolean Reference Manual, Fig. 7 "Boolean board expansion connectors" [R2].
* Cross-check: clk F14 and LED0-3 = G1, G2, F1, F2 are the same as your working `project_2` (switch_led), which already ran on this board.

---

## 0A. Part III Q1: behavioural simulations (result plots)

`tb/tb_part3_q1.v` drives the Table D1 vectors into `cla4_core`, the Table D2 vectors into `simd_adder8_core`, and a 100 MHz clocked sequence into `cla4_reg` / `simd_adder8_reg`. Every vector is compared with a golden adder: **32/32 PASS** (`tb/sim_log/tb_part3_q1_iverilog.log`). `scripts/plot_part3_q1.py` makes the plots:

| Plot | Shows |
|---|---|
| `results/3.1_cla4_directed_vectors.png` | A, B, Cin, S, Cout for the 16 directed vectors, with each vector's addition and purpose |
| `results/3.2_simd8_directed_vectors.png` | mode, A, B, Cin, S, cout0, cin1, Cout: same operands in mode 0 and 1, so the carry gate blocking is visible |
| `results/3.3_registered_latency.png` | clock, inputs, registered outputs: inputs captured on edge 1, sum registered on edge 2 (2-clock latency) |

Rerun: `iverilog -g2012 -o q1 <02_verilog/rtl/*.v> tb/tb_part3_q1.v && vvp q1`, then `python scripts/plot_part3_q1.py . results`.

---

## 1. How the test wrapper works (say this in the viva)

```
 switches/buttons --2FF sync--> stimulus generator --vec--> [ DUT: cla4_reg / simd_adder8_reg ] --> LEDs, 7-seg, PmodA
                                 (manual | directed |          in-DFFs -> KS CLA core -> out-DFFs
                                  exhaustive)  |
                                               +--> golden model (A+B+Cin, behavioural) --2-cycle delay--> compare every clock
                                                                                                         --> ERR (sticky), error count, PASS
```

* **DUT clock = 100 MHz** board oscillator, so every self-check at rate 00 is an *at-speed* test: one new vector every 10 ns.
* The DUT has a latency of 2 clock edges (input DFFs, then output DFFs), so the golden result is delayed by 2 cycles before comparing.
* **PASS** = at least one complete loop/sweep finished and no mismatch was ever seen. **ERR** is sticky until BTN0 (reset).
* **Fault injection** (ctrl bit 6) flips one bit of the checker's copy of the DUT output on 1/4 of the vectors. This proves the checker really can fail (a checker that never fails proves nothing). In simulation it gives exactly 128 errors per CLA4 sweep (512/4) and 65,536 per SIMD sweep (2^18/4) [Sim].
* Logic-analyser outputs are registered (no glitches on the probes) and aligned: the inputs shown are the ones that produced the outputs shown.

### Controls (same for both bitstreams)

**Control word:** set `sw6..sw0`, then press **BTN3** to latch it. Pressing BTN3 also resets the checker. After power-up / programming the control word is 0000000 (manual mode).

| bits | name | values |
|---|---|---|
| sw1 sw0 | stimulus | `00` manual (switches), `01` directed 16-vector loop, `10` exhaustive |
| sw3 sw2 | rate | `00` 1 vector/clock = 100 M vectors/s (at-speed), `01` 1 µs/vector, `10` 10 µs/vector, `11` 0.5 s/vector (human speed) |
| sw5 sw4 | LA group | which 7 signals appear on PmodA pins 2-4, 7-10 (Section 4) |
| sw6 | fault | `1` = fault injection on |

| Button | CLA4 bitstream | SIMD8 bitstream |
|---|---|---|
| BTN0 | reset stimulus + checker (hold) | same |
| BTN1 | unused | toggle **Cin** (manual mode) |
| BTN2 | unused | toggle **simd_mode** (manual mode), RGB1 blue = SIMD mode |
| BTN3 | latch control word sw6..sw0 | same |

**Manual operands:** CLA4: A = sw3..sw0, B = sw7..sw4, Cin = sw8. SIMD8: A = sw7..sw0, B = sw15..sw8, Cin and mode from BTN1/BTN2. So always latch the control word first, then set operands.

### Outputs

| | CLA4 | SIMD8 |
|---|---|---|
| HDMI monitor (main output, Section 4A) | waveforms of A, B, Cin, Sum, S3-S0, Cout; latest addition in hex + decimal; SWEEPS / ERRORS / PASS-FAIL | waveforms of A, B, Cin, MODE, Sum, COUT0, CIN1, Cout; both lanes in SIMD mode; same check line |
| LEDs | LD14 ERR, LD15 PASS (others off) | same |
| RGB0 / RGB1 | RGB0 green = PASS, red = ERR | same, plus RGB1 blue = manual SIMD mode |
| 7-segment | off (v3: all numbers are on the monitor) | off |

v3 (1 Dec, after the first board test): the screen was simplified at your request (no subtitle/status lines between the name and the waveforms, no SYNC/ERR traces), and the LEDs/7-seg no longer repeat the numbers.

---

## 2. WHEN to plug in the board

Plug in only after `build\logs\BUILD_DONE.txt` exists and the build window printed two `PART3: BITSTREAM` lines (both `.bit` files exist). Then:

1. Jumpers: **J15 = USB** (power from the programming cable), **J13 = JTAG** (do not boot the demo from flash). J8 needs no jumper (no servos).
2. Micro-USB cable into the port marked **PROG UART** (not EXTP).
3. Power switch **ON**. The board's own demo may run if J13 is on PROM, which is harmless.
4. Tell me "board connected". I will double-click `PROGRAM_CLA4.bat` (or you can). The window must end with `PROGRAM: OK`. If it says `no JTAG cable found`, check the cable/power and that Vivado's cable drivers are installed (your `project_2` programmed fine, so they should be).
5. After the CLA4 tests (Section 3A) run `PROGRAM_SIMD8.bat` for Section 3B.

Nothing in these bitstreams drives a pin that the board also drives, and every output is 3.3 V LVCMOS, so the board and the analyser are safe.

---

## 3. Hardware test scenarios

Do them in this order. For each one, take a phone photo of the monitor (the title line shows your name and roll number) and one of the board (LD14/LD15 + RGB visible) and, where listed, an analyser capture. Fill the **[Meas]** column.

### 3A. Part I: 4-bit CLA (`PROGRAM_CLA4.bat`)

| # | Scenario | sw6..sw0 then BTN3 | What you should see | Why it matters | [Meas] |
|---|---|---|---|---|---|
| H1 | Manual spot checks | `0000000` | set A,B,Cin on switches, the screen's LATEST line shows the sum: e.g. A=1101 B=0001 Cin=1 -> S=1111 Co=0; A=1001 B=0110 Cin=1 -> S=0000 Co=1; A=1111 B=0000 Cin=1 -> S=0000 Co=1 | basic function, the post-layout worst transition from Part I (vectors 8->9 of Table D1) | |
| H2 | **At-speed exhaustive self-check** | `0000010` | screen: SWEEPS races to `FFFF`, ERRORS `0000`, PASS; LD15 + green | all 512 {A,B,Cin} at 100 MHz, every clock checked; FFFF sweeps = 33.5 M vectors with 0 errors | |
| H3 | At-speed directed self-check | `0000001` | Table D1 waveforms, SWEEPS `FFFF` ERRORS `0000`, PASS | the 16 hand-picked corner cases at 100 MHz | |
| H4 | Fault injection (checker works) | `1000010` | FAIL + fault notice on screen, ERRORS rises; LD14 + red | proves H2/H3 are meaningful | |
| H5 | Human-speed directed loop | `0001101` | waveforms build up one vector per 0.5 s on the screen | record a 10 s video; compare with Table D1 | |
| H6 | LA capture, directed, inputs | `0000101` (group 0) | Section 4, capture A3..A0, B2..B0 | waveform evidence | |
| H7 | LA capture, directed, outputs | `0010101` (group 1) | capture B3, Cin, S0..S3, Cout | waveform evidence | |
| H8 | LA capture, exhaustive | `0011010` (group 1, 10 µs) | 512 vectors in 5.12 ms; Sum counts like a binary counter pattern | full truth table on the analyser | |

**Table D1 (CLA4 directed loop; sync high during vector 0)** [Sim, golden model]

| idx | A | B | Cin | Sum | Cout | purpose |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | sync / reset state |
| 1 | F | 0 | 1 | 0 | 1 | Cin ripples through all 4 propagate bits to Cout |
| 2 | F | 0 | 0 | F | 0 | Cin falls, Cout falls (Cin->Cout critical path) |
| 3 | F | 0 | 1 | 0 | 1 | Cin rises again |
| 4 | 8 | 8 | 0 | 0 | 1 | generate at bit 3 only |
| 5 | 5 | A | 0 | F | 0 | all propagate, no carry |
| 6 | 5 | A | 1 | 0 | 1 | all propagate + Cin |
| 7 | 7 | 1 | 0 | 8 | 0 | carry into bit 3 |
| 8 | D | 1 | 1 | F | 0 | start of post-layout worst transition (Part I, 666.6 ps) |
| 9 | 9 | 6 | 1 | 0 | 1 | end of worst transition |
| 10 | F | F | 1 | F | 1 | all generate |
| 11 | 0 | 0 | 1 | 1 | 0 | Cin only |
| 12 | A | 5 | 0 | F | 0 | alternating propagate |
| 13 | 3 | 3 | 0 | 6 | 0 | |
| 14 | C | 4 | 0 | 0 | 1 | |
| 15 | 6 | 9 | 1 | 0 | 1 | |

### 3B. Part II: SIMD 8-bit adder (`PROGRAM_SIMD8.bat`)

| # | Scenario | sw6..sw0 then BTN3 | What you should see | Why | [Meas] |
|---|---|---|---|---|---|
| S1 | Manual, 8-bit mode | `0000000`, then A=0x0F (sw7..0), B=0x01 (sw15..8), RGB1 off | Sum=0x10, cout0=1, Cout=0 | carry crosses from lane 0 to lane 1 | |
| S2 | Manual, SIMD mode | press BTN2 (RGB1 blue, MODE trace high) | Sum=0x00, cout0=1 | carry is **blocked** by the carry-gate: the key Part II behaviour | |
| S3 | Manual, Cin | press BTN1 (CIN trace high) | Sum=0x01 | lane 0 = F+1+1 | |
| S4 | **At-speed exhaustive, both modes** | `0000010` | SWEEPS counts up about 381/s, ERRORS 0000, PASS, green | all 2^18 {mode,Cin,B,A} at 100 MHz | |
| S5 | At-speed directed | `0000001` | Table D2 waveforms, PASS | | |
| S6 | Fault injection | `1000010` | FAIL, ERRORS rises, red | | |
| S7 | Human-speed directed | `0001101` | Table D2 builds up on the screen | video | |
| S8-S11 | LA captures, directed, groups 0..3 | `0000101`, `0010101`, `0100101`, `0110101` | Section 4 | all 28 signals in 4 captures, aligned by sync | |

**Table D2 (SIMD8 directed loop)** [Sim, golden model].

| idx | mode | A | B | Cin | Sum | cout0 | Cout | purpose |
|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 00 | 00 | 0 | 00 | 0 | 0 | sync |
| 1 | 0 | FF | 00 | 1 | 00 | 1 | 1 | Cin0 ripples to Cout through both CLAs (Part II critical path) |
| 2 | 0 | FF | 00 | 0 | FF | 0 | 0 | Cin0 falls |
| 3 | 1 | FF | 00 | 1 | F0 | 1 | 0 | same operands, SIMD: carry stops at the lane boundary |
| 4 | 1 | FF | 00 | 0 | FF | 0 | 0 | |
| 5 | 0 | 0F | 01 | 0 | 10 | 1 | 0 | carry crosses lanes |
| 6 | 1 | 0F | 01 | 0 | 00 | 1 | 0 | blocked |
| 7 | 0 | 80 | 80 | 0 | 00 | 0 | 1 | generate at MSB |
| 8 | 1 | 88 | 88 | 0 | 00 | 1 | 1 | both lanes overflow independently |
| 9 | 0 | 88 | 88 | 0 | 10 | 1 | 1 | |
| 10 | 0 | A5 | 5A | 1 | 00 | 1 | 1 | all 8 bits propagate |
| 11 | 1 | A5 | 5A | 1 | F0 | 1 | 0 | |
| 12 | 0 | 7F | 01 | 0 | 80 | 1 | 0 | |
| 13 | 1 | 7F | 01 | 0 | 70 | 1 | 0 | |
| 14 | 0 | FF | FF | 1 | FF | 1 | 1 | |
| 15 | 1 | FF | FF | 1 | EF | 1 | 1 | |

---

## 4. Logic analyser (24 MHz, 8 channels) hookup

### 4.1 Where to probe: Pmod A

Pmod A is the 2x6 group of holes marked **PmodA** on the expansion connector (bottom-left Pmod position in Fig. 7 of [R2]). Looking at the board the way Fig. 7 is drawn:

```
             Pin 6   Pin 5   Pin 4   Pin 3   Pin 2   Pin 1
 top row:    3V3     GND     A14     B14     A13     B13
 bottom row: 3V3     GND     C14     C13     D12     E12
             Pin 12  Pin 11  Pin 10  Pin 9   Pin 8   Pin 7
```

| Analyser | Pmod A pin | FPGA pin | signal |
|---|---|---|---|
| CH0 | JA1 | B13 | **sync** (trigger on its rising edge) |
| CH1 | JA2 | A13 | group signal 1 |
| CH2 | JA3 | B14 | group signal 2 |
| CH3 | JA4 | A14 | group signal 3 |
| CH4 | JA7 | E12 | group signal 4 |
| CH5 | JA8 | D12 | group signal 5 |
| CH6 | JA9 | C13 | group signal 6 |
| CH7 | JA10 | C14 | group signal 7 |
| **GND** | **JA5 or JA11** | | ground (connect this FIRST) |

**Never connect anything to pin 6 or pin 12 (3V3).**

The base Boolean board ships **without** the Pmod+ header soldered (the holes are there; RealDigital: "the base version ships without the Bluetooth radio or Pmod+ connectors"). If your board has only holes: push a strip of male header pins (or the bare ends of male jumper wires) into the holes. The holes are deliberately offset so a header grips without solder [R2]. Then clip the analyser leads onto the pins.

**Fallback if Pmod A is awkward:** the four servo headers (3-pin male, already fitted) carry `servo0 = sync`, `servo1 = Cin`, `servo2 = Sum MSB` (S3 / S7), `servo3 = Cout` on their **SIG** pin. Use SIG + GND only; the middle pin (VS) is the servo supply, do not probe it. Check the SIG/GND labels on the silkscreen.

### 4.2 Signal groups (sw5 sw4)

| group | CH1 | CH2 | CH3 | CH4 | CH5 | CH6 | CH7 |
|---|---|---|---|---|---|---|---|
| CLA4 0 | A0 | A1 | A2 | A3 | B0 | B1 | B2 |
| CLA4 1 | B3 | Cin | S0 | S1 | S2 | S3 | Cout |
| CLA4 2 | Cin | S0 | S1 | S2 | S3 | Cout | ERR |
| CLA4 3 | A0 | B0 | Cin | S0 | S3 | Cout | ERR |
| SIMD8 0 | A0 | A1 | A2 | A3 | A4 | A5 | A6 |
| SIMD8 1 | A7 | B0 | B1 | B2 | B3 | B4 | B5 |
| SIMD8 2 | B6 | B7 | Cin | mode | S0 | S1 | S2 |
| SIMD8 3 | S3 | S4 | S5 | S6 | S7 | cout0 | Cout |

The loop is periodic and every capture is triggered on the same sync edge, so captures of different groups line up vector by vector.

### 4.3 Software (you install it; I will not install anything on your PC)

The common 24 MHz 8-channel USB analysers (Cypress FX2 based) work with **PulseView** (sigrok, free) using the `fx2lafw` driver; on Windows the PulseView installer bundles **Zadig** to switch the device to the WinUSB driver once. If your analyser came with its own software, that is fine too.

PulseView settings:

* Device: fx2lafw (generic). Sample rate **12 MHz** or **24 MHz**. Channels D0..D7, rename them per the group table.
* Trigger: D0 (sync) rising edge.
* Samples: directed loop at rate 01 (1 µs/vector) = 16 µs per loop, so 1 M samples is plenty. Exhaustive CLA4 at rate 10 (10 µs/vector) = 5.12 ms per sweep, use 1 M samples at 12 MHz (83 ms).
* Add the **Parallel** decoder (clock = none, data D1..D7) to show the bus values as hex.
* Use **rate 01 or 10 only**. At rate 00 the vectors change every 10 ns, far faster than the 41.7 ns sample period of a 24 MHz analyser (Nyquist), so the captures would be meaningless. At-speed correctness is shown by the on-chip checker (H2/S4) instead.
* Save each capture (`.sr`) and export a PNG. In the report caption write "Bhargav 2025102032 - Part III Q2 - <scenario>".

### 4.4 What to say about the timing you see

The analyser shows *function*, not the adder delay. Its resolution is 41.7 ns (24 MHz) and all outputs are registered at 100 MHz, so every signal changes on a clock edge. The FPGA implementation timing is in Section 7 (Vivado post-route). The CMOS delays (666.6 ps post-layout CLA4) are a separate technology (180 nm custom layout vs. 28 nm LUTs) and must not be compared directly with the FPGA numbers.

---

## 4A. HDMI monitor "logic scope" (no DSO needed)

Both bitstreams also drive the board's **HDMI** port with a 640×480 @ 60 Hz picture. You need a full-size HDMI cable and any monitor or TV with an HDMI input. Select that input on the monitor after programming. This is our own design (`rtl/p3_dvi_tx.v`, `rtl/p3_scope.v`, `rtl/p3_font.vh`), written from the DVI 1.0 TMDS specification [S1], AMD UG471 (OSERDESE2) [S2], UG472 (MMCM) [S3] and the VESA 640×480 timing [S4].

**Screen layout (v4, 1 Dec, modelled on the split-screen idea in a friend's project but our own code):**

* **Top, dashboard:** `STIM` and rate; `A`, `B`, `SUM` in hex and binary; `CIN`, `COUT` (SIMD8 adds `MODE` and `COUT0`); the addition in decimal (SIMD mode shows both lanes as LO / HI).
  * Auto modes: the dashboard steps through the 16 captured vectors, one per second. `VEC n` names the vector, and its column is highlighted in the waveforms.
  * Manual mode: `VEC NEW`, which is the current switches.
* **Bottom, waveforms:** the 16 captured records.
* **Below the waveforms:** `CHECK: SWEEPS .. ERRORS .. PASS/FAIL`, and the help line.

**How it works.** A 16-entry capture buffer inside the FPGA works like a tiny on-chip logic analyser (similar in idea to Vivado's ILA):

* Directed or exhaustive stimulus: it triggers on the sync record (vector 0), stores 16 consecutive aligned records {inputs, outputs} (sync and ERR are still recorded for the trigger and the checker, but not drawn), freezes the picture for 0.25 s and re-arms.
* At rate 00 those 16 records are **16 consecutive 100 MHz clock cycles** (one column = 10 ns). This is an at-speed waveform that a 24 MHz analyser cannot capture.
* Manual mode: a rolling view, with a new column each time you change a switch or button.
* Below the waveforms: the latest addition as an equation in hex and decimal (SIMD mode shows both 4-bit lanes separately), and the 100 MHz self-check counters with PASS/FAIL.
* Clock domains: DUT and checker run at 100 MHz; the screen runs at a 25 MHz pixel clock with a 125 MHz DDR bit clock from one MMCM. Status crosses with a toggle handshake and is only taken over during vertical blanking, so digits never tear.

**Verified before the board [Sim]:** `tb/tb_tmds.v` (independent decoder) decodes all 256 values and 200,000 random pixels back exactly, with all 4 control words correct and |running disparity| ≤ 8 (DC balanced). `tb/tb_hdmi_frame.v` renders a complete frame from the pixel stream that feeds the encoders. `hdmi_sim_frames/v4_cla4_directed_1us_vec9.png`, `v4_cla4_fault_vec4.png`, `v4_simd8_directed_atspeed_vec6.png` and `_vec10.png` are what the v4 monitor should show (v2/v3 frames kept for the record), and the waveforms match Tables D1 and D2 exactly.

**Monitor scenarios (photograph each screen):**

| # | Bitstream | sw6..sw0 then BTN3 | Screen shows |
|---|---|---|---|
| M1 | CLA4 | `0000101` (directed, 1 µs) | the 16 vectors of Table D1 as waveforms, PASS |
| M2 | CLA4 | `0000001` (directed, at-speed) | the same 16 vectors captured on 16 consecutive 10 ns clocks |
| M3 | CLA4 | `1000001` (fault on) | FAIL in red, fault notice, ERRORS rising |
| M4 | CLA4 | `0000000` manual | rolling view while you change A/B/Cin |
| M5 | SIMD8 | `0000001` (directed, at-speed) | Table D2: same operands in mode 0 and 1, COUT0/CIN1 show the carry gate blocking |
| M6 | SIMD8 | `0000010` (exhaustive, at-speed) | sweeps counting, 0 errors, PASS |
| M7 | SIMD8 | manual, BTN2 toggles mode | equation switches between one 8-bit add and two 4-bit adds |

Take the photo straight on and include the board in a second photo. The title line already shows "BHARGAV SAI N 2025102032 VLSI PART III".

**If the monitor says "no signal":** check that the monitor is on the right HDMI input, then press BTN0. Some monitors take 2-3 s to lock onto 640×480. A few TVs reject 25.0 MHz (59.5 Hz); then use another monitor, or tell me and I will switch to 25.175 MHz.

---

## 5. If something looks wrong

* **Nothing lights at all**: J13 / power / program again; the `PROGRAM:` lines in `build\logs\program_*.log` tell you whether DONE went high.
* **ERR comes on in H2 without fault injection**: that would be a real failure. Press BTN0 once; if it returns, photograph the error count and tell me.

---

## 6. Text for the report (Part III Q2, test scenarios)

> Both registered adders were synthesised and implemented unchanged on a RealDigital Boolean board (Spartan-7 XC7S50-CSGA324) at the board clock of 100 MHz. A test wrapper provides three stimulus sources: manual operands from the slide switches, a 16-vector directed loop of corner cases (full carry ripple from Cin to Cout, all-propagate, all-generate, carry into the MSB, the post-layout worst-case transition from Part I, and, for the SIMD adder, the same operands in both modes so that the carry-gate blocking is visible), and an exhaustive counter over all 2^9 (CLA4) or 2^18 (SIMD8, both modes) input combinations. An independent behavioural golden adder, delayed by the DUT's two-cycle register latency, is compared with the DUT outputs on every clock cycle. Running the exhaustive sweep at one vector per 10 ns clock gives an at-speed functional test, with a sticky error flag and error counter shown on the monitor and on two board LEDs. A fault-injection switch flips one output bit seen by the checker for 25 % of the vectors, which shows that the checker detects errors. For waveform evidence the vector rate is slowed to 1 µs or 10 µs per vector and the registered, glitch-free signals are routed to Pmod A, where an 8-channel 24 MHz logic analyser (as advised by the TA instead of an oscilloscope) is triggered on a sync pulse that marks vector 0 of each loop. In addition, an on-chip 16-record capture buffer and our own DVI/TMDS transmitter (640×480, 60 Hz) draw the captured inputs and outputs as waveforms on an HDMI monitor. At a rate of one vector per clock, its 16 columns are 16 consecutive 10 ns cycles, an at-speed view that the 24 MHz analyser cannot resolve. Below the waveforms, the latest addition is shown in hex and decimal (both 4-bit lanes separately in SIMD mode), together with the checker's sweep and error counters and PASS/FAIL.

---

## 7. Vivado implementation results [Impl]

Run on your PC, 1 Dec 2026, Vivado 2026.1, non-project flow (`synth_design`, `opt_design`, `place_design`, `phys_opt_design`, `route_design`), part `xc7s50csga324-1`. Reports are in `build\<top>\reports\`. **v2 = with the HDMI logic scope** (first HDMI version). v1 = without HDMI, kept in `build_v1_noHDMI\`.

**v3 (current bitstreams, 1 Dec 20:18 IST): simplified screen, LEDs status only, 7-seg off.** Same flow, reports in `build\<top>\reports\`. v2 is kept in `build_v2_HDMI_full\`.

| | fpga_cla4_top v3 | fpga_simd8_top v3 |
|---|---|---|
| LUTs / FFs | 936 / 805 | 1304 / 1265 |
| MMCM / OSERDESE2 | 1 / 8 | 1 / 8 |
| sys_clk 100 MHz: WNS / WHS | +3.956 / +0.119 ns | +2.514 / +0.079 ns |
| DUT-internal worst path | slack +6.867 ns, data path 3.103 ns (0.842 logic + 2.261 route) | slack +6.316 ns, data path 3.709 ns (1.188 logic + 2.521 route) |
| Total on-chip power (estimate) | 0.323 W | 0.327 W |
| Route DRC | 0 checks | 0 checks |

The v2 table follows for the record.

| | fpga_cla4_top v2 | fpga_simd8_top v2 | v1 (no HDMI) CLA4 / SIMD8 |
|---|---|---|---|
| LUTs / FFs (of 32,600 / 65,200) | 1088 / 870 | 1493 / 1322 | 143 / 245, 187 / 357 |
| MMCM / OSERDESE2 | 1 / 8 | 1 / 8 | 0 / 0 |
| sys_clk 100 MHz: WNS / WHS | +4.491 / +0.121 ns | +3.936 / +0.054 ns | +4.279 / +0.121, +4.209 / +0.119 ns |
| pixel clock 25 MHz: WNS / WHS | +26.089 / +0.122 ns | +25.280 / +0.121 ns | none |
| **DUT-internal worst path** (input DFF -> KS core -> output DFF) | slack +7.180 ns, data path 2.830 ns (0.842 logic + 1.988 route) | slack +5.905 ns, data path 3.987 ns (1.090 logic + 2.897 route) | 2.732 ns / 4.233 ns |
| Implied DUT min period (10 ns - slack) | about 2.82 ns (about 355 MHz) | about 4.10 ns (about 244 MHz) | 2.71 / 4.35 ns |
| Total on-chip power (Vivado estimate) | 0.351 W | 0.359 W | 0.109 / 0.115 W |
| Route DRC | 0 checks | 0 checks | 0 / 0 |

Notes:

* The DUT is identical in v1 and v2 (DONT_TOUCH). Its small delay change (2.73 to 2.83 ns, 4.23 to 3.99 ns) comes only from different placement once the HDMI logic is added.
* DUT-alone synthesis (Step 3): cla4_reg 14 FF / 4 LUT, simd_adder8_reg 28 FF / 14 LUT. Everything else is test and display logic.
* "Implied min period" is an estimate from one timing run; the board test proves operation at 100 MHz. FPGA delay is mostly routing (about 70 %) in 6-input LUTs, so it is not comparable with the 180 nm CMOS gate delays of Part I/II.
* Methodology warnings: TIMING-9 (async crossing scope <- 100 MHz, intended: toggle handshake + frozen buffer) and TIMING-47 (the 125/25 MHz MMCM outputs are in separate async groups; their only shared logic is the OSERDESE2 CLK/CLKDIV pair, which uses dedicated clocking). Benign synthesis warnings: constant RGB outputs, unused record bits, prefix_ks4 `p[0]` unused, duplicate D1_AN register merged.

---

## References

* [S1] DDWG, *Digital Visual Interface (DVI) Revision 1.0*, 1999, Sec. 3.3 (TMDS encoding).
* [S2] AMD UG471, *7 Series FPGAs SelectIO Resources* (OSERDESE2 width expansion).
* [S3] AMD UG472, *7 Series FPGAs Clocking Resources* (MMCME2).
* [S4] VESA, *Display Monitor Timing (DMT)* standard, 640×480 @ 60 Hz.
* [R1] RealDigital, *Boolean constraints file* (master XDC), linked from https://www.realdigital.org/hardware/boolean (accessed 1 Dec 2026).
* [R2] RealDigital, *Boolean Board Complete Reference Manual*, https://www.realdigital.org/doc/02013cd17602c8af749f00561f88ae21 (Fig. 7 expansion connectors; GPIO, seven-segment, jumper and programming sections) (accessed 1 Dec 2026).
* [R3] RealDigital, *Seven Segment Controller*, https://www.realdigital.org/doc/586fb4c3326dcd493a5774b2a6050f41 (scan rate, active-low cathodes/anodes).
* [B1] N. Weste, D. Harris, *CMOS VLSI Design*, 4th ed., Ch. 10 (sequential circuits: metastability and synchronizers), used for the 2-FF input synchronisers.
* [B4] S. Brown, Z. Vranesic, *Fundamentals of Digital Logic with Verilog Design* (FPGA implementation flow, testbenches).
* M. Morris Mano, *Digital Logic and Computer Design* (adder truth tables used for the golden model).
* sigrok project, *PulseView* and *fx2lafw* (logic analyser software).
