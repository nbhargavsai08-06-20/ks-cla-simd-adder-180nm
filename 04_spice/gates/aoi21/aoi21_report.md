# Step 4C: AOI21 NGSPICE characterisation

Bhargav Sai N, 2025102032

**Labels used in this report:**

- **[Sim]** is a direct NGSPICE `.meas` value from `logs/aoi21_tb.log`.
- **[Derived]** is arithmetic on [Sim] values.
- **[Design]** is a design decision.
- **[Est]** is an estimate.

The simulations were run in NGSPICE batch mode and exited with code 0 and no errors.

## 1. Circuit topology and transistor connections

The gate implements Y = ¬((A·B) + C). Its netlist is `aoi21_tb.sp`, subckt `aoi21`.

```
          vdd ----+------------+
                  |            |
            A -o| MPA    B -o| MPB     (A || B) at VDD
                  |            |
                  +----- p1 ---+
                         |
                   C -o| MPC           in series, next to Y
                         |
   Y  -------------------+-------------+
                         |             |
                   A --| MNA           |
                         | n1      C --| MNC
                   B --| MNB           |
                         |             |
          gnd -----------+-------------+
```

**Pull-down network (Y to GND),** the AND–OR function itself:

- **First path:** MNA and MNB in series. It conducts when A = B = 1. MNA (input A) is next to Y and MNB (input B) is next to GND.
- **Second path:** MNC in parallel with that stack. It conducts when C = 1.

**Pull-up network (VDD to Y),** the dual:

- MPA and MPB in parallel, between VDD and node p1. At least one conducts when A = 0 or B = 0.
- That pair is in series with MPC, between p1 and Y, which conducts when C = 0.
- So Y is pulled high only when (A = 0 or B = 0) and C = 0, which is exactly ¬(A·B + C).

**Arrangement and bulks:**

- The arrangement follows W&H Fig. 9.4 [B1, p. 330].
- Bulks: PMOS to VDD, NMOS to GND.

**Inner and outer inputs:**

- **Pull-down:** A is the inner input of the stack (next to Y) and B is the outer input.
- **Pull-up:** C is the inner device; the A/B pair is outer.

## 2. Truth table [Sim]

Each value is `AVG v(y)` from 0.4 to 0.9 ns after the edge that enters the state, in cycle 2. The criteria are the same as Step 4B: VOH > 1.62 V (90 % of VDD) and VOL < 0.18 V (10 % of VDD).

| A | B | C | Expected Y | v(y) | Result |
|---|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 1.800000 V | PASS |
| 0 | 0 | 1 | 0 | 3.89 × 10⁻⁷ V | PASS |
| 0 | 1 | 0 | 1 | 1.800000 V | PASS |
| 0 | 1 | 1 | 0 | 4.66 × 10⁻⁷ V | PASS |
| 1 | 0 | 0 | 1 | 1.799815 V | PASS |
| 1 | 0 | 1 | 0 | 1.29 × 10⁻⁸ V | PASS |
| 1 | 1 | 0 | 0 | 4.02 × 10⁻⁴ V | PASS |
| 1 | 1 | 1 | 0 | 4.54 × 10⁻⁹ V | PASS |

The log prints **`TRUTH TABLE AOI21: PASS (8/8)`**.

**Output levels:**

- VOH = 1.800000 V (ABC = 000).
- VOL = 3.89 × 10⁻⁷ V (ABC = 001).
- The highest low level is 0.40 mV (ABC = 110, when only the series stack pulls down).

## 3. Transistor dimensions and sizing rationale [Design]

λ = 0.09 µm, and every L = 2λ = 0.18 µm. The reference inverter is Wn = 10λ, Wp = 20λ.

| Device | Network | Connection | W (λ) | W (µm) | Why |
|---|---|---|---|---|---|
| MNA | pull-down | series with MNB | 20 | 1.80 | 2 NMOS in series, so each is 2 × 10λ. That gives the stack the resistance of one 10λ NMOS. |
| MNB | pull-down | series with MNA | 20 | 1.80 | same as MNA |
| MNC | pull-down | alone, parallel to the stack | 10 | 0.90 | A single device, so it matches the inverter NMOS. |
| MPA | pull-up | parallel with MPB, in series with MPC | 40 | 3.60 | The worst pull-up path is 2 PMOS in series (MPA or MPB, plus MPC), so each is 2 × 20λ. |
| MPB | pull-up | parallel with MPA, in series with MPC | 40 | 3.60 | same as MPA |
| MPC | pull-up | in series with the A/B pair | 40 | 3.60 | same reason: it is in every pull-up path |

