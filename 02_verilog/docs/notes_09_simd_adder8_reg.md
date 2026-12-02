# Module 9 of 9: `simd_adder8_reg` (registered SIMD 8-bit adder)
Bhargav Sai N, 2025102032 · Step 2, Verilog (Part II)

Files created (relative to `02_verilog/`):
- `rtl/simd_adder8_reg.v`: design
- `tb/tb_simd_adder8_reg.v`: testbench
- `docs/notes_09_simd_adder8_reg.md`: this note
- `sim/sim_simd_adder8_reg.out`, `sim/tb_simd_adder8_reg.log`, `sim/tb_simd_adder8_reg.vcd`: generated outputs

Reused unchanged (read-only): `rtl/dff_bank.v`, `rtl/simd_adder8_core.v` (which contains 2 × `cla4_core` and `carry_gate`).

Status: **written and functionally verified: 262,144/262,144 exhaustive results correct (262,170/262,170 checks in total), latency exactly 1 rising edge, no compiler warnings. Waiting for your review.**

---

## Register-count summary

| Register bank | Instance | Width | Contents |
|---|---|---|---|
| Input | `u_in_reg` = `dff_bank #(.WIDTH(18))` | **18** | A[7:0], B[7:0], Cin, simd_mode |
| Output | `u_out_reg` = `dff_bank #(.WIDTH(10))` | **10** | Sum[7:0], cout0, Cout |
| **Total** | | **28** | |

(The Part I `cla4_reg` has 9 + 5 = 14.)

## 1. Why the input bank has 18 bits

8 (A) + 8 (B) + 1 (Cin) + 1 (simd_mode) = 18.
- Cin is registered like the operands (TA-confirmed for Part I, carried over to Part II).
- **simd_mode is registered too** (approved Step 2 decision Q2). The mode is part of the operation: vector k = "add these operands *in this mode*". If the mode bypassed the register, the core would combine vector k-1's operands with vector k's mode whenever the mode changes between cycles (mutation M3 in section 10 shows exactly this failure).

## 2. Why the output bank has 10 bits

8 (Sum) + 1 (cout0) + 1 (Cout) = 10.
- `Cout` is the handout's carry-out (8-bit carry in mode 0, upper-lane carry in mode 1).
- `cout0` is the approved extra output (decision Q1, **beyond the basic handout interface**): the lower-lane carry in mode 1. It is registered like every other output, so all outputs of one vector appear in the same cycle.

## 3. Exact packing

**Input** (`d` of `u_in_reg`): `{simd_mode, Cin, B, A}`

| `in_q` bits | 17 | 16 | 15:8 | 7:0 |
|---|---|---|---|---|
| signal | simd_mode | Cin | B | A |
| core port | `.simd_mode(mode_r)` | `.Cin(Cin_r)` | `.B(B_r)` | `.A(A_r)` |

**Output** (`d` of `u_out_reg`): `{core_Cout, core_cout0, core_Sum}`

| `out_q` bits | 9 | 8 | 7:0 |
|---|---|---|---|
| top-level output | Cout | cout0 | Sum |

The core only sees `A_r`, `B_r`, `Cin_r`, `mode_r` (register outputs); the top-level outputs only come from `out_q`. Nothing bypasses either register.

## 4. How `dff_bank` is reused

`dff_bank` (Module 5) is one parameterised always block, `always @(posedge clk) q <= d;`, with `WIDTH` flip-flops. It is instantiated twice with different `WIDTH` parameters via named parameter and port connections:
```
dff_bank #(.WIDTH(18)) u_in_reg  (.clk(clk), .d({simd_mode, Cin, B, A}),                 .q(in_q));
dff_bank #(.WIDTH(10)) u_out_reg (.clk(clk), .d({core_Cout, core_cout0, core_Sum}),     .q(out_q));
```
No new flip-flop code was written, no reset, no enable. At transistor level each bit will be the same TSPC DFF cell; the bank is just 18 or 10 copies of it.

