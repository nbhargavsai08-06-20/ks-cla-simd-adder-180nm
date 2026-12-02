# Step 5F-T TSPC11 characterisation summary [Sim; boundaries and % Derived]

Cases: **a_pre_4e** = a: 4E schematic (no diffusion), regression; **c_post_devices** = c: extracted devices only; **d_post_pex** = d: devices + all extracted C, ideal clock wire; **e_pex_cw_p20** = e: d, wiring C x 1.2; **e_pex_cw_m20** = e: d, wiring C x 0.8; **f_post_rc** = f: Magic RC extraction (extresist), clock R included; **f_hand_clkR** = f_hand: d + hand clk poly R (cross-check)

## Case a regression against the Step 4E logs

| test | result | identical key lines |
|---|---|---|
| func | DIFFERENT | 74 / 75 |
| tcq | IDENTICAL | 26 / 26 |
| slew200 | IDENTICAL | 26 / 26 |
| load140 | IDENTICAL | 26 / 26 |
| setup1_coarse | IDENTICAL | 556 / 556 |
| setup1_fine | IDENTICAL | 223 / 223 |
| setup1_boundary | IDENTICAL | 39 / 39 |
| setup0_coarse | IDENTICAL | 553 / 553 |
| setup0_fine | IDENTICAL | 324 / 324 |
| setup0_boundary | IDENTICAL | 39 / 39 |
| hold0_coarse | IDENTICAL | 464 / 464 |
| hold0_fine | IDENTICAL | 249 / 249 |
| hold0_boundary | IDENTICAL | 39 / 39 |
| hold1_coarse | DIFFERENT | 466 / 468 |
| hold1_fine | IDENTICAL | 168 / 168 |
| hold1_boundary | IDENTICAL | 23 / 23 |

## Functional (4E pattern, 32 checks)

| case | result |
|---|---|
| a_pre_4e | FUNCTIONAL TSPC: PASS (32/32 checks) |
| c_post_devices | FUNCTIONAL TSPC: PASS (32/32 checks) |
| d_post_pex | FUNCTIONAL TSPC: PASS (32/32 checks) |
| e_pex_cw_p20 | not run |
| e_pex_cw_m20 | not run |
| f_post_rc | FUNCTIONAL TSPC: PASS (32/32 checks) |
| f_hand_clkR | FUNCTIONAL TSPC: PASS (32/32 checks) |

## Clock-to-Q, nominal: 50 ps clock, FO1

| case | tCQ Q↑ ps | tCQ Q↓ ps | CLK→qb9 ↓ / ↑ ps | t_r / t_f Q ps | P DUT µW | P DUT D=0 / D=1 µW |
|---|---|---|---|---|---|---|
| a_pre_4e | 56.93 (+0.0 %) | 105.95 (+0.0 %) | 26.73 / 75.37 | 46.85 / 43.50 | 20.874 (+0.0 %) | 21.347 / 0.095 |
| c_post_devices | 69.45 (+22.0 %) | 133.51 (+26.0 %) | 30.75 / 94.55 | 58.19 / 53.34 | 29.942 (+43.4 %) | 29.687 / 0.017 |
| d_post_pex | 75.40 (+32.5 %) | 145.96 (+37.8 %) | 34.07 / 104.40 | 61.04 / 56.61 | 32.499 (+55.7 %) | 31.801 / 0.016 |
| e_pex_cw_p20 | 76.59 (+34.5 %) | 148.43 (+40.1 %) | 34.73 / 106.35 | 61.61 / 57.26 | 33.011 (+58.1 %) | 32.226 / 0.015 |
| e_pex_cw_m20 | 74.22 (+30.4 %) | 143.48 (+35.4 %) | 33.41 / 102.44 | 60.46 / 55.96 | 31.988 (+53.2 %) | 31.377 / 0.016 |
| f_post_rc | 78.06 (+37.1 %) | 153.24 (+44.6 %) | 35.99 / 111.05 | 61.75 / 57.30 | 32.405 (+55.2 %) | 33.523 / 0.017 |
| f_hand_clkR | 77.52 (+36.2 %) | 151.80 (+43.3 %) | 36.15 / 110.18 | 61.10 / 56.67 | 32.367 (+55.1 %) | 33.343 / 0.017 |

## Clock-to-Q, 200 ps clock, FO1

| case | tCQ Q↑ ps | tCQ Q↓ ps | CLK→qb9 ↓ / ↑ ps | t_r / t_f Q ps | P DUT µW | P DUT D=0 / D=1 µW |
|---|---|---|---|---|---|---|
| a_pre_4e | 65.93 (+0.0 %) | 111.98 (+0.0 %) | 31.82 / 81.76 | 50.14 / 43.33 | 20.917 (+0.0 %) | 22.276 / 0.057 |
| d_post_pex | 90.90 (+37.9 %) | 155.90 (+39.2 %) | 46.24 / 114.28 | 64.10 / 56.82 | 31.795 (+52.0 %) | 31.237 / 0.003 |
| f_post_rc | 93.55 (+41.9 %) | 163.30 (+45.8 %) | 48.22 / 121.09 | 64.77 / 57.49 | 31.696 (+51.5 %) | 32.423 / 0.004 |
| f_hand_clkR | 93.01 (+41.1 %) | 161.86 (+44.5 %) | 48.31 / 120.22 | 64.13 / 56.85 | 31.666 (+51.4 %) | 32.310 / 0.004 |

