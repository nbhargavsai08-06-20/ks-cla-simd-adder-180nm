# Module 2 of 9: `prefix_ks4` (CLA block, Kogge-Stone prefix network)
Bhargav Sai N, 2025102032 · Step 2, Verilog

Files (relative to `02_verilog/`):
- `rtl/prefix_ks4.v`: design
- `tb/tb_prefix_ks4.v`: testbench
- `docs/notes_02_prefix_ks4.md`: this note
- `sim/sim_prefix_ks4.out`, `sim/tb_prefix_ks4.vcd`, `sim/tb_prefix_ks4.log`: generated outputs

Status: **written and functionally verified (zero-delay, Icarus Verilog 12.0): 1536/1536 PASS, no warnings. Waiting for your review before `sum_block4`.**

The interface, equations, names and carry mapping are exactly as you specified, following review §1. Nothing in the architecture or indexing was changed.

---

## 1. Purpose of each prefix level

A carry into bit k is "1" if some position at or below k−1 generates and every position above it, up to k−1, propagates. Computing that directly needs big gates (Candidate A). The prefix tree instead builds it by **doubling the span** of each group at every level. Group (i:j) means "elements i down to j acting as one block".

| Level | Span | What it does | Result |
|---|---|---|---|
| L1 | 1 | Each element merges with its right-hand neighbour, giving groups of 2 | finishes **c1** (group 1:0 already reaches index 0) |
| L2 | 2 | Groups of 2 merge with groups 2 positions lower, giving groups of up to 4 | finishes **c2** (2:0) and **c3** (3:0) |
| L3 | 4 | Group 4:1 merges with element 0 | finishes **c4** (4:0) |

Five elements need ⌈log₂5⌉ = 3 levels. That is the logarithmic depth Kogge-Stone gives (W&H §11.2.2.8, eq. 11.19).

## 2. Every intermediate signal

`Gi_j` = 1 means "the block of elements i..j produces a carry out on its own". `Pi_j` = 1 means "the block passes an incoming carry straight through".

| Signal | Level | Cell | Equation | Meaning | Feeds |
|---|---|---|---|---|---|
| `G1_0` | L1 | gray | g[1] \| p[1]·g[0] | carry out of bit 0, including cin | `c[0]`, and L2 `G3_0` |
| `G2_1` | L1 | black | g[2] \| p[2]·g[1] | bits 1..0 generate a carry by themselves | L2 `G2_0`, `G4_1` |
| `P2_1` | L1 | black | p[2]·p[1] | bits 1..0 both propagate | L2 `G2_0`, `P4_1` |
| `G3_2` | L1 | black | g[3] \| p[3]·g[2] | bits 2..1 generate | L2 `G3_0` |
| `P3_2` | L1 | black | p[3]·p[2] | bits 2..1 propagate | L2 `G3_0` |
| `G4_3` | L1 | black | g[4] \| p[4]·g[3] | bits 3..2 generate | L2 `G4_1` |
| `P4_3` | L1 | black | p[4]·p[3] | bits 3..2 propagate | L2 `G4_1`, `P4_1` |
| `G2_0` | L2 | gray | G2_1 \| P2_1·g[0] | carry out of bit 1 | `c[1]` |
| `G3_0` | L2 | gray | G3_2 \| P3_2·G1_0 | carry out of bit 2 | `c[2]` |
| `G4_1` | L2 | black | G4_3 \| P4_3·G2_1 | bits 3..0 (operand only) generate | L3 `G4_0` |
| `P4_1` | L2 | black | P4_3·P2_1 | all four operand bits propagate | L3 `G4_0` |
| `G4_0` | L3 | gray | G4_1 \| P4_1·g[0] | carry out of bit 3 = Cout | `c[3]` |

(Operand bit = prefix index − 1, frozen convention.) The cell count matches review §1.2: 4 gray and 4 black cells.

Why `p[0]` is unused: only gray cells touch index 0, and a gray cell needs only G0:0. Part B of the testbench confirms that changing `p[0]` never changes `c`.

**Transistor mapping:** each `wire` line carries a comment with its SPICE gate (rows 5–16 of review §2.3). Example: `G1_0` → `OAI21(gb1; pb1, cin_b)`, true output. Positive-logic Verilog and the polarity plan are the same Boolean functions. The full polarity netlist was already brute-force checked against a+b+cin in the review.

