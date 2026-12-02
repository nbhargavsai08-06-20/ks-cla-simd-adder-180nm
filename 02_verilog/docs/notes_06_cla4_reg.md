# Module 6 of 9: `cla4_reg` (registered 4-bit CLA, handout Fig. 1(i))
Bhargav Sai N, 2025102032 · Step 2, Verilog

Files created (relative to `02_verilog/`):
- `rtl/cla4_reg.v`: design
- `tb/tb_cla4_reg.v`: testbench
- `docs/notes_06_cla4_reg.md`: this note
- `sim/sim_cla4_reg.out`, `sim/tb_cla4_reg.vcd`, `sim/tb_cla4_reg.log`: generated outputs

Status: **written and functionally verified: 528/528 checks PASS, 0 failures, no warnings. Latency confirmed as 1 rising edge after input capture. Waiting for your review before Module 7 (`carry_gate`).**

This completes **Part I in Verilog** (handout Part III.1, the 4-bit CLA). `dff_bank.v` and `cla4_core.v` are reused unchanged.

---

## 1. How the three parts are connected

```
              {Cin, B, A}          in_q[8:0]                {core_Cout, core_Sum}       out_q[4:0]
A,B,Cin ──►  ┌──────────────┐  ──► A_r = in_q[3:0]  ┌───────────┐ ──────────► ┌──────────────┐ ──► Sum  = out_q[3:0]
             │ dff_bank #(9)│      B_r = in_q[7:4]  │ cla4_core │             │ dff_bank #(5)│     Cout = out_q[4]
clk ────────►│  u_in_reg    │      Cin_r = in_q[8]  │  u_core   │             │  u_out_reg   │
             └──────────────┘                       └───────────┘     clk ───►└──────────────┘
```

| Bus | Bits | Packing |
|---|---|---|
| input register D | 9 | `{Cin, B, A}`: bit 8 = Cin, bits 7:4 = B, bits 3:0 = A |
| input register Q → core | 9 | unpacked in the same order: `A_r = in_q[3:0]`, `B_r = in_q[7:4]`, `Cin_r = in_q[8]` |
| core → output register D | 5 | `{core_Cout, core_Sum}`: bit 4 = Cout, bits 3:0 = Sum |
| output register Q → ports | 5 | `Sum = out_q[3:0]`, `Cout = out_q[4]` |

Concatenation `{x, y, z}` puts the first item in the most significant bits. Packing and unpacking use the same order, and two mutation tests (§7) prove that a wrong unpack is caught.

All instances use named port connections. There's one input bank, one core, and one output bank, with no reset, enable, or extra stages.

## 2. Why 14 flip-flops

| Bank | Count | Bits |
|---|---|---|
| input | 9 | A[3:0] (4) + B[3:0] (4) + Cin (1, **TA-confirmed** 6 Nov) |
| output | 5 | Sum[3:0] (4) + Cout (1) |
| **total** | **14** | |

These are the 14 TSPC flip-flops that the transistor-level Fig. 1(i) circuit will contain in Step 3.

## 3. Why the result appears one rising edge after the input is captured

Both banks are clocked by the same edge. At **rising edge k**:
- the **input** bank captures the new A, B, Cin;
- the **output** bank captures what the core was producing **just before** the edge. That was computed from the *old* input-register contents, i.e. the input captured at edge k−1.

Between edges k and k+1, the core recomputes from the newly captured inputs (instantly in this zero-delay model; in silicon it takes t_pcq + t_pd). At **rising edge k+1** the output bank captures that result.

So **input captured at edge k → result captured at edge k+1**. That's exactly handout Fig. 1(iii): input available before an edge, output present at the next edge. With a new vector every cycle, the adder delivers one result per cycle (throughput 1/cycle, latency 1 cycle after capture).

Measured in the simulation (named vectors, §6): every vector was captured at edge k and its result appeared at edge k+1, giving `latency=1 edge` in all 7 cases.

## 4. Why nonblocking assignments matter here

