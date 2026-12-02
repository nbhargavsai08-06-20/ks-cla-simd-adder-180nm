# Step 5D NAND2 FO1: pre-layout vs post-layout (Bhargav Sai N, 2025102032)

Same stimulus, FO1 load, .tran and Run 1 .meas as Step 4B (`04_spice/gates/nand2/nand2_tb.sp`). All measured values [Sim]; worst/average rows and % columns [Derived]. Cases c/d/e run Run 1 only.

| quantity | Step 4B log (ngspice-42) | a_pre_4b | c_post_devices | d_post_pex | e_post_pex_cw_p20 | e_post_pex_cw_m20 | d vs a (%) | d vs 4B log (%) |
|---|---|---|---|---|---|---|---|---|
| tp_b_r_yf (ps) | 30.1 | 30.1 | 38.28 | 39.87 | 40.18 | 39.55 | +32.44 | +32.44 |
| tp_b_f_yr (ps) | 47.21 | 47.21 | 58.75 | 60.92 | 61.35 | 60.48 | +29.02 | +29.02 |
| tp_a_r_yf (ps) | 28.3 | 28.3 | 34.22 | 36.15 | 36.53 | 35.76 | +27.74 | +27.74 |
| tp_a_f_yr (ps) | 37.63 | 37.63 | 46.05 | 48.62 | 49.14 | 48.11 | +29.20 | +29.20 |
| tphl_worst (ps) | 30.1 | 30.1 | 38.28 | 39.87 | 40.18 | 39.55 | +32.44 | +32.44 |
| tplh_worst (ps) | 47.21 | 47.21 | 58.75 | 60.92 | 61.35 | 60.48 | +29.02 | +29.02 |
| tpd_worst_avg (ps) | 38.66 | 38.66 | 48.52 | 50.39 | 50.77 | 50.02 |  |  |
| tp_worst (ps) | 47.21 | 47.21 | 58.75 | 60.92 | 61.35 | 60.48 | +29.02 | +29.02 |
| tt_b_r_yf (ps) | 39.47 | 39.47 | 48.92 | 51.21 | 51.67 | 50.75 | +29.76 | +29.76 |
| tt_b_f_yr (ps) | 60.43 | 60.43 | 79.14 | 82.77 | 83.49 | 82.04 | +36.96 | +36.96 |
| tt_a_r_yf (ps) | 41.05 | 41.05 | 50.04 | 52.12 | 52.55 | 51.71 | +26.99 | +26.99 |
| tt_a_f_yr (ps) | 50.62 | 50.62 | 64.34 | 67.9 | 68.65 | 67.16 | +34.16 | +34.16 |
| pavg (uW) | 12.06 | 12.06 | 16.47 | 17.3 | 17.47 | 17.14 | +43.50 | +43.50 |
| idd_avg (uA) | -6.699 | -6.699 | -9.15 | -9.613 | -9.706 | -9.521 | +43.50 | +43.50 |
| iddl_avg (uA) |  | n/a | -1.182 | -1.205 | -1.209 | -1.2 |  |  |
| voh (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vol (V) | 4.45e-07 | 4.45e-07 | 1.03e-07 | 1.605e-08 | 6.847e-08 | 4.974e-08 |  |  |
| g_a_f_00 (V) | 1.699 | 1.699 | 1.707 | 1.701 | 1.7 | 1.703 |  |  |
| g_a_r_10 (V) | 1.796 | 1.796 | 1.778 | 1.782 | 1.782 | 1.781 |  |  |
| g_b_f_00 (V) | 1.742 | 1.742 | 1.746 | 1.745 | 1.744 | 1.745 |  |  |
| g_b_r_01 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_00 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_01 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_10 (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 |  |  |
| vy_11 (V) | 4.45e-07 | 4.45e-07 | 1.03e-07 | 1.605e-08 | 6.847e-08 | 4.974e-08 |  |  |
| tpd_b_r_yf (ps) | 42.52 | 42.52 | n/a | n/a | n/a | n/a |  |  |
| tpd_b_f_yr (ps) | 64.42 | 64.42 | n/a | n/a | n/a | n/a |  |  |
| tpd_a_r_yf (ps) | 36.69 | 36.69 | n/a | n/a | n/a | n/a |  |  |
| tpd_a_f_yr (ps) | 48.83 | 48.83 | n/a | n/a | n/a | n/a |  |  |

Input edges in cycle 2 (ns): B↑ 10, B↓ 11, A↑ 14, A↓ 15

## Truth table and log checks

- **Step 4B log**: TRUTH TABLE NAND2: PASS (4/4)
- **a_pre_4b**: TRUTH TABLE NAND2: PASS (4/4) (AB=10: expected Y=1  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=1  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **c_post_devices**: TRUTH TABLE NAND2: PASS (4/4) (AB=10: expected Y=1  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=1  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **d_post_pex**: TRUTH TABLE NAND2: PASS (4/4) (AB=10: expected Y=1  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=1  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_p20**: TRUTH TABLE NAND2: PASS (4/4) (AB=10: expected Y=1  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=1  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_m20**: TRUTH TABLE NAND2: PASS (4/4) (AB=10: expected Y=1  PASS; AB=11: expected Y=0  PASS; AB=00: expected Y=1  PASS; AB=01: expected Y=1  PASS); error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!

Waveform figure: `fo1_pre_vs_post_nand2.svg` (this folder).

RESULT: OK, worst tp pre 47.21 ps, post 60.92 ps (+29.0 %); Pavg pre 12.058 uW, post 17.304 uW
