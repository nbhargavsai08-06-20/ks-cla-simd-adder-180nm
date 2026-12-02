# Step 4B: NGSPICE characterisation of CMOS NAND2 and NOR2

Bhargav Sai N, 2025102032

**Labels used in this document:**

- **[Sim]** is a direct NGSPICE `.meas` result (from `nand2/logs/nand2_tb.log` or `nor2/logs/nor2_tb.log`).
- **[Derived]** is arithmetic on [Sim] values.
- **[Design]** is a design choice or assumption.
- **[Est]** is an estimate.

Every number below was produced by an NGSPICE run that finished without errors.

## 1. Circuit topology

**NAND2, Y = ¬(A·B)** (`nand2/nand2_tb.sp`, subckt `nand2`):

```
            vdd ----+-----------+
                    |           |
              A -o| MPA   B -o| MPB      pull-up: 2 PMOS in parallel
                    |           |
     Y  ------------+-----------+
                    |
              A --| MNA                   pull-down: 2 NMOS in series
                    | n1                  (MNA next to Y, MNB next to GND)
              B --| MNB
                    |
                   gnd
```

**NOR2, Y = ¬(A+B)** (`nor2/nor2_tb.sp`, subckt `nor2`):

```
                   vdd
                    |
              B -o| MPB                   pull-up: 2 PMOS in series
                    | p1                  (MPB next to VDD, MPA next to Y)
              A -o| MPA
                    |
     Y  ------------+-----------+
                    |           |
              A --| MNA   B --| MNB      pull-down: 2 NMOS in parallel
                    |           |
            gnd ----+-----------+
```

**Bulk connections:** PMOS bulk to VDD, NMOS bulk to GND.

**Input naming:** in both gates, input **A drives the series transistor next to the output** and **B drives the series transistor next to the supply rail**. That is why the two inputs have different delays (Section 8). W&H calls A the "inner" input and B the "outer" input [B1, Sec. 9.2.1.3, Fig. 9.6].

## 2. Truth tables (all verified in simulation)

The output was checked with `AVG v(y)` in the middle of each input state, in cycle 2. The pass criteria are VOH > 90 % VDD (1.62 V) and VOL < 10 % VDD (0.18 V).

| A | B | NAND2 expected | NAND2 v(y) [Sim] | NOR2 expected | NOR2 v(y) [Sim] |
|---|---|---|---|---|---|
| 0 | 0 | 1 | 1.800000 V ✔ | 1 | 1.799999 V ✔ |
| 0 | 1 | 1 | 1.800000 V ✔ | 0 | 2.33 × 10⁻⁴ V ✔ |
| 1 | 0 | 1 | 1.799820 V ✔ | 0 | 3.80 × 10⁻⁷ V ✔ |
| 1 | 1 | 0 | 4.45 × 10⁻⁷ V ✔ | 0 | 8.05 × 10⁻⁵ V ✔ |

Both logs print `TRUTH TABLE NAND2: PASS (4/4)` and `TRUTH TABLE NOR2: PASS (4/4)`. The check is done by `if` statements in the `.control` block.

## 3. Transistor dimensions [Design]

λ = 0.09 µm, and every L = 2λ = 0.18 µm.

| Gate | Device | Connection | W (λ) | W (µm) |
|---|---|---|---|---|
| Reference inverter | NMOS / PMOS | | 10 / 20 | 0.90 / 1.80 |
| NAND2 | MNA, MNB | series | 20 each | 1.80 each |
| NAND2 | MPA, MPB | parallel | 20 each | 1.80 each |
| NOR2 | MNA, MNB | parallel | 10 each | 0.90 each |
| NOR2 | MPA, MPB | series | 40 each | 3.60 each |

These are exactly the dimensions you specified, with no changes.

## 4. Sizing rationale [Design]

The sizes are chosen to give the same worst-case pull-up and pull-down drive as the reference inverter. This is the first-order "unit resistance" sizing from W&H [B1, Sec. 4.4.1, Fig. 4.22, Table 4.2, pp. 156–157]:

