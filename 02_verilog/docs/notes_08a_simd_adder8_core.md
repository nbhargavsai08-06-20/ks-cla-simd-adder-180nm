# Module 8, part A: `simd_adder8_core` (SIMD-reconfigurable 8-bit core)
Bhargav Sai N, 2025102032 · Step 2, Verilog (Part II)

Files created (relative to `02_verilog/`):
- `rtl/simd_adder8_core.v`: design
- `tb/tb_simd_adder8_core.v`: testbench
- `docs/notes_08a_simd_adder8_core.md`: this note
- `sim/sim_simd_adder8_core.out`, `sim/tb_simd_adder8_core.log`, `sim/tb_simd_adder8_core.vcd`: generated outputs

Reused unchanged (read-only): `rtl/cla4_core.v` (with its sub-blocks `pg_block4.v`, `prefix_ks4.v`, `sum_block4.v`) and `rtl/carry_gate.v`.

Status: **written and functionally verified: 262,144/262,144 vectors PASS, no compiler warnings. Waiting for your review before Module 9 (`simd_adder8_reg`).**

The baseline core is documented separately in `docs/notes_08b_baseline_adder8_core.md`.

---

## 1. Why two 4-bit CLAs form the 8-bit datapath

Part II asks for the 8-bit adder to be built **from the Part I 4-bit CLA**, not as a new 8-bit design. So the datapath is two `cla4_core` instances:
- **CLA0** handles bits 3:0 and takes the external `Cin`.
- **CLA1** handles bits 7:4 and takes the carry that crosses the nibble boundary.

Inside each CLA the carries are computed in parallel by the 3-level Kogge-Stone tree. Between the two CLAs the carry ripples once (CLA0's c4 drives CLA1's c0). This "block ripple" form is the standard way to build wider adders from fixed-width CLA blocks (W&H [B1] Ch. 11, datapath adders; exact section and page still to be confirmed against the PDF before it goes in the report). It is also what makes SIMD reconfiguration cheap: the two nibbles are only joined by **one wire**, so cutting that one wire splits the adder into two independent 4-bit lanes.

## 2. Structure (exactly as instantiated)

```
A[3:0],B[3:0],Cin --> [ u_cla0 : cla4_core ] --Sum[3:0]
                              | Cout
                            cout0 ---------------------------> cout0 (port)
                              |
           simd_mode --> [ u_gate : carry_gate ] --cin1
                                                    |
A[7:4],B[7:4] ------------------> [ u_cla1 : cla4_core ] --Sum[7:4]
                                                    | Cout
                                                   Cout (port)
```

| Instance | A | B | Cin | Sum | Cout |
|---|---|---|---|---|---|
| `u_cla0` | `A[3:0]` | `B[3:0]` | `Cin` (external) | `Sum[3:0]` | `cout0` |
| `u_cla1` | `A[7:4]` | `B[7:4]` | `cin1` | `Sum[7:4]` | `Cout` |
| `u_gate` | `cout0` → `.cout0` | `simd_mode` → `.simd_mode` | | | `.cin1` → `cin1` |

All connections are named (`.port(net)`). There is no `+` operator in the design; the only internal net is `cin1`.

## 3. How the carry gate changes the behavior

`carry_gate` computes `cin1 = cout0 & ~simd_mode` (Module 7).

| | **simd_mode = 0: 8-bit mode** | **simd_mode = 1: dual 4-bit mode** |
|---|---|---|
| CLA0 | A[3:0] + B[3:0] + Cin | lane 0: A[3:0] + B[3:0] + Cin |
| gate | cin1 = cout0 (carry passes) | cin1 = 0 (carry blocked) |
| CLA1 | A[7:4] + B[7:4] + cout0 | lane 1: A[7:4] + B[7:4] + 0 |
| `Sum` | one 8-bit sum | {lane-1 sum, lane-0 sum} |
| `Cout` | 8-bit carry-out | lane-1 carry-out |
| `cout0` | carry out of bit 3 (internal c4) | lane-0 carry-out |

Lane 1 has no carry-in of its own, because the handout gives only one external `Cin`. In dual mode, lane 1 always adds with carry-in 0.

## 4. `Cout` versus `cout0`

- **`Cout`** is CLA1's carry-out. It is the handout's output: in 8-bit mode it is the carry out of bit 7; in dual mode it is the upper lane's carry-out.
- **`cout0`** is CLA0's carry-out (carry out of bit 3). **It is an additional output beyond the basic handout interface** (approved Step 2 decision Q1).
  - In dual mode it is the **lower lane's carry-out**. Without this port that result would be lost, because the gate blocks it from CLA1.
  - In 8-bit mode it is just an internal carry that is also visible. It does not change `Sum` or `Cout`.

