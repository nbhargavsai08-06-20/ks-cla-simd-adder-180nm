# Step 4E: TSPC D flip-flop, transistor-level NGSPICE characterisation

**Bhargav Sai N, 2025102032.** Course VLSI project, 4-bit Kogge-Stone CLA and SIMD 8-bit adder, TSMC 180 nm. The approved decisions E1–E6 are in `step4e_tspc_open_decisions.md`.

**Labels used throughout:**

- **[Sim]**: an NGSPICE `.meas` value (ngspice-42, batch mode), copied from the logs.
- **[Res]**: a sweep-resolution bound, i.e. a last-pass / first-fail pair.
- **[Derived]**: arithmetic on [Sim] values.
- **[Assump]**: an assumption.
- **[Design]**: a design statement.
- **[Prev-Sim]**: a value from Steps 4A–4D.

**Common conditions:**

- Models CMOSN / CMOSP from the root `TSMC_180nm.txt`, through `.include ../../../TSMC_180nm.txt`. I checked on your PC that this resolves to `C:\Sem 3\vlsi_pro\TSMC_180nm.txt` (md5 b67f9cb3…, unchanged). The MAGIC file is not included.
- VDD = 1.8 V, 27 °C, λ = 0.09 µm, every L = 0.18 µm.
- No diffusion capacitance (AD = AS = PD = PS = 0, as in Run 1 of Steps 4B–4D).
- No `.ic` and no reset (E6).

---

## 1. Approved topology and transistor connections [Design]

I rechecked the topology against [P18] J. Yuan and C. Svensson, IEEE JSSC 24(1), 1989, Fig. 13(a) "positive transition latch", p. 65.
- The figure was rendered at 600 dpi from `Research papers/High Speed CMOS circuit technique.pdf`.
- The device order below is exactly the figure's, top to bottom (VDD side first).
- The 9T output is labelled D̄ in the figure. One unit output inverter is added (E2); see `step4e_polarity_correction.md`.

| Stage | Device (netlist name) | Drain | Gate | Source | Bulk | W (λ / µm) |
|---|---|---|---|---|---|---|
| 1. P-C²MOS | MP1A (`XMP1A`) | s1 | D | VDD | VDD | 40 / 3.60 |
| | MP1B (`XMP1B`) | x | CLK | s1 | VDD | 40 / 3.60 |
| | MN1 (`XMN1`) | x | D | GND | GND | 10 / 0.90 |
| 2. N-precharge | MP2 (`XMP2`) | y | CLK | VDD | VDD | 20 / 1.80 |
| | MN2A (`XMN2A`) | y | x | s2 | GND | 20 / 1.80 |
| | MN2B (`XMN2B`) | s2 | CLK | GND | GND | 20 / 1.80 |
| 3. N-C²MOS | MP3 (`XMP3`) | qb9 | y | VDD | VDD | 20 / 1.80 |
| | MN3A (`XMN3A`) | qb9 | CLK | s3 | GND | 20 / 1.80 |
| | MN3B (`XMN3B`) | s3 | y | GND | GND | 20 / 1.80 |
| Output inverter | MPO (`XMPO`) | Q | qb9 | VDD | VDD | 20 / 1.80 |
| | MNO (`XMNO`) | Q | qb9 | GND | GND | 10 / 0.90 |

**How it works:**
- **CLK = 0:**
  - Stage 1 is transparent, so x = D̄.
  - y is precharged to 1.
  - Stage 3 is cut off (MN3A off, MP3 off), so qb9 holds.
- **CLK rises:**
  - Stage 1 can now only pull x low.
  - y evaluates to x̄ = D.
  - Stage 3 drives qb9 = ȳ = D̄, so Q = D.
- **Observed nodes:** both the 9T output `qb9` and the buffered `q` are ports of subcircuit `tspc11`, and both are measured. The internal nodes x and y are saved as `xdut.x` and `xdut.y`.

## 2. Transistor dimensions and sizing rationale [Design]

