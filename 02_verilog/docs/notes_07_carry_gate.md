# Module 7 of 9: `carry_gate` (SIMD carry-gating cell)
Bhargav Sai N, 2025102032 · Step 2, Verilog (Part II)

Files created (relative to `02_verilog/`):
- `rtl/carry_gate.v`: design
- `tb/tb_carry_gate.v`: testbench
- `docs/notes_07_carry_gate.md`: this note
- `sim/sim_carry_gate.out`, `sim/tb_carry_gate.vcd`, `sim/tb_carry_gate.log`: generated outputs

Status: **written and functionally verified: 4/4 truth-table rows PASS, no warnings. Waiting for your review before Module 8 (`simd_adder8_core` + baseline).**

---

## 1. Why a carry gate is needed between the two 4-bit CLAs

Part II builds the 8-bit adder from **two instances** of our 4-bit `cla4_core`: CLA0 for bits 3:0 and CLA1 for bits 7:4. The only signal linking them is the **inter-block carry**: CLA0's carry-out (`cout0`) feeds CLA1's carry-in (`cin1`).
- For an **8-bit** addition that link must exist: e.g. 0x0F + 0x01 overflows the lower nibble, and the carry has to reach bit 4.
- For **two independent 4-bit** additions (SIMD, e.g. INT4 inference; handout Part II with Hennessy & Patterson Ch. 4 §4.3), that same link would **corrupt** the upper lane with a carry from an unrelated lower-lane result.

So one control signal must be able to **connect or cut** that single wire. This one 2-input cell is the entire hardware cost of reconfigurability. That's why Part II.4 measures its delay and power penalty against a baseline where cout0 is wired straight to cin1.

## 2. Boolean equation and truth table

**cin1 = cout0 · ¬simd_mode** (Verilog: `assign cin1 = cout0 & ~simd_mode;`)

| simd_mode | cout0 | cin1 | Meaning |
|---|---|---|---|
| 0 | 0 | 0 | 8-bit mode, CLA0 produced no carry |
| 0 | 1 | **1** | 8-bit mode, carry **passes** into CLA1 |
| 1 | 0 | 0 | dual mode, nothing to block |
| 1 | 1 | **0** | dual mode, carry **blocked** |

This is the same table as `docs/step2_architecture_review.md` §5.1. In words: `simd_mode` acts as an active-high "cut" signal. When it is 0 the cell is a wire (cin1 = cout0); when it is 1 the output is forced to 0.

## 3. How the two SIMD modes work

