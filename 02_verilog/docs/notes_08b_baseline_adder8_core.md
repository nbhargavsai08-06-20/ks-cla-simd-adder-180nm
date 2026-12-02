# Module 8, part B: `baseline_adder8_core` (ordinary 8-bit core)
Bhargav Sai N, 2025102032 · Step 2, Verilog (Part II baseline)

Files created (relative to `02_verilog/`):
- `rtl/baseline_adder8_core.v`: design
- `tb/tb_baseline_adder8_core.v`: testbench
- `docs/notes_08b_baseline_adder8_core.md`: this note
- `sim/sim_baseline_adder8_core.out`, `sim/tb_baseline_adder8_core.log`, `sim/tb_baseline_adder8_core.vcd`: generated outputs

Reused unchanged (read-only): `rtl/cla4_core.v` (with `pg_block4.v`, `prefix_ks4.v`, `sum_block4.v`). `carry_gate.v` is **not** used.

Status: **written and functionally verified: 131,072/131,072 vectors PASS, no compiler warnings. Waiting for your review before Module 9.**

---

## 1. Purpose

Part II.4 asks for the delay and power **penalty of reconfigurability**. A penalty needs something to compare against: the same 8-bit adder without the ability to split. This core is that baseline (approved Step 2 decision Q4: a separate baseline core).

The two cores are built to differ in **exactly one thing**, the gating cell:

| | `simd_adder8_core` | `baseline_adder8_core` |
|---|---|---|
| CLA instances | 2 × `cla4_core` | 2 × `cla4_core` (same) |
| CLA1 carry-in | `cin1 = cout0 & ~simd_mode` (via `carry_gate`) | `cout0` (plain wire) |
| `simd_mode` input | yes | **no** |
| Function | 8-bit or 2 × 4-bit | always 8-bit |

So any later difference in measured delay, power or area between the two can be attributed to the gate (and the `simd_mode` load), not to some other design change.

## 2. Structure

```
A[3:0],B[3:0],Cin --> [ u_cla0 : cla4_core ] --Sum[3:0]
                              | Cout
                            cout0 --------+--------------------> cout0 (port)
                                          | (wire)
A[7:4],B[7:4] ------------------> [ u_cla1 : cla4_core ] --Sum[7:4]
                                          | Cout
                                         Cout (port)
```

| Instance | A | B | Cin | Sum | Cout |
|---|---|---|---|---|---|
| `u_cla0` | `A[3:0]` | `B[3:0]` | `Cin` | `Sum[3:0]` | `cout0` |
| `u_cla1` | `A[7:4]` | `B[7:4]` | `cout0` | `Sum[7:4]` | `Cout` |

Named port connections, no `+` operator, no `carry_gate`, no `simd_mode`.

## 3. Why `cout0` connects directly to the upper CLA

In an ordinary 8-bit adder the carry out of bit 3 **must always** reach bit 4; there is no mode in which it should be blocked. So the shortest connection is a wire. Anything placed on it would only add delay on the inter-block carry path, which is on the critical path of a block-ripple adder (CLA0's carry tree → CLA1's carry tree). This makes the baseline the fastest possible two-CLA 8-bit structure, which is the fair reference for measuring the SIMD penalty.

Transistor-level note (conceptual, not visible in Verilog): CLA1 needs its carry-in in both polarities (G-B dual-rail decision). In the baseline, cin1 = cout0 and cin1_b = INV(cout0). In the SIMD core the complemented rail is NAND2(cout0, simd_mode_b) instead. **This is only a stage-count expectation [Est]; no sizing or SPICE result exists yet.**

## 4. `Cout` versus `cout0`

