# Step 5C INV FO1: pre-layout vs post-layout (Bhargav Sai N, 2025102032)

Same stimulus, load, .tran and .meas as Step 4A (`04_spice/inverter/inverter_tb.sp`). All values [Sim]; % columns [Derived].

| quantity | Step 4A log (ngspice-42) | a_pre_4a | c_post_devices | d_post_pex | e_post_pex_cw_p20 | e_post_pex_cw_m20 | d vs a (%) |
|---|---|---|---|---|---|---|---|
| tphl (ps) | 27.36 | 27.36 | 33.1 | 34.35 | 34.6 | 34.1 | +25.54 |
| tplh (ps) | 31.31 | 31.31 | 37.33 | 38.74 | 39.02 | 38.46 | +23.75 |
| tpd (ps) | 29.34 | 29.34 | 35.22 | 36.55 | 36.81 | 36.28 | +24.59 |
| trise (ps) | 45.75 | 45.75 | 55.32 | 57.21 | 57.59 | 56.83 | +25.03 |
| tfall (ps) | 37.2 | 37.2 | 44.24 | 45.71 | 46 | 45.41 | +22.87 |
| pavg (uW) | 8.479 | 8.479 | 10.89 | 11.39 | 11.49 | 11.29 | +34.29 |
| idd_avg (uA) | -4.711 | -4.711 | -6.052 | -6.326 | -6.381 | -6.271 | +34.29 |
| iddl_avg (uA) |  | n/a | -1.1 | -1.113 | -1.115 | -1.11 |  |
| vol (V) | 1.138e-08 | 1.138e-08 | 1.004e-08 | 7.123e-09 | 7.166e-09 | 7.116e-09 |  |
| voh (V) | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | 1.8 | +0.00 |
| tin_r (ps) | 40 | 40 | 40 | 40 | 40 | 40 | +0.00 |

## Log checks

- **a_pre_4a**: error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **c_post_devices**: error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **d_post_pex**: error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_p20**: error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!
- **e_post_pex_cw_m20**: error lines 0; warnings: Warning: Pd = 0 is less than W.; Warning: Ps = 0 is less than W.; Warning: command 'plot' is not available during batch simulation, ignored!

Waveform figure: `fo1_pre_vs_post.svg` (this folder).

RESULT: OK, tpd pre 29.34 ps, post 36.55 ps; Pavg pre 8.479 uW, post 11.387 uW