- **Worst case for each network.** The worst pull-down and the worst pull-up each match the reference inverter, to first order. This is the "unit resistance" sizing of W&H Fig. 9.4: n = 2, 2, 1 and p = 4, 4, 4 in units of the inverter's NMOS [B1, Sec. 9.2.1.2 "Compound Gates"].
- **Two PMOS on is stronger.** When A = B = 0, both parallel PMOS conduct, so that pull-up is stronger than the worst case.
- **Input capacitance [Derived]:**
  - A and B each see 20 + 40 = 60λ, which is 2× the inverter's 30λ (g = 6/3).
  - C sees 10 + 40 = 50λ, which is 5/3.
  - Both match W&H Fig. 9.4.
- **No changes.** I didn't change these dimensions after simulation.

## 4. Technology model and simulation conditions

**Model file:**

- `C:\Sem 3\vlsi_pro\TSMC_180nm.txt`, used in place, with models `CMOSN` and `CMOSP` (BSIM3v3.2, LEVEL 8).
- The include line is `.include ../../../TSMC_180nm.txt`. It was checked before simulating (Section 10). From `04_spice/gates/aoi21/` it resolves to the root file, which has md5 `b67f9cb3…7d2e`.
- The MAGIC file `SCN6M_DEEP.09.tech27` is not an NGSPICE model and is not included.

**Conditions:**

- **Supply and temperature:** VDD = 1.8 V; TEMP = TNOM = 27 °C, per the log.
- **Simulator:** ngspice-42, batch mode, `.tran 1p 49n`.
- **Load:** one reference inverter (FO1) on a separate VDDL, so `i(VDD)` contains only the AOI21.
- **Inputs:** ideal PWL sources with 50 ps edges; **only one input changes per edge**.
- **Pattern:** a 16 ns pattern with one edge per ns, repeated three times (cycles start at 1, 17 and 33 ns). It starts at ABC = 000:

| Edge k | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Edge | C↑ | C↓ | B↑ | C↑ | C↓ | A↑ | A↓ | B↓ | A↑ | C↑ | C↓ | B↑ | C↑ | C↓ | B↓ | A↓ |
| ABC after | 001 | 000 | 010 | 011 | 010 | 110 | 010 | 000 | 100 | 101 | 100 | 110 | 111 | 110 | 100 | 000 |

- **What the pattern covers.** It visits all 8 states. It sensitises every input path in both directions:
  - A with B = 1 and C = 0.
  - B with A = 1 and C = 0.
  - C with each of the three AB values that let C control Y (00, 01, 10).
- **Measurement window.** Measurements use the settled cycle 2. Edge k is at t = 17 + (k − 1) ns. Every `.meas` uses `TD` = (edge time − 0.5 ns) with `RISE=1`/`FALL=1`, so each trigger is one named input edge.

**Commands** (run from `04_spice/gates/aoi21/`):

```
ngspice -b aoi21_tb.sp -o logs/aoi21_tb.log
python3 plot_aoi21.py
```

## 5. Propagation delays, every output-changing path (Run 1) [Sim]

Delays are 50 %–50 % (0.9 V), in the form `meas tran tp_<edge> TRIG v(<in>) VAL=0.9 TD=… RISE|FALL=1 TARG v(y) VAL=0.9 TD=… FALL|RISE=1`.

