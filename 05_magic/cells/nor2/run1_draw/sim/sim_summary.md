# Step 5D NOR2 FO1: pre-layout vs post-layout (Bhargav Sai N, 2025102032)

Same stimulus, FO1 load, .tran and Run 1 .meas as Step 4B (`04_spice/gates/nor2/nor2_tb.sp`). All measured values [Sim]; worst/average rows and % columns [Derived]. Cases c/d/e run Run 1 only.

| quantity | Step 4B log (ngspice-42) | a_pre_4b | c_post_devices | d_post_pex | e_post_pex_cw_p20 | e_post_pex_cw_m20 | d vs a (%) | d vs 4B log (%) |
|---|---|---|---|---|---|---|---|---|
| tp_a_r_yf (ps) | 35.23 | 35.23 | 45.17 | 47.31 | 47.73 | 46.88 | +34.28 | +34.28 |
| tp_a_f_yr (ps) | 37.82 | 37.82 | 46.22 | 48.55 | 49 | 48.07 | +28.38 | +28.38 |
| tp_b_r_yf (ps) | 46.68 | 46.68 | 61.17 | 62.97 | 63.33 | 62.61 | +34.88 | +34.88 |
| tp_b_f_yr (ps) | 44.07 | 44.07 | 56.78 | 58.66 | 59.02 | 58.28 | +33.11 | +33.11 |
| tphl_worst (ps) | 46.68 | 46.68 | 61.17 | 62.97 | 63.33 | 62.61 | +34.88 | +34.88 |
| tplh_worst (ps) | 44.07 | 44.07 | 56.78 | 58.66 | 59.02 | 58.28 | +33.11 | +33.11 |
| tpd_worst_avg (ps) | 45.38 | 45.38 | 58.97 | 60.81 | 61.17 | 60.45 |  |  |
| tp_worst (ps) | 46.68 | 46.68 | 61.17 | 62.97 | 63.33 | 62.61 | +34.88 | +34.88 |
| tt_a_r_yf (ps) | 39.86 | 39.86 | 52.63 | 55.19 | 55.7 | 54.68 | +38.46 | +38.46 |
| tt_a_f_yr (ps) | 56.92 | 56.92 | 75.23 | 78.04 | 78.68 | 77.48 | +37.12 | +37.12 |
| tt_b_r_yf (ps) | 54.39 | 54.39 | 74.53 | 77.03 | 77.53 | 76.53 | +41.64 | +41.64 |
| tt_b_f_yr (ps) | 56.07 | 56.07 | 75.8 | 78.9 | 79.52 | 78.28 | +40.72 | +40.72 |
| pavg (uW) | 13.21 | 13.21 | 18.14 | 18.88 | 19.03 | 18.73 | +42.94 | +42.94 |
| idd_avg (uA) | -7.338 | -7.338 | -10.08 | -10.49 | -10.57 | -10.41 | +42.94 | +42.94 |
| iddl_avg (uA) |  | n/a | -1.238 | -1.261 | -1.265 | -1.256 |  |  |
| voh (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vol (V) | 3.795e-07 | 3.795e-07 | 1.282e-07 | 9.833e-08 | 1.379e-07 | 3.783e-08 |  |  |
| g_a_f_01 (V) | 0.0001096 | 0.0001096 | 0.0002067 | 0.0002007 | 0.0001998 | 0.0002017 |  |  |
| g_a_r_01 (V) | 0.07138 | 0.07138 | 0.06668 | 0.07089 | 0.07172 | 0.07006 |  |  |
| g_b_f_10 (V) | 4.821e-05 | 4.821e-05 | 5.833e-05 | 5.798e-05 | 5.792e-05 | 5.805e-05 |  |  |
| g_b_r_10 (V) | 0.02093 | 0.02093 | 0.01975 | 0.02108 | 0.02135 | 0.02082 |  |  |
| vy_00 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_01 (V) | 0.0002332 | 0.0002332 | 0.0004674 | 0.0004703 | 0.0004709 | 0.0004697 |  |  |
| vy_10 (V) | 3.795e-07 | 3.795e-07 | 1.282e-07 | 9.833e-08 | 1.379e-07 | 3.783e-08 |  |  |
| vy_11 (V) | 8.05e-05 | 8.05e-05 | 7.338e-05 | 7.285e-05 | 7.274e-05 | 7.296e-05 |  |  |
| tpd_a_r_yf (ps) | 46.64 | 46.64 | n/a | n/a | n/a | n/a |  |  |
| tpd_a_f_yr (ps) | 46.85 | 46.85 | n/a | n/a | n/a | n/a |  |  |
| tpd_b_r_yf (ps) | 66.56 | 66.56 | n/a | n/a | n/a | n/a |  |  |
| tpd_b_f_yr (ps) | 61.14 | 61.14 | n/a | n/a | n/a | n/a |  |  |

Input edges in cycle 2 (ns): A↑ 9, A↓ 12, B↑ 13, B↓ 16

## Truth table and log checks

- **Step 4B log**: TRUTH TABLE NOR2: PASS (4/4)
- **a_pre_4b**: TRUTH TABLE NOR2: PASS (4/4) (AB=10: expected Y=0  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **c_post_devices**: TRUTH TABLE NOR2: PASS (4/4) (AB=10: expected Y=0  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **d_post_pex**: TRUTH TABLE NOR2: PASS (4/4) (AB=10: expected Y=0  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_p20**: TRUTH TABLE NOR2: PASS (4/4) (AB=10: expected Y=0  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_m20**: TRUTH TABLE NOR2: PASS (4/4) (AB=10: expected Y=0  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=0  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!

Waveform figure: `fo1_pre_vs_post_nor2.svg` (this folder).

RESULT: OK, worst tp pre 46.68 ps, post 62.97 ps (+34.9 %); Pavg pre 13.208 uW, post 18.880 uW
