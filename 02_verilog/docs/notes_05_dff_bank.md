# Module 5 of 9: `dff_bank` (parameterized D flip-flop bank)
Bhargav Sai N, 2025102032 · Step 2, Verilog

Files created (relative to `02_verilog/`):
- `rtl/dff_bank.v`: design
- `tb/tb_dff_bank.v`: testbench
- `docs/notes_05_dff_bank.md`: this note
- `sim/sim_dff_bank.out`, `sim/tb_dff_bank.vcd`, `sim/tb_dff_bank.log`: generated outputs

Status: **written and functionally verified: 3120/3120 checks PASS for WIDTH = 9 and WIDTH = 5, no warnings. Waiting for your review before Module 6 (`cla4_reg`).**

> **Important:** this is a *behavioral* flip-flop model. It has **zero clock-to-Q delay and no setup or hold window**. Nothing in this module or its testbench measures or characterizes setup time, hold time or clock-to-Q delay.

---

## 1. What a D flip-flop stores

A D flip-flop stores **one bit**. Its output Q shows the value that input D had at the moment of the last active clock edge, and keeps showing it until the next active edge, regardless of what D does in between. It is the basic memory element of synchronous logic: it turns a continuously changing signal into a value that is sampled once per clock cycle and held for one cycle.

`dff_bank #(WIDTH)` is simply WIDTH independent flip-flops sharing one clock: bit i of `q` stores bit i of `d`.

## 2. Positive-edge-triggered behavior

`always @(posedge clk)` means the block runs **only at a rising edge** of `clk` (0→1). So:
- at a rising edge, `q` takes the current `d`;
- while `clk` is high, low, or falling, `q` does **not** change, even if `d` changes.

That is the difference from a **latch**, which is *transparent* (Q follows D) for the whole time the clock is high. The testbench checks this explicitly (it changes D while clk is high, see §6), and a mutation test with a latch fails (§7).

**No reset (approved Q3):** there's no way to force `q` to a known value, so in simulation `q` is **X (unknown) until the first rising edge**. The testbench checks for exactly that, so the "no reset" behavior is documented rather than hidden. Real TSPC flip-flops also power up in an unknown state.

## 3. Why `<=` (nonblocking) and not `=` (blocking)

- `=` (blocking): the assignment happens **immediately**, and the next statement already sees the new value.
- `<=` (nonblocking): the right-hand side is **read now**, but the left-hand side is **updated at the end of the time step**, after every `always @(posedge clk)` block has read its inputs.

Real flip-flops on the same clock edge all sample their inputs at the same instant, *before* any of them changes. Nonblocking models exactly that. A quick demo I ran (two flip-flops in a chain, d = 1, scratch file only):
```
after 1st edge: nonblocking q1=1 q2=0 | blocking q1=1 q2=1
after 2nd edge: nonblocking q1=1 q2=1 | blocking q1=1 q2=1
```
With `<=`, the 1 needs **two** edges to reach q2, which is correct for a 2-stage pipeline. With `=`, it reaches q2 after **one** edge: the "pipeline" collapsed, and the result can also depend on the order the simulator happens to run the blocks in. Rule: **`<=` in clocked `always` blocks, `=` / `assign` for combinational logic.** In `dff_bank` alone the two would behave the same, but `cla4_reg` will chain an input bank, the adder, and an output bank on one clock, which is where the difference matters.

## 4. Why the project needs 9 input DFFs and 5 output DFFs

Handout Fig. 1(i)/(iii): inputs are available before a rising edge, and the result must appear at the **next** rising edge. That needs a register at both ends of the adder:

| Bank | Width | Bits | Role |
|---|---|---|---|
| input | **9** | A[3:0] (4) + B[3:0] (4) + Cin (1, **TA-confirmed**) | launches the operands at edge k, so they're stable for the whole cycle |
| output | **5** | Sum[3:0] (4) + Cout (1) | captures the result at edge k+1, so it's stable for the next stage |

The combinational `cla4_core` sits between them. Its delay (plus flip-flop overhead) is what limits the clock period. For Part II the same module will be used as 18 inputs (A[7:0], B[7:0], Cin, SIMD_MODE; approved Q2) and 10 outputs (Sum[7:0], Cout, cout0; approved Q1).

## 5. Functional DFF simulation vs. transistor-level DFF characterization

| | This module (Verilog, behavioral) | TSPC flip-flop (NGSPICE, Step 3) |
|---|---|---|
| Clock-to-Q delay | exactly 0 | finite, measured: t_pcq and t_ccq |
| Setup time | none: D can change right up to the edge | finite: D must be stable t_setup **before** the edge |
| Hold time | none | finite (can be ≈0 or negative): D must stay stable t_hold **after** the edge |
| What D changing near the edge does | always captured cleanly | wrong capture or metastability if setup/hold are violated |
| Depends on sizing, load, VDD, corner | no | yes |
| What it proves | correct cycle-level behavior: which value appears on which edge | real timing numbers for f_max (handout I.4, I.10) |