| Edge (t) | Input edge | Other inputs | Output | tp |
|---|---|---|---|---|
| e1 (17 ns) | C↑ | AB = 00 | Y↓ | 35.60 ps |
| e2 (18 ns) | C↓ | AB = 00 | Y↑ | 32.00 ps |
| e4 (20 ns) | C↑ | AB = 01 | Y↓ | 36.54 ps |
| e5 (21 ns) | C↓ | AB = 01 | Y↑ | 38.74 ps |
| e10 (26 ns) | C↑ | AB = 10 | Y↓ | 37.09 ps |
| e11 (27 ns) | C↓ | AB = 10 | Y↑ | 49.56 ps |
| e6 (22 ns) | A↑ (inner) | B = 1, C = 0 | Y↓ | 44.17 ps |
| e7 (23 ns) | A↓ | B = 1, C = 0 | Y↑ | 49.56 ps |
| e12 (28 ns) | B↑ (outer) | A = 1, C = 0 | Y↓ | 45.89 ps |
| e15 (31 ns) | B↓ | A = 1, C = 0 | Y↑ | **59.29 ps** |

**Worst cases [Sim]:**

- **tpHL = 45.89 ps** (B↑ with A = 1, C = 0).
- **tpLH = 59.29 ps** (B↓ with A = 1, C = 0).
- Worst tpLH / worst tpHL = 1.29 [Derived].

**Why the paths differ** (the same internal-node mechanism as Step 4B):

- **C paths are the fastest.**
  - The C pull-down is a single NMOS, giving 35.6–37.1 ps.
  - The C rising output is fastest (32.0 ps) when both A/B PMOS conduct (AB = 00).
- **Why C↓ with AB = 10 is slow.** C↓ with AB = 10 (49.56 ps) is much slower than with AB = 01 (38.74 ps), even though only one PMOS conducts in both cases. With A = 1, MNA connects the stack node n1 to Y. n1 then has to be charged together with Y.
- **The outer input B is slower than the inner input A** in both directions (45.9 vs 44.2 ps, and 59.3 vs 49.6 ps). When B switches, A = 1 ties n1 to Y [B1, Sec. 9.2.1.3].
- **Averaging.** Because the paths differ by up to 1.85× (59.29/32.00), I do not quote a single average delay. The worst-case pair (tpHL, tpLH) is used for timing.

## 6. Output transition times (10 %–90 %, Run 1) [Sim]

| Edge | Output | Transition time |
|---|---|---|
| e1 C↑ (AB 00) | fall | 42.09 ps |
| e2 C↓ (AB 00) | rise | 45.42 ps |
| e4 C↑ (AB 01) | fall | 41.64 ps |
| e5 C↓ (AB 01) | rise | 60.09 ps |
| e10 C↑ (AB 10) | fall | 52.75 ps |
| e11 C↓ (AB 10) | rise | 69.23 ps |
| e6 A↑ | fall | 56.21 ps |
| e7 A↓ | rise | 59.50 ps |
| e12 B↑ | fall | 56.00 ps |
| e15 B↓ | rise | **69.68 ps** |

- Worst fall time is 56.21 ps; worst rise time is 69.68 ps.
- The slowest edge is about 1.5× the inverter's 45.75 ps rise. That is not excessive, and every edge reaches its full rail level.

## 7. Average power [Sim]

P_avg = −avg I(VDD) × VDD, the same convention as Steps 4A and 4B.

| Quantity | Value |
|---|---|
| Interval | 17–49 ns = two whole 16 ns patterns (cycles 2 and 3) |
| Average i(VDD) | −10.384 µA |
| **P_avg** | **18.69 µW** |

**What the number covers:**

- **Supply counted:** the AOI21's own VDD only. The load inverter is on VDDL and the input sources are ideal.
- **Activity per 16 ns:**
  - A switches 4 times, B 4 times and C 8 times (16 input edges in total).
  - Y switches 10 times (5 rising and 5 falling), equivalent to a 312.5 MHz output square wave [Derived].
- **Load:** FO1.

## 8. Glitch and noise checks [Sim]

Y is checked with `MIN` or `MAX` of v(y) from 0.05 ns before to 0.5 ns after each edge that must not change Y.

| Edge | Change | Y should stay | Extreme of Y | Disturbance |
|---|---|---|---|---|
| e3 B↑ | 000→010 | 1.8 V | min 1.79997 V | 0.03 mV |
| e8 B↓ | 010→000 | 1.8 V | min 1.74691 V | 53 mV |
| e9 A↑ | 000→100 | 1.8 V | min 1.79832 V | 1.7 mV |
| e16 A↓ | 100→000 | 1.8 V | min 1.70268 V | **97 mV** |
| e13 C↑ | 110→111 | 0 V | max 0.07093 V | 71 mV |
| e14 C↓ | 111→110 | 0 V | max 0.00019 V | 0.19 mV |