`dff_bank` uses `q <= d`. At edge k, both banks' `always @(posedge clk)` blocks run in the same simulation time step:
- with `<=`, both banks **read** their D first, then both update Q. The output bank therefore samples the core's *pre-edge* value, which is correct (§3).
- with `=`, if the input bank happened to run first, its Q would change immediately, and the zero-delay core would recompute within the same time step. Depending on scheduling order, the output bank could then capture the **new** result at edge k, so the register stage would silently disappear (latency 0).

This is the "chained registers" case mentioned in notes_05 §3. The mutation test with latency 0 (§7) shows the testbench would catch that behavior.

## 5. Why there's no reset

Approved decision Q3: the planned transistor-level TSPC flip-flop has no reset input, so the Verilog doesn't model one either. Consequences, all handled in the testbench:
- before edge 1, every flip-flop is X;
- after edge 1, the output bank has captured the core's output for X inputs, so **outputs are still X**;
- after edge 2, the first valid result appears (the input captured at edge 1).
The testbench **checks** the X after edge 1 instead of ignoring it, and only expects real values from edge 2 on (warm-up phase). Whether the FPGA version gets a reset button will be decided in the FPGA step.

## 6. Testbench: what each phase verifies

Clock: 10 ns, rising edges at 5, 15, 25 … ns (edge number counted as `edge_k`). Inputs are always driven at **falling** edges, 5 ns away from any rising edge, and outputs are checked **1 ns after** rising edges.

| Phase | What happens | Checks |
|---|---|---|
| 0: warm-up | 0+0+0 driven from t = 0 | after edge 1: outputs **=== X**. After edge 2: first valid result 0_0000 |
| 1: named (task `apply_isolated`) | each vector applied alone and held for 2 edges | after edge k: outputs still show the **previous** result (**not early**). After edge k+1: **this** vector's result (**exactly 1 edge**). Consecutive results are chosen to differ, so every "not early" check is meaningful |
| 2: exhaustive (task `apply_stream`) | all 512 {A,B,Cin} back-to-back, a new vector every cycle | after each edge k: output = result of the vector captured at edge k−1 |
| 3: flush | one dummy input, one more edge | the last streamed vector's result is checked too |

Reference: `ref_add = a + b + c` into a **5-bit** result (keeps Cout); no adder internals. All comparisons are `!==`. Only `cla4_reg` is instantiated.

Edge bookkeeping: `always @(posedge clk) edge_k = edge_k + 1;` uses a blocking `=` **on purpose**. It's a testbench counter read 1 ns later, not hardware.

## 7. Verification

**Tool:** Icarus Verilog version 12.0 (stable). **Compile warnings:** none (exit 0).

**Exact commands** (my run, from `02_verilog/`):
```
iverilog -g2005 -Wall -o sim/sim_cla4_reg.out rtl/dff_bank.v rtl/pg_block4.v rtl/prefix_ks4.v rtl/sum_block4.v rtl/cla4_core.v rtl/cla4_reg.v tb/tb_cla4_reg.v
cd sim
vvp sim_cla4_reg.out > tb_cla4_reg.log
```

**Output** (`sim/tb_cla4_reg.log`):
```
VCD info: dumpfile tb_cla4_reg.vcd opened for output.
---- named vectors (each applied alone) ----
A=0101 B=0011 Cin=0  input captured at edge 3, result 0_1000 (Cout_Sum) at edge 4  latency=1 edge        ok
A=1111 B=0001 Cin=0  input captured at edge 5, result 1_0000 (Cout_Sum) at edge 6  latency=1 edge        ok
A=1111 B=0000 Cin=0  input captured at edge 7, result 0_1111 (Cout_Sum) at edge 8  latency=1 edge        ok
A=1111 B=0000 Cin=1  input captured at edge 9, result 1_0000 (Cout_Sum) at edge 10  latency=1 edge        ok
A=0000 B=0000 Cin=1  input captured at edge 11, result 0_0001 (Cout_Sum) at edge 12  latency=1 edge        ok
A=1111 B=1111 Cin=1  input captured at edge 13, result 1_1111 (Cout_Sum) at edge 14  latency=1 edge        ok
A=0000 B=0000 Cin=0  input captured at edge 15, result 0_0000 (Cout_Sum) at edge 16  latency=1 edge        ok
--------------------------------------------
checks: 2 warm-up, 7 not-early, 7 named results, 512 streamed results (512 vectors incl. flush)
PASS: cla4_reg, 528/528 checks correct, latency = 1 rising edge after input capture
tb/tb_cla4_reg.v:174: $finish called at 5286000 (1ps)
```
**Totals: 528 passing, 0 failing** = 2 warm-up + 7 not-early + 7 named results + 512 streamed results (511 in-stream + 1 flush).

