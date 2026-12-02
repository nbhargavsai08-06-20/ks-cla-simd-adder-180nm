# Step 4D: XOR2 (T2) measurement report

Bhargav Sai N, 2025102032. Folder `04_spice/gates/xor2/`. The combined discussion is in `../step4d_xor_xnor_report.md`.

Labels: **[Sim]** = NGSPICE measurement (ngspice-42, batch). **[Derived]** = arithmetic on [Sim] values. **[Est-diff]** = Run 2 with estimated diffusion geometry (W&H Fig. 8.10), **not MAGIC-extracted parasitics**.

## 1. Circuit

XOR2 = AOI21(A, B; C = z), with z = NOR2(A, B). The connections and sizes are exactly as in proposal Section 4.3.

| Device | D | G | S | B | W (λ / µm) | Netlist instance |
|---|---|---|---|---|---|---|
| MNZ1 | z | a | gnd | gnd | 10 / 0.90 | XNZ1 |
| MNZ2 | z | b | gnd | gnd | 10 / 0.90 | XNZ2 |
| MPZ1 | z | a | q0 | vdd | 40 / 3.60 | XPZ1 |
| MPZ2 | q0 | b | vdd | vdd | 40 / 3.60 | XPZ2 |
| MNA | y | a | n1 | gnd | 20 / 1.80 | XNA |
| MNB | n1 | b | gnd | gnd | 20 / 1.80 | XNB |
| MNC | y | z | gnd | gnd | 10 / 0.90 | XNC |
| MPA | p1 | a | vdd | vdd | 40 / 3.60 | XPA |
| MPB | p1 | b | vdd | vdd | 40 / 3.60 | XPB |
| MPC | y | z | p1 | vdd | 40 / 3.60 | XPC |

All L = 0.18 µm. Models CMOSN / CMOSP come from `../../../TSMC_180nm.txt` (the root file, used in place). VDD = 1.8 V, 27 °C. The load is one reference inverter (FO1) on a separate VDDL.

## 2. Files

| File | What it is |
|---|---|
| `xor2_tb.sp` | Main test: 8 single-input edges, truth table, power, Run 2 |
| `xor2_simsw_tb.sp` | Simultaneous A/B switching test |
| `logs/*.log`, `logs/*_b3v32check.log` | Batch logs and BSIM3 parameter-check logs |
| `*.raw`, `*_waves.txt`, `*_waves_run2.txt` | Waveform data |
| `plot_xor2.py` | Plotting script (supplementary) |
| `plots/*.png` | 3 plots |
| `xor2_report.md` | This report |

## 3. Truth table [Sim]

`TRUTH TABLE XOR2: PASS (8/8)`. Every state was checked twice in cycle 2.

| AB | 00 | 01 | 10 | 11 |
|---|---|---|---|---|
| Expected Y | 0 | 1 | 1 | 0 |
| AVG v(y) (V) | −0.00005 / 0.0000003 | 1.79999 | 1.79977 | 0.00040 |

Output levels: **VOH = 1.7998 V** and **VOL = 0.40 mV**, so the output swings rail to rail.

## 4. Single-input edges, FO1, cycle 2 [Sim]

| Edge | Input | Other input | AB | Path | Y | tp Run 1 (ps) | t_r / t_f 10–90 % (ps) | tp Run 2 [Est-diff] (ps) | Run 2 / Run 1 |
|---|---|---|---|---|---|---|---|---|---|
| e1 | A↑ | B=0 | 00→10 | via z (NOR → MPC) | ↑ | **92.66** | 73.80 | 122.54 | 1.32 |
| e2 | B↑ | A=1 | 10→11 | direct (MNB, outer) | ↓ | **45.00** | 56.92 | 68.97 | 1.53 |
| e3 | A↓ | B=1 | 11→01 | direct (MPA) | ↑ | **51.84** | 63.29 | 78.10 | 1.51 |
| e4 | B↓ | A=0 | 01→00 | via z (NOR → MNC) | ↓ | **93.32** | 53.52 | 129.67 | 1.39 |
| e5 | B↑ | A=0 | 00→01 | via z (NOR → MPC) | ↑ | **96.33** | 66.46 | 133.61 | 1.39 |
| e6 | A↑ | B=1 | 01→11 | direct (MNA, inner) | ↓ | **42.78** | 56.67 | 63.03 | 1.47 |
| e7 | B↓ | A=1 | 11→10 | direct (MPB) | ↑ | **61.87** | 72.61 | 89.55 | 1.45 |
| e8 | A↓ | B=0 | 10→00 | via z (NOR → MNC) | ↓ | **87.09** | 53.60 | 115.39 | 1.32 |