- **Size:** the largest disturbance is 97 mV, 5.4 % of VDD.
- **Cause:** capacitive coupling of the 50 ps input edge through gate–drain overlap, plus charge sharing with p1 and n1.
- **Effect:** it is well inside the 10 % / 90 % logic thresholds.
- **No logic glitches:** with one input changing at a time there are no hazards.
- **Overshoot:** the switching edges show brief overshoot or undershoot of up to about 0.2 V before switching, the same Miller effect as in Steps 4A and 4B (see `plots/aoi21_tb_edges.png`).

## 9. Diffusion sensitivity: ESTIMATED geometry, not MAGIC-extracted (Run 2)

Run 2 uses AS = AD = W·5λ and PS = PD = 2W + 10λ on every transistor, the W&H Fig. 8.10 convention, the same as Step 4B Run 2. The geometry is an **estimate [Est]**; the simulation itself is real [Sim]. These are **not** layout-extracted parasitics.

| Edge | Path | Run 1 | Run 2 | Change |
|---|---|---|---|---|
| e1 | C↑ AB = 00 → Y↓ | 35.60 ps | 48.35 ps | +35.8 % |
| e2 | C↓ AB = 00 → Y↑ | 32.00 ps | 40.79 ps | +27.4 % |
| e4 | C↑ AB = 01 → Y↓ | 36.54 ps | 49.10 ps | +34.4 % |
| e5 | C↓ AB = 01 → Y↑ | 38.74 ps | 48.28 ps | +24.6 % |
| e10 | C↑ AB = 10 → Y↓ | 37.09 ps | 49.63 ps | +33.8 % |
| e11 | C↓ AB = 10 → Y↑ | 49.56 ps | 65.19 ps | +31.5 % |
| e6 | A↑ → Y↓ | 44.17 ps | 63.47 ps | +43.7 % |
| e7 | A↓ → Y↑ | 49.56 ps | 71.31 ps | +43.9 % |
| e12 | B↑ → Y↓ | 45.89 ps | 69.13 ps | +50.6 % |
| e15 | B↓ → Y↑ | 59.29 ps | **87.12 ps** | +46.9 % |

- **Worst case with diffusion [Sim, Est geometry]:** tpHL = 69.13 ps and tpLH = 87.12 ps.
- **Why it is larger than for NAND2/NOR2.** The increase (+25 to +51 %) is larger than in Step 4B. The AOI21 has more and wider devices: three 3.6 µm PMOS, and junction capacitance on the internal nodes p1 and n1.

## 10. Verification

- **Include path:** checked with `readlink -f ../../../TSMC_180nm.txt`, run from `04_spice/gates/aoi21/`. It resolves to the root model file with md5 `b67f9cb324395399500c2eaee7bc7d2e`. The same check ran on your PC after the files were copied there.
- **Clean run:** NGSPICE exited with code 0 and wrote no error lines.
- **Warnings:**
  - "Pd = 0 is less than W" / "Ps = 0 is less than W", for CMOSN and CMOSP, in Run 1 only. Junction geometry is absent before layout; Run 2 has none of these warnings. The text is in `logs/aoi21_tb_b3v32check.log`.
  - "plot is not available during batch simulation", which is expected.
- **Checks:** truth table 8/8 PASS. All 10 delays, 10 transition times, 6 glitch checks, the power and the 10 Run 2 delays are present in the log.
- **Waveforms:**
  - `aoi21_tb_waves.txt` (wrdata text, 49,296 rows).
  - `aoi21_tb.raw` (NGSPICE binary).
- **Plots match the data.** The plots are drawn by `plot_aoi21.py` from `aoi21_tb_waves.txt`. The script re-measures all 10 delays from that data with its own 0.9 V interpolation, and every one agrees with the `.meas` values to 0.01 ps.
- **Limitations:**
  - The ideal 50 ps inputs are faster than real gate outputs.
  - Single model card at 27 °C; no corners.
  - FO1 load only.