**Sizing rule (E3, the same as Steps 4B–4D):**
- Each series stack is widened by the number of devices in it.
- So every pull-up and pull-down has about the unit-inverter strength: NMOS 10λ, PMOS 20λ [B1 §4.4.1].

| Stage | Pull-up | Pull-down |
|---|---|---|
| Stage 1 | 2 series PMOS → 40λ each | 1 NMOS → 10λ |
| Stage 2 | 1 PMOS → 20λ | 2 series NMOS → 20λ each |
| Stage 3 | 1 PMOS → 20λ | 2 series NMOS → 20λ each |
| Output inverter | unit, 20λ | unit, 10λ |

**[Derived] totals:**
- Total gate width: 240λ (stage 1 90λ, stage 2 60λ, stage 3 60λ, inverter 30λ).
- D input capacitance: 50λ (MP1A 40 + MN1 10), 1.67× INV.
- Clock load: 100λ (MP1B 40 + MP2 20 + MN2B 20 + MN3A 20).

## 3. Functional verification (`tspc_func_tb.sp`) [Sim]

**Stimulus:**
- 250 MHz clock with 50 ps edges; rising edges at 2, 6, …, 30 ns. FO1 load.
- D (50 % times): ↑1.0, ↓2.8, ↑3.4, ↓5.0, ↑5.5, ↓7.0, ↑15.0, ↓15.5, ↑16.5, ↓20.5, ↑24.5, ↓28.5, ↑29.0 ns.
- This includes two D pulses **while CLK is high** (2.8–3.4 and 15.0–15.5 ns), which must not reach Q.
- It also includes two D pulses **while CLK is low** that end before the edge (5.0–5.5 and 28.5–29.0 ns), which must not be captured.

**Result: `FUNCTIONAL TSPC: PASS (32/32 checks)`.**
- Q and qb9 are each checked in a CLK-high window (0.5–1.8 ns after the edge) and a CLK-low window (2.2–3.8 ns after the edge), after each of the 8 edges.
- Expected Q after each edge: 1, 1, 0, 0, 1, 0, 1, 1.
- **Both stored states are retained across later edges:** 0 at 10 → 14 ns, and 1 at 2 → 6 ns and 26 → 30 ns.
- **Q stays put while D pulses [Sim]:**
  - CLK-high pulse at 2.8–3.4 ns: Q minimum 1.7998 V.
  - CLK-high pulse at 15.0–15.5 ns: Q maximum 0.83 mV.
  - CLK-low pulses at 5.0–5.5 and 28.5–29.0 ns: Q minimum 1.7991 V.
- So Q changes only at rising edges.

**Start-up (E6) [Sim]:**
- The DC operating point at t = 0 (CLK = 0, D = 0) gives x = 1.8 V, y = 1.8 V and **qb9 = 0.419 V**.
- qb9 is a floating node there (MP3 and MN3A both off), so its value is set only by leakage balance in the model. Q = 1.799 V because 0.419 V is below the inverter threshold.
- **This initial Q is not a defined state.** It is an artefact of the DC solution, and real silicon depends on history and leakage. Q is therefore reported as **unknown before the first rising edge**, matching the Verilog model's X (Q3).
- From the first edge (2 ns) on, every check passes.

**Dynamic-node observation [Sim]:**
- While CLK is low, the floating qb9 is coupled by the clock and y edges to **−0.22 V** (when it stores 0) and **+2.02 V** (when it stores 1). See the qb_e*_lo values in the log.
- The output inverter makes Q immune to this: Q stays at 0 / 1.8 V.
- This is one reason the internal qb9 should not be used directly as a logic output.

## 4. Clock-to-Q delay (`tspc_tcq_tb.sp`) [Sim]

**Conditions:**
- 250 MHz clock with 50 ps ramps (PULSE, 0–100 %); the measured 10–90 % is 40.0 ps.
- D toggles at every falling clock edge, so D changes 2 ns before and 2 ns after every rising edge.
- FO1 load on VDDL.
- tCQ is measured from the CLK 50 % crossing (0.9 V) to the Q 50 % crossing (0.9 V).

