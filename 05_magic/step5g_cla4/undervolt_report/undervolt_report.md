# Undervolting study: post-layout registered CLA4 (Bhargav Sai N, 2025102032)

TA suggestion (Nov 22): find the minimum VDD at which the complete adder works reliably, then fmax and power at
several voltages. All numbers are **[Sim]**: ngspice-45.2 in WSL, post-layout C-extracted `cla4_top` (Step 5G run2,
`run2/verify/cla4_top_sim_pex.spice`), TSMC 180 nm BSIM3 (`TSMC_180nm.txt`, included in place), 27 °C, all supplies
(input regs, core, output regs, load INVs) at the same VDD, clock and input swing = VDD, clock edges 50 ps.

## 1. Result

| VDD (V) | fmax (MHz) | T (ps) | P1 @ fmax (µW) | P2 @ fmax (µW) | P1 @ 250 MHz (µW) | P2 @ 250 MHz (µW) | E/cycle @ fmax (fJ) | EDP (fJ·ns) |
|---|---|---|---|---|---|---|---|---|
| 1.80 | 1098.9 | 910 | 2331.1 | 2532.4 | 525.7 | 574.5 | 2121 | 1930 |
| 1.60 | 934.6 | 1070 | 1543.2 | 1671.1 | 409.2 | 446.2 | 1651 | 1767 |
| 1.40 | 769.2 | 1300 | 957.0 | 1032.8 | 308.3 | 335.4 | 1244 | 1617 |
| 1.20 | 578.0 | 1730 | 518.7 | 557.8 | 222.2 | 241.1 | 897 | **1553** |
| 1.00 | 387.6 | 2580 | 235.8 | 252.4 | 151.1 | 162.4 | 608 | 1570 |
| 0.90 | 284.9 | 3510 | 138.3 | 147.5 | 120.9 | 129.2 | 485 | 1704 |
| 0.80 | 177.9 | 5620 | 66.9 | 71.2 | – | – | 376 | 2114 |
| 0.75 | 129.5 | 7720 | 42.3 | 44.9 | – | – | 326 | 2520 |
| 0.70 | 73.6 | 13580 | 20.6 | 21.9 | – | – | 280 | 3798 |
| **0.65** | **49.5** | 20180 | 11.8 | 12.5 | – | – | **238** | 4799 |
| 0.60 | see §4 | (54180 sweep) | – | – | – | – | – | – |

- fmax = shortest clock period at which **all 512 input combinations** give correct *registered* outputs (same
  criterion as Step 5G; 1.8 V reproduces Step 5G exactly: T = 910 ps, P1 2331.141 µW, P1 @ 250 MHz 525.709 µW).
- P1 = handout power pattern, P2 = random pattern, 10 cycles, average DUT power (VDD·charge from the DUT supplies).
  250 MHz points exist only where fmax ≥ 250 MHz. All power runs have 0 registered failures.
- E/cycle = P1 × T at own fmax. EDP = E × T.
- **Vmin (512-vector confirmed) = 0.65 V** (49.5 MHz). 0.60 V passes the 41-vector sweep at 54.2 ns and every
  vector that was simulated in the 512-vector run, but that run could not be completed numerically (§4).

Plots (this folder): `uv_fmax_vs_vdd.png`, `uv_power_vs_vdd.png`, `uv_energy_vs_vdd.png`; data `uv_merged.csv`.

## 2. What it means (viva points)

- **Delay vs VDD.** fmax falls 1.9× from 1.8 V to 1.2 V, then 11.7× from 1.2 V to 0.65 V. Above ~1 V the
  alpha-power law holds (I_on ∝ (VDD−Vt)^α); near Vt (~0.45–0.5 V here [Est], not extracted from the model) the overdrive goes to zero, and stacked
  devices (2-high PMOS in NOR2/OAI21, body effect) slow most, so delay rises steeply.
- **Energy vs VDD.** Energy per operation falls from 2121 fJ to 238 fJ (8.9× lower) from 1.8 V to 0.65 V, a bit
  better than CV² alone ((0.65/1.8)² → 7.7×), because short-circuit current also falls. At 1.8 V energy per cycle is the
  same at fmax and at 250 MHz (2121 vs 2103 fJ), so leakage is negligible at these speeds; it is dynamic power.
- **Power at a fixed 250 MHz.** Dropping VDD from 1.8 V to 0.9 V keeps 250 MHz and cuts P1 from 525.7 µW to
  120.9 µW (−77 %). That is the practical use of undervolting: run at the lowest VDD that still meets the clock.