## 5. Why both banks use the same rising-edge clock

This is the standard single-clock, edge-triggered pipeline (W&H [B1] Ch. 10, sequencing with flip-flops, eq. 10.1: Tc ≥ tpcq + tpd + tsetup). The combinational core then has exactly one clock period to compute between the "launch" edge (input bank) and the "capture" edge (output bank). That one period is what the handout's fmax formula measures. One clock also means no clock-phase relationship to design, and matches how the FPGA (Part III) will be clocked.

## 6. Why the output bank captures the *previous* core result

Both banks are triggered by the same edge. With nonblocking `<=`, at a rising edge **every** flip-flop first samples its `d`, and only afterwards are all `q`s updated. So at edge k:
- `u_in_reg` samples vector k (the inputs the testbench drove before the edge);
- `u_out_reg` samples `core_*`, which at that instant is still computed from the **old** `in_q` = vector k-1.

Only after the edge does `in_q` change to vector k, and the core then computes vector k's result, which is captured at edge k+1. That is also how real flip-flops behave: the capture of the output bank happens before the new input-bank value can propagate through the core (hold condition, W&H eq. 10.7; here zero-delay, so it is guaranteed by the nonblocking semantics, not by physical delays).

## 7. Latency and throughput

| Rising edge | input bank captures | output bank captures | outputs show |
|---|---|---|---|
| 1 | vector 1 | core of X inputs | X (invalid) |
| 2 | vector 2 | result of vector 1 | result 1 |
| 3 | vector 3 | result of vector 2 | result 2 |
| k | vector k | result of vector k-1 | result k-1 |

- **Latency:** 1 rising edge from input capture to output capture (or 2 edges from "inputs applied" to "result visible", if you count from before the first edge).
- **Throughput:** one new vector accepted and one result produced every cycle after the first edge (pipeline fill).

## 8. Why the first output is invalid without reset

