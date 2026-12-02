# Ripple-carry baseline vs Kogge–Stone (schematic NGSPICE)

Bhargav Sai N, 2025102032. Written Nov 14, 2026, for the mid-evaluation.

## Why this exists

TA Madhan (Nov 14) said that what counts for grading is how much speedup we got, through which technique, and why it raises f_clk,max. Until now we only had the Kogge–Stone (KS) adder and nothing to measure a speedup against. This folder adds a 4-bit ripple-carry adder (RCA) built under exactly the same conditions, so the speedup is a measured number, not a claim.

## What is the same and what differs

| | RCA baseline (this folder) | KS (Step 4F, `04_spice/cla4`) |
|---|---|---|
| Cells and sizes | `04_spice/cla4/lib/cells_4f.sp`, `.include`d in place | same file |
| Registers | 9 + 5 TSPC11 (Step 4E) | same |
| Loads | 20λ/10λ inverter on every registered output | same |
| Testbench generator | `gen4f.py`, imported unchanged; only the core subcircuit differs | `gen4f.py` |
| Vectors, clock, ramps, checks | identical (same seed, same 512-vector order) | — |
| Carry logic | 4 inverting stages in series: OAI21 → AOI21 → OAI21 → AOI21, then an INV for c4 [B1, Sec. 11.2.2] | 3 prefix levels: L1 OAI21/NOR2, L2 AOI21/NAND2, L3 OAI21 |
| Core transistors | 116 T | 146 T |

The RCA carry chain alternates polarity, so no inverter is needed between stages, the same trick the KS levels use. The AOI21 stages need true p and g for bits 1 and 3, which come from one inverter each. These inverters sit off the carry path. The late carry goes on pin a (the inner transistor), as in Step 4F.

Netlist: `lib/rca4_core.sp`, `lib/rca4_reg.sp`. Generator: `gen_rca.py`.

## Simulator check

The device that ran these simulations has ngspice-41 (a conda-forge build, in `_sim_tool/`), not the ngspice-42 used in Step 4F. To make sure the comparison is like for like, the KS V1–V5 testbench was regenerated and re-run on ngspice-41 (`ks_check/`). All 122 delays match the Step 4F table to every printed digit (worst 483.30 ps in that set, V1 422.57 ps), so the two simulators give the same numbers for this circuit.

## Results (TT, 1.8 V, 27 °C, schematic level)

| Quantity | RCA | KS | KS vs RCA |
|---|---|---|---|
| Functional checks (512 vectors, 250 MHz) | 5150 / 5150 pass | 5150 / 5150 pass | – |
| tpd, handout vector V1 (Cin 0→1, worst output) | 521.34 ps (c4) | 422.57 ps (s3) | −18.9 % |
| c4 delay for V1 | 521.34 ps | 178.25 ps | −65.8 % |
| tpd, worst found | 566.59 ps (a0 → c4, V5) | 490.02 ps (b2 → s3) | −13.5 % |
| CLK → D, worst | 675.31 ps | 622.19 ps | −7.9 % |
| Input register tCQ, max seen | 138.93 ps | 159.86 ps | +15 % (KS loads Cin and the inputs more) |
| Sweep: last pass / first fail | 710 / 705 ps (745 ps run aborted, see below) | 650 / 645 ps | – |
| 512-vector confirmation, registered outputs | 0 failures at 710 ps and at 705 ps | 0 at 660 ps, failed at 655 ps | – |
| Clock period used (sweep and 512 both pass) | 710 ps → 1.408 GHz | 660 ps → 1.515 GHz | f_op +7.6 % |
| Handout formula 1/(tpd + 46 + 22 ps) | 634.6 ps → 1.576 GHz | 558.0 ps → 1.792 GHz | – |
| Tc ≥ CLK→D + tsetup | 721.3 ps → 1.386 GHz | 668.2 ps → 1.497 GHz | – |
| Power P1 at 250 MHz (DUT) | 340.7 µW | 347.5 µW | +2.0 % |
| Power P2 at 250 MHz (DUT) | 346.5 µW | 385.8 µW | +11.3 % |
| PDP = P1 × tpd,worst | 193.0 fJ | 170.3 fJ | −11.8 % |
| EDP = P1 × tpd,worst² | 1.094e-22 J s | 8.34e-23 J s | −23.7 % |

## Why the speedup in tpd (13.5 %) becomes only 7.6 % in f_clk

The clock period has to cover the whole register-to-register path:

    Tc ≥ t_pcq + t_pd + t_setup      [B1, eq. 10.1]

Kogge–Stone only shortens t_pd. The register overhead (t_pcq ≈ 130–160 ps, t_setup = 46 ps, so about 200 ps) stays. In a 660 ps period that fixed part is about 30 %, so a 13.5 % cut in t_pd shows up as about 7–8 % in the period. KS also raises the input register's tCQ (Cin and the inputs drive more gates), which takes back part of the gain. This is also why the handout formula 1/(tpd + tsetup + thold) overestimates f_max for both adders: it leaves out t_pcq.

## Why Kogge–Stone is faster (carry levels)

| Path | RCA stages | KS stages |
|---|---|---|
| Cin → c4 | INV, OAI, AOI, OAI, AOI, INV = 6 | INV, OAI (L3) = 2 |
| a0 → c4 | L0 (2), 4 carry stages, INV = 7 | L0 (2), L1, L2, L3 = 5 |
| carry into s3 | 3 carry stages | 2 prefix levels |

The ripple carry needs one stage per bit, so its delay grows as N. Kogge–Stone combines (G, P) pairs in a tree, so it needs ⌈log₂(N+1)⌉ = 3 levels for 4 bits plus Cin [B1, Sec. 11.2.2, Table 11.3]. For 4 bits the difference is only 1–4 stages, which is why the gain is 13.5 % here and not larger. The gap grows with word length (8 bits: 8 stages vs 4 levels).

## Side observations

- RCA's c4 shows a full-swing static hazard on transition 0111/0000/1 → 1110/0000/1 (c4 stays 0 but glitches to 1.895 V). The registered output is still correct because the glitch settles before the capture edge.
- The 745 ps sweep point stopped with "timestep too small" at a PWL corner (a simulator time-resolution limit; the same issue is noted in `gen4f.py` for Step 4F). It counts as 71 failures in the log but is not a circuit failure: 750, 748, 746, 744 and 742 ps all pass (`logs/rca4_sweep_check_tb.log`).
- This is schematic level only. No RCA layout was made.

## Files

- `gen_rca.py`, `screen_rca.py`, `run.sh`, `plot_rca_ks.py`
- `lib/rca4_core.sp`, `lib/rca4_reg.sp`
- testbenches `rca4_*_tb.sp`; logs and tables in `logs/`
- `ks_check/`: KS re-run on ngspice-41
- `plots/rca_vs_ks_V1_waves.png`, `plots/rca_vs_ks_bars.png` (plotted from the saved waveform data)
- `_sim_tool/ngspice41_conda.tgz`: the ngspice used here; can be deleted after the eval

Nothing in `04_spice` was changed: Step 4F files are only read or `.include`d in place, and `TSMC_180nm.txt` is `.include`d from the project root.
