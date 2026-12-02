# Step 5E OAI21 FO1: pre-layout vs post-layout (Bhargav Sai N, 2025102032)

Same stimulus, FO1 load, .tran and Run 1 .meas as Step 4C (`04_spice/gates/oai21/oai21_tb.sp`). All measured values [Sim]; worst/average rows and % columns [Derived]. Cases c/d/e run Run 1 only.

| quantity | Step 4C log (ngspice-42) | a_pre_4c | c_post_devices | d_post_pex | e_post_pex_cw_p20 | e_post_pex_cw_m20 | d vs a (%) | d vs 4C log (%) |
|---|---|---|---|---|---|---|---|---|
| tp_e01_cf_yr (ps) | 39.7 | 39.7 | 50.13 | 52.57 | 53.07 | 52.09 | +32.42 | +32.42 |
| tp_e02_cr_yf (ps) | 26.19 | 26.19 | 32.76 | 34.21 | 34.5 | 33.92 | +30.61 | +30.61 |
| tp_e04_cf_yr (ps) | 40.3 | 40.3 | 50.84 | 53.31 | 53.8 | 52.81 | +32.27 | +32.27 |
| tp_e05_cr_yf (ps) | 29.96 | 29.96 | 37.83 | 39.52 | 39.86 | 39.18 | +31.90 | +31.90 |
| tp_e06_af_yr (ps) | 54.31 | 54.31 | 70.37 | 73.58 | 74.22 | 72.94 | +35.47 | +35.47 |
| tp_e07_ar_yf (ps) | 36.56 | 36.56 | 49.07 | 51.38 | 51.84 | 50.92 | +40.53 | +40.53 |
| tp_e10_cf_yr (ps) | 40.93 | 40.93 | 51.35 | 53.81 | 54.31 | 53.32 | +31.47 | +31.47 |
| tp_e11_cr_yf (ps) | 40.85 | 40.85 | 52.44 | 54.23 | 54.59 | 53.87 | +32.76 | +32.76 |
| tp_e12_bf_yr (ps) | 60.13 | 60.13 | 80.21 | 83.3 | 83.92 | 82.69 | +38.55 | +38.55 |
| tp_e15_br_yf (ps) | 46.21 | 46.21 | 62.32 | 64.58 | 65.02 | 64.13 | +39.74 | +39.74 |
| tphl_worst (ps) | 46.21 | 46.21 | 62.32 | 64.58 | 65.02 | 64.13 | +39.74 | +39.74 |
| tplh_worst (ps) | 60.13 | 60.13 | 80.21 | 83.3 | 83.92 | 82.69 | +38.55 | +38.55 |
| tpd_worst_avg (ps) | 53.17 | 53.17 | 71.27 | 73.94 | 74.47 | 73.41 | +39.07 | +39.07 |
| tp_worst (ps) | 60.13 | 60.13 | 80.21 | 83.3 | 83.92 | 82.69 | +38.55 | +38.55 |
| tt_e01_cf_yr (ps) | 54.94 | 54.94 | 73.25 | 77.05 | 77.81 | 76.29 | +40.25 | +40.25 |
| tt_e02_cr_yf (ps) | 35.25 | 35.25 | 44.39 | 46 | 46.32 | 45.67 | +30.50 | +30.50 |
| tt_e04_cf_yr (ps) | 54.66 | 54.66 | 73.31 | 77.08 | 77.84 | 76.33 | +41.02 | +41.02 |
| tt_e05_cr_yf (ps) | 43.92 | 43.92 | 56.75 | 58.88 | 59.3 | 58.45 | +34.05 | +34.05 |
| tt_e06_af_yr (ps) | 73.06 | 73.06 | 103.1 | 107.9 | 108.8 | 106.9 | +47.65 | +47.65 |
| tt_e07_ar_yf (ps) | 41.48 | 41.48 | 55.63 | 58.06 | 58.55 | 57.57 | +39.96 | +39.96 |
| tt_e10_cf_yr (ps) | 81.2 | 81.2 | 112.2 | 116 | 116.7 | 115.2 | +42.85 | +42.85 |
| tt_e11_cr_yf (ps) | 54.56 | 54.56 | 73.95 | 76.24 | 76.7 | 75.78 | +39.72 | +39.72 |
| tt_e12_bf_yr (ps) | 73.11 | 73.11 | 103.3 | 108 | 108.9 | 107 | +47.68 | +47.68 |
| tt_e15_br_yf (ps) | 54.03 | 54.03 | 74.37 | 76.81 | 77.3 | 76.32 | +42.15 | +42.15 |
| pavg (uW) | 18.81 | 18.81 | 26.98 | 28.19 | 28.43 | 27.95 | +49.88 | +49.88 |
| idd_avg (uA) | -10.45 | -10.45 | -14.99 | -15.66 | -15.79 | -15.53 | +49.88 | +49.88 |
| iddl_avg (uA) |  | n/a | -1.607 | -1.639 | -1.645 | -1.632 |  |  |
| voh (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vol (V) | 0.0002313 | 0.0002313 | 0.0004572 | 0.0004581 | 0.0004582 | 0.0004579 |  |  |
| g_e03_bf_yf (V) | 2.304e-07 | 2.304e-07 | 1.647e-07 | 2.453e-08 | 2.787e-08 | 2.17e-08 |  |  |
| g_e08_br_yf (V) | 0.02129 | 0.02129 | 0.0195 | 0.02044 | 0.02063 | 0.02025 |  |  |
| g_e09_af_yf (V) | 0.008311 | 0.008311 | 0.04805 | 0.04594 | 0.04554 | 0.04637 |  |  |
| g_e13_cf_yr (V) | 1.709 | 1.709 | 1.719 | 1.714 | 1.713 | 1.715 |  |  |
| g_e14_cr_yr (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| g_e16_ar_yf (V) | 0.07428 | 0.07428 | 0.06949 | 0.07027 | 0.07043 | 0.07011 |  |  |
| vy_000 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_001 (V) | 1.8 | 1.8 | 1.799 | 1.799 | 1.799 | 1.799 |  |  |
| vy_010 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_011 (V) | 0.0002313 | 0.0002313 | 0.0004572 | 0.0004581 | 0.0004582 | 0.0004579 |  |  |
| vy_100 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_101 (V) | 2.08e-08 | 2.08e-08 | 2.025e-08 | 2.025e-08 | 2.025e-08 | 2.025e-08 |  |  |
| vy_110 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_111 (V) | 7.036e-09 | 7.036e-09 | 6.454e-09 | 1.82e-08 | 2.604e-08 | 1.624e-08 |  |  |
| td_e01_cf_yr (ps) | 53.8 | 53.8 | n/a | n/a | n/a | n/a |  |  |
| td_e02_cr_yf (ps) | 35.23 | 35.23 | n/a | n/a | n/a | n/a |  |  |
| td_e04_cf_yr (ps) | 54.53 | 54.53 | n/a | n/a | n/a | n/a |  |  |
| td_e05_cr_yf (ps) | 40.69 | 40.69 | n/a | n/a | n/a | n/a |  |  |
| td_e06_af_yr (ps) | 75.68 | 75.68 | n/a | n/a | n/a | n/a |  |  |
| td_e07_ar_yf (ps) | 53.85 | 53.85 | n/a | n/a | n/a | n/a |  |  |
| td_e10_cf_yr (ps) | 55 | 55 | n/a | n/a | n/a | n/a |  |  |
| td_e11_cr_yf (ps) | 58.09 | 58.09 | n/a | n/a | n/a | n/a |  |  |
| td_e12_bf_yr (ps) | 89.05 | 89.05 | n/a | n/a | n/a | n/a |  |  |
| td_e15_br_yf (ps) | 70.08 | 70.08 | n/a | n/a | n/a | n/a |  |  |

Input edges in cycle 2 (ns): C↓ 17, C↑ 18, C↓ 20, C↑ 21, A↓ 22, A↑ 23, C↓ 26, C↑ 27, B↓ 28, B↑ 31

## Truth table and log checks

- **Step 4C log**: TRUTH TABLE OAI21: PASS (8/8)
- **a_pre_4c**: TRUTH TABLE OAI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=1  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=1  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **c_post_devices**: TRUTH TABLE OAI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=1  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=1  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **d_post_pex**: TRUTH TABLE OAI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=1  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=1  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_p20**: TRUTH TABLE OAI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=1  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=1  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_m20**: TRUTH TABLE OAI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=1  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=1  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!

Waveform figure: `fo1_pre_vs_post_oai21.svg` (this folder); lower panels = the four slowest pre-layout edges.

RESULT: OK, worst tp pre 60.13 ps, post 83.30 ps (+38.5 %); Pavg pre 18.807 uW, post 28.187 uW