There is no reset (decision Q3, matching the reset-less TSPC DFF). At t = 0 both banks hold X. At edge 1 the output bank samples the core while the core's inputs are still X, so it captures X. The first valid result only appears after edge 2. The testbench checks this explicitly instead of treating it as a failure: after edge 1 all 10 output bits must be X (`!==` against `10'bx`), and after edge 2 the first real result must appear.

## 9. How the testbench models the pipeline

- **Clock:** 10 ns period, starts at 0; rising edges at 5, 15, 25 ns, ... (counted as edge 1, 2, 3, ...).
- **Driving:** inputs change only at falling edges (10, 20, ... ns), 5 ns away from any rising edge, so there is no race with the flip-flops.
- **Checking:** 1 ns after each rising edge.
- **Pipeline model:** a one-entry expected-result register (`exp_prev`) plus a valid flag (`prev_valid`). Each cycle the testbench drives vector k, waits for the edge, checks the outputs against `exp_prev` (the result of vector k-1), then sets `exp_prev = ref(vector k)`. The valid flag skips the check at the first edge of a stream, when there is no previous vector.
- **Reference:** plain extended-width integer addition, independent of the design:
  - mode 0: `ref8 = {1'b0,A}+{1'b0,B}+Cin` → Sum = ref8[7:0], Cout = ref8[8]
  - mode 1: `ref_lo = {1'b0,A[3:0]}+{1'b0,B[3:0]}+Cin`, `ref_hi = {1'b0,A[7:4]}+{1'b0,B[7:4]}` → Sum = {ref_hi[3:0], ref_lo[3:0]}, Cout = ref_hi[4]
  - both: cout0 = ref_lo[4]
- Sum, Cout and cout0 are compared separately with `!==`, with separate error counters.

**Phases:**

| Phase | What | Checks |
|---|---|---|
| 0 warm-up | vector 0+0+0 at t = 0 | X after edge 1; first valid result after edge 2 (2 checks) |
| 1 latency | 8 named vectors, each held 2 cycles | after edge k: still the previous result (**not early**); after edge k+1: this vector's result (**no extra cycle**) (16 checks) |
| 2 mode toggle | 8 back-to-back vectors, simd_mode changing every cycle with the same operands | each result one edge later, with the right mode (8 checks) |
| 3 exhaustive | all 2 × 2 × 256 × 256 = 262,144 vectors, one per cycle | each result exactly one edge later (262,143 checks) |
| 4 flush | one extra edge with a dummy (unchecked) input | result of the last exhaustive vector (1 check) |

Phases 3 + 4 give **262,144** exhaustive result checks. The 8th toggle vector is checked at the first edge of phase 3, but counted as a toggle check.

**How each pipeline requirement is verified:**

| # | Requirement | Where |
|---|---|---|
| 1 | Outputs invalid before fill | Phase 0: all 10 bits X after edge 1 |
| 2 | First valid result at the right edge | Phase 0: result after edge 2; Phase 1: result after edge k+1 |
| 3 | Not too early | Phase 1: 8 "not early" checks after edge k (each named vector's result differs from the previous one, so the check is meaningful; the testbench prints a NOTE if not) |
| 4 | No extra cycle of latency | Phase 1 result checks at edge k+1, and every Phase 2/3 check at k+1 (an extra stage fails all of them, mutation M5) |
| 5 | New vector every cycle | Phases 2 and 3: 262,152 vectors streamed back-to-back, each result checked |
| 6 | simd_mode registered with A, B, Cin | Phase 2 alternates the mode every cycle (mutation M3 fails there) |
| 7 | Cout and cout0 same latency as Sum | every check compares all three outputs at the same edge, with separate counters (mutation M4 fails only cout0) |

## 10. Results

**Tool:** Icarus Verilog version 12.0 (stable). **Compiler warnings:** none (exit 0). **Simulator exit status:** 0. **Run time:** about 4 s.

**Exact commands** (my run, from `02_verilog/`):
```
iverilog -g2005 -Wall -o sim/sim_simd_adder8_reg.out rtl/pg_block4.v rtl/prefix_ks4.v rtl/sum_block4.v rtl/cla4_core.v rtl/carry_gate.v rtl/simd_adder8_core.v rtl/dff_bank.v rtl/simd_adder8_reg.v tb/tb_simd_adder8_reg.v
cd sim
vvp sim_simd_adder8_reg.out > tb_simd_adder8_reg.log
```

**Output** (`sim/tb_simd_adder8_reg.log`):
```
VCD info: dumpfile tb_simd_adder8_reg.vcd opened for output.
Phase 0 warm-up: after edge 1 Cout=x cout0=x Sum=xxxxxxxx (must be all x: output bank captured the core's X)
Phase 0 warm-up: after edge 2 Cout=0 cout0=0 Sum=00 (first valid result, vector captured at edge 1)
---- Phase 1: named vectors, each applied alone ----
  mode=0 A=0f B=01 Cin=0 | captured edge 3, result Cout=0 cout0=1 Sum=10 at edge 4, latency=1  ok
  mode=1 A=0f B=01 Cin=0 | captured edge 5, result Cout=0 cout0=1 Sum=00 at edge 6, latency=1  ok
  mode=0 A=ff B=01 Cin=0 | captured edge 7, result Cout=1 cout0=1 Sum=00 at edge 8, latency=1  ok
  mode=1 A=ff B=00 Cin=1 | captured edge 9, result Cout=0 cout0=1 Sum=f0 at edge 10, latency=1  ok
  mode=0 A=ff B=00 Cin=1 | captured edge 11, result Cout=1 cout0=1 Sum=00 at edge 12, latency=1  ok
  mode=0 A=55 B=aa Cin=0 | captured edge 13, result Cout=0 cout0=0 Sum=ff at edge 14, latency=1  ok
  mode=1 A=ff B=11 Cin=0 | captured edge 15, result Cout=1 cout0=1 Sum=00 at edge 16, latency=1  ok
  mode=0 A=ff B=11 Cin=0 | captured edge 17, result Cout=1 cout0=1 Sum=10 at edge 18, latency=1  ok
---- Phase 2: back-to-back vectors, simd_mode changes every cycle ----
  edge 20: shows mode=0 A=0f B=01 Cin=0 -> Cout=0 cout0=1 Sum=10 (exp 0 1 10)  ok
  edge 21: shows mode=1 A=0f B=01 Cin=0 -> Cout=0 cout0=1 Sum=00 (exp 0 1 00)  ok
  edge 22: shows mode=0 A=0f B=01 Cin=0 -> Cout=0 cout0=1 Sum=10 (exp 0 1 10)  ok
  edge 23: shows mode=1 A=0f B=01 Cin=0 -> Cout=0 cout0=1 Sum=00 (exp 0 1 00)  ok
  edge 24: shows mode=0 A=ff B=11 Cin=0 -> Cout=1 cout0=1 Sum=10 (exp 1 1 10)  ok
  edge 25: shows mode=1 A=ff B=11 Cin=0 -> Cout=1 cout0=1 Sum=00 (exp 1 1 00)  ok
  edge 26: shows mode=1 A=ff B=00 Cin=1 -> Cout=0 cout0=1 Sum=f0 (exp 0 1 f0)  ok
---- Phase 3: exhaustive stream, 262,144 vectors, one per cycle ----
  (first line = last toggle vector; named cases [1]-[8] and the mode 0->1 boundary [9] printed when checked)
  edge 27: shows mode=0 A=ff B=00 Cin=1 -> Cout=1 cout0=1 Sum=00 (exp 1 1 00)  ok
  [1] edge 3869: mode=0 A=0f B=01 Cin=0 -> Cout=0 cout0=1 Sum=10 (exp 0 1 10)  ok
  [7] edge 21958: mode=0 A=55 B=aa Cin=0 -> Cout=0 cout0=0 Sum=ff (exp 0 0 ff)  ok
  [3] edge 65309: mode=0 A=ff B=01 Cin=0 -> Cout=1 cout0=1 Sum=00 (exp 1 1 00)  ok
  [5] edge 130844: mode=0 A=ff B=00 Cin=1 -> Cout=1 cout0=1 Sum=00 (exp 1 1 00)  ok
  [4] edge 131099: mode=0 A=ff B=ff Cin=1 -> Cout=1 cout0=1 Sum=ff (exp 1 1 ff)  ok  [9] mode 0->1 boundary: vector captured at this edge is mode 1
  [2] edge 134941: mode=1 A=0f B=01 Cin=0 -> Cout=0 cout0=1 Sum=00 (exp 0 1 00)  ok
  [8] edge 196397: mode=1 A=ff B=11 Cin=0 -> Cout=1 cout0=1 Sum=00 (exp 1 1 00)  ok
  [6] edge 261916: mode=1 A=ff B=00 Cin=1 -> Cout=0 cout0=1 Sum=f0 (exp 0 1 f0)  ok
  flush edge 262171: last vector mode=1 A=ff B=ff Cin=1 -> Cout=1 cout0=1 Sum=ef (exp 1 1 ef)
--------------------------------------------------------------------
input vectors driven : 262161 (warm-up 1, latency 8, toggle 8, exhaustive 262144; flush dummy not counted)
output checks        : 262170 = warm-up 2 + not-early 8 + latency results 8 + toggle 8 + exhaustive 262144
failing checks       : 0
per-signal errors    : Sum 0, Cout 0, cout0 0
PASS: simd_adder8_reg, 262144/262144 exhaustive results correct, 262170/262170 checks in total, latency = 1 rising edge after input capture
tb/tb_simd_adder8_reg.v:274: $finish called at 2621706000 (1ps)
```

Summary: **262,161 input vectors driven** (1 + 8 + 8 + 262,144), **262,144 exhaustive output vectors checked** (262,170 checks in total), **0 failures**, per-signal errors Sum 0 / Cout 0 / cout0 0.

**Named corner cases.** The exhaustive loop covers them; the log identifies them when they are checked, and they are counted once. The Phase 1/2 versions are latency and mode-toggle checks, counted separately from the 262,144.

| ID | Case | mode | A | B | Cin | Cout | cout0 | Sum |
|---|---|---|---|---|---|---|---|---|
| [1] | 0x0F + 0x01, 8-bit | 0 | 0F | 01 | 0 | 0 | 1 | 10 |
| [2] | 0x0F + 0x01, dual (carry blocked) | 1 | 0F | 01 | 0 | 0 | 1 | 00 |
| [3] | full 8-bit overflow | 0 | FF | 01 | 0 | 1 | 1 | 00 |
| [4] | maximum, 255 + 255 + 1 | 0 | FF | FF | 1 | 1 | 1 | FF |
| [5] | Cin = 1, 8-bit | 0 | FF | 00 | 1 | 1 | 1 | 00 |
| [6] | Cin = 1, dual (lower lane only) | 1 | FF | 00 | 1 | 0 | 1 | F0 |
| [7] | no carry | 0 | 55 | AA | 0 | 0 | 0 | FF |
| [8] | both lanes carry out independently | 1 | FF | 11 | 0 | 1 | 1 | 00 |
| [9] | consecutive cycles with different simd_mode (exhaustive 0→1 boundary; plus all of Phase 2) | 0 then 1 | | | | | | |

**Mutation tests** (scratch copies only; project files untouched):

| Deliberate bug | Failing checks | What catches it |
|---|---|---|
| M1 core fed the raw (unregistered) inputs | 262,161 | every result arrives one edge early |
| M2 output register bypassed | 262,161 | same: results early |
| M3 simd_mode not registered (core uses raw mode) | 13 | only where the mode changes between cycles: 5 not-early, 6 toggle, 1 exhaustive 0→1 boundary, 1 flush |
| M4 cout0 taken from the core, not out_q | 30,725 (all cout0) | cout0 early, Sum/Cout fine |
| M5 extra 10-bit stage on the outputs | 262,161 | results one edge late |
| M6 Cout and cout0 swapped in output unpacking | 126,987 (Cout and cout0) | packing order |

M3 is the important one: the exhaustive loop changes mode only once, so without Phase 2 that bug would be caught at just one vector. Phase 2 is what makes requirement 6 a real test.

The VCD covers phases 0-2 (t = 0 to 260 ns, full hierarchy: you can see `in_q`, the core outputs and `out_q` one edge apart). Dumping is then switched off so the 262,144-cycle run does not produce a very large file; after 260 ns GTKWave shows x because dumping is off, not because the design is wrong.

## 11. What this behavioral simulation does **not** prove

The flip-flops and gates here have zero delay and no setup/hold window. So this simulation proves only the **cycle-level function** (which result appears at which edge). It does **not** show:
- physical **setup** and **hold** times of the DFF,
- **clock-to-Q** delay,
- the **combinational delay** of the core, and therefore not fmax,
- **power**, **area**, **layout**, or **post-layout** performance (parasitics, PDP, EDP).

Those come later from the transistor-level TSPC DFF and SIMD core in NGSPICE (using `TSMC_180nm.txt` in place) and from Magic layout (using `SCN6M_DEEP.09.tech27` in place). No such result exists yet.

## 12. How to run on your PC (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_simd_adder8_reg.out rtl\pg_block4.v rtl\prefix_ks4.v rtl\sum_block4.v rtl\cla4_core.v rtl\carry_gate.v rtl\simd_adder8_core.v rtl\dff_bank.v rtl\simd_adder8_reg.v tb\tb_simd_adder8_reg.v
cd sim
vvp sim_simd_adder8_reg.out | Tee-Object -FilePath tb_simd_adder8_reg.log
gtkwave tb_simd_adder8_reg.vcd
cd ..
```
cmd.exe: replace the `vvp` line with `vvp sim_simd_adder8_reg.out > tb_simd_adder8_reg.log` then `type tb_simd_adder8_reg.log`.

README was not changed.
