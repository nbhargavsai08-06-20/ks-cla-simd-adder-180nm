# Module 1 of 9: `pg_block4` (Propagate/Generate block)
Bhargav Sai N, 2025102032 · Step 2, Verilog

Files (paths relative to `02_verilog/`): `rtl/pg_block4.v`, `tb/tb_pg_block4.v`; this note is `docs/notes_01_pg_block4.md`; simulation outputs go to `sim/`
Status: **written and functionally verified (zero-delay simulation, Icarus Verilog 12.0). Waiting for your review before `prefix_ks4`.**

---

## 1. Purpose and position

This is the first block of handout Fig. 1(ii): `a, b, cin → [P/G] → P, G → [CLA] → [Sum]`. It computes, for every bit position, whether that position **generates** a carry on its own (both bits 1) or **propagates** an incoming carry (exactly one bit 1).

It also **packs the carry-in into prefix element 0**, so the output is the full five-element vector that the Kogge-Stone tree works on (frozen convention, review §1). That's why `cin` is an input here, matching Fig. 1(ii), where cin also enters the P/G block.

It is purely combinational: no clock and no registers.

## 2. Ports

| Port | Dir | Width | Meaning |
|---|---|---|---|
| `a` | in | 4 | operand A, `a[0]` = LSB |
| `b` | in | 4 | operand B, `b[0]` = LSB |
| `cin` | in | 1 | carry-in c0 |
| `g` | out | 5 | generate, prefix index 0..4 |
| `p` | out | 5 | propagate, prefix index 0..4 |

## 3. Boolean equations

| Prefix index j | g[j] | p[j] |
|---|---|---|
| 0 | cin | 0 |
| 1..4 | a[j−1] · b[j−1] | a[j−1] ⊕ b[j−1] |

Propagate is defined with **XOR**, as in the handout (pᵢ = aᵢ ⊕ bᵢ). This matters because the same p is reused by the sum block (sᵢ = pᵢ ⊕ cᵢ). An OR-based propagate would also give correct carries, but wrong sums.

## 4. Code walkthrough

