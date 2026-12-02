# Part II report: 8-bit SIMD adder vs baseline 8-bit CLA (Steps 4G + 5H)

Bhargav Sai N, 2025102032. Written Nov 22, 2026.

Every number here is **[Sim]**: ngspice-45.2 in WSL Ubuntu 26.04, TSMC 0.18 µm BSIM3 (`TSMC_180nm.txt`, models CMOSN/CMOSP, included in place), VDD 1.8 V, 27 °C, 1 ps maximum time step.

- **Pre-layout** means the transistor-level schematic netlists built from the Step 4 cells.
- **Post-layout** means the Magic 8.3.105 extraction with all parasitic capacitances (C-extract), mapped from nfet/pfet to CMOSN/CMOSP by a script.
- Anything not simulated is labelled **[Est]**.
- Plots are titled "Bhargav 2025102032" and sit next to this file.

## 1. What was built

| Item | Contents | Where |
|---|---|---|
| SIMD 8-bit adder | Two Kogge-Stone CLA4 blocks (the accepted Step 5G block), a carry-gating cell between them, and 18 input + 10 output TSPC11 registers. The input registers hold A[7:0], B[7:0], Cin0 and SIMD_MODE; the output registers hold S[7:0], Cout0 and Cout. | `05_magic/step5h_simd8/run2/magic/simd8_top.mag` |
| Baseline 8-bit adder | The same two CLA4 blocks with Cout0 wired straight to block 1's carry-in. It has no mode input, 17 input + 10 output registers, and the same floorplan. | `.../base8_top.mag` |
| Carry-gating cell | Gating G-B (frozen in Step 2): `cin1b = NAND2(cout0, mode_b)`, `cin1 = INV(cin1b)`. That is 6 transistors, built from the approved NAND2 and INV cells. | `.../carry_gate.mag` |
| Loads | A 20λ/10λ (nMOS/pMOS width) inverter, as in Step 4F, on every registered output, drawn inside the layout on a separate `vddl` supply | in both tops |

The Step 2 decisions are kept unchanged:
- G-B dual-rail NAND2 gating;
- registered SIMD_MODE;
- Cout0 as an extra output;
- no DFF reset;
- a separate baseline.

In **mode 0** the adder computes {Cout, S} = A + B + Cin0. In **mode 1** it computes two independent 4-bit sums: {Cout0, S[3:0]} = A[3:0] + B[3:0] + Cin0 and {Cout, S[7:4]} = A[7:4] + B[7:4], with block 1's carry-in forced to 0.

### Layout checks (Step 5H build run2)

| Check | carry_gate | simd8_top | base8_top |
|---|---|---|---|
| DRC (hierarchical and flattened) | 0 | 0 | 0 |
| LVS (netgen 1.5.133) | match uniquely | match uniquely | match uniquely |
| Devices | 6 | 626 (327 n / 299 p) | 609 (318 n / 291 p) |
| Size | 56 × 94 λ (42.6 µm²) | 1640 × 470 λ = 147.6 × 42.3 µm = **6243.5 µm²** | 1640 × 470 λ = **6243.5 µm²** |

- The SIMD version adds 17 transistors: the gating cell (6) plus the SIMD_MODE register (11).
- It costs no extra area: both tops use the same 1640 × 470 λ floorplan, and the gating cell sits in the channel between the two CLA4 blocks.
- K2 (pin placement asked of the TA) is still **provisional**, as it was in Step 5G.

## 2. Carry-gating cell

| Measurement | Pre | Post |
|---|---|---|
| Truth table (8 states) | 1 0 1 1 1 0 1 0, as expected | same, PASS |
| tp cout0 → cin1b, HL / LH (ps) | 30.1 / 39.4 | 39.4 / 50.7 |
| tp mode → cin1b, HL / LH (ps) | 67.3 / 82.1 | 88.1 / **106.6** |
| Average power (µW) | 10.60 | 15.36 |

The mode path is slower because mode_b drives the outer (series, slower) NAND2 input, as in Step 4B. It doesn't matter in practice: SIMD_MODE is registered and only changes at a clock edge, so it is never on the critical path.

## 3. Functional verification

