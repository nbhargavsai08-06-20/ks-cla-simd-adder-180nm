# Step 4C: OAI21 NGSPICE characterisation

Bhargav Sai N, 2025102032

**Labels used in this report:**

- **[Sim]** is a direct NGSPICE `.meas` value from `logs/oai21_tb.log`.
- **[Derived]** is arithmetic on [Sim] values.
- **[Design]** is a design decision.
- **[Est]** is an estimate.

The simulations were run in NGSPICE batch mode and exited with code 0 and no errors.

## 1. Circuit topology and transistor connections

The gate implements Y = ¬((A + B)·C). Its netlist is `oai21_tb.sp`, subckt `oai21`. It is the series/parallel dual of the AOI21.

```
          vdd ----------+--------------+
                        |              |
                  B -o| MPB            |
                        | p1       C -o| MPC
                  A -o| MPA            |
                        |              |
   Y  ------------------+--------------+
                        |
                  C --| MNC             in series, next to Y
                        |
                  +---- n1 ----+
                  |            |
            A --| MNA    B --| MNB      (A || B) at GND
                  |            |
          gnd ----+------------+
```

**Pull-down network (Y to GND):**

- MNC (next to Y) in series with the parallel pair MNA || MNB (between n1 and GND).
- It conducts when C = 1 and (A = 1 or B = 1), which is exactly (A + B)·C.

**Pull-up network (VDD to Y):**

- MPB (at VDD) in series with MPA (next to Y). This path conducts when A = B = 0.
- MPC is in parallel with that stack and conducts when C = 0.

**Bulks:** PMOS to VDD, NMOS to GND.

**Inner and outer inputs:**

- **Pull-up:** A is the inner input of the series PMOS stack and B is the outer input. This is the same convention as the NOR2 in Step 4B.
- **Pull-down:** C is the inner device and the A/B pair is outer. This is the dual of the AOI21's pull-up.

## 2. Truth table [Sim]

Each value is `AVG v(y)` from 0.4 to 0.9 ns after the edge that enters the state, in cycle 2. The criteria are VOH > 1.62 V and VOL < 0.18 V.

| A | B | C | Expected Y | v(y) | Result |
|---|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 1.800000 V | PASS |
| 0 | 0 | 1 | 1 | 1.799679 V | PASS |
| 0 | 1 | 0 | 1 | 1.800000 V | PASS |
| 0 | 1 | 1 | 0 | 2.31 × 10⁻⁴ V | PASS |
| 1 | 0 | 0 | 1 | 1.800000 V | PASS |
| 1 | 0 | 1 | 0 | 2.08 × 10⁻⁸ V | PASS |
| 1 | 1 | 0 | 1 | 1.800000 V | PASS |
| 1 | 1 | 1 | 0 | 7.04 × 10⁻⁹ V | PASS |

The log prints **`TRUTH TABLE OAI21: PASS (8/8)`**.

**Output levels:**

- VOH = 1.800000 V (ABC = 000).
- VOL = 2.31 × 10⁻⁴ V (ABC = 011).
- The lowest high level is 1.799679 V (ABC = 001, when only the series PMOS stack pulls up).

## 3. Transistor dimensions and sizing rationale [Design]

λ = 0.09 µm, and every L = 2λ = 0.18 µm. The reference inverter is Wn = 10λ, Wp = 20λ.

| Device | Network | Connection | W (λ) | W (µm) | Why |
|---|---|---|---|---|---|
| MNA | pull-down | parallel with MNB, in series with MNC | 20 | 1.80 | The worst pull-down path is 2 NMOS in series (MNA or MNB, plus MNC), so each is 2 × 10λ. |
| MNB | pull-down | parallel with MNA, in series with MNC | 20 | 1.80 | same as MNA |
| MNC | pull-down | in series with the A/B pair | 20 | 1.80 | It is in every pull-down path, so 2 × 10λ. |
| MPA | pull-up | series with MPB | 40 | 3.60 | 2 PMOS in series, so each is 2 × 20λ. |
| MPB | pull-up | series with MPA | 40 | 3.60 | same as MPA |
| MPC | pull-up | alone, parallel to the stack | 20 | 1.80 | A single device, so it matches the inverter PMOS. |

- **Source of the sizes.** This is the first-order unit-resistance sizing, the dual of W&H Fig. 9.4 [B1, Sec. 9.2.1.2]: n = 2, 2, 2 and p = 4, 4, 2 in units of the inverter NMOS.
- **Input capacitance [Derived]:**
  - A and B each see 20 + 40 = 60λ, which is 2× the inverter (g = 6/3).
  - C sees 20 + 20 = 40λ, which is 4/3.
- **No changes.** I didn't change these dimensions after simulation.

## 4. Technology model and simulation conditions