- The reference inverter has a 10λ NMOS and a 20λ PMOS. The PMOS is twice as wide to make up for its roughly 2× higher resistance per width.
- Two transistors in series have about twice the resistance, so each series device is made twice as wide as its inverter counterpart:
  - NAND2 NMOS: 2 × 10λ = 20λ.
  - NOR2 PMOS: 2 × 20λ = 40λ.
- Parallel devices keep the inverter width, because the worst case is when only one of them conducts:
  - NAND2 PMOS: 20λ.
  - NOR2 NMOS: 10λ.

**Input capacitance per input [Derived]:**

| Gate | Gate width per input | Relative to inverter (30λ) |
|---|---|---|
| NAND2 | 40λ | 4/3 |
| NOR2 | 50λ | 5/3 |

These ratios equal the W&H logical efforts g = 4/3 and g = 5/3.

## 5. Model file and model names

- **Model file:** `C:\Sem 3\vlsi_pro\TSMC_180nm.txt`, used in place. Its md5 is unchanged: `b67f9cb324395399500c2eaee7bc7d2e`.
- **Models:** `CMOSN` (NMOS) and `CMOSP` (PMOS), BSIM3v3.2, LEVEL 8, as audited in Step 4A.
- **Include line:** each netlist uses `.include ../../../TSMC_180nm.txt`. Run from `04_spice/gates/nand2/` or `04_spice/gates/nor2/`, this resolves to the root file, the same one as `/mnt/c/Sem 3/vlsi_pro/TSMC_180nm.txt` in WSL.
- **Why relative:** I used the relative form, as in Step 4A, because it works unchanged in WSL and in my workspace and avoids quoting the space in "Sem 3".
- **Absolute form for WSL:** if you prefer it, `.include "/mnt/c/Sem 3/vlsi_pro/TSMC_180nm.txt"` (with the quotes) points to the same file.
- **Device wrappers:** each MOSFET is wrapped in a small subckt (`nfet`/`pfet`). Its only job is to apply the diffusion parameter of Run 2. The model card itself is unchanged.

## 6. Supply and temperature

- **Supply:** VDD = 1.8 V for the gate. The load inverter has its own separate VDDL = 1.8 V.
- **Temperature:** TEMP = 27 °C, which equals TNOM and is the NGSPICE default. The log line reads "Doing analysis at TEMP = 27.000000 and TNOM = 27.000000". This is the same as Step 4A.
- **Simulator:** ngspice-42, batch mode, `.tran 1p 25n`.

## 7. Output loading and stimulus

**Load.** The output drives one reference inverter (Wn/Wp = 10λ/20λ), the same FO1 convention as `inverter_tb.sp`. The load inverter's output `yl` is left unloaded, as in Step 4A.

**Inputs.** The inputs are ideal PWL sources with 50 ps edges, the same edge rate as Step 4A, and **only one input changes at a time**. The 8 ns pattern repeats three times, with cycles starting at 1, 9 and 17 ns:

| Time in cycle (ns) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| Edge | A↑ | B↑ | B↓ | A↓ | B↑ | A↑ | A↓ | B↓ |
| AB after the edge | 10 | 11 | 10 | 00 | 01 | 11 | 01 | 00 |

The pattern visits all four input combinations. It switches each input in both directions, once while the other input holds the output-controlling value and once while it doesn't. So every input path that can change the output is exercised in both directions.

**Measurement window.** Delays and levels are measured in cycle 2 (9–17 ns). Each measurement uses `TD` to start counting 0.5 ns before its edge, so every trigger names exactly one input edge.

## 8. NGSPICE measurements (Run 1, no diffusion capacitance) [Sim]

Each `.meas` line has the form:

```
meas tran tp_<edge> TRIG v(<in>) VAL=0.9 TD=<t-0.5n> <RISE|FALL>=1 TARG v(y) VAL=0.9 TD=<t-0.5n> <FALL|RISE>=1
```

Propagation delay is measured 50 %–50 % at 0.9 V. Transition times are 10–90 % (0.18 V and 1.62 V).

### NAND2