- **Worst tpLH = 96.33 ps** (e5: B↑ with A=0). **Worst tpHL = 93.32 ps** (e4: B↓ with A=0). [Sim]
- **Fastest edge: 42.78 ps** (e6: A↑ with B=1, one stage, inner NMOS). [Sim]
- **Slowest edge: 96.33 ps** (e5). [Sim]
- With Run 2 diffusion the worst is 133.61 ps tpLH and 129.67 ps tpHL. [Est-diff]
- `plot_xor2.py` re-measures the same 8 delays from `xor2_tb_waves.txt` and agrees within 0.01 ps.

**Internal node z [Sim].**
- z changes on edges e1 (↓ 41.29 ps), e4 (↑ 50.03 ps), e5 (↓ 53.44 ps) and e8 (↑ 43.93 ps).
- On the other edges z must stay low. Its highest value there is 37.6 mV on e2, 145.8 mV on e3, 97.6 mV on e6 and 133.7 mV on e7, all below 10 % of VDD.

**Which paths are slow:** the edges that enter or leave AB = 00 go through the NOR2 and then the AOI21 C pin (two stages), and they take 87–96 ps. The direct edges take 43–62 ps.

## 5. Power [Sim]

- The gate's VDD only is measured, over 9–25 ns (two whole 8 ns patterns, with 8 output transitions per 8 ns).
- **I_avg = 27.17 µA, so P_avg = 48.90 µW.**
- Run 2 [Est-diff]: 75.57 µW.
- [Derived] energy per output transition = 48.9 fJ.

## 6. Simultaneous A/B switching (`xor2_simsw_tb.sp`) [Sim]

`FINAL VALUES XOR2: PASS (6/6)` in both runs. Every edge settles correctly.

| Edge | Y should stay | Extreme v(y) Run 1 | Time outside the 10 % band, Run 1 | Run 2 extreme [Est-diff] | Run 2 time outside band | z behaviour |
|---|---|---|---|---|---|---|
| 00→11 | 0 | 0.100 V | stays inside band | 0.189 V | 13.0 ps | z falls in 30.0 ps |
| 11→00 | 0 | **0.544 V** (30.2 % VDD) | 39.1 ps (above 0.18 V) | 0.273 V | 30.5 ps | z rises in 37.9 ps |
| 01→10 | 1 | 1.717 V (dip 83 mV) | stays inside band | 1.669 V | stays inside band | z max 66 mV |
| 10→01 | 1 | 1.745 V | stays inside band | 1.774 V | stays inside band | z max 73 mV |

**What causes the 11→00 glitch:**
- When A and B fall together, MPA and MPB switch on immediately.
- MPC is still on, because z = 0 until the NOR2 output rises about 38 ps later.
- Meanwhile the MNA–MNB stack turns off, so Y is pulled up until z rises, which turns MPC off and MNC on.
- This is the dual of the XNOR2 00→11 hazard.

## 7. Commands (run from `04_spice/gates/xor2`)

```
ngspice -b xor2_tb.sp -o logs/xor2_tb.log
mv b3v32check.log logs/xor2_tb_b3v32check.log
ngspice -b xor2_simsw_tb.sp -o logs/xor2_simsw_tb.log
mv b3v32check.log logs/xor2_simsw_tb_b3v32check.log
python3 plot_xor2.py
```

**Log warnings.** The only warnings are `Pd = 0 is less than W` / `Ps = 0 is less than W`, in Run 1 only, because PD = PS = 0 is set deliberately. Steps 4B and 4C show the same warnings. There are no errors.
