# Module 3 of 9: `sum_block4` (Sum block)
Bhargav Sai N, 2025102032 · Step 2, Verilog

Files (relative to `02_verilog/`):
- `rtl/sum_block4.v`: design
- `tb/tb_sum_block4.v`: testbench
- `docs/notes_03_sum_block4.md`: this note
- `sim/sim_sum_block4.out`, `sim/tb_sum_block4.vcd`, `sim/tb_sum_block4.log`: generated outputs

Status: **written and functionally verified (zero-delay, Icarus Verilog 12.0): 516/516 PASS, no warnings. Waiting for your review before `cla4_core`.**

The interface and equations are exactly as you specified (`p[4:1]`, `cin`, `c[2:0]`, `sum[3:0]`). Indexing and architecture are unchanged.

---

## 1. Why the sum uses XOR

At bit i, three bits are added: aᵢ, bᵢ and the incoming carry Cᵢ. The sum bit is 1 when an **odd** number of them are 1, which is a 3-input XOR: Sᵢ = aᵢ ⊕ bᵢ ⊕ Cᵢ. Since pᵢ = aᵢ ⊕ bᵢ is already computed in the P/G block, this becomes **Sᵢ = pᵢ ⊕ Cᵢ** (handout equation). Two reasons this matters:
- The P/G XOR is **shared**: the same pᵢ serves both the carry tree and the sum, so each bit needs only one extra 2-input XOR.
- It's why propagate is defined with XOR, not OR (`notes_01` §3). With OR-propagate the carries would still be right, but pᵢ ⊕ Cᵢ would give the wrong sum when aᵢ = bᵢ = 1.

## 2. Why sum bit 0 uses Cin directly

The carry **into** operand bit 0 is the external carry-in c0. Nothing below bit 0 can modify it, so it needs no prefix computation. In the five-element convention it's element 0: G0:0 = g[0] = cin. So s0 = p[1] ⊕ cin. This is also the shortest sum path: no carry-tree level in between.

## 3. Why s1 uses c1, s2 uses c2, s3 uses c3

sum[k] needs the carry **into** operand bit k, which is the carry **out of** bits k−1..0 (with cin). By the frozen mapping, that's c_k = G_k:0:

| Sum | Operand bit | Needs carry into it | Signal | Prefix term | Computed at |
|---|---|---|---|---|---|
| sum[0] | 0 | c0 | `cin` | G0:0 | input (no level) |
| sum[1] | 1 | c1 | `c[0]` | G1:0 | L1 |
| sum[2] | 2 | c2 | `c[1]` | G2:0 | L2 |
| sum[3] | 3 | c3 | `c[2]` | G3:0 | L2 |
| (Cout) | n/a | c4 | `prefix_ks4.c[3]` | G4:0 | L3, **not in this module** |

In index form: sum[k] = p[k+1] ⊕ c_k. The **p index is k+1** (prefix index = operand bit + 1), and the c vector index is k−1 because `c[0]` already means c1. The two mutation tests below catch exactly these one-off slips.

**Transistor mapping** (review §2.4, in the comments of each `assign`). In SPICE only p̄ exists, and c2, c3 arrive complemented. So sum[0], sum[1] are XNOR2(p̄, true carry), and sum[2], sum[3] are XOR2(p̄, complemented carry). All four produce **true** sums. They're the same Boolean functions as the positive-logic `^` here.

## 4. Connections to `pg_block4` and `prefix_ks4` (to be wired in `cla4_core`, not written yet)

```
pg_block4.p[4:1] ──► sum_block4.p[4:1]     (same index range, so a direct connection)
pg_block4.g[0]   ──► sum_block4.cin        (= cin; or the cin input directly, same net)
prefix_ks4.c[2:0]──► sum_block4.c[2:0]     (c1, c2, c3)
prefix_ks4.c[3]  ──► cla4_core.cout        (c4, bypasses this module)
```
Because `sum_block4` declares `p` as `[4:1]`, it can be connected to `pg_block4.p[4:1]` with no re-indexing. `p[0]` is simply not connected (it's constant 0 and unused).

## 5. Testbench and results

### Independent reference
For all 512 {A, B, Cin} (plus 4 named vectors, run through the same checked task):
- **p inputs:** p[j] = A[j−1] ^ B[j−1], the same XOR definition as `pg_block4` (the module's input contract, as you specified).
- **c inputs:** **arithmetic**, c_k = bit k of `(A & mask) + (B & mask) + Cin`, where `mask` has k ones. No prefix equations.
- **Expected sum:** `total = A + B + Cin`, and the low 4 bits `total[3:0]`. No XOR is used, so the reference does **not** repeat the DUT's four XOR lines.
- Only `sum_block4` is instantiated, so a failure points at this module alone.
- `!==` comparisons, PASS/FAIL with vector count, VCD dump.

### Verilog concept used: `task`
The testbench has a `task apply_and_check(...)` that drives one vector, computes the reference, and compares. Both the exhaustive loop and the printed samples call it. A task is like a procedure: it can contain delays (`#1`) and assign testbench `reg`s. Testbench-only, not synthesizable.

**Why the task exists (a fault I caught in my own first draft):** my first draft printed the 4 report vectors with hand-typed p/c values, and for 0101 + 0011 I typed the carries wrong (`c=011` instead of `111`). The printout showed sum = 0000 instead of 1000. **The design was fine**, since the exhaustive check had passed: the printed sample was simply unchecked. I fixed it so every printed vector is generated and checked by the same code. Lesson: never type expected values by hand.

### Results (`sim/tb_sum_block4.log`, `-g2005 -Wall`, no warnings)
```
---- sample vectors ----
A=1111 B=0000 Cin=0 : p[4:1]=1111 c[2:0]=000 sum=1111 (exp 1111)       ok
A=1111 B=0000 Cin=1 : p[4:1]=1111 c[2:0]=111 sum=0000 (exp 0000)       ok
A=0101 B=0011 Cin=0 : p[4:1]=0110 c[2:0]=111 sum=1000 (exp 1000)       ok
A=1111 B=1111 Cin=1 : p[4:1]=0000 c[2:0]=111 sum=1111 (exp 1111)       ok
------------------------
PASS: sum_block4, 516/516 vectors correct (512 exhaustive + 4 named)
```
Row 2 is the handout's worst-case transition: p stays 1111, all carries go 0→1, and **all four sum bits flip 1111 → 0000**. Functionally correct. Its *delay* is a SPICE question.

### Mutation tests (scratch copies only)
| Deliberate bug | Result |
|---|---|
| `sum[2] = p[3] ^ c[0]` (wrong carry: c1 instead of c2) | `FAIL: 128 errors in 516` |
| `sum[0] = p[1]` (carry-in ignored) | `FAIL: 258 errors in 516` (all cin = 1 cases, plus 2 named vectors) |

## 6. How to run (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_sum_block4.out rtl\sum_block4.v tb\tb_sum_block4.v
cd sim
vvp sim_sum_block4.out | Tee-Object -FilePath tb_sum_block4.log
gtkwave tb_sum_block4.vcd
cd ..
```
cmd.exe: replace the `vvp` line with `vvp sim_sum_block4.out > tb_sum_block4.log` then `type tb_sum_block4.log`.

## Notes for your review
1. `README.md` is still not updated (existing doc, per your instruction). It doesn't list modules 2–3.
2. Behavioral only: no delay, power, or timing information comes from this simulation.