The handout's required ports (`A`, `B`, `Cin`, `simd_mode`, `Sum`, `Cout`) are unchanged; `cout0` is purely additive.

## 5. Testbench: independent references

The reference is **plain integer addition in extended width**. No P/G, prefix, XOR or gating equation is used, so a mistake copied into both design and reference cannot hide.

```
ref8   = {1'b0, A} + {1'b0, B} + Cin;             // 9 bits: carry is not lost
ref_lo = {1'b0, A[3:0]} + {1'b0, B[3:0]} + Cin;   // 5 bits
ref_hi = {1'b0, A[7:4]} + {1'b0, B[7:4]};         // 5 bits, carry-in 0
```

| | expected `Sum` | expected `Cout` | expected `cout0` |
|---|---|---|---|
| mode 0 | `ref8[7:0]` | `ref8[8]` | `ref_lo[4]` |
| mode 1 | `{ref_hi[3:0], ref_lo[3:0]}` | `ref_hi[4]` | `ref_lo[4]` |

- `Sum`, `Cout` and `cout0` are each compared with `!==` (X or Z counts as a failure). The testbench counts failing vectors per mode and per signal, and prints the first 10 failures.
- **Exhaustive:** 2 simd_mode × 2 Cin × 256 A × 256 B = **262,144** vectors. The PASS line requires both zero errors **and** exactly 262,144 vectors checked.
- **VCD:** dumping all 262,144 vectors would make a very large file. So the testbench first plays the 10 named corner vectors (section 6) for 10 ns each with the full hierarchy dumped (t = 0 to 100 ns), then calls `$dumpoff`. This preview is **display-only and not counted**. In GTKWave, look at 0 to 100 ns; after 100 ns signals show as x because dumping is off. The real checking is the exhaustive loop.

## 6. Named corner cases

These are **not checked a second time**: the exhaustive loop already checks every vector, and it prints these ones when it reaches them. Expected values were also worked out by hand and agree with the log.

| # | Requirement | mode | A | B | Cin | Sum | Cout | cout0 | Why it matters |
|---|---|---|---|---|---|---|---|---|---|
| 1 | Lower-nibble carry propagation | 0 | 0F | 01 | 0 | 10 | 0 | 1 | carry generated at bit 0 propagates through bits 1-3 and **crosses into CLA1** |
| 2 | Propagation over many bits | 0 | 7F | 01 | 0 | 80 | 0 | 1 | carry runs through 7 positions, across the nibble boundary, stops at bit 7 |
| 3 | Full 8-bit overflow | 0 | FF | 01 | 0 | 00 | 1 | 1 | longest propagate path, result wraps, Cout = 1 |
| 3' | Maximum operands | 0 | FF | FF | 1 | FF | 1 | 1 | 255 + 255 + 1 = 511 = 0x1FF |
| 4 | No carry generated | 0 | 55 | AA | 0 | FF | 0 | 0 | every bit propagates, none generates, so no carry anywhere |
| 4' | All zero | 0 | 00 | 00 | 0 | 00 | 0 | 0 | trivial no-carry case |
| 5 | Dual mode, lower-lane carry blocked | 1 | 0F | 01 | 0 | 00 | 0 | 1 | same operands as #1: lane 0 = F+1 = 0x10, carry shows on cout0 but **does not reach lane 1** (compare Sum = 10 in mode 0) |
| 6 | Dual mode, both lanes carry independently | 1 | FF | 11 | 0 | 00 | 1 | 1 | lane 0: F+1 = 0x10, lane 1: F+1 = 0x10. Both carries out, neither affects the other (mode 0 would give 0x110) |
| 7 | Cin = 1, 8-bit | 0 | FF | 00 | 1 | 00 | 1 | 1 | Cin alone ripples through all 8 bits |
| 7' | Cin = 1, dual mode | 1 | FF | 00 | 1 | F0 | 0 | 1 | Cin only affects lane 0. Lane 1 stays F + 0 = F |

Rows 3', 4', 7' are extra cases beyond the seven required. Cases 3', 7 and 7' also cover the "Cin = 1" requirement. Of course, the exhaustive loop includes all 131,072 Cin = 1 vectors.

## 7. Simulation results

**Tool:** Icarus Verilog version 12.0 (stable). **Compiler warnings:** none (exit 0). **Simulator exit status:** 0.

**Exact commands** (my run, from `02_verilog/`):
```
iverilog -g2005 -Wall -o sim/sim_simd_adder8_core.out rtl/pg_block4.v rtl/prefix_ks4.v rtl/sum_block4.v rtl/cla4_core.v rtl/carry_gate.v rtl/simd_adder8_core.v tb/tb_simd_adder8_core.v
cd sim
vvp sim_simd_adder8_core.out > tb_simd_adder8_core.log
```
`cla4_core` is built from `pg_block4`, `prefix_ks4` and `sum_block4`, so those three files must be on the command line too.

