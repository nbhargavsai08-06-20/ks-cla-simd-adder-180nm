# Part III Q1: behavioural Verilog and verification

Bhargav Sai N, 2025102032. Dec 2, 2026. Icarus Verilog 12.0. New files only; nothing in `02_verilog/rtl` or `02_verilog/tb` was changed.

## What the handout asks
"Using Verilog HDL write the behavioural description of 4-bit CLA circuit & SIMD Reconfigurable 8-bit adder. Show the correctness of the functionality using simulations. Clearly describe your test vectors for the proper verification of the designs in all modes. Attach the necessary waveforms and annotate properly."

## Two descriptions of each design
| Design | Behavioural (this folder) | Structural, gate-mapped (Step 2) |
|---|---|---|
| 4-bit CLA | `rtl/cla4_behav.v`: the handout equations p = a ^ b, g = a & b, c(i+1) = g(i) + p(i)c(i), s = p ^ c in a procedural `always @*` loop | `02_verilog/rtl/cla4_reg.v` -> `cla4_core` (pg_block4, prefix_ks4 Kogge-Stone, sum_block4) |
| SIMD 8-bit | `rtl/simd_adder8_behav.v`: two 4-bit `+` lanes; the lane carry is `lo[4] & ~mode` | `02_verilog/rtl/simd_adder8_reg.v` -> two `cla4_core` + `carry_gate` |

Both use the same register boundary as the transistor design (handout Fig. 1(i)): an input register bank and an output register bank. The result of inputs captured at rising edge k appears after rising edge k+1.

## Test plan (`tb/tb_behav_vs_struct.v`)
On every clock, three values must agree: the behavioural model, the structural design and a golden `A + B + Cin` (per lane in SIMD mode), delayed by the 2-edge latency.

**1. Directed vectors (in the waveform figures)**

| # | CLA4 A+B+Cin | Why | Expected {Cout,Sum} |
|---|---|---|---|
| v0 | 0+0+0 | reset-like all zero | 0_0 |
| v1 | F+0+0 | handout worst vector, before C0 rises | 0_F |
| v2 | F+0+1 | C0 0->1: carry through every bit, S 1111->0000 | 1_0 |
| v3 | D+1+1 | own post-layout worst vector, first half | 0_F |
| v4 | 9+6+1 | own worst vector, second half (b0 -> s2 path, Part I Q9) | 1_0 |
| v5 | F+F+1 | largest result (31) | 1_F |
| v6 | A+5+0 | alternating bits: every p = 1, no generate | 0_F |
| v7 | 8+8+0 | only the MSB generates | 1_0 |
| v8 | 7+1+0 | carry ripples bit 0 -> bit 3, no carry-out | 0_8 |
| v9 | 0+0+1 | carry-in only | 0_1 |

| # | SIMD8 mode, A+B+Cin | Why | Expected Cout / cout0 / Sum |
|---|---|---|---|
| v0 | m0 00+00+0 | all zero | 0 / 0 / 00 |
| v1 | m0 FF+00+0 | handout Part II vector, before Cin0 rises | 0 / 0 / FF |
| v2 | m0 FF+00+1 | Cin0 0->1: carry crosses both CLAs | 1 / 1 / 00 |
| v3 | m1 FF+00+1 | same inputs in SIMD mode: carry blocked at the lane boundary | 0 / 1 / F0 |
| v4 | m0 FF+01 | 8-bit sum 0x100 | 1 / 1 / 00 |
| v5 | m1 FF+01 | lanes F+1 = 10 and F+0 = F | 0 / 1 / F0 |
| v6 | m0 0F+01 | carry crosses into the upper lane | 0 / 1 / 10 |
| v7 | m1 0F+01 | same in SIMD mode: upper lane untouched | 0 / 1 / 00 |
| v8 | m0 FF+FF+1 | largest 8-bit result (511) | 1 / 1 / FF |
| v9 | m1 FF+FF+1 | largest SIMD result, lanes 1F and 1E | 1 / 1 / EF |

**2. Exhaustive.** Every input combination: 2^9 = 512 for the CLA4 and 2^18 = 262,144 for the SIMD8 (both modes, every Cin).

## Result [Sim]
From `sim/tb_behav_vs_struct.log`:
- All 20 directed results match the expected tables above, in both models.
- CLA4: 262,158 cycle checks (all 512 inputs covered), **0 errors**.
- SIMD8: 262,158 cycle checks (all 262,144 inputs covered), **0 errors**.
- `RESULT: PASS (behavioural == structural == golden)`.

## Figures (annotated)
- `sim/partIII_q1_cla4_behav_vs_struct.png`
- `sim/partIII_q1_simd8_behav_vs_struct.png`

Each figure has the vector name on top (where the inputs change) and "result vk" arrows at the bottom (where that result is on the outputs, two rising edges later). Behavioural outputs are green and structural outputs red. The red hatching at the start is the expected X before the first register load (no reset, as in Step 2).

## Re-run
From this folder (the Step 2 RTL is read in place):
```
iverilog -g2005 -o sim/tb.vvp tb/tb_behav_vs_struct.v rtl/*.v ../rtl/{cla4_reg,cla4_core,pg_block4,prefix_ks4,sum_block4,dff_bank,carry_gate,simd_adder8_core,simd_adder8_reg}.v
vvp -n sim/tb.vvp
cd sim && python plot_waves.py
```