| Edge | CLK 50 % (trig) | Q 50 % (targ) | **tCQ** | CLK → qb9 (9T output) | Q transition (10–90 %) |
|---|---|---|---|---|---|
| Q rising, edge at 22 ns | 22.0000 ns | 22.0569 ns | **56.93 ps** | 26.73 ps (qb9 falls) | t_r = 46.85 ps |
| Q falling, edge at 26 ns | 26.0000 ns | 26.1060 ns | **105.95 ps** | 75.37 ps (qb9 rises) | t_f = 43.50 ps |

- A repeat at 30 and 34 ns gives identical values.
- Output levels: VOH = 1.79977 V and VOL = 0.15 mV.
- `plot_tspc.py` re-measures 56.93 / 105.95 ps from the waveform file.

**Why Q falling is about 2× slower [Design, consistent with the waveforms in `plots/tspc_tcq.png`]:**
- **Q↓** (capturing 0) needs y to discharge through the MN2A–MN2B stack first. Only then does MP3 pull qb9 up, and then the inverter pulls Q down: 3 stages.
- **Q↑** (capturing 1) needs only MN3A to pull qb9 down (y is already high), and then the inverter: 2 stages.

**Sensitivity runs [Sim]:**

| Run | tCQ Q↑ | tCQ Q↓ | CLK → qb9 ↓ / ↑ | t_r / t_f of Q |
|---|---|---|---|---|
| Nominal: 50 ps clock, FO1 (`tspc_tcq_tb`) | 56.93 ps | 105.95 ps | 26.73 / 75.37 ps | 46.85 / 43.50 ps |
| **200 ps clock** (10–90 % = 160 ps), FO1 (`tspc_tcq_slew200_tb`) | 65.93 ps (+15.8 %) | 111.98 ps (+5.7 %) | 31.82 / 81.76 ps | 50.14 / 43.33 ps |
| **140λ register load**, 50 ps clock (`tspc_tcq_load140_tb`) | 95.30 ps (+67 %) | 145.87 ps (+38 %) | 26.96 / 75.53 ps | 121.51 / 119.03 ps |

Percentages are [Derived] against the nominal row.