## Clock-to-Q, 140 lambda load (4E estimate)

| case | tCQ Q↑ ps | tCQ Q↓ ps | CLK→qb9 ↓ / ↑ ps | t_r / t_f Q ps | P DUT µW | P DUT D=0 / D=1 µW |
|---|---|---|---|---|---|---|
| a_pre_4e | 95.30 (+0.0 %) | 145.87 (+0.0 %) | 26.96 / 75.53 | 121.51 / 119.03 | 29.129 (+0.0 %) | 21.347 / 0.095 |
| d_post_pex | 113.43 (+19.0 %) | 185.09 (+26.9 %) | 34.19 / 104.37 | 133.50 / 127.43 | 40.648 (+39.5 %) | 31.801 / 0.016 |
| f_post_rc | 116.42 (+22.2 %) | 192.67 (+32.1 %) | 36.12 / 111.03 | 134.74 / 128.50 | 40.552 (+39.2 %) | 33.523 / 0.017 |
| f_hand_clkR | 115.56 (+21.3 %) | 190.93 (+30.9 %) | 36.27 / 110.15 | 133.53 / 127.45 | 40.515 (+39.1 %) | 33.343 / 0.017 |

## Clock-to-Q, real A/B register load 100 lambda

| case | tCQ Q↑ ps | tCQ Q↓ ps | CLK→qb9 ↓ / ↑ ps | t_r / t_f Q ps | P DUT µW | P DUT D=0 / D=1 µW |
|---|---|---|---|---|---|---|
| a_pre_4e | 78.14 (+0.0 %) | 130.12 (+0.0 %) | 26.89 / 75.46 | 86.73 / 86.20 | 24.809 (+0.0 %) | 21.347 / 0.095 |
| d_post_pex | 96.10 (+23.0 %) | 169.76 (+30.5 %) | 34.15 / 104.35 | 98.31 / 96.60 | 36.348 (+46.5 %) | 31.801 / 0.016 |
| f_post_rc | 98.94 (+26.6 %) | 177.23 (+36.2 %) | 36.07 / 111.01 | 99.15 / 97.61 | 36.252 (+46.1 %) | 33.523 / 0.017 |
| f_hand_clkR | 98.23 (+25.7 %) | 175.60 (+35.0 %) | 36.22 / 110.14 | 98.36 / 96.63 | 36.215 (+46.0 %) | 33.343 / 0.017 |

## Clock-to-Q, real Cin register load 190 lambda

| case | tCQ Q↑ ps | tCQ Q↓ ps | CLK→qb9 ↓ / ↑ ps | t_r / t_f Q ps | P DUT µW | P DUT D=0 / D=1 µW |
|---|---|---|---|---|---|---|
| a_pre_4e | 117.51 (+0.0 %) | 162.91 (+0.0 %) | 27.03 / 75.57 | 165.62 / 151.49 | 33.746 (+0.0 %) | 21.347 / 0.095 |
| d_post_pex | 135.75 (+15.5 %) | 201.55 (+23.7 %) | 34.23 / 104.37 | 181.05 / 158.19 | 45.255 (+34.1 %) | 31.801 / 0.016 |
| f_post_rc | 138.91 (+18.2 %) | 209.24 (+28.4 %) | 36.16 / 111.04 | 182.87 / 159.42 | 45.158 (+33.8 %) | 33.523 / 0.017 |
| f_hand_clkR | 137.89 (+17.3 %) | 207.39 (+27.3 %) | 36.31 / 110.16 | 181.09 / 158.20 | 45.122 (+33.7 %) | 33.343 / 0.017 |

## Setup and hold (E5: correct capture and tCQ ≤ 1.10 × tCQ,nom; 1 ps resolution)

