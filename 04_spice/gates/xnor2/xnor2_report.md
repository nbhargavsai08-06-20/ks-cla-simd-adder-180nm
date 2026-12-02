# Step 4D: XNOR2 (T2) measurement report

Bhargav Sai N, 2025102032. Folder `04_spice/gates/xnor2/`. The combined discussion is in `../step4d_xor_xnor_report.md`.

Labels: **[Sim]** = NGSPICE measurement (ngspice-42, batch). **[Derived]** = arithmetic on [Sim] values. **[Est-diff]** = Run 2 with estimated diffusion geometry (W&H Fig. 8.10), **not MAGIC-extracted parasitics**.

## 1. Circuit

XNOR2 = OAI21(A, B; C = x), with x = NAND2(A, B). The connections and sizes are exactly as in proposal Section 3.3.

| Device | D | G | S | B | W (λ / µm) | Netlist instance |
|---|---|---|---|---|---|---|
| MNX1 | x | a | n0 | gnd | 20 / 1.80 | XNX1 |
| MNX2 | n0 | b | gnd | gnd | 20 / 1.80 | XNX2 |
| MPX1 | x | a | vdd | vdd | 20 / 1.80 | XPX1 |
| MPX2 | x | b | vdd | vdd | 20 / 1.80 | XPX2 |
| MNC | y | x | n1 | gnd | 20 / 1.80 | XNC |
| MNA | n1 | a | gnd | gnd | 20 / 1.80 | XNA |
| MNB | n1 | b | gnd | gnd | 20 / 1.80 | XNB |
| MPA | y | a | p1 | vdd | 40 / 3.60 | XPA |
| MPB | p1 | b | vdd | vdd | 40 / 3.60 | XPB |
| MPC | y | x | vdd | vdd | 20 / 1.80 | XPC |

All L = 0.18 µm. Models CMOSN / CMOSP come from `../../../TSMC_180nm.txt` (the root file, used in place). VDD = 1.8 V, 27 °C. The load is one reference inverter (FO1) on a separate VDDL.

## 2. Files

| File | What it is |
|---|---|
| `xnor2_tb.sp` | Main test: 8 single-input edges, truth table, power, Run 2 |
| `xnor2_simsw_tb.sp` | Simultaneous A/B switching test |
| `l0_shared_tb.sp` | L0 shared-NAND and realistic-load experiment (5 circuits) |
| `logs/*.log`, `logs/*_b3v32check.log` | Batch logs and BSIM3 parameter-check logs |
| `*.raw`, `*_waves.txt`, `*_waves_run2.txt` | Waveform data |
| `plot_xnor2.py`, `plot_l0_shared.py` | Plotting scripts (supplementary) |
| `plots/*.png` | 6 plots |
| `xnor2_report.md` | This report |

## 3. Truth table [Sim]

`TRUTH TABLE XNOR2: PASS (8/8)`. Every state was checked twice in cycle 2, using AVG v(y) 0.4–0.9 ns after each edge.

| AB | 00 | 01 | 10 | 11 |
|---|---|---|---|---|
| Expected Y | 1 | 0 | 0 | 1 |
| AVG v(y) (V) | 1.79969 | 0.00028 | 0.0000002 | 1.80018 |

Output levels: **VOH = 1.8002 V** and **VOL = 0.2 µV**, so the output swings rail to rail.

## 4. Single-input edges, FO1, cycle 2 [Sim]

| Edge | Input | Other input | AB | Path | Y | tp Run 1 (ps) | t_r / t_f 10–90 % (ps) | tp Run 2 [Est-diff] (ps) | Run 2 / Run 1 |
|---|---|---|---|---|---|---|---|---|---|
| e1 | A↑ | B=0 | 00→10 | direct (MNA) | ↓ | **36.99** | 43.41 | 54.36 | 1.47 |
| e2 | B↑ | A=1 | 10→11 | via x (NAND → MPC) | ↑ | **75.46** | 59.63 | 107.16 | 1.42 |
| e3 | A↓ | B=1 | 11→01 | via x (NAND → MNC) | ↓ | **79.68** | 102.98 | 113.78 | 1.43 |
| e4 | B↓ | A=0 | 01→00 | direct (MPB, outer) | ↑ | **58.84** | 73.94 | 88.40 | 1.50 |
| e5 | B↑ | A=0 | 00→01 | direct (MNB) | ↓ | **47.66** | 56.38 | 71.67 | 1.50 |
| e6 | A↑ | B=1 | 01→11 | via x (NAND → MPC) | ↑ | **73.43** | 59.96 | 100.61 | 1.37 |
| e7 | B↓ | A=1 | 11→10 | via x (NAND → MNC) | ↓ | **83.29** | 50.66 | 117.19 | 1.41 |
| e8 | A↓ | B=0 | 10→00 | direct (MPA, inner) | ↑ | **52.54** | 73.13 | 74.72 | 1.42 |