| Line | Explanation |
|---|---|
| `` `timescale 1ns/1ps `` | Sets simulation time units (`#1` = 1 ns). Delays only exist in the testbench, and the design has none: **zero-delay functional model**. |
| `` `default_nettype none `` | Normally Verilog silently creates a 1-bit wire for any misspelled name. With this, a typo is a compile error. It's reset to `wire` at the end of the file so other files aren't affected. |
| `input wire [3:0] a` | Explicitly sized 4-bit vector, MSB first `[3:0]`, so `a[0]` is the LSB. |
| `output wire [4:0] g` | 5 bits because of the five-element convention. **The Verilog index equals the prefix index**, so `prefix_ks4` can use `g[2]` to mean G2:2 directly. |
| `assign g[0] = cin;` | Continuous assignment: `g[0]` is permanently wired to `cin`, like a physical wire. |
| `assign p[0] = 1'b0;` | `1'b0` = a 1-bit binary constant 0, explicitly sized. P0:0 = 0 means "the carry-in position never propagates anything from below it". |
| `assign g[4:1] = a & b;` | `&` on two 4-bit vectors is a bitwise AND, giving 4 results in parallel. The 4-bit result lands in the 4-bit part-select `g[4:1]`: bit 0 of the result goes to `g[1]`, bit 3 to `g[4]`. Both sides are exactly 4 bits, so there's no silent truncation or zero-padding. |
| `assign p[4:1] = a ^ b;` | Bitwise XOR, same mapping. |

**Synthesizable?** Yes. It uses only continuous assigns, bitwise operators, and constants: no `initial`, no delays.

## 5. Transistor-level mapping (positive-logic Verilog vs. polarity plan)

Per review §2.3 rows 1–4, the SPICE circuit produces the **complements** at level L0:

| Verilog (positive) | Transistor gate | Signal in SPICE | Polarity |
|---|---|---|---|
| `g[j] = a & b` (j=1..4) | NAND2(a, b) | `gb_j` | complemented |
| `p[j] = a ^ b` (j=1..4) | XNOR2(a, b) | `pb_j` | complemented |
| `g[0] = cin` | wire from the cin DFF | `cin` | true |
| (not in this module) | INV after the cin DFF (G-B dual rail) | `cin_b` | complemented |
| `p[0] = 0` | nothing (never used by a gate) | n/a | n/a |

These are mathematically equivalent: gb_j = ¬g[j] and pb_j = ¬p[j]. The whole equivalence (positive-logic equations vs. polarity netlist) was already brute-force checked for all 512 cases in the review. **This Verilog proves the logic. It says nothing about how fast the NAND2/XNOR2 are.**

## 6. Testbench: what each check verifies

`tb/tb_pg_block4.v`:
1. **Exhaustive:** loops over all 2⁹ = 512 combinations of {cin, b, a}. A 9-input block is small enough to test completely, so no input combination is left unverified.
2. **Independent reference:** expected values come from the *arithmetic* sum of the two input bits (sum 2 → generate, sum 1 → propagate), not from `&`/`^`. A mistake in the design's operators therefore can't also hide in the reference.
3. **Element 0:** checks `g[0] == cin` and `p[0] == 0`.
4. **4-state compare (`!==`):** an output that is X (unknown) or Z (undriven) counts as a failure. A plain `!=` would let X slip through.
5. **Self-checking:** prints `PASS`/`FAIL` with an error count, plus every failing vector.
6. **Named vectors** printed for the report, including the handout's worst-case operands (A=1111, B=0000).
7. Dumps `tb_pg_block4.vcd` for GTKWave screenshots. It is written to the folder you run `vvp` from, so run it from `sim/` (see section 9).

Combinational block, so there's no clock or reset and no initial-X issue here. That only appears in the registered wrappers later.

## 7. Results (run by me, Icarus Verilog 12.0, `-g2005 -Wall`, zero-delay)

```
---- sample vectors (prefix index 4..0) ----
A=1111 B=0000 cin=0 : g=00000 p=11110  (all propagate: handout worst case)
A=1111 B=0000 cin=1 : g=00001 p=11110  (only g[0] changes)
A=1111 B=1111 cin=0 : g=11110 p=00000  (all generate)
A=0101 B=1010 cin=0 : g=00000 p=11110
--------------------------------------------
PASS: pg_block4, 512/512 exhaustive vectors correct
```
No compiler warnings.

How to read `p=11110`: bit order is index 4..0. Index 0 is the carry-in element (always 0). Indexes 4..1 are all 1, meaning every operand bit propagates.

**Testbench sanity check (mutation test):** I deliberately broke a copy of the design (`p = a | b` instead of `a ^ b`) and re-ran. The testbench reported `FAIL: 350 errors in 512 vectors`, so it does detect a wrong design. (350 is expected: the bug only shows where some bit has a=b=1, which is 512 × (1 − (3/4)⁴) = 350 cases.) The broken copy was in my scratch area only. Your files contain only the correct version.

Note on the handout's worst-case vector: when cin goes 0→1 with A=1111, B=0000, **only `g[0]` changes**. All `p`/`g` of the operand bits stay constant, exactly as the handout hint says (Part I.9: "Pi and Gi stay unchanged").

## 8. How it connects to `prefix_ks4` (next module, not written yet)

```
pg_block4.g[4:0] ──► prefix_ks4.g[4:0]
pg_block4.p[4:0] ──► prefix_ks4.p[4:0]
pg_block4.p[4:1] ──► sum_block4 (propagates reused for s_k = p[k+1] ^ c[k])
```
`prefix_ks4` will use the frozen level-1/2/3 equations (review §1.2) directly on these indices. For example, its first gray cell is `G1_0 = g[1] | (p[1] & g[0])`. No index translation is needed anywhere.

## 9. How to run on your PC

From `C:\Sem 3\vlsi_pro\02_verilog\` (PowerShell):
```
iverilog -g2005 -Wall -o sim\sim_pg_block4.out rtl\pg_block4.v tb\tb_pg_block4.v
cd sim
vvp sim_pg_block4.out | Tee-Object -FilePath tb_pg_block4.log
gtkwave tb_pg_block4.vcd
cd ..
```
The executable, the VCD and the log all end up in `sim\`. (Commands for cmd.exe are in `README.md`.)
You should see the same `PASS` line. In GTKWave, add `a`, `b`, `cin`, `g`, `p` from `tb_pg_block4` → `dut`.

## Assumptions made here (please confirm or object)
1. `cin` enters `pg_block4` (as in Fig. 1(ii)) rather than going straight into `prefix_ks4`. This keeps all five prefix elements formed in one place.
2. The G-B `cin_b` rail is **not** a Verilog port. It's a transistor-level signal (review §3). In positive-logic Verilog it would be redundant: it can't be anything except `~cin`, and a separate port would invite inconsistent driving. **Open point for `cla4_core`:** you said "keep `cin` and `cin_b` available to the CLA4 block". In Verilog I propose to show this as a comment plus an internal `wire cin_b = ~cin;` (for documentation and waveform viewing) rather than a second input port. If you want a real `cin_b` input port in `cla4_core`, I'll add one, and the testbench will assert `cin_b == ~cin` on every vector. Decide when we reach `cla4_core`.