| case | cond | tCQ,nom ps | **E5 last pass / first fail ps** | functional last pass / first fail ps | tCQ at E5 boundary ps | min tDQ ps (at) | y at E5 boundary V | y within 10 % of rail down to (10 ps grid) |
|---|---|---|---|---|---|---|---|---|
| a_pre_4e | setup1 | 57.02 | **5.0 / 4.0** | -3.0 / -4.0 | 62.55 | 66.62 (0.0) | 0.904 | 50.0 |
| a_pre_4e | setup0 | 105.46 | **46.0 / 45.0** | 27.0 / 26.0 | 114.48 | 158.38 (49.0) | 0.000 | 40.0 |
| a_pre_4e | hold0 | 105.53 | **22.0 / 21.0** | 12.0 / 11.0 | 114.42 | 132.47 (27.0) | 0.516 | — |
| a_pre_4e | hold1 | 57.02 | **-27.0 / -28.0** | -27.0 / -28.0 | 56.84 | 29.84 (-27.0) | 0.898 | -20.0 |
| d_post_pex | setup1 | 76.69 | **4.0 / 3.0** | -5.0 / -6.0 | 84.01 | 87.59 (1.0) | 0.918 | 60.0 |
| d_post_pex | setup0 | 147.36 | **68.0 / 67.0** | 44.0 / 43.0 | 160.63 | 226.11 (73.0) | 0.000 | 50.0 |
| d_post_pex | hold0 | 147.47 | **28.0 / 27.0** | 15.0 / 14.0 | 161.69 | 184.37 (35.0) | 0.480 | 50.0 |
| d_post_pex | hold1 | 76.69 | **-43.0 / -44.0** | -43.0 / -44.0 | 76.49 | 33.49 (-43.0) | 0.851 | -30.0 |
| e_pex_cw_p20 | setup1 | 77.89 | **4.0 / 3.0** | -5.0 / -6.0 | 85.50 | 89.15 (1.0) | 0.916 | 60.0 |
| e_pex_cw_p20 | setup0 | 149.88 | **68.0 / 67.0** | 44.0 / 43.0 | 164.81 | 229.54 (74.0) | 0.000 | 50.0 |
| e_pex_cw_p20 | hold0 | 149.99 | **29.0 / 28.0** | 16.0 / 15.0 | 163.80 | 187.90 (35.0) | 0.480 | 50.0 |
| e_pex_cw_p20 | hold1 | 77.89 | **-43.0 / -44.0** | -43.0 / -44.0 | 77.70 | 34.70 (-43.0) | 0.899 | -30.0 |
| e_pex_cw_m20 | setup1 | 75.48 | **4.0 / 3.0** | -5.0 / -6.0 | 82.52 | 86.02 (1.0) | 0.921 | 50.0 |
| e_pex_cw_m20 | setup0 | 144.84 | **67.0 / 66.0** | 44.0 / 43.0 | 158.59 | 222.69 (72.0) | 0.000 | 50.0 |
| e_pex_cw_m20 | hold0 | 144.94 | **28.0 / 27.0** | 14.0 / 13.0 | 156.77 | 180.84 (34.0) | 0.453 | 50.0 |
| e_pex_cw_m20 | hold1 | 75.48 | **-43.0 / -44.0** | -43.0 / -44.0 | 75.28 | 32.28 (-43.0) | 0.804 | -30.0 |
| f_post_rc | setup1 | 79.42 | **-4.0 / -5.0** | -10.0 / -11.0 | 86.75 | 82.29 (-7.0) | 0.864 | 50.0 |
| f_post_rc | setup0 | 154.63 | **67.0 / 66.0** | 43.0 / 42.0 | 168.16 | 232.04 (73.0) | 0.000 | 50.0 |
| f_post_rc | hold0 | 154.74 | **33.0 / 32.0** | 20.0 / 19.0 | 170.17 | 197.30 (40.0) | 0.495 | 60.0 |
| f_post_rc | hold1 | 79.42 | **-41.0 / -42.0** | -41.0 / -42.0 | 79.23 | 38.23 (-41.0) | 0.907 | -30.0 |
| f_hand_clkR | setup1 | 78.89 | **-4.0 / -5.0** | -11.0 / -12.0 | 86.41 | 81.96 (-7.0) | 0.870 | 50.0 |
| f_hand_clkR | setup0 | 153.19 | **65.0 / 64.0** | 41.0 / 40.0 | 167.78 | 229.02 (71.0) | 0.000 | 50.0 |
| f_hand_clkR | hold0 | 153.30 | **34.0 / 33.0** | 21.0 / 20.0 | 166.87 | 196.07 (40.0) | 0.476 | 60.0 |
| f_hand_clkR | hold1 | 78.88 | **-40.0 / -41.0** | -40.0 / -41.0 | 78.68 | 38.68 (-40.0) | 0.849 | -30.0 |

## Apertures [Derived]: t_ar = t_setup1 + t_hold0, t_af = t_setup0 + t_hold1 (E5 values)

| case | t_setup1 | t_setup0 | t_hold0 | t_hold1 | t_ar | t_af |
|---|---|---|---|---|---|---|
| a_pre_4e | 5.0 | 46.0 | 22.0 | -27.0 | 27.0 | 19.0 |
| d_post_pex | 4.0 | 68.0 | 28.0 | -43.0 | 32.0 | 25.0 |
| e_pex_cw_p20 | 4.0 | 68.0 | 29.0 | -43.0 | 33.0 | 25.0 |
| e_pex_cw_m20 | 4.0 | 67.0 | 28.0 | -43.0 | 32.0 | 24.0 |
| f_post_rc | -4.0 | 67.0 | 33.0 | -41.0 | 29.0 | 26.0 |
| f_hand_clkR | -4.0 | 65.0 | 34.0 | -40.0 | 30.0 | 25.0 |

RESULT: summary of 7 case(s): a_pre_4e func PASS, c_post_devices func PASS, d_post_pex func PASS, e_pex_cw_p20 func n/a, e_pex_cw_m20 func n/a, f_post_rc func PASS, f_hand_clkR func PASS