- **Worst tpHL = 83.29 ps** (e7: B↓ with A=1). **Worst tpLH = 75.46 ps** (e2: B↑ with A=1). [Sim]
- **Fastest edge: 36.99 ps** (e1: A↑ with B=0, one stage). [Sim]
- **Slowest edge: 83.29 ps** (e7). [Sim]
- With Run 2 diffusion the worst is 117.19 ps tpHL and 107.16 ps tpLH. [Est-diff]
- `plot_xnor2.py` re-measures the same 8 delays from `xnor2_tb_waves.txt` and agrees within 0.01 ps.

**Internal node x [Sim].**
- x changes on edges e2 (↓ 33.44 ps), e3 (↑ 41.31 ps), e6 (↓ 31.46 ps) and e7 (↑ 49.64 ps).
- On the other edges x must stay high. Its lowest value there is 1.667 V on e1, 1.731 V on e4, 1.697 V on e5 and 1.690 V on e8. This dip comes from charge sharing with n0 and Miller coupling. MNC stays on, so it is harmless.

**Which paths are slow:** the four edges that enter or leave AB = 11 go through the NAND2 and then the OAI21 C pin (two stages), and they take 73–83 ps. The four direct edges take 37–59 ps.

## 5. Power [Sim]

- The gate's VDD only is measured, over 9–25 ns (two whole 8 ns patterns, with 8 output transitions per 8 ns).
- **I_avg = 25.00 µA, so P_avg = 45.00 µW.**
- Run 2 [Est-diff]: 69.21 µW.
- [Derived] energy per output transition (including the internal node) = 45.00 µW × 8 ns / 8 = 45.0 fJ.

## 6. Simultaneous A/B switching (`xnor2_simsw_tb.sp`) [Sim]

`FINAL VALUES XNOR2: PASS (6/6)` in both runs. Every simultaneous edge settles to the correct value, so a glitch here is not a truth-table failure.

| Edge | Y should stay | Extreme v(y) Run 1 | Time outside the 10 % band, Run 1 | Run 2 extreme [Est-diff] | Run 2 time outside band | x behaviour |
|---|---|---|---|---|---|---|
| 00→11 | 1 | **1.175 V** (dip 0.625 V = 34.7 % VDD) | 44.8 ps (below 1.62 V) | 1.311 V | 58.2 ps | x falls in 30.1 ps |
| 11→00 | 1 | 1.595 V (dip 0.205 V) | 11.4 ps | 1.664 V | stays inside band | x rises in 29.7 ps |
| 01→10 | 0 | 0.069 V | stays inside band | 0.051 V | stays inside band | x min 1.709 V |
| 10→01 | 0 | 0.073 V | stays inside band | 0.152 V | stays inside band | x min 1.729 V |

**What causes the 00→11 glitch:**
- When A and B rise together, MNA and MNB switch on immediately.
- MNC is still on, because x only falls after the NAND2 delay (about 30 ps).
- So Y is pulled low until x falls, which turns MNC off and MPC on, and Y recovers.
- This is the hazard predicted in proposal Section 6.4.

## 7. L0 shared-NAND and realistic load

See `../step4d_xor_xnor_report.md`, Sections 9 and 10, and `logs/l0_shared_tb.log`.

## 8. Commands (run from `04_spice/gates/xnor2`)

```
ngspice -b xnor2_tb.sp -o logs/xnor2_tb.log
mv b3v32check.log logs/xnor2_tb_b3v32check.log
ngspice -b xnor2_simsw_tb.sp -o logs/xnor2_simsw_tb.log
mv b3v32check.log logs/xnor2_simsw_tb_b3v32check.log
ngspice -b l0_shared_tb.sp -o logs/l0_shared_tb.log
mv b3v32check.log logs/l0_shared_tb_b3v32check.log
python3 plot_xnor2.py
python3 plot_l0_shared.py
```

**Log warnings.** The only warnings are the BSIM3 checker's `Pd = 0 is less than W` / `Ps = 0 is less than W`. They appear in Run 1 only, because Run 1 deliberately sets PD = PS = 0 (no diffusion). Steps 4B and 4C show the same warnings. There are no errors.