### Verilog notes
- `wire G1_0 = ...;` declares a net and attaches a continuous assignment in one line. It's equivalent to `wire G1_0; assign G1_0 = ...;`. These are 1-bit by default, which is correct for single cells.
- `|` and `&` on 1-bit operands are bitwise OR/AND. Precedence: `&` binds tighter than `|`, but I used brackets anyway for readability.
- `` `default_nettype none `` turns a misspelled intermediate name (e.g. `G21` instead of `G2_1`) into a compile error instead of a silent new 1-bit wire. This is exactly the kind of bug a prefix tree invites.
- Synthesizable: only nets, continuous assigns and bitwise operators.

## 3. Carry output mapping

| Output bit | Carry | Prefix term | Meaning |
|---|---|---|---|
| `c[0]` | c1 | G1:0 | carry into operand bit 1 |
| `c[1]` | c2 | G2:0 | carry into operand bit 2 |
| `c[2]` | c3 | G3:0 | carry into operand bit 3 |
| `c[3]` | c4 | G4:0 | Cout |

c0 = cin is **not** in `c[3:0]`. The sum block will take it from `g[0]` (or the cin input) directly.

## 4. Testbench and its independent reference

Two parts, both exhaustive. Neither uses the DUT's prefix equations.

**Part A, 512 vectors (your required test).** For every {cin, a, b}:
- **Stimulus:** the testbench builds the five-element g/p vectors itself, from each bit's arithmetic sum (2 → generate, 1 → propagate). `pg_block4` is *not* instantiated, so a fault can only come from `prefix_ks4`.
- **Reference:** for k = 1..4, `partial = (a & mask) + (b & mask) + cin` with `mask` = k ones, and the expected c_k is bit k of `partial`. That is literally "the carry after adding the lowest k bits", using integer addition and no AND/OR carry logic.

**Part B, 1024 vectors (extra robustness).** Every raw combination of `g[4:0]` and `p[4:0]`, including ones `pg_block4` can never produce (g = p = 1 at a bit, or p[0] = 1).
- **Reference:** the *serial ripple recurrence* `c(i+1) = g(i) | p(i)·c(i)`, run bit by bit in a loop. This is a different algorithm from the tree, so passing proves the tree equals ripple carry for any g/p (the associativity argument of Brent & Kung [P2]). It also proves `p[0]` has no effect.

Both parts compare with `!==`, so an X or Z output counts as a failure. The testbench prints PASS/FAIL with vector counts and dumps `tb_prefix_ks4.vcd`.

**Testbench sanity check (mutation tests), done on scratch copies only:**
| Deliberate bug | Result |
|---|---|
| `G3_0` uses `g[1]` instead of `G1_0` (a classic index slip that ignores cin) | `FAIL: 40 errors` (A: 32, B: 8) |
| `G4_0 = G4_1` (cin → Cout path deleted) | `FAIL: 18 errors` (A: 16, B: 2) |

The 16 in the second row is expected: the missing term only matters when all four bits propagate (2⁴ = 16 operand pairs) and cin = 1, i.e. **the handout's worst-case vector family**. So the testbench specifically covers the critical-path case.

## 5. Simulation results (Icarus Verilog 12.0, `-g2005 -Wall`, zero-delay)

Compile produced **no warnings**. Output (`sim/tb_prefix_ks4.log`):
```
---- sample vectors: c[3:0] = {c4,c3,c2,c1} ----
A=1111 B=0000 cin=0 : c=0000  (expect 0000)
A=1111 B=0000 cin=1 : c=1111  (expect 1111, carry runs through all levels)
A=1111 B=0001 cin=0 : c=1111  (expect 1111)
A=1111 B=1111 cin=0 : c=1111  (expect 1111, all generate)
A=0000 B=0000 cin=0 : c=0000  (expect 0000)
--------------------------------------------------
Part A (arithmetic reference, valid P/G) : 512 vectors, 0 errors
Part B (ripple reference, all raw g/p)   : 1024 vectors, 0 errors
PASS: prefix_ks4, 1536/1536 vectors correct
```
Line 2 is the handout's Part I.9 worst case: cin 0→1 with A=1111, B=0000 flips **all four carries**. That's the transition we'll time in SPICE later. **This simulation shows only that the logic flips correctly, not how long it takes.**

## 6. How to run (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_prefix_ks4.out rtl\prefix_ks4.v tb\tb_prefix_ks4.v
cd sim
vvp sim_prefix_ks4.out | Tee-Object -FilePath tb_prefix_ks4.log
gtkwave tb_prefix_ks4.vcd
cd ..
```
cmd.exe: same, but replace the `vvp` line with `vvp sim_prefix_ks4.out > tb_prefix_ks4.log` then `type tb_prefix_ks4.log`.

In GTKWave, under `tb_prefix_ks4` → `dut`, add `g`, `p`, `c` and the internal wires (`G1_0` … `G4_0`) to see each level switch.

## 7. Connection to the next modules (not written yet)
```
prefix_ks4.c[2:0] (c1..c3) ──► sum_block4   (s1 = p[2]^c1, s2 = p[3]^c2, s3 = p[4]^c3)
g[0] = cin                 ──► sum_block4   (s0 = p[1]^cin)
prefix_ks4.c[3]   (c4)     ──► cla4_core.cout
```

## Notes for your review
1. I added **Part B** (raw g/p, ripple reference) beyond your Part A requirement. It's separate, reported separately, and can be removed if you'd rather keep the testbench minimal.
2. `README.md` was **not** updated, per your "do not modify existing documentation". Its "Current contents" table doesn't list `prefix_ks4` yet. Tell me if I may update it.
3. The generated `sim/` files were produced in my environment with the same Icarus version and copied into your `sim\` folder. Re-running the commands above regenerates them.
