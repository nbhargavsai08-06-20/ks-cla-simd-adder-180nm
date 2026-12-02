# Step 5E AOI21 FO1: pre-layout vs post-layout (Bhargav Sai N, 2025102032)

Same stimulus, FO1 load, .tran and Run 1 .meas as Step 4C (`04_spice/gates/aoi21/aoi21_tb.sp`). All measured values [Sim]; worst/average rows and % columns [Derived]. Cases c/d/e run Run 1 only.

| quantity | Step 4C log (ngspice-42) | a_pre_4c | c_post_devices | d_post_pex | e_post_pex_cw_p20 | e_post_pex_cw_m20 | d vs a (%) | d vs 4C log (%) |
|---|---|---|---|---|---|---|---|---|
| tp_e01_cr_yf (ps) | 35.6 | 35.6 | 46.82 | 49.31 | 49.81 | 48.81 | +38.53 | +38.53 |
| tp_e02_cf_yr (ps) | 32 | 32 | 39.86 | 41.79 | 42.17 | 41.4 | +30.57 | +30.57 |
| tp_e04_cr_yf (ps) | 36.54 | 36.54 | 47.68 | 50.14 | 50.64 | 49.65 | +37.23 | +37.23 |
| tp_e05_cf_yr (ps) | 38.74 | 38.74 | 47.87 | 50.1 | 50.54 | 49.65 | +29.33 | +29.33 |
| tp_e06_ar_yf (ps) | 44.17 | 44.17 | 59.36 | 61.68 | 62.14 | 61.21 | +39.65 | +39.65 |
| tp_e07_af_yr (ps) | 49.56 | 49.56 | 66.67 | 69.53 | 70.1 | 68.96 | +40.31 | +40.31 |
| tp_e10_cr_yf (ps) | 37.09 | 37.09 | 48.25 | 50.72 | 51.21 | 50.23 | +36.74 | +36.74 |
| tp_e11_cf_yr (ps) | 49.56 | 49.56 | 61.98 | 64.24 | 64.69 | 63.79 | +29.61 | +29.61 |
| tp_e12_br_yf (ps) | 45.89 | 45.89 | 63.26 | 65.54 | 66 | 65.09 | +42.82 | +42.82 |
| tp_e15_bf_yr (ps) | 59.29 | 59.29 | 79.5 | 82.27 | 82.82 | 81.72 | +38.75 | +38.75 |
| tphl_worst (ps) | 45.89 | 45.89 | 63.26 | 65.54 | 66 | 65.09 | +42.82 | +42.82 |
| tplh_worst (ps) | 59.29 | 59.29 | 79.5 | 82.27 | 82.82 | 81.72 | +38.75 | +38.75 |
| tpd_worst_avg (ps) | 52.59 | 52.59 | 71.38 | 73.91 | 74.41 | 73.4 | +40.53 | +40.53 |
| tp_worst (ps) | 59.29 | 59.29 | 79.5 | 82.27 | 82.82 | 81.72 | +38.75 | +38.75 |
| tt_e01_cr_yf (ps) | 42.09 | 42.09 | 57.06 | 60.34 | 60.99 | 59.69 | +43.36 | +43.36 |
| tt_e02_cf_yr (ps) | 45.42 | 45.42 | 60.09 | 62.39 | 62.86 | 61.92 | +37.37 | +37.37 |
| tt_e04_cr_yf (ps) | 41.64 | 41.64 | 57.08 | 60.32 | 60.97 | 59.68 | +44.87 | +44.87 |
| tt_e05_cf_yr (ps) | 60.09 | 60.09 | 82.6 | 85.73 | 86.37 | 85.1 | +42.66 | +42.66 |
| tt_e06_ar_yf (ps) | 56.21 | 56.21 | 80.71 | 84.37 | 85.1 | 83.63 | +50.08 | +50.08 |
| tt_e07_af_yr (ps) | 59.5 | 59.5 | 84.22 | 87.98 | 88.73 | 87.22 | +47.86 | +47.86 |
| tt_e10_cr_yf (ps) | 52.75 | 52.75 | 72.88 | 76.16 | 76.83 | 75.5 | +44.40 | +44.40 |
| tt_e11_cf_yr (ps) | 69.23 | 69.23 | 97.46 | 101 | 101.7 | 100.3 | +45.93 | +45.93 |
| tt_e12_br_yf (ps) | 56 | 56 | 80.77 | 84.41 | 85.13 | 83.68 | +50.73 | +50.73 |
| tt_e15_bf_yr (ps) | 69.68 | 69.68 | 98.74 | 102.5 | 103.3 | 101.8 | +47.13 | +47.13 |
| pavg (uW) | 18.69 | 18.69 | 27.16 | 28.48 | 28.74 | 28.21 | +52.37 | +52.37 |
| idd_avg (uA) | -10.38 | -10.38 | -15.09 | -15.82 | -15.97 | -15.67 | +52.37 | +52.37 |
| iddl_avg (uA) |  | n/a | -1.62 | -1.653 | -1.66 | -1.647 |  |  |
| voh (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vol (V) | 3.887e-07 | 3.887e-07 | 1.692e-07 | 1.171e-07 | 7.26e-08 | 2.165e-08 |  |  |
| g_e03_br_yr (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| g_e08_bf_yr (V) | 1.747 | 1.747 | 1.754 | 1.753 | 1.753 | 1.753 |  |  |
| g_e09_ar_yr (V) | 1.798 | 1.798 | 1.793 | 1.794 | 1.794 | 1.794 |  |  |
| g_e13_cr_yf (V) | 0.07093 | 0.07093 | 0.06473 | 0.06955 | 0.07046 | 0.06862 |  |  |
| g_e14_cf_yf (V) | 0.0001857 | 0.0001857 | 0.0003628 | 0.0003989 | 0.0004062 | 0.0003915 |  |  |
| g_e16_af_yr (V) | 1.703 | 1.703 | 1.712 | 1.712 | 1.711 | 1.712 |  |  |
| vy_000 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_001 (V) | 3.887e-07 | 3.887e-07 | 1.692e-07 | 1.171e-07 | 7.26e-08 | 2.165e-08 |  |  |
| vy_010 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_011 (V) | 4.659e-07 | 4.659e-07 | 7.1e-08 | 7.189e-08 | 1.1e-07 | 6.001e-08 |  |  |
| vy_100 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_101 (V) | 1.29e-08 | 1.29e-08 | 1.261e-08 | 7.115e-08 | 6.185e-08 | 5.063e-08 |  |  |
| vy_110 (V) | 0.0004025 | 0.0004025 | 0.0009185 | 0.001023 | 0.001044 | 0.001002 |  |  |
| vy_111 (V) | 4.544e-09 | 4.544e-09 | 2.142e-09 | 1.822e-09 | 1.755e-09 | 1.882e-09 |  |  |
| td_e01_cr_yf (ps) | 48.35 | 48.35 | n/a | n/a | n/a | n/a |  |  |
| td_e02_cf_yr (ps) | 40.79 | 40.79 | n/a | n/a | n/a | n/a |  |  |
| td_e04_cr_yf (ps) | 49.1 | 49.1 | n/a | n/a | n/a | n/a |  |  |
| td_e05_cf_yr (ps) | 48.28 | 48.28 | n/a | n/a | n/a | n/a |  |  |
| td_e06_ar_yf (ps) | 63.47 | 63.47 | n/a | n/a | n/a | n/a |  |  |
| td_e07_af_yr (ps) | 71.31 | 71.31 | n/a | n/a | n/a | n/a |  |  |
| td_e10_cr_yf (ps) | 49.63 | 49.63 | n/a | n/a | n/a | n/a |  |  |
| td_e11_cf_yr (ps) | 65.19 | 65.19 | n/a | n/a | n/a | n/a |  |  |
| td_e12_br_yf (ps) | 69.13 | 69.13 | n/a | n/a | n/a | n/a |  |  |
| td_e15_bf_yr (ps) | 87.12 | 87.12 | n/a | n/a | n/a | n/a |  |  |

Input edges in cycle 2 (ns): C↑ 17, C↓ 18, C↑ 20, C↓ 21, A↑ 22, A↓ 23, C↑ 26, C↓ 27, B↑ 28, B↓ 31

## Truth table and log checks

- **Step 4C log**: TRUTH TABLE AOI21: PASS (8/8)
- **a_pre_4c**: TRUTH TABLE AOI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=0  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=0  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **c_post_devices**: TRUTH TABLE AOI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=0  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=0  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **d_post_pex**: TRUTH TABLE AOI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=0  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=0  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_p20**: TRUTH TABLE AOI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=0  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=0  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_m20**: TRUTH TABLE AOI21: PASS (8/8) (ABC=000: expected Y=1  PASS; ABC=001: expected Y=0  PASS; ABC=010: expected Y=1  PASS; ABC=011: expected Y=0  PASS; ABC=100: expected Y=1  PASS; ABC=101: expected Y=0  PASS; ABC=110: expected Y=0  PASS; ABC=111: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!

Waveform figure: `fo1_pre_vs_post_aoi21.svg` (this folder); lower panels = the four slowest pre-layout edges.

RESULT: OK, worst tp pre 59.29 ps, post 82.27 ps (+38.8 %); Pavg pre 18.691 uW, post 28.479 uW