| Output edge | Caused by | Other input | tp | Output transition |
|---|---|---|---|---|
| Y↓ at 10 ns | B↑ (outer NMOS) | A = 1 | **30.10 ps** | fall 39.47 ps |
| Y↑ at 11 ns | B↓ | A = 1 | **47.21 ps** | rise 60.43 ps |
| Y↓ at 14 ns | A↑ (inner NMOS) | B = 1 | **28.30 ps** | fall 41.05 ps |
| Y↑ at 15 ns | A↓ | B = 1 | **37.63 ps** | rise 50.62 ps |

Output levels: VOH = 1.79982 V (AB = 10) and VOL = 4.45 × 10⁻⁷ V (AB = 11).

### NOR2

| Output edge | Caused by | Other input | tp | Output transition |
|---|---|---|---|---|
| Y↓ at 9 ns | A↑ | B = 0 | **35.23 ps** | fall 39.86 ps |
| Y↑ at 12 ns | A↓ (inner PMOS) | B = 0 | **37.82 ps** | rise 56.92 ps |
| Y↓ at 13 ns | B↑ | A = 0 | **46.68 ps** | fall 54.39 ps |
| Y↑ at 16 ns | B↓ (outer PMOS) | A = 0 | **44.07 ps** | rise 56.07 ps |

Output levels: VOH = 1.799999 V (AB = 00) and VOL = 3.80 × 10⁻⁷ V (AB = 10).

### Why the inputs differ, and the averaging convention

**The inputs are not equivalent.** In both gates, the input on the rail-side series transistor (B) is **18–33 % slower** than the input next to the output (A) [Derived]. The cause is the internal stack node (`n1` in the NAND, `p1` in the NOR):

- **When B switches,** A is already on. `n1`/`p1` is then connected to Y, and its charge has to move along with Y.
  - In the NAND, `n1` has charged to about VDD − Vtn through MNA while B was 0.
  - In the NOR, `p1` sits at VDD while B is 0.
- **When A switches,** B is already on. The internal node is held at the rail and only Y moves.

The NOR falling edge differs even though its two NMOS are in parallel and identical. On B↑, the charge on `p1` (at VDD) flows through MPA into Y while Y is being pulled down.

**For delay calculations (worst case):** I report every path separately and use the **slowest path** of each gate as its worst case:

- NAND2: tpLH = 47.21 ps (B↓) and tpHL = 30.10 ps (B↑).
- NOR2: tpLH = 44.07 ps (B↓) and tpHL = 46.68 ps (B↑).

**Averages are for comparison only [Derived].** Averaging rise and fall over a given input gives:

| Gate | Input A | Input B |
|---|---|---|
| NAND2 | (28.30 + 37.63)/2 = 32.97 ps | (30.10 + 47.21)/2 = 38.66 ps |
| NOR2 | (35.23 + 37.82)/2 = 36.53 ps | (46.68 + 44.07)/2 = 45.38 ps |

Because A and B differ by about 17–24 %, I do **not** quote a single delay for either gate.

**Design hint.** In the CLA, the latest-arriving signal (usually the carry) should go to the input next to the output (A) [B1, Sec. 9.2.1.3 "Input Ordering Delay Effect", Fig. 9.6].

### Glitches and transition quality

**Glitches.** I checked the input edges that must not change Y, using `MIN` or `MAX` of v(y) from 0.05 ns before to 0.5 ns after each edge:

| Gate | Input edge | Deviation of Y |
|---|---|---|
| NAND2 (Y should stay at 1.8 V) | A↑ (00→10) | 4 mV |
| NAND2 | A↓ (10→00) | 101 mV |
| NAND2 | B↑ (01) | 0 |
| NAND2 | B↓ (01→00) | 58 mV |
| NOR2 (Y should stay at 0 V) | B↑ (10→11) | 21 mV |
| NOR2 | A↑ (01→11) | 71 mV |
| NOR2 | other quiet edges | under 0.2 mV |

- **Cause:** the largest disturbance is 101 mV (5.6 % of VDD). It comes from capacitive (Miller) coupling of the fast 50 ps input edge through the gate–drain overlap.
- **Effect:** it is far inside the noise margins, so it does not flip the load inverter.
- **No logic glitches:** there are no logic hazards, because only one input changes at a time.