- **`Cout`** is the carry out of bit 7, the 8-bit adder's carry-out (handout output).
- **`cout0`** is the carry out of bit 3 (CLA0's c4). **It is an additional output beyond the basic handout interface** (decision Q1). In the baseline it is only an observable internal carry; it is kept so both cores expose the same signals and can share comparison test setups.

## 5. Testbench: independent reference

```
ref8   = {1'b0, A} + {1'b0, B} + Cin;             // 9 bits -> Sum = ref8[7:0], Cout = ref8[8]
ref_lo = {1'b0, A[3:0]} + {1'b0, B[3:0]} + Cin;   // 5 bits -> cout0 = ref_lo[4]
```
Plain integer addition in extended width; no P/G or prefix equations.

- `Sum`, `Cout`, `cout0` each checked with `!==`; failing vectors counted (total and per signal); first 10 failures printed.
- **Exhaustive:** 2 Cin × 256 A × 256 B = **131,072** vectors. PASS requires zero errors and exactly 131,072 vectors checked.
- **VCD:** display-only preview of the 8 named vectors (10 ns each, t = 0 to 80 ns, full hierarchy), then `$dumpoff`; the checked exhaustive run is not dumped, to keep the file small.

**Named corner cases** (checked once, inside the exhaustive loop; printed when hit; hand values agree with the log):

| # | Requirement | A | B | Cin | Sum | Cout | cout0 |
|---|---|---|---|---|---|---|---|
| 1 | Lower-nibble carry propagation | 0F | 01 | 0 | 10 | 0 | 1 |
| 2 | Propagation over many bits | 7F | 01 | 0 | 80 | 0 | 1 |
| 3 | Full 8-bit overflow | FF | 01 | 0 | 00 | 1 | 1 |
| 3' | Maximum operands | FF | FF | 1 | FF | 1 | 1 |
| 4 | No carry generated | 55 | AA | 0 | FF | 0 | 0 |
| 4' | All zero | 00 | 00 | 0 | 00 | 0 | 0 |
| — | Both nibbles carry (8-bit view of SIMD case 6) | FF | 11 | 0 | 10 | 1 | 1 |
| 7 | Cin = 1 rippling all 8 bits | FF | 00 | 1 | 00 | 1 | 1 |

The dual-mode cases (SIMD #5, #6) do not apply to the baseline, which has no dual mode. Row "—" uses the same operands as SIMD case 6 so the two results can be compared: 0x110 here, versus two separate 0x10 lane results in SIMD dual mode.

## 6. Simulation results

**Tool:** Icarus Verilog version 12.0 (stable). **Compiler warnings:** none (exit 0). **Simulator exit status:** 0.

**Exact commands** (my run, from `02_verilog/`):
```
iverilog -g2005 -Wall -o sim/sim_baseline_adder8_core.out rtl/pg_block4.v rtl/prefix_ks4.v rtl/sum_block4.v rtl/cla4_core.v rtl/baseline_adder8_core.v tb/tb_baseline_adder8_core.v
cd sim
vvp sim_baseline_adder8_core.out > tb_baseline_adder8_core.log
```

**Output** (`sim/tb_baseline_adder8_core.log`):
```
VCD info: dumpfile tb_baseline_adder8_core.vcd opened for output.
Named corner cases (hit and checked inside the exhaustive loop):
  [6] A=00 B=00 Cin=0 : Sum=00 Cout=0 cout0=0 | exp 00 0 0  ok
  [1] A=0f B=01 Cin=0 : Sum=10 Cout=0 cout0=1 | exp 10 0 1  ok
  [5] A=55 B=aa Cin=0 : Sum=ff Cout=0 cout0=0 | exp ff 0 0  ok
  [2] A=7f B=01 Cin=0 : Sum=80 Cout=0 cout0=1 | exp 80 0 1  ok
  [3] A=ff B=01 Cin=0 : Sum=00 Cout=1 cout0=1 | exp 00 1 1  ok
  [7] A=ff B=11 Cin=0 : Sum=10 Cout=1 cout0=1 | exp 10 1 1  ok
  [8] A=ff B=00 Cin=1 : Sum=00 Cout=1 cout0=1 | exp 00 1 1  ok
  [4] A=ff B=ff Cin=1 : Sum=ff Cout=1 cout0=1 | exp ff 1 1  ok
---------------------------------------------------------------
vectors checked : 131072
failing vectors : 0
per-signal errs : Sum 0, Cout 0, cout0 0
PASS: baseline_adder8_core, 131072/131072 vectors correct
tb/tb_baseline_adder8_core.v:125: $finish called at 262224000 (1ps)
```
Testbench IDs → table rows: [1]=#1, [2]=#2, [3]=#3, [4]=#3', [5]=#4, [6]=#4', [7]=row "—", [8]=#7.

**Mutation tests** (scratch copies only):

| Deliberate bug | Result |
|---|---|
| CLA1 `.Cin(1'b0)`: carry never crosses the nibble | FAIL, 65,536 vectors (exactly those where the lower nibble carries) |
| CLA1 `.Cin(Cin)`: wrong carry source | FAIL, 61,440 vectors (wrong only where cout0 ≠ Cin) |
| A nibbles swapped between the two CLAs | FAIL, 122,880 vectors |

## 7. What this functional simulation does **not** prove

Zero-delay functional check only. It does **not** show transistor delay, power, area, layout, or post-layout performance. The baseline's role is as the reference for those measurements in NGSPICE (with `TSMC_180nm.txt`) and Magic later. No such result exists yet.

## 8. How to run on your PC (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_baseline_adder8_core.out rtl\pg_block4.v rtl\prefix_ks4.v rtl\sum_block4.v rtl\cla4_core.v rtl\baseline_adder8_core.v tb\tb_baseline_adder8_core.v
cd sim
vvp sim_baseline_adder8_core.out | Tee-Object -FilePath tb_baseline_adder8_core.log
gtkwave tb_baseline_adder8_core.vcd
cd ..
```
cmd.exe: replace the `vvp` line with `vvp sim_baseline_adder8_core.out > tb_baseline_adder8_core.log` then `type tb_baseline_adder8_core.log`.

README was not changed.