**Model file:**

- `C:\Sem 3\vlsi_pro\TSMC_180nm.txt`, used in place, with models `CMOSN` and `CMOSP` (BSIM3v3.2, LEVEL 8).
- The include line is `.include ../../../TSMC_180nm.txt`. From `04_spice/gates/oai21/` it resolves to the root file, which has md5 `b67f9cb3…7d2e`.
- The MAGIC file `SCN6M_DEEP.09.tech27` is not included in any netlist.

**Conditions:**

- **Supply and temperature:** VDD = 1.8 V; TEMP = TNOM = 27 °C.
- **Simulator:** ngspice-42, batch mode, `.tran 1p 49n`.
- **Load:** FO1 (one reference inverter) on a separate VDDL.
- **Inputs:** ideal PWL sources with 50 ps edges; one input changes per edge.
- **Pattern:** the same 16-edge pattern as the AOI21 but with every input complemented. It starts at ABC = 111. By duality, this sensitises the OAI21's paths in the same way the AOI21 pattern sensitises its own:

| Edge k | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Edge | C↓ | C↑ | B↓ | C↓ | C↑ | A↓ | A↑ | B↑ | A↓ | C↓ | C↑ | B↓ | C↓ | C↑ | B↑ | A↑ |
| ABC after | 110 | 111 | 101 | 100 | 101 | 001 | 101 | 111 | 011 | 010 | 011 | 001 | 000 | 001 | 011 | 111 |

- **What the pattern covers.** It visits all 8 states. It sensitises:
  - A with B = 0 and C = 1.
  - B with A = 0 and C = 1.
  - C with each AB value that lets C control Y (11, 10, 01).
- **Measurement window.** Measurements use cycle 2, with edge k at 17 + (k − 1) ns. Power uses 17–49 ns.

**Commands** (run from `04_spice/gates/oai21/`):

```
ngspice -b oai21_tb.sp -o logs/oai21_tb.log
python3 plot_oai21.py
```

## 5. Propagation delays, every output-changing path (Run 1) [Sim]

| Edge (t) | Input edge | Other inputs | Output | tp |
|---|---|---|---|---|
| e1 (17 ns) | C↓ | AB = 11 | Y↑ | 39.70 ps |
| e2 (18 ns) | C↑ | AB = 11 | Y↓ | 26.19 ps |
| e4 (20 ns) | C↓ | AB = 10 | Y↑ | 40.30 ps |
| e5 (21 ns) | C↑ | AB = 10 | Y↓ | 29.96 ps |
| e10 (26 ns) | C↓ | AB = 01 | Y↑ | 40.93 ps |
| e11 (27 ns) | C↑ | AB = 01 | Y↓ | 40.85 ps |
| e6 (22 ns) | A↓ (inner) | B = 0, C = 1 | Y↑ | 54.31 ps |
| e7 (23 ns) | A↑ | B = 0, C = 1 | Y↓ | 36.56 ps |
| e12 (28 ns) | B↓ (outer) | A = 0, C = 1 | Y↑ | **60.13 ps** |
| e15 (31 ns) | B↑ | A = 0, C = 1 | Y↓ | 46.21 ps |

**Worst cases [Sim]:**

- **tpHL = 46.21 ps** (B↑ with A = 0, C = 1).
- **tpLH = 60.13 ps** (B↓ with A = 0, C = 1).
- Worst tpLH / worst tpHL = 1.30 [Derived].

**Why the paths differ:**

- **C pull-up is fast.** The single PMOS MPC (20λ) gives 39.7–40.9 ps, nearly independent of AB.
- **C pull-down depends on A and B.**
  - It is fastest (26.2 ps) when both MNA and MNB conduct (AB = 11).
  - It is slowest (40.85 ps) when AB = 01. Then A = 0 turns MPA on, which connects the PMOS stack node p1 (at VDD) to Y, so p1 has to discharge along with Y.
  - With AB = 10 (29.96 ps), MPA is off and p1 stays isolated.
- **The outer input B is slower than the inner input A,** for the same reason (60.1 vs 54.3 ps rising, 46.2 vs 36.6 ps falling) [B1, Sec. 9.2.1.3].
- **Averaging.** The spread is up to 2.3× (60.13/26.19), so no single average delay is quoted. The worst-case pair is used for timing.

## 6. Output transition times (10 %–90 %, Run 1) [Sim]

| Edge | Output | Transition time |
|---|---|---|
| e1 C↓ (AB 11) | rise | 54.94 ps |
| e2 C↑ (AB 11) | fall | 35.25 ps |
| e4 C↓ (AB 10) | rise | 54.66 ps |
| e5 C↑ (AB 10) | fall | 43.92 ps |
| e10 C↓ (AB 01) | rise | **81.20 ps** |
| e11 C↑ (AB 01) | fall | 54.56 ps |
| e6 A↓ | rise | 73.06 ps |
| e7 A↑ | fall | 41.48 ps |
| e12 B↓ | rise | 73.11 ps |
| e15 B↑ | fall | 54.03 ps |