| | **simd_mode = 0: 8-bit mode** | **simd_mode = 1: dual 4-bit mode** |
|---|---|---|
| CLA0 | adds A[3:0] + B[3:0] + Cin | lane 0: A[3:0] + B[3:0] + Cin |
| gate | cin1 = cout0 | cin1 = 0 |
| CLA1 | adds A[7:4] + B[7:4] + cout0 | lane 1: A[7:4] + B[7:4] + 0 |
| Sum[7:0] | one 8-bit sum | {lane-1 sum, lane-0 sum} |
| Cout (CLA1's carry-out) | carry out of the 8-bit add | lane-1 carry-out |
| cout0 (approved extra port Q1, beyond the handout) | internal carry c4 | lane-0 carry-out (otherwise lost) |

Example, A = 0x0F, B = 0x01, Cin = 0: in mode 0, cout0 = 1 passes, Sum = 0x10. In mode 1, cout0 = 1 is blocked, so lane 0 = 0x0 (with cout0 = 1) and lane 1 = 0x0. These are checked at the 8-bit level in Module 8.

## 4. Why cin1 = 0 in independent-lane mode

In dual mode the two nibbles are **unrelated numbers**. Lane 1 must compute exactly A[7:4] + B[7:4], as if CLA0 weren't there. Forcing cin1 to **0** (not just "disconnecting" it) matters because:
1. 0 is the additive identity: lane 1 then adds with no carry-in, which is the defined behavior (handout: "inter-block carry is forced to 0").
2. A floating, undriven carry-in would be X in simulation and an undefined voltage in silicon. Driving a constant 0 keeps CLA1's inputs well defined.

The handout gives only one external Cin, so lane 1 has **no independent carry-in** of its own in this design. That's a property of the handout's interface, noted in the review §5.2.

## 5. Positive-logic Verilog vs. the chosen G-B transistor implementation (conceptual)

The Verilog above is one positive-logic AND-with-inverted-input. At transistor level we chose **G-B, dual-rail carry-in** (review §3), because CLA1's prefix tree needs its carry-in in **both** polarities (it uses Cin at levels L1 and L3 as complemented and at L2 as true; review §2.3 rows 3–4). Conceptually:

| Signal | Positive-logic Verilog | G-B transistor form |
|---|---|---|
| inverted mode | `~simd_mode` (inside the expression) | simd_mode_b = INV(simd_mode). Static during operation, off the critical path |
| complemented rail | n/a | **cin1_b = NAND2(cout0, simd_mode_b)**, the single gate on the critical carry path |
| true rail | `cin1` | cin1 = INV(cin1_b) |

Equivalence: cin1_b = ¬(cout0 · ¬simd_mode), so INV(cin1_b) = cout0 · ¬simd_mode = `cin1`. That's the same Boolean function, and it was brute-force checked as part of the full 8-bit structure in the review (§3, §5).

In the **baseline** 8-bit adder the same CLA1 dual-rail port is fed as cin1 = cout0 (wire) and cin1_b = INV(cout0). So the penalty Part II.4 measures is, conceptually, NAND2 versus INV on the critical rail. **That is only a stage-count expectation [Est]. No sizing has been chosen and no SPICE result exists yet.**

Note on the earlier mistake: Step 1 had proposed a NOR2 gate here, assuming an inverted cout0. The third mutation test below (`cin1 = ~(cout0 | simd_mode)`) is exactly that kind of polarity slip, and the testbench rejects it.

## 6. Testbench

- Instantiates only `carry_gate`.
- Exhaustive: all **4** combinations of {simd_mode, cout0}.
- **Independent reference:** an explicit truth-table constant `localparam [3:0] TT_CIN1 = 4'b0010`, indexed by {simd_mode, cout0}. No AND/NOT expression is used in the reference.
- `!==` comparison (X/Z would fail), every row printed, PASS/FAIL count, VCD dump.

## 7. Verification

**Tool:** Icarus Verilog version 12.0 (stable). **Compile warnings:** none (exit 0).

**Exact commands** (my run, from `02_verilog/`):
```
iverilog -g2005 -Wall -o sim/sim_carry_gate.out rtl/carry_gate.v tb/tb_carry_gate.v
cd sim
vvp sim_carry_gate.out > tb_carry_gate.log
```
**Output** (`sim/tb_carry_gate.log`):
```
VCD info: dumpfile tb_carry_gate.vcd opened for output.
simd_mode cout0 | cin1 (exp) | mode
    0       0   |  0   (0)  | 8-bit:      no carry
    0       1   |  1   (1)  | 8-bit:      carry passed
    1       0   |  0   (0)  | dual 4-bit: no carry
    1       1   |  0   (0)  | dual 4-bit: carry blocked
---------------------------------------
PASS: carry_gate, 4/4 truth-table rows correct
tb/tb_carry_gate.v:58: $finish called at 20000 (1ps)
```

**Mutation tests** (scratch copies only):
| Deliberate bug | Result |
|---|---|
| `cin1 = cout0 & simd_mode` (mode polarity inverted) | `FAIL: 2 errors in 4` |
| `cin1 = cout0` (no gating, which is the baseline) | `FAIL: 1 errors in 4` (only the "blocked" row differs) |
| `cin1 = ~(cout0 \| simd_mode)` (NOR on true inputs, a polarity slip) | `FAIL: 2 errors in 4` |

## 8. What this test does **not** show

This is a zero-delay functional check of a 2-input Boolean function. It says **nothing** about the gating cell's propagation delay, its input capacitance (the extra load on cout0), its switching power, or its area. Those are exactly the Part II.4 penalty numbers (Δt_pd, ΔP_avg, EDP). They must come from post-layout NGSPICE simulation of the transistor-level cell against the baseline. No such result exists yet.

## 9. How to run on your PC (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_carry_gate.out rtl\carry_gate.v tb\tb_carry_gate.v
cd sim
vvp sim_carry_gate.out | Tee-Object -FilePath tb_carry_gate.log
gtkwave tb_carry_gate.vcd
cd ..
```
cmd.exe: replace the `vvp` line with `vvp sim_carry_gate.out > tb_carry_gate.log` then `type tb_carry_gate.log`.

README was not changed.