| Design | Runs | Checks | Failures (pre / post) |
|---|---|---|---|
| SIMD8, mode 0 | 4 × 128 vectors | 4 × 2560 | 0 / 0 |
| SIMD8, mode 1 | 4 × 128 vectors | 4 × 2560 | 0 / 0 |
| SIMD8, mode switching every cycle | 128 vectors | 2560 | 0 / 0 |
| Baseline 8-bit | 4 × 128 vectors | 4 × 2560 | 0 / 0 |

- Vectors run at 250 MHz, register to register.
- An output passes if it is below 0.18 V or above 1.62 V at the check time.
- Expected values come from the Step 2 Verilog reference model.

## 4. Worst-case propagation delay (20λ/10λ loads)

tpd is measured from the 50 % point of the launching register's Q to the 50 % point of the last crossing of the adder output (before the output register). It is the worst over targeted carry-chain transitions plus screened random transitions (2180 checks per mode).

| Case | Pre (ps) | Post (ps) | Worst path (post) |
|---|---|---|---|
| SIMD8 mode 0 | 907.43 | **1272.17** | S6 forward transition → S7 |
| SIMD8 mode 1 | 539.40 | **739.70** | → S3 (low nibble) |
| Baseline 8-bit | 1002.61 | **1377.95** | S6 forward transition → S7 |

![tpd bars](part2_tpd_bars.png)

- Mode 1 is about 1.7× faster than mode 0, because the critical path stops at 4 bits.
- Layout parasitics add 36–40 % to every path. That matches Step 5G, where most of the increase came from junction capacitance.

## 5. Delay penalty (handout vector A = FF, B = 00, Cin0 0 → 1, measured to S7)

| | SIMD8 mode 0 | Baseline | Penalty |
|---|---|---|---|
| **Post, Cin0 rising** | **843.98 ps** | **940.79 ps** | **−96.81 ps (−10.3 %)** |
| Post, Cin0 falling | 835.51 ps | 883.14 ps | −47.63 ps (−5.4 %) |
| Pre, Cin0 rising | 601.52 ps | 690.68 ps | −89.16 ps (−12.9 %) |
| Pre, Cin0 falling | 597.96 ps | 639.91 ps | −41.95 ps (−6.6 %) |

Penalty = tpd(SIMD) − tpd(baseline), as a percentage of the baseline.

![handout waveforms, post-layout](part2_handout_post.png)

**The penalty is negative: the SIMD adder is faster on this path.** The waveform shows why:

- **Baseline:** Cout0 drives block 1's whole carry-in load directly. That load is every cin-dependent gate of the 5-element prefix plus the dual-rail inverter. In the plot the baseline Cout0 (grey dashed) rises much more slowly than the SIMD Cout0 (grey solid).
- **SIMD:** Cout0 drives only the NAND2 input of the gating cell. The NAND2 + INV pair then acts as a sized buffer that drives block 1's carry-in with a sharp edge.

The gating stage adds about 2 gate delays but takes a large RC load off Cout0, and that saving is bigger than the added delay. This is the logical-effort result that splitting a large fan-out with a buffer stage can reduce delay ([B1] Ch. 4). So the "penalty" the handout expects only appears if the gating is added *without* re-buffering. Here the buffer comes free with the gating.

The pre-layout plot (`part2_handout_pre.png`) shows the same behaviour.

## 6. Maximum clock frequency

fmax is the smallest clock period at which every registered output is correct.

1. **Coarse sweep:** 700–1500 ps in 100 ps steps, on a critical vector sequence (740 checks per period).
2. **Fine sweep:** 10–20 ps steps around the first passing period.
3. **Confirm:** run all 512 functional vectors of that mode at the chosen period, adding 10 ps until it passes.

![fmax sweep](part2_fmax_sweep.png)

| Design | Fine sweep: last fail / first pass (ps) | Confirmed T (512 vectors) | fmax |
|---|---|---|---|
| **Post** baseline 8-bit | 1520 (2 fail) / 1540 | **1540 ps** | **649.4 MHz** |
| **Post** SIMD8 mode 0 | 1430 (1 fail) / 1440 | **1440 ps** | **694.4 MHz** |
| **Post** SIMD8 mode 1 | 900 (3 fail) / 910 | **920 ps** (910 had 2 of 5120 fail) | **1087.0 MHz** |
| Pre baseline 8-bit | 1110 (1 fail) / 1120 | 1120 ps | 892.9 MHz |
| Pre SIMD8 mode 0 | 1010 (2 fail) / 1020 | 1020 ps | 980.4 MHz |
| Pre SIMD8 mode 1 | 600 (20 fail) / 650 (50 ps steps) | 660 ps (650 had failures) | 1515.2 MHz |