## 11. Comparison with Steps 4A and 4B (FO1, 50 ps inputs, Run 1)

| Gate | Worst tpHL | Worst tpLH | Fastest path | Worst rise / fall time | P_avg (own activity) |
|---|---|---|---|---|---|
| Inverter (4A) | 27.36 ps | 31.31 ps | n/a | 45.75 / 37.20 ps | 8.48 µW |
| NAND2 (4B) | 30.10 ps | 47.21 ps | 28.30 ps | 60.43 / 41.05 ps | 12.06 µW |
| NOR2 (4B) | 46.68 ps | 44.07 ps | 35.23 ps | 56.92 / 54.39 ps | 13.21 µW |
| **AOI21** | **45.89 ps** | **59.29 ps** | 32.00 ps | 69.68 / 56.21 ps | 18.69 µW |

**How the AOI21 compares [Derived]:**

- Its worst tpHL is 1.68× the inverter's, and its worst tpLH is 1.89× the inverter's.
- Against a NAND2 + NOR2 pair, one AOI21 replaces two levels. It costs about one NOR2 (45.89 ps worst fall versus the NOR2's 46.68 ps worst fall). Two separate gates would cost 30.10 + 46.68 ps or more.

**Power is not like-for-like.** The gates have different input activity (16 input edges per 16 ns here, versus 8 per 8 ns in Step 4B), different output toggle rates (312.5 MHz equivalent here, versus 250 MHz) and different transistor counts and total widths (6 transistors and 170λ here; 80λ for the NAND2, 100λ for the NOR2, 30λ for the inverter). Divide by activity before comparing efficiency.

## 12. Implications for the CLA implementation

1. **Where the AOI21 is used.** The prefix generate G = G_hi + P_hi·G_lo maps directly onto an AOI21 that outputs ¬G. This fits the Step 2 polarity plan: the complemented level uses AOI/NAND gates.
2. **Pin assignment [Design recommendation, to confirm in the full-adder timing run]:**
   - **Latest signal on C.** C is the fastest input (32–50 ps), so the latest-arriving signal should go on C.
   - **G_hi on C** fits naturally, because it is the single OR term.
   - **Inside the AND pair,** the later of P_hi and G_lo should go on the inner input A. A is faster than the outer input B (49.6 ps versus 59.3 ps worst rise).
3. **Timing estimate.** For a first estimate per prefix level, use the worst-case pair **tpHL ≈ 46 ps and tpLH ≈ 59 ps at FO1 [Sim]**. The diffusion estimate gives 69/87 ps. The prefix nodes actually drive fanout above 1 plus wiring, so the real stage delays will be larger. Post-layout extraction will settle them.
4. **Sizing.** Worst tpLH is about 1.3× worst tpHL, and the B↓ rise is the slowest edge. A later sizing sweep could widen the PMOS, in particular MPC and MPB, or simply reassign pins as in point 2. The current sizes were not changed.

## 13. Files in `04_spice/gates/aoi21/`

| File | Contents |
|---|---|
| `aoi21_tb.sp` | NGSPICE netlist (Run 1 and Run 2) |
| `logs/aoi21_tb.log` | NGSPICE output with `.meas` results and the truth-table check |
| `logs/aoi21_tb_b3v32check.log` | BSIM3 parameter-check warnings |
| `aoi21_tb.raw` | NGSPICE binary waveforms |
| `aoi21_tb_waves.txt` | waveform data as text (wrdata) |
| `plot_aoi21.py` | plotting and delay cross-check (supplementary) |
| `plots/aoi21_tb_transient.png` | full cycle-2 truth-table waveform and supply current |
| `plots/aoi21_tb_edges.png` | all 10 output-changing edges, zoomed, with delays |
| `aoi21_report.md` | this report |

**Reference:** [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design*, 4th ed.:

- Sec. 9.2.1.2 and Fig. 9.4 (compound-gate sizing and logical effort)
- Sec. 9.2.1.3 (input ordering)
- Sec. 8.2.3 and Fig. 8.10 (diffusion geometry convention)