**The slowest edge, e10 (81.2 ps rise).** The 50 % delay of this edge is ordinary (40.93 ps), but its 10–90 % rise is the slowest of all edges, at 1.8× the inverter's 45.75 ps. This is the same stack-node effect:

- With A = 0, MPA connects p1 to Y.
- With B = 1, MPB is off, so p1 can only charge through Y, from the single 20λ MPC.
- That gives a long tail at the top of the edge (see `plots/oai21_tb_edges.png`).

It is not a functional problem, but it is the edge to watch if an OAI21 output feeds a slope-sensitive stage.

## 7. Average power [Sim]

P_avg = −avg I(VDD) × VDD.

| Quantity | Value |
|---|---|
| Interval | 17–49 ns = two whole 16 ns patterns |
| Average i(VDD) | −10.448 µA |
| **P_avg** | **18.81 µW** |

**What the number covers:**

- **Supply counted:** the OAI21's VDD only. The load inverter is on VDDL and the sources are ideal.
- **Activity per 16 ns:** 16 input edges (A 4, B 4, C 8) and 10 output edges, equivalent to a 312.5 MHz output.
- **Load:** FO1.

## 8. Glitch and noise checks [Sim]

| Edge | Change | Y should stay | Extreme of Y | Disturbance |
|---|---|---|---|---|
| e3 B↓ | 111→101 | 0 V | max 2.3 × 10⁻⁷ V | ≈ 0 |
| e8 B↑ | 101→111 | 0 V | max 0.02129 V | 21 mV |
| e9 A↓ | 111→011 | 0 V | max 0.00831 V | 8 mV |
| e16 A↑ | 011→111 | 0 V | max 0.07428 V | 74 mV |
| e13 C↓ | 001→000 | 1.8 V | min 1.70888 V | **91 mV** |
| e14 C↑ | 000→001 | 1.8 V | min 1.79987 V | 0.13 mV |

- **Size:** the largest disturbance is 91 mV, 5.1 % of VDD.
- **Cause:** coupling of the fast input edge and charge sharing with p1 and n1.
- **Effect:** it is well inside the logic thresholds.
- **No logic glitches:** there are no logic hazards with single-input changes.

## 9. Diffusion sensitivity: ESTIMATED geometry, not MAGIC-extracted (Run 2)

Run 2 uses AS = AD = W·5λ and PS = PD = 2W + 10λ, the W&H Fig. 8.10 convention, the same as Step 4B. The geometry is an **estimate [Est]**; the simulation is real [Sim]. These are **not** layout-extracted parasitics.

| Edge | Path | Run 1 | Run 2 | Change |
|---|---|---|---|---|
| e1 | C↓ AB = 11 → Y↑ | 39.70 ps | 53.80 ps | +35.5 % |
| e2 | C↑ AB = 11 → Y↓ | 26.19 ps | 35.23 ps | +34.5 % |
| e4 | C↓ AB = 10 → Y↑ | 40.30 ps | 54.53 ps | +35.3 % |
| e5 | C↑ AB = 10 → Y↓ | 29.96 ps | 40.69 ps | +35.8 % |
| e10 | C↓ AB = 01 → Y↑ | 40.93 ps | 55.00 ps | +34.4 % |
| e11 | C↑ AB = 01 → Y↓ | 40.85 ps | 58.09 ps | +42.2 % |
| e6 | A↓ → Y↑ | 54.31 ps | 75.68 ps | +39.3 % |
| e7 | A↑ → Y↓ | 36.56 ps | 53.85 ps | +47.3 % |
| e12 | B↓ → Y↑ | 60.13 ps | **89.05 ps** | +48.1 % |
| e15 | B↑ → Y↓ | 46.21 ps | 70.08 ps | +51.7 % |

**Worst case with diffusion [Sim, Est geometry]:** tpHL = 70.08 ps and tpLH = 89.05 ps. The increase is +34 to +52 %.

## 10. Verification

- **Include path:** checked with `readlink -f ../../../TSMC_180nm.txt` from `04_spice/gates/oai21/`. It resolves to the root model file with md5 `b67f9cb324395399500c2eaee7bc7d2e`. The same check ran on your PC after the files were copied there.
- **Clean run:** NGSPICE exited with code 0 and wrote no error lines.
- **Warnings:**
  - "Pd = 0 is less than W" / "Ps = 0 is less than W", for CMOSN and CMOSP, in Run 1 only (no junction geometry before layout). The text is in `logs/oai21_tb_b3v32check.log`.
  - "plot is not available during batch simulation".