- **Best EDP at 1.2 V** (1553 fJ·ns; 1.0 V is 1.1 % higher). Below that, delay grows faster than energy falls.
- **Where it fails (0.70 V diagnosis, T = 6.75 ns).** Waveforms of every stage were checked (`scripts/uv_diag.py`):
  the 9 input TSPC flip-flops capture correctly; the combinational core is still mid-transition at 1.45T (outputs at
  0.4–0.6 V); at 0.80 V, the same period, all three stages are correct. So low-VDD failure is a speed limit of the
  logic, not a logic or flip-flop failure, and it goes away with a longer period (0.70 V passes at 13.58 ns).

## 3. Method

1. Testbenches = the accepted Step 5G post-layout ones (`make_sims.py` + `split_sweep.py`, stimulus and checks
   unchanged), then only these edits (`scripts/uv_job.py`): `.param supply` → VDD; pass levels 0.18/1.62 V →
   0.1/0.9·VDD; power `-1.8*Q` → `-VDD*Q`; clock check level → VDD/2; `wrdata` removed; `set num_threads=1`.
2. Per VDD: 7-point 41-vector sweep around an alpha-power estimate (extended up/down if needed), fine sweep, then the
   512-vector confirmation, bumping T by max(2 %, 10 ps) until 0 registered failures (up to 6 tries).
3. Phase 1 (`undervolt/`) gave the 1.8–1.2 V rows. At ≤ 1.0 V every simulation longer than ~240 ns stopped with
   ngspice "Timestep too small" (node `vcin#branch`), so phase 2 (`undervolt_p2/`, `scripts/uv_job2.py`) re-ran
   **only an aborted simulation** with a solver fallback: level 1 `.options method=gear`; level 2 also a 10 ps
   maximum internal step. The log names each fallback. All six confirmations at 1.0–0.65 V needed level 2 (finer
   time step, i.e. more accurate, not less). Check of the fallback: 1.8 V with gear (level 1) forced gives 512/512
   (0 registered failures) at T = 910 ps and P1 @ 250 MHz = 525.689 µW vs 525.709 µW (−0.004 %).
4. fmax resolution (last failing/invalid sweep point below the confirmed T): 1.8 V 880 ps (6 fails); 1.0 V 2490;
   0.9 V 3370; 0.8 V 5360; 0.75 V 7160; 0.70 V 10280 fails, 11930–12010 INVALID; 0.65 V 16480 fails, 17710–18950
   INVALID. For 0.70/0.65 V the true fmax may be somewhat higher than quoted (quoted values are safe, confirmed).

## 4. Limits and open points

- **0.60 V:** sweep passes at 54.18 and 62.46 ns. In the 512-vector runs (T = 54.18 and 55.26 ns, 4 chunks each)
  ngspice aborted even at level 2 at 4.06 µs (vector 73 of 128 per chunk); all registered checks before the abort
  passed (no failure at k < 73), the failures logged after it are post-abort artefacts. So 0.60 V is **likely
  functional at ~18 MHz but not confirmed**; power at 0.60 V was not measured. The job was stopped there.
- C-only extraction (no wire R) and one corner (TT model, 27 °C); K2 still provisional; at low VDD process variation
  matters much more than at 1.8 V, so a silicon Vmin would need margin.
- The power runs at own fmax show "core window" failures (combinational output sampled in a fixed window), with 0
  registered failures. Step 5G at 1.8 V shows exactly the same (12 for P1), so this is the check window, not an error.

## 5. Files

- `scripts/uv_job.py`, `uv_job.sh`, `RUN_UNDERVOLT.bat` (phase 1); `scripts/uv_job2.py`, `uv_job2.sh`,
  `RUN_UNDERVOLT2.bat`, `uv_check.sh`, `RUN_UV_CHECK.bat` (phase 2 + gear check); `scripts/uv_diag.py` (stage check);
  `scripts/uv_report.py` (merge + plots).
- `undervolt/uv_status_phase1.log`, `undervolt_p2/uv_status.log` (every sim, fallback and result);
  `undervolt_p2/diag_V0p70|V0p80/diag_waves.txt` (stage waveforms); `undervolt_report/` (this report, csv, plots).
- `undervolt/_test`, `_test2`, `_test3`: dry-run testbenches from script tests (harmless; can be deleted).

## References

- [B1] N. Weste, D. Harris, *CMOS VLSI Design*, 4th ed. (alpha-power law, energy–delay, low-voltage operation).
- T. Sakurai, A. R. Newton, "Alpha-power law MOSFET model...", IEEE JSSC 25(2), 1990.