**The actual t_setup, t_hold and t_clk-to-Q values must come from the transistor-level TSPC flip-flop simulated in NGSPICE** with the TSMC 180 nm models (method: W&H §10.4.2, sweeping the D-to-clock offset and watching where clk-to-Q degrades or the capture fails). Those are the numbers that go into f_max = 1/(t_pd,max + t_setup + t_hold) (handout) and T_c ≥ t_pcq + t_pd + t_setup (W&H eq. 10.1). **No timing number can be taken from this Verilog simulation.**

In the testbench, D is always changed **far** from the rising edge (4 ns before and 2 ns after, with a 10 ns period). That's deliberate: in a zero-delay model a change exactly at the edge would only test simulator event ordering, not hardware behavior.

## 6. Testbench: what is checked

Two instances: `dff_bank #(.WIDTH(9))` (models {Cin, B, A}) and `dff_bank #(.WIDTH(5))` (models {Cout, Sum}), on one 10 ns clock (rising edges at 5, 15, 25 … ns).

Per cycle (task `run_cycle`, started at a falling edge):
| Time | Action / check | What it proves |
|---|---|---|
| edge − 5 ns | drive new pattern on D | n/a |
| edge − 1 ns | **q still = previous pattern** | D changed, no rising edge, so no change (clk low) |
| edge + 1 ns | **q = new pattern** | captured on the rising edge |
| edge + 2 ns | drive **~pattern** on D | n/a |
| edge + 3 ns | **q still = pattern** | D changed while clk is high, so no change (not a latch) |

Plus, before the first edge: **q === X** on both banks (no reset).

Naming note: the check labels say "no change" rather than "hold" on purpose, so they aren't confused with **hold time** (a timing parameter this model doesn't have).

Patterns: all-ones, all-zeros, alternating 1_0101_0101 and 0_1010_1010, single 1 at LSB, single 1 at MSB, and A=B=1111/Cin=0, followed by **all 512 values** of the 9-bit bank (the 5-bit bank gets the low 5 bits, so every 5-bit value 16 times). Every comparison is `!==` (X/Z count as errors). Named-pattern lines are printed and checked by the same code.

## 7. Verification

**Tool:** Icarus Verilog version 12.0 (stable). **Compile:** `-g2005 -Wall`, exit 0, **no warnings**.

Exact commands (my run, from `02_verilog/`):
```
iverilog -g2005 -Wall -o sim/sim_dff_bank.out rtl/dff_bank.v tb/tb_dff_bank.v
cd sim
vvp sim_dff_bank.out > tb_dff_bank.log
```
Output (`sim/tb_dff_bank.log`):
```
VCD info: dumpfile tb_dff_bank.vcd opened for output.
---- named patterns (checked) ----
t= 18.0 ns  d9 was 111111111 -> q9=111111111   d5 was 11111 -> q5=11111        ok
t= 28.0 ns  d9 was 000000000 -> q9=000000000   d5 was 00000 -> q5=00000        ok
t= 38.0 ns  d9 was 101010101 -> q9=101010101   d5 was 10101 -> q5=10101        ok
t= 48.0 ns  d9 was 010101010 -> q9=010101010   d5 was 01010 -> q5=01010        ok
t= 58.0 ns  d9 was 000000001 -> q9=000000001   d5 was 00001 -> q5=00001        ok
t= 68.0 ns  d9 was 100000000 -> q9=100000000   d5 was 10000 -> q5=10000        ok
t= 78.0 ns  d9 was 011111111 -> q9=011111111   d5 was 01111 -> q5=01111        ok
----------------------------------
cycles: 1 initial + 7 named + 512 exhaustive
checks: 2 X-before-first-edge, 1040 no-change-before-edge, 1040 capture, 1038 no-change-while-high
PASS: dff_bank (WIDTH=9 and WIDTH=5), 3120/3120 checks correct
tb/tb_dff_bank.v:144: $finish called at 5200000 (1ps)
```
3120 = 2 (X before first edge) + 1040 no-change-before-edge + 1040 capture + 1038 no-change-while-high. The initial cycle has no "while high" check because it starts from X, so that count is 2 lower.

**Mutation tests** (scratch copies only):
| Deliberate bug | Result |
|---|---|
| `always @(negedge clk)` (wrong edge) | `FAIL: 1042 errors in 3120` |
| `always @(*) if (clk) q = d;` (a **latch**, transparent while clk high) | `FAIL: 2074 errors in 3120` |
| `q <= {d[WIDTH-1:1], 1'b0}` (bit 0 stuck at 0) | `FAIL: 1558 errors in 3120` |

The latch case shows the "D changes while clk is high" checks really distinguish an edge-triggered flip-flop from a latch.

## 8. How to run on your PC (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_dff_bank.out rtl\dff_bank.v tb\tb_dff_bank.v
cd sim
vvp sim_dff_bank.out | Tee-Object -FilePath tb_dff_bank.log
gtkwave tb_dff_bank.vcd
cd ..
```
cmd.exe: replace the `vvp` line with `vvp sim_dff_bank.out > tb_dff_bank.log` then `type tb_dff_bank.log`.

In GTKWave add `clk`, `d9`, `q9`, `d5`, `q5`. You'll see D change mid-cycle while Q only moves at the rising edges, and Q shown as X (red) before the first edge.

## Notes for your review
1. The `WIDTH` parameter has default 1, as in your interface. The testbench overrides it with named parameter assignment `#(.WIDTH(9))`.
2. README was not changed.
