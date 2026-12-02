# Final results, Part I and Part II (rev 1, Dec 2: LVS rows removed for the report)

Bhargav Sai N, 2025102032. Nov 23, 2026. TSMC 180 nm BSIM3v3.2, VDD 1.8 V, 27 C, TT, ngspice. Post-layout = Magic C extraction (all devices + parasitic C, no wire R). All values [Sim] unless marked [Derived]. Sources: the step reports listed in PROJECT_INDEX.md.

## Part I: registered 4-bit Kogge-Stone CLA

| Quantity | Schematic | Post-layout | Change |
|---|---|---|---|
| Worst tpd, own vector (k=5: 1101/0001/1 -> 1001/0110/1, b0 -> s2 HL) | 490.0 ps (worst over all paths; this vector 485.2) | **666.6 ps** | +36.0 % |
| tpd, handout vector (A=1111, B=0000, C0 0->1), C0 -> S3 | 422.6 ps | **595.3 ps** | +40.9 % |
| fmax, simulated (all 512 vectors correct) | 1.515 GHz (660 ps) | **1.099 GHz (910 ps)** | -27.5 % |
| fmax, handout formula T = tpd,max + tsu + th [Derived] | 1.792 GHz (490 + 46 + 22 = 558 ps) | 1.304 GHz (666.6 + 67 + 33 = 766.6 ps) | |
| Input register tCQ, max | 163.1 ps | 224.7 ps | +37.8 % |
| Hold margin (min Q_in -> first output change) | 50.7 ps | 76.4 ps | hold PASS |
| Power P1 (handout data) @ 250 MHz | 347.5 uW | **525.7 uW** | +51.3 % |
| Power P1 @ fmax | 2132.5 uW (1.515 GHz) | **2331.1 uW** (1.099 GHz) | |
| Power P2 (random data) @ 250 MHz / @ fmax | 385.8 / 2344.3 uW | 574.5 / 2532.4 uW | |
| **PDP @ fmax = P1 x tpd,max** [Derived] | 1.045 pJ | **1.554 pJ** | |
| EDP = PDP x tpd,max [Derived] | 0.512 pJ.ns | 1.036 pJ.ns | |
| Transistors | 300 (+5 load INVs) | 310 (incl. load INVs) | |
| Area | - | 788 x 470 lambda = **2999.9 um^2** | |
| DRC | - | 0 errors | |

### Flip-flop (TSPC11, FO1, 50 ps clock)

| | Schematic | Post-layout |
|---|---|---|
| tCQ Q rise / Q fall | 56.9 / 106.0 ps | 78.1 / 153.2 ps |
| Setup time (binding) | 46 ps | 67 ps |
| Hold time (binding) | 22 ps | 33 ps |

### Gates (FO1, worst edge)

| Cell | Schematic worst tp | Post-layout worst tp | Change |
|---|---|---|---|
| INV | 31.3 ps (avg 29.34) | avg 36.55 ps | +24.6 % |
| NAND2 | 47.21 ps | 60.92 ps | +29.0 % |
| NOR2 | 46.68 ps | 62.97 ps | +34.9 % |
| AOI21 | 59.29 ps | 82.27 ps | +38.8 % |
| OAI21 | 60.13 ps | 83.30 ps | +38.5 % |

### Blocks (Q3/Q5)

| Block | Transistors | Area | Worst tp pre -> post | Power pre -> post |
|---|---|---|---|---|
| PG | 42 | 458.4 um^2 | 102.4 -> 149.2 ps | 139.6 -> 216.8 uW |
| Carry | 64 | 960.9 um^2 | 219.9 -> 318.3 ps (c4) | 199.8 -> 306.1 uW |
| Sum | 40 | 664.3 um^2 | 96.8 -> 133.3 ps | 115.7 -> 180.6 uW |

### Speed-up over a ripple-carry baseline (schematic)

KS CLA tpd 13.5 % lower than RCA4; clock 1.408 -> 1.515 GHz (+7.6 %) (`06_rca_baseline/rca_vs_ks_report.md`).

## Part II: SIMD-reconfigurable 8-bit adder (post-layout, 20/10 lambda loads)

| Metric | Baseline 8-bit | SIMD mode 0 | SIMD mode 1 | Penalty (SIMD m0 vs baseline) |
|---|---|---|---|---|
| Transistors / area | 609 / 6243.5 um^2 | 626 / 6243.5 um^2 | same | +17 T (+2.8 %), +0 % area |
| Worst tpd | 1377.95 ps | 1272.17 ps | 739.70 ps | -105.8 ps (-7.7 %) |
| **Handout tpd (A=FF, B=00, Cin0 rise -> S7)** | 940.79 ps | 843.98 ps | n/a | **-96.8 ps (-10.3 %)** |
| fmax (512 vectors confirmed) | 649.4 MHz | 694.4 MHz | 1087.0 MHz | +6.9 % |
| Pavg (10 cycles, P1) at own fmax | 2670.5 uW | 2970.5 uW | 3018.4 uW | +11.2 % |
| **Pavg at the same clock (T = 1540 ps)** | 2670.5 uW | 2782.5 uW | 1792.5 uW | **+4.19 %** |
| **EDP = P x tpd,worst^2** | 5.071 pJ.ns | 4.808 pJ.ns | 1.652 pJ.ns | **-5.2 %** |
| DRC errors | 0 | 0 | | carry-gate cell: 6 T, 56 x 94 lambda, DRC 0 |

Carry-gating cell (NAND2 + INV): mode -> cin1b worst 106.6 ps post (82.1 pre); cout0 -> cin1b 50.7 ps post (39.4 pre).

Why the delay penalty is negative: the gating NAND2 isolates CLA0's carry-out from CLA1's carry-in load, so CLA0's last stage drives a lighter load.