**Mutation tests** (scratch copies only):
| Deliberate bug in `cla4_reg` | Result |
|---|---|
| output register bypassed (`Sum = core_Sum`): **latency 0** | `FAIL: 520 errors in 528` |
| extra 5-bit stage before the output bank: **latency 2** | `FAIL: 519 errors in 528` |
| wrong unpack `Cin_r = in_q[0]` | `FAIL: 264 errors in 528` |
| wrong unpack `B_r = in_q[3:0]` (B replaced by A) | `FAIL: 488 errors in 528` |

So the testbench detects both a too-short and a too-long pipeline, plus packing errors. (Swapping A and B alone would **not** be detected, because addition is commutative. I tested B ← A instead, which changes the function.)

## 8. Functional simulation vs. physical characterization

| | This simulation | Transistor level (NGSPICE, Step 3 and post-layout) |
|---|---|---|
| Flip-flop clock-to-Q | 0 | t_pcq, t_ccq of the TSPC flip-flop, measured |
| Setup / hold | not modelled: D may change at any time except exactly on the edge | t_setup, t_hold measured by sweeping D relative to clk (W&H §10.4.2) |
| Adder delay | 0 | t_pd,max from C0 50% to slowest output 50% (handout I.9) |
| Clock period limit | none: any period "works" | f_max = 1/(t_pd,max + t_setup + t_hold) (handout), and T_c ≥ t_pcq + t_pd + t_setup (W&H eq. 10.1) |
| Hold safety | not modelled | t_cd ≥ t_hold − t_ccq (W&H eq. 10.7). Our shortest path is Cin → c4 (2 stages) |
| Power, PDP, area | none | measured from NGSPICE / Magic |

**This simulation does not measure transistor-level delay, power or area.** It proves the registered design produces the correct sum and carry for every input, exactly one rising edge after the input is captured. The 10 ns period used here is arbitrary, so it **says nothing about f_max**.

## 9. How to run on your PC (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_cla4_reg.out rtl\dff_bank.v rtl\pg_block4.v rtl\prefix_ks4.v rtl\sum_block4.v rtl\cla4_core.v rtl\cla4_reg.v tb\tb_cla4_reg.v
cd sim
vvp sim_cla4_reg.out | Tee-Object -FilePath tb_cla4_reg.log
gtkwave tb_cla4_reg.vcd
cd ..
```
cmd.exe: replace the `vvp` line with `vvp sim_cla4_reg.out > tb_cla4_reg.log` then `type tb_cla4_reg.log`.

**Good GTKWave screenshot for the report (latency):** add `clk`, `A`, `B`, `Cin`, `dut.in_q`, `dut.core_Sum`, `dut.core_Cout`, `Sum`, `Cout`, and zoom to 20–160 ns (the named vectors). You'll see `in_q` change at edge k, `core_*` change at the same instant (zero delay), and `Sum/Cout` follow one edge later. Remember to annotate it as a **functional** waveform.

## Notes for your review
1. README was not changed (it still lists only module 1).
2. Part I's Verilog is now complete. Modules 7–9 (`carry_gate`, `simd_adder8_core` + baseline, `simd_adder8_reg`) are Part II.