- **The 140λ load** is the estimated real input-register load from E4: the L0 NAND2 pin A (40λ) plus the L0 XNOR2 (T2) pin A (100λ), instantiated as the real Step 4B / 4D cells with their other inputs tied to 1. [Assump: the load cells' outputs are left unloaded.]
- **The output inverter isolates the 9T core from the load:** CLK → qb9 changes by less than 0.3 ps between FO1 and the 140λ load. The extra delay is all in the unit output inverter.
- **The 200 ps clock** still works, with a modest tCQ increase. Slower clock edges were not tested; see Section 10.

## 5. Setup-time sweep [Sim / Res]

**Method:**
- Each point is a separate transient run, reset between points.
- The first edge (2 ns) sets Q to the opposite value. D then changes tsu before the 6 ns edge under test.
- The run stops at 9.9 ns, before the next edge.
- 50 ps clock, FO1.
- tsu = time from the D 50 % crossing to the CLK 50 % crossing.

**Pass/fail criteria:**
- **Functional capture:** Q averaged over 9.0–9.8 ns, i.e. after CLK has fallen, so this also checks retention through the CLK-high phase, must be a valid level of the right value (above 1.62 V or below 0.18 V).
- **E5 pass (W&H §10.4.2):** functional capture **and** tCQ ≤ 1.10 × tCQ,nom, where tCQ,nom is measured in the same netlist with tsu = 1 ns.
- **Sweep grid:** coarse 10 ps steps from +500 to −200 ps (`tspc_setup*_sweep.sp`), then 1 ps steps across both boundaries (`*_fine.sp`).

| Case | tCQ,nom / limit | **E5 last pass / first fail** | Functional last pass / first fail | Min tDQ = tsu + tCQ [Derived] |
|---|---|---|---|---|
| **setup1** (D↑, Q 0→1) | 57.02 / 62.72 ps | **tsu = 5 ps** (tCQ 62.55) / 4 ps (63.20) | −3 ps (tCQ 71.2) / −4 ps | 66.6 ps at tsu = 0 ps |
| **setup0** (D↓, Q 1→0) | 105.46 / 116.00 ps | **tsu = 46 ps** (tCQ 114.48) / 45 ps (117.10) | 27 ps (tCQ **1965 ps**) / 26 ps | 158.4 ps at tsu = 49 ps |

**Results [Res], 1 ps resolution:**
- **t_setup1 = 5 ps**: the true E5 boundary lies in (4, 5] ps.
- **t_setup0 = 46 ps**: the boundary lies in (45, 46] ps.
- **Flip-flop setup time: t_setup = 46 ps.** Each boundary is monotonic: one pass→fail change over the whole sweep.
- The W&H "minimum-tDQ" definition gives smaller setup values (0 ps and 49 ps), with tCQ already above the limit for setup1. For timing budgets I use the E5 values.

**Ambiguous and metastable-like behaviour, reported rather than hidden [Sim]:**
- **setup0, tsu 27–31 ps:** Q is captured, but tCQ grows from 0.41 ns to 1.97 ns.
  - At 27–28 ps, Q only resolves at the **falling** clock edge (8 ns). y is left half-discharged (0.76 V at the end of CLK-high), and the 9T node qb9 is left at an intermediate 0.87 V.
  - See `plots/tspc_setup0_boundary.png`, third panel.
  - These points are "functional" only in the weak sense. They are excluded by E5.
- **setup1, tsu −4 and −5 ps:** Q at 9.0–9.8 ns is 1.53 V and 0.79 V, an invalid mid-rail level, with no capture.
  - At −3 ps, Q = 1.73 V at 9.0–9.8 ns. That is still valid but degraded: Q droops from about 1.78 V when CLK falls.

## 6. Hold-time sweep [Sim / Res]

**Method:**
- The first edge sets Q to the opposite value.
- D is set to the "old" value at 4.5 ns (1.5 ns before the edge). It then changes th after the 6 ns edge.
- th = time from the CLK 50 % crossing to the D 50 % crossing. Positive means D changes after the edge.
- The check is that the **old** value is captured and retained until the next edge: Q is checked over 9.0–9.8 ns, the same criterion as setup.
- E5 limit: tCQ,nom is measured with th = 2.5 ns.
- Sweep grid: coarse 10 ps steps from −300 to +300 ps, then 1 ps steps.

| Case | tCQ,nom / limit | **E5 first pass / last fail** | Functional first pass / last fail |
|---|---|---|---|
| **hold0** (D must stay 0 after the edge; Q 1→0) | 105.53 / 116.08 ps | **th = 22 ps** (tCQ 114.42) / 21 ps (117.66) | 12 ps (tCQ **2039 ps**) / 11 ps (Q = 1.14 V, invalid) |
| **hold1** (D must stay 1 after the edge; Q 0→1) | 57.02 / 62.72 ps | **th = −27 ps** (tCQ 56.84) / −28 ps (Q = 1.58 V, invalid) | the same as E5 |

**Results [Res], 1 ps resolution:**
- **t_hold0 = +22 ps**: the boundary lies in (21, 22] ps.
- **t_hold1 = −27 ps**: the boundary lies in (−28, −27] ps.
- **Flip-flop hold time: t_hold = 22 ps (positive).**

**Why hold0 is positive [Design interpretation of `plots/tspc_hold0_boundary.png`]:**
- If D rises just after CLK rises, MN1 pulls x low (stage 1 can still pull x down while CLK is high).
- That stops the discharge of y, which is needed to capture 0.
- So y must already have discharged far enough before x falls.
- hold1 is negative because a falling D cannot raise x once MP1B is off.

**Failures near the hold boundaries [Sim]:**
- **hold0, th 12–21 ps:** Q is captured, but slowly (tCQ 2.04 ns down to 117.7 ps).
- **hold1, −28 to −30 ps:** Q first rises toward 1.8 V. It then falls back once y, which is still slowly discharging through a partly-on MN2A, crosses the stage-3 threshold. qmax = 1.81 V at −30 ps. **A failing hold produces a full-height output pulse, not just a wrong level.**

**Aperture [Derived, W&H eq. 10.20]:**
- t_ar = t_setup1 + t_hold0 = 5 + 22 = **27 ps**.
- t_af = t_setup0 + t_hold1 = 46 − 27 = **19 ps**.

**Supplementary internal-node margin (not part of E5, reported for the viva).** Each sweep also logged y and qb9 at the end of the CLK-high phase (7.8–7.95 ns). At some E5-passing points, y is left mid-rail (with the expected y level):

| Case | y at the E5 boundary | Expected y | First point where y is within 10 % of its rail |
|---|---|---|---|
| setup1 (5 ps) | 0.90 V | 1 | tsu = 50 ps [Res 10 ps: 40 ps gives 1.57 V] |
| hold0 (22 ps) | 0.52 V | 0 | th = 40 ps [Res 10 ps: 35 ps gives 0.20 V] |
| hold1 (−27 ps) | 0.90 V | 1 | th = −20 ps [Res 1 ps] |
| setup0 | 0 V already | 0 | 46 ps, the same as E5 |

- Q is correct at all these points, and qb9 is within 0.11 V of its rail.
- A mid-rail y means partial conduction in stage 3 during CLK-high.
- That margin depends on how long CLK stays high (2 ns here), so the E5 setup/hold values are valid **for this 250 MHz, 50 % duty clock**.

## 7. Output rise and fall times [Sim]

| | FO1, 50 ps clock | FO1, 200 ps clock | 140λ load, 50 ps clock |
|---|---|---|---|
| Q rise t_r, 10–90 % | 46.85 ps | 50.14 ps | 121.51 ps |
| Q fall t_f, 90–10 % | 43.50 ps | 43.33 ps | 119.03 ps |

## 8. Average power and test conditions (`tspc_tcq_*_tb.sp`, 8–40 ns = 8 clock periods) [Sim]

**Activity:**
- CLK at 250 MHz: 2 edges per 4 ns cycle.
- **D: one transition per cycle**, so D is a 125 MHz square wave and D toggles every cycle (E4).
- Q makes one transition per cycle.

**Supplies:**
- DUT on VDD.
- FO1 / 140λ load on VDDL.
- The clock comes from its own ideal source.
- Two extra flip-flops on identical separate clock sources hold D = 0 and D = 1 (their own supplies) to show clock-only power.

| Quantity | 50 ps clock, FO1 | 200 ps clock, FO1 | 50 ps clock, 140λ |
|---|---|---|---|
| **DUT P_avg** (VDD; I_avg) | **20.87 µW** (11.60 µA) | 20.92 µW | 29.13 µW |
| Load P_avg (VDDL) | 0.96 µW | 0.97 µW | 13.19 µW |
| Net power from the ideal clock source, −avg(v·i) | 1.96 µW | 0.58 µW | 1.96 µW |
| Net power from the ideal D source | 0.61 µW | 0.69 µW | 0.61 µW |
| DUT with D held at 0 (clock only) | 21.35 µW | 22.28 µW | — |
| DUT with D held at 1 (clock only) | 0.095 µW | 0.057 µW | — |

**[Derived] energy per clock cycle (DUT, D toggling, FO1)** = 20.87 µW × 4 ns = **83.5 fJ**.

**Interpretation:**
- **D held at 0:** x = 1, so stage 2 discharges and re-precharges y every cycle. That precharge activity dominates, and the flip-flop draws as much as when D toggles.
- **D held at 1:** y never discharges, so only leakage is left.
- So TSPC power here depends strongly on the data value, not only on activity.

**Limitation on the clock-source figure:** an ideal source's *net* energy into a gate capacitance is close to zero over a cycle, so the 1.96 µW is only the power that passes through the clock pins. A real clock buffer would also dissipate about C_clk·VDD²·f. That figure is **not** measured here.

## 9. Waveform plots and interpretation

All plots are made by `plot_tspc.py` from the NGSPICE `wrdata` files. The script prints its own re-measured tCQ values, and they match the `.meas` values to 0.01 ps.

| Plot | Shows |
|---|---|
| `plots/tspc_func.png` | Full functional run: CLK, D, x, y, qb9, Q and the DUT current. The start-up interval is shaded as unknown. |
| `plots/tspc_tcq.png` | Close-ups of the Q↑ and Q↓ edges for the three runs (nominal, 200 ps clock, 140λ). |
| `plots/tspc_setup_hold_sweeps.png` | tCQ against tsu / th for all four cases, with the limit line, passing and failing points, invalid-Q bands, and tDQ for the setup cases. |
| `plots/tspc_setup1_boundary.png`, `tspc_setup0_boundary.png`, `tspc_hold0_boundary.png` | The E5 last-pass and first-fail points, and the functional last-pass and first-fail points, with x, y, qb9 and Q. |
| `plots/tspc_hold1_boundary.png` | The E5 last-pass and first-fail points (here the same as functional). |

## 10. Limitations and measurement resolution

- **Resolution:** the setup and hold boundaries are known to **1 ps**, as last-pass / first-fail pairs. The supplementary y-margin boundaries are partly at 10 ps (Section 6). Within one step the boundary was not interpolated.
- **Corner:** typical model only, at 27 °C and 1.8 V. No PVT or Monte-Carlo variation.
- **No diffusion or wiring parasitics.** Post-layout values must come from MAGIC extraction later.
- **Clock and supplies:**
  - The clock is ideal, so there is no clock-buffer power and no clock skew.
  - The clock was tested only at 250 MHz, with 50 % duty and 40 / 160 ps (10–90 %) edges.
  - TSPC is dynamic, so a much lower frequency, a stopped clock, or much slower edges [P18 §II-C] may break retention. This was not tested.
  - The setup/hold margins depend on how long CLK stays high (Section 6).
- **Load:** the 140λ load leaves its cells' outputs unloaded [Assump].
- **Start-up:** the start-up state comes from the DC solution only (no `.ic`). It is reported as unknown.
- **Behavioural Verilog:** the Verilog `dff_bank` testbench does **not** characterise any physical setup, hold or clock-to-Q. All timing here is from NGSPICE.
- **Log warnings:** the only warnings are BSIM3 `Pd/Ps = 0 is less than W`, caused by the deliberate PD = PS = 0, as in Steps 4B–4D. There are no errors; `grep -i "error|failed"` over every log returns 0.

## 11. Implications for the registered CLA and SIMD designs [Derived / Design]

**Timing parameters, FO1, 50 ps clock:**
- t_ccq = 57.0 ps (fastest nominal tCQ).
- t_pcq = 116.0 ps (E5 limit for Q↓; nominal worst is 105.95 ps).
- t_setup = 46 ps and t_hold = 22 ps.
- With the real 140λ load on the input registers, tCQ is 95.3 / 145.9 ps (Section 4). This is the figure to use for the launch side of the CLA path.

**Handout clock limit:** f_max = 1 / (t_pd + t_setup + t_hold) = 1 / (t_pd + 68 ps).

**W&H eq. 10.1 clock limit:** T_c ≥ t_pcq + t_pd + t_setup = t_pd + 162 ps at FO1. With the real launch load (Q↓ 145.9 ps against the E5 limit), use t_pd + about 192 ps. That is 145.9 + 46.

**Hold safety:**
- Using W&H eq. 10.7, t_cd ≥ t_hold − t_ccq = 22 − 57 = −35 ps.
- So even the shortest CLA path (Cin → C̄in → c4, 2 stages) is safe, with no skew.
- The margin is 35 ps plus the path's contamination delay. Clock skew between the input and output registers eats into it.

**Counts:**
- 11T per bit: Part I has 14 flip-flops (154 transistors); Part II has 28 (308 transistors). [Derived from the Step 2 counts.]
- C̄in still needs its own inverter (see `step4e_polarity_correction.md`).

**Power:** 20.9 µW per flip-flop at 250 MHz with D toggling [Sim], so 14 flip-flops come to about 0.29 mW [Derived; scales with frequency and depends strongly on data].

## 12. Exact commands (from `04_spice/flipflop/tspc`; WSL: `/mnt/c/Sem 3/vlsi_pro/04_spice/flipflop/tspc`)

```
ngspice -b tspc_func_tb.sp            -o logs/tspc_func_tb.log            && mv b3v32check.log logs/tspc_func_tb_b3v32check.log
ngspice -b tspc_tcq_tb.sp             -o logs/tspc_tcq_tb.log             && mv b3v32check.log logs/tspc_tcq_tb_b3v32check.log
ngspice -b tspc_tcq_slew200_tb.sp     -o logs/tspc_tcq_slew200_tb.log     && mv b3v32check.log logs/tspc_tcq_slew200_tb_b3v32check.log
ngspice -b tspc_tcq_load140_tb.sp     -o logs/tspc_tcq_load140_tb.log     && mv b3v32check.log logs/tspc_tcq_load140_tb_b3v32check.log
for c in setup1 setup0 hold0 hold1; do
  for s in "" _fine _boundary; do
    ngspice -b tspc_${c}_sweep$s.sp -o logs/tspc_${c}_sweep$s.log && mv b3v32check.log logs/tspc_${c}_sweep${s}_b3v32check.log
  done
done
python3 plot_tspc.py
```

Each sweep log has one `NOMINAL` line and one `RES` line per point. These hold tsu or th, qend, qb9end, tCQ, fcap, pass, qmin, qmax, yhi and qb9hi.

## 13. New files in `04_spice/flipflop/tspc/` (this step)

`step4e_tspc_open_decisions.md` was created before approval and is unchanged.

| Group | Files |
|---|---|
| Reports and notes | `tspc_report.md`, `step4e_polarity_correction.md` |
| Netlists (16) | `tspc_func_tb.sp`, `tspc_tcq_tb.sp`, `tspc_tcq_slew200_tb.sp`, `tspc_tcq_load140_tb.sp`, and `tspc_{setup1,setup0,hold0,hold1}_sweep.sp`, `…_sweep_fine.sp`, `…_sweep_boundary.sp` |
| Logs (32) | `logs/<netlist>.log` and `logs/<netlist>_b3v32check.log` for each of the 16 netlists |
| Waveforms, raw | `tspc_func_tb.raw`, `tspc_tcq_tb.raw`, `tspc_tcq_slew200_tb.raw`, `tspc_tcq_load140_tb.raw` |
| Waveforms, text | `tspc_func_tb_waves.txt`, `tspc_tcq_tb_waves.txt`, `tspc_tcq_slew200_tb_waves.txt`, `tspc_tcq_load140_tb_waves.txt` |
| Boundary waveforms (14) | `tspc_{setup1,setup0,hold0}_boundary_{e5_lastpass,e5_firstfail,func_lastpass,func_firstfail}_waves.txt`, `tspc_hold1_boundary_{e5_lastpass,e5_firstfail}_waves.txt` |
| Plot script | `plot_tspc.py` |
| Plots (7) | `plots/tspc_func.png`, `plots/tspc_tcq.png`, `plots/tspc_setup_hold_sweeps.png`, `plots/tspc_{setup1,setup0,hold0,hold1}_boundary.png` |

**References:**
- [P18] J. Yuan and C. Svensson, "High-speed CMOS circuit technique," IEEE JSSC 24(1), pp. 62–70, 1989: Fig. 13(a), and §II-C on clock slope.
- [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design*, 4th ed.: §10.4.2 (Fig. 10.35–10.36, eq. 10.20), eq. 10.1 and 10.7, §4.4.1.