**Output** (`sim/tb_simd_adder8_core.log`):
```
VCD info: dumpfile tb_simd_adder8_core.vcd opened for output.
Named corner cases (hit and checked inside the exhaustive loop):
  [ 6] mode=0 A=00 B=00 Cin=0 : Sum=00 Cout=0 cout0=0 | exp 00 0 0  ok
  [ 1] mode=0 A=0f B=01 Cin=0 : Sum=10 Cout=0 cout0=1 | exp 10 0 1  ok
  [ 5] mode=0 A=55 B=aa Cin=0 : Sum=ff Cout=0 cout0=0 | exp ff 0 0  ok
  [ 2] mode=0 A=7f B=01 Cin=0 : Sum=80 Cout=0 cout0=1 | exp 80 0 1  ok
  [ 3] mode=0 A=ff B=01 Cin=0 : Sum=00 Cout=1 cout0=1 | exp 00 1 1  ok
  [ 9] mode=0 A=ff B=00 Cin=1 : Sum=00 Cout=1 cout0=1 | exp 00 1 1  ok
  [ 4] mode=0 A=ff B=ff Cin=1 : Sum=ff Cout=1 cout0=1 | exp ff 1 1  ok
  [ 7] mode=1 A=0f B=01 Cin=0 : Sum=00 Cout=0 cout0=1 | exp 00 0 1  ok
  [ 8] mode=1 A=ff B=11 Cin=0 : Sum=00 Cout=1 cout0=1 | exp 00 1 1  ok
  [10] mode=1 A=ff B=00 Cin=1 : Sum=f0 Cout=0 cout0=1 | exp f0 0 1  ok
---------------------------------------------------------------
vectors checked : 262144 (mode0 131072, mode1 131072)
failing vectors : 0 (mode0 0, mode1 0)
per-signal errs : Sum 0, Cout 0, cout0 0
PASS: simd_adder8_core, 262144/262144 vectors correct
tb/tb_simd_adder8_core.v:154: $finish called at 524388000 (1ps)
```
The bracketed numbers are the testbench's internal IDs, printed in loop order. Map to section 6: [1]=#1, [2]=#2, [3]=#3, [4]=#3', [5]=#4, [6]=#4', [7]=#5, [8]=#6, [9]=#7, [10]=#7'.

**Mutation tests** (scratch copies only; project files untouched). Each deliberate bug must be caught:

| Deliberate bug | Result | Why that count |
|---|---|---|
| CLA1 `.Cin(cout0)`: gate bypassed | FAIL, 65,536 (all in mode 1) | mode-1 vectors where lane 0 carries: (120 + 136) × 256 = 65,536 |
| CLA1 `.Cin(1'b0)`: carry never crosses | FAIL, 65,536 (all in mode 0) | same set of vectors, now wrong in mode 0 |
| gate polarity inverted (`cout0 & simd_mode`) | FAIL, 131,072 (65,536 per mode) | both errors above at once |

(120 and 136 are the numbers of 4-bit (A, B) pairs that carry out with Cin = 0 and Cin = 1.) Each bug is wrong in exactly the mode it should be, which shows the mode-0 and mode-1 references are really independent.

## 8. What this functional simulation does **not** prove

It is a zero-delay check of the Boolean function only. It says **nothing** about:
- transistor-level **delay** (critical path, including the extra gate between CLA0 and CLA1),
- **power** (average, switching, leakage),
- **area** and **layout** (Magic, DRC/LVS),
- **post-layout performance** (parasitic R/C, PDP, EDP).

The Part II.4 delay and power penalty must come from NGSPICE simulation of the transistor-level SIMD core versus the baseline (`docs/notes_08b_baseline_adder8_core.md`), using the project's `TSMC_180nm.txt` model file. No such result exists yet.

## 9. How to run on your PC (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_simd_adder8_core.out rtl\pg_block4.v rtl\prefix_ks4.v rtl\sum_block4.v rtl\cla4_core.v rtl\carry_gate.v rtl\simd_adder8_core.v tb\tb_simd_adder8_core.v
cd sim
vvp sim_simd_adder8_core.out | Tee-Object -FilePath tb_simd_adder8_core.log
gtkwave tb_simd_adder8_core.vcd
cd ..
```
The run takes a few seconds (262,144 vectors). cmd.exe: replace the `vvp` line with `vvp sim_simd_adder8_core.out > tb_simd_adder8_core.log` then `type tb_simd_adder8_core.log`.

README was not changed.