**Overshoot.** On output-switching edges, Y briefly overshoots (to about 1.93 V in the NAND and 2.02 V in the NOR) or undershoots before switching. This is the same Miller effect seen in the inverter (see the plots).

**Transition times are reasonable.** The slowest is 60.4 ps (the NAND2 B↓ rise), about 1.3× the inverter's 45.8 ps rise.

### Rise/fall imbalance

- **NAND2 is noticeably imbalanced.** Rising delays are 37.6–47.2 ps against falling delays of 28.3–30.1 ps. The worst rise is 1.57× the worst fall (47.21/30.10) [Derived].
  - The reason: each PMOS is only as wide as the inverter's, but it drives a larger output node. Y carries the overlap capacitance of two 1.8 µm PMOS and one 1.8 µm NMOS, versus 1.8 + 0.9 µm in the inverter.
  - Recommendation: a **later PMOS-width sweep** for the NAND2, for example 20λ to 30λ. Per your instruction, the sizes in this experiment were not changed.
- **NOR2 is balanced between rise and fall** (worst rise 44.07 ps, worst fall 46.68 ps). Its imbalance is between the inputs A and B, not between edge directions.

### Run 2: diffusion-capacitance sensitivity (estimate, delays only)

Run 2 uses AS = AD = W·5λ and PS = PD = 2W + 10λ, the W&H Fig. 8.10 convention, the same as Step 4A Run 2. The geometry is an estimate; the simulation is real.

| Gate | Path | Run 1 | Run 2 | Change |
|---|---|---|---|---|
| NAND2 | B↑ → Y↓ | 30.10 ps | 42.52 ps | +41 % |
| NAND2 | B↓ → Y↑ | 47.21 ps | 64.42 ps | +36 % |
| NAND2 | A↑ → Y↓ | 28.30 ps | 36.69 ps | +30 % |
| NAND2 | A↓ → Y↑ | 37.63 ps | 48.83 ps | +30 % |
| NOR2 | A↑ → Y↓ | 35.23 ps | 46.64 ps | +32 % |
| NOR2 | A↓ → Y↑ | 37.82 ps | 46.85 ps | +24 % |
| NOR2 | B↑ → Y↓ | 46.68 ps | 66.56 ps | +43 % |
| NOR2 | B↓ → Y↑ | 44.07 ps | 61.14 ps | +39 % |

- **Much larger effect than FO4.** FO4 changed by only 7 % (Step 4A). The difference is that this is FO1: the gate's own junction capacitance is a large share of the total load. The wide devices (1.8 µm and 3.6 µm) and the internal stack node add a lot of it.
- **What follows:** the pre-layout FO1 numbers in Run 1 are optimistic. The post-layout extraction will decide the real values.

## 9. Average power [Sim]

P_avg = −avg I(VDD) × VDD, the same convention as Step 4A.

| Gate | Average i(VDD), 9–25 ns | **P_avg** |
|---|---|---|
| NAND2 | −6.699 µA | **12.06 µW** |
| NOR2 | −7.338 µA | **13.21 µW** |
| Reference inverter (Step 4A, 5–21 ns) | −4.711 µA | 8.48 µW |

**What is included:**

- **Supply counted:** only the gate's VDD. The load inverter runs from VDDL and the input sources are ideal, so neither is counted.
- **Interval:** 9–25 ns, which is two whole 8 ns input patterns after the first one.
- **Activity:** in each 8 ns pattern, each input toggles 4 times (an average toggle rate of 0.5 GHz, that is 250 MHz square-wave equivalent per input), and Y toggles 4 times (2 rising and 2 falling edges, 250 MHz equivalent). The inverter's output had the same 250 MHz activity but only one input.
- **Load:** FO1 (one reference inverter).

**Comparison caveat.** These numbers are **not a like-for-like efficiency comparison**:

- The gates have twice as many input edges as the inverter and different transistor counts and widths: total W is 80λ (NAND2) and 100λ (NOR2), against 30λ for the inverter.
- Some of their input edges switch no output but still draw current from internal-node charging and Miller coupling.
- The power is specific to this pattern, the 50 ps edges and the FO1 load.

## 10. Warnings, assumptions and limitations