Post-layout, SIMD mode 0 runs **6.9 % faster** than the baseline (694.4 vs 649.4 MHz), for the same buffering reason as Section 5. Mode 1 runs 1.57× faster than mode 0, because the critical path is only 4 bits long.

As a check, T must cover t_cq + tpd + t_setup ([Est], with the register's t_cq and t_setup ≈ 46 ps from Step 4E). The ordering of the measured periods (m1 < m0 < baseline) follows the ordering of the worst tpd in Section 4.

## 7. Average power (10 cycles at fmax) and power penalty

- **P_DUT** = the average power of the input registers + both CLA cores + the gating cell + the output registers (supplies vddi + vddc + vddo), integrated over 10 clock periods.
- The load inverters (vddl) and the ideal clock/data sources are excluded, as in Step 4F.
- **P1:** the handout vector, with Cin0 toggling every cycle (A = FF, B = 00).
- **P2:** 10 random vectors (fixed seed).

All values are P_DUT in µW [Sim]. "Own fmax" uses each design's confirmed period from Section 6. "Common T" runs every design at the baseline's period, so the same work is done in the same time.

| Post-layout | T (ps) | P1 handout (µW) | P2 random (µW) | Energy per cycle, P1·T (pJ) |
|---|---|---|---|---|
| Baseline 8-bit | 1540 (own fmax) | **2670.5** | **3431.2** | 4.113 |
| SIMD8 mode 0 | 1440 (own fmax) | **2970.5** | **3812.8** | 4.278 |
| SIMD8 mode 0 | 1540 (common) | 2782.5 | 3560.6 | 4.285 |
| SIMD8 mode 1 | 920 (own fmax) | **3018.4** | **5559.0** | 2.777 |
| SIMD8 mode 1 | 1540 (common) | 1792.5 | 3286.0 | 2.760 |

| Pre-layout | T (ps) | P1 (µW) | P2 (µW) |
|---|---|---|---|
| Baseline 8-bit | 1120 | 2438.7 | 3183.5 |
| SIMD8 mode 0 | 1020 / 1120 | 2786.5 / 2539.5 | 3646.4 / 3314.1 |
| SIMD8 mode 1 | 660 / 1120 | 2794.4 / 1630.7 | 5233.9 / 3047.1 |

**Power penalty (post, SIMD m0 vs baseline):**

- **At the same clock (T = 1540 ps): +4.19 % (P1), +3.77 % (P2).** This is the fair hardware cost. It comes from the 17 extra transistors (the gating cell + the SIMD_MODE register) and the cin1/cin1b buffer switching. The energy per cycle is also +4.0 % (4.278 vs 4.113 pJ).
- At each design's own fmax: +11.2 % (P1), +11.1 % (P2). About 7 points of this comes only from SIMD running 6.9 % faster, since P ∝ f.
- In mode 1 at the common T, P1 drops to 1792.5 µW (−33 % vs the baseline). Block 1's carry-in is held at 0, so Cin0 toggling no longer ripples into the high nibble. P2 random also drops, by 4.2 %.

The vddl load power (35–70 µW) and the clock-source power (115–290 µW) are logged too but kept out of P_DUT. The full lines are in `sims_status.log`.

## 8. Energy-delay product

EDP = P_avg · tpd², using the post-layout worst tpd from Section 4 and P1 at each design's own fmax.

EDP is given in pJ·ns (1 pJ·ns = 10⁻²¹ J·s) [Sim, derived].

| Post-layout | P1 (µW) | Worst tpd (ps) | **EDP worst, P1** | EDP worst, P2 | Handout tpd (ps) | EDP handout, P1 |
|---|---|---|---|---|---|---|
| Baseline 8-bit | 2670.5 | 1377.95 | **5.071** | 6.515 | 940.79 | 2.364 |
| SIMD8 mode 0 | 2970.5 | 1272.17 | **4.808** | 6.171 | 843.98 | 2.116 |
| SIMD8 mode 1 | 3018.4 | 739.70 | **1.652** | 3.042 | 593.17 | 1.062 |

| Pre-layout | P1 (µW) | Worst tpd (ps) | EDP worst, P1 |
|---|---|---|---|
| Baseline 8-bit | 2438.7 | 1002.61 | 2.451 |
| SIMD8 mode 0 | 2786.5 | 907.43 | 2.294 |
| SIMD8 mode 1 | 2794.4 | 539.40 | 0.813 |

- Post-layout, SIMD mode 0 has a **5.2 % lower EDP than the baseline** (5.3 % for P2), even though it draws more power. Delay enters the EDP squared, so the −7.7 % in worst tpd outweighs the +11 % in power.
- Mode 1 has 3.1× lower EDP than the baseline, because it does two 4-bit adds on half-length paths.
- Using P at the common T instead gives SIMD m0 2782.5 × 1272.17² = 4.503 pJ·ns, which is −11.2 % against the baseline.

## 9. Summary

All post-layout, [Sim]:

| Metric | Baseline 8-bit | SIMD8 mode 0 | SIMD8 mode 1 | SIMD m0 vs baseline |
|---|---|---|---|---|
| Transistors / area | 609 / 6243.5 µm² | 626 / 6243.5 µm² | (same) | +17 T (+2.8 %), +0 % area |
| Worst tpd | 1377.95 ps | 1272.17 ps | 739.70 ps | −105.8 ps (−7.7 %) |
| Handout tpd (FF+00, Cin0↑ → S7) | 940.79 ps | 843.98 ps | n/a | **−96.8 ps (−10.3 %)** |
| fmax (512-vector confirmed) | 649.4 MHz | 694.4 MHz | 1087.0 MHz | +6.9 % |
| P_avg, 10 cycles, P1 at own fmax | 2670.5 µW | 2970.5 µW | 3018.4 µW | +11.2 % |
| P_avg, P1 at common T = 1540 ps | 2670.5 µW | 2782.5 µW | 1792.5 µW | **+4.19 %** |
| EDP (P1 · worst tpd²) | 5.071 pJ·ns | 4.808 pJ·ns | 1.652 pJ·ns | −5.2 % |

- **Delay penalty:** negative. The G-B NAND2 + INV gate buffers Cout0 from block 1's large carry-in load (Section 5).
- **Power penalty:** small and positive, about +4 % at the same clock.
- So the SIMD option costs about 4 % in power and nothing in area or speed, and it gains a 1.09 GHz dual-4-bit mode.
- **Open items:** K2 pin placement is still provisional, waiting on the TA. All values are from C-only extraction (Step 5 D7); an RC extraction is not done.

## 10. Files

| File | What it is |
|---|---|
| `04_spice/simd8/gen5h_tb.py`, `analyze_5h.py`, `gen_gate_tb.py` | Testbench generator and analyser, shared by pre and post |
| `04_spice/simd8/lib/simd8_lib.sp` | Pre-layout netlists for simd8, base8 and carry_gate |
| `04_spice/simd8/sim/...` | Pre-layout sim decks and logs |
| `05_magic/step5h_simd8/scripts/gen_simd8_layout.py`, `build_5h.tcl`, `check_lvs_5h.py`, `run_step5h.sh` | Layout generator, Magic build, LVS check |
| `05_magic/step5h_simd8/scripts/run_sims_5h.sh`, `job.sh` | Simulation stages: functional, tpd, sweep, confirm, power |
| `05_magic/step5h_simd8/run2/magic/*.mag`, `*_pex.spice` | Final layouts and extracted netlists |
| `05_magic/step5h_simd8/run2/status.log` | Build log: DRC, LVS, device counts, area |
| `05_magic/step5h_simd8/sims_status.log` | Every simulation result line |
| `05_magic/step5h_simd8/report/*.png`, `plot_*.py` | Plots and the scripts that make them |

## References

- [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design: A Circuits and Systems Perspective*, 4th ed., Addison-Wesley, 2011 (Ch. 4 logical effort, Ch. 11 adders, Kogge-Stone prefix).
- [P18] J. Yuan and C. Svensson, "High-speed CMOS circuit technique," *IEEE JSSC*, vol. 24, no. 1, 1989 (TSPC register).
- Wang et al., *IEEE TVLSI*, 2008 (benchmark chosen in Step 1).
- Course project handout, Part II (8-bit SIMD adder, gating, delay/power penalty, EDP).
- Project documents: Step 2 frozen decisions (`02_verilog/docs`), Step 4F/5G CLA4 reports, Step 4E/5F-T TSPC reports.