- **Checks:** truth table 8/8 PASS. All 10 delays, 10 transition times, 6 glitch checks, the power and the 10 Run 2 delays are present in the log.
- **Waveforms:**
  - `oai21_tb_waves.txt` (49,296 rows).
  - `oai21_tb.raw`.
- **Plots match the data.** `plot_oai21.py` re-measures all 10 delays from the exported data, and every one agrees with `.meas` to 0.01 ps.
- **Limitations:**
  - Ideal 50 ps inputs.
  - 27 °C and a single model card.
  - FO1 load only.

## 11. Comparison with Steps 4A and 4B and the AOI21 (FO1, 50 ps inputs, Run 1)

| Gate | Worst tpHL | Worst tpLH | Fastest path | Worst rise / fall time | P_avg (own activity) |
|---|---|---|---|---|---|
| Inverter (4A) | 27.36 ps | 31.31 ps | n/a | 45.75 / 37.20 ps | 8.48 µW |
| NAND2 (4B) | 30.10 ps | 47.21 ps | 28.30 ps | 60.43 / 41.05 ps | 12.06 µW |
| NOR2 (4B) | 46.68 ps | 44.07 ps | 35.23 ps | 56.92 / 54.39 ps | 13.21 µW |
| AOI21 (4C) | 45.89 ps | 59.29 ps | 32.00 ps | 69.68 / 56.21 ps | 18.69 µW |
| **OAI21** | **46.21 ps** | **60.13 ps** | 26.19 ps | 81.20 / 54.56 ps | 18.81 µW |

**How the OAI21 compares [Derived]:**

- Its worst-case delays are almost identical to the AOI21's, within 0.8 ps.
- That is expected, because the two are exact duals with dual sizing.
- The OAI21 has the single fastest path measured so far: 26.19 ps for C↑ with AB = 11, when two parallel NMOS discharge in series with MNC.

**Power is not like-for-like.** The gates have different input activity, output toggle rates (312.5 MHz equivalent here versus 250 MHz in Steps 4A and 4B) and transistor counts and total widths (6 transistors and 180λ for the OAI21, against 170λ for the AOI21). Normalise by activity before comparing.

## 12. Implications for the CLA implementation

1. **Where the OAI21 is used.** The Step 2 polarity plan uses OAI gates in the true-polarity prefix levels (L1 and the final c4 stage). There the inputs arrive complemented: ¬G = ¬G_hi · (¬P_hi + ¬G_lo), which is one OAI21.
2. **Pin assignment [Design recommendation, to confirm in the full-adder timing run]:**
   - **Latest signal on C.** C is the fastest input: about 40 ps rising, and 26–41 ps falling.
   - **Complemented G_hi on C** fits, because it is the single AND term.
   - **Inside the OR pair,** the later of the two complemented signals should go on the inner input A rather than B (54.3 ps versus 60.1 ps worst rise).
3. **Timing estimate.** For first estimates per level, use **tpHL ≈ 46 ps and tpLH ≈ 60 ps at FO1 [Sim]**. The diffusion estimate gives 70/89 ps. Real prefix fanout and wiring will add more, and post-layout extraction will settle it.
4. **Matching AOI21 and OAI21 stages.** AOI21 and OAI21 stages have matched worst cases (about 46/60 ps), so alternating them across prefix levels gives a uniform per-level delay.
5. **Possible later improvement.** Worst tpLH is about 1.3× worst tpHL, and the e10 rise tail is 81 ps. A later sizing sweep could widen MPC, for example, if the OAI21 feeds a slope-sensitive stage. The current sizes were not changed.

## 13. Files in `04_spice/gates/oai21/`

| File | Contents |
|---|---|
| `oai21_tb.sp` | NGSPICE netlist (Run 1 and Run 2) |
| `logs/oai21_tb.log` | NGSPICE output with `.meas` results and the truth-table check |
| `logs/oai21_tb_b3v32check.log` | BSIM3 parameter-check warnings |
| `oai21_tb.raw` | NGSPICE binary waveforms |
| `oai21_tb_waves.txt` | waveform data as text (wrdata) |
| `plot_oai21.py` | plotting and delay cross-check (supplementary) |
| `plots/oai21_tb_transient.png` | full cycle-2 truth-table waveform and supply current |
| `plots/oai21_tb_edges.png` | all 10 output-changing edges, zoomed, with delays |
| `oai21_report.md` | this report |

**Reference:** [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design*, 4th ed.:

- Sec. 9.2.1.2 and Fig. 9.4 (compound gates; the OAI21 is the dual of the AOI21)
- Sec. 9.2.1.3 (input ordering)
- Sec. 8.2.3 and Fig. 8.10 (diffusion geometry convention)