1. **NGSPICE warnings:**
   - "Pd = 0 is less than W" / "Ps = 0 is less than W", for both models in Run 1. The text is in `logs/*_b3v32check.log`. It appears because AD/AS/PD/PS are not given before layout, so junction capacitance is zero. Run 2 shows how much this matters.
   - "plot is not available during batch simulation", which is expected.
   - **No errors** in either run.
2. **Ideal inputs.** The 50 ps ideal input edges are faster than real gate outputs, so the delays describe this test condition. They are not in-circuit delays. An FO4-style input-shaping stage, like the one in `fo4_tb.sp`, could be added in a later sweep.
3. **Temperature and corner.** 27 °C and a single model card. No corner is stated in the model file.
4. **Run 2 geometry.** The Run 2 diffusion geometry is an estimate [Est]. The real value will come from MAGIC extraction.
5. **Run environment.** These runs used ngspice-42 in my workspace, with the model file transferred read-only at the same relative path (identical md5). You reproduced Step 4A in WSL, and these netlists use the same conventions, so they should run there unchanged.
6. **Plots.** The plots are made by `plot_gates.py` (matplotlib) from NGSPICE's `wrdata` output. It is supplementary: it re-measures the 50 % delays from the same data, and they agree with the `.meas` values to 0.01 ps. Each netlist also sets `curplottitle` (after `run`, because of the ngspice-42 crash found in Step 4A) and has a `plot` command for interactive screenshots.

## 11. Comparison with the reference inverter (all FO1, 50 ps inputs, Run 1)

| | tpHL (worst) | tpLH (worst) | Fall time | Rise time | P_avg |
|---|---|---|---|---|---|
| Inverter (Step 4A) | 27.36 ps | 31.31 ps | 37.20 ps | 45.75 ps | 8.48 µW |
| NAND2 | 30.10 ps (B) | 47.21 ps (B) | 39.5–41.1 ps | 50.6–60.4 ps | 12.06 µW |
| NOR2 | 46.68 ps (B) | 44.07 ps (B) | 39.9–54.4 ps | 56.1–56.9 ps | 13.21 µW |

**How the gates compare [Derived]:**

- **NAND2 falling:** it pulls down almost as fast as the inverter, 1.03–1.10×, as the unit-resistance sizing intends.
- **NAND2 rising:** it is 1.20–1.51× slower than the inverter.
- **NOR2:** it is 1.21–1.49× slower in both directions, mainly on the outer (B) input.

This fits the textbook result that a NOR2 costs more than a NAND2 (g = 5/3 vs 4/3). It supports the Step 2 choice of NAND/AOI-heavy logic where possible.

## 12. Files created (all new, under `04_spice/gates/`)

| File | Contents |
|---|---|
| `step4b_nand2_nor2.md` | this document |
| `plot_gates.py` | plotting and delay cross-check (supplementary) |
| `nand2/nand2_tb.sp`, `nor2/nor2_tb.sp` | testbenches (Run 1 and Run 2) |
| `nand2/logs/nand2_tb.log`, `nor2/logs/nor2_tb.log` | NGSPICE output with `.meas` results and the truth-table check |
| `nand2/logs/nand2_tb_b3v32check.log`, `nor2/logs/nor2_tb_b3v32check.log` | BSIM3 parameter-check warnings |
| `nand2/nand2_tb.raw`, `nor2/nor2_tb.raw` | NGSPICE binary waveforms |
| `nand2/nand2_tb_waves.txt`, `nor2/nor2_tb_waves.txt` | wrdata text waveforms |
| `nand2/plots/nand2_tb_transient.png`, `nor2/plots/nor2_tb_transient.png` | truth-table waveform, four zoomed delay edges and supply current |
| `nand2/measurement_summary.txt`, `nor2/measurement_summary.txt` | all measured values |

**Reference:** [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design: A Circuits and Systems Perspective*, 4th ed.:

- Sec. 4.4.1 and Table 4.2 (logical effort, unit-resistance sizing)
- Sec. 9.2.1.3 and Fig. 9.6 (inner and outer inputs, input ordering)
- Sec. 8.2.3–8.2.4 and Fig. 8.10 (SPICE conventions, diffusion geometry)
