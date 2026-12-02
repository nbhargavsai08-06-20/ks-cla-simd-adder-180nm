# Step 4F: registered 4-bit Kogge-Stone CLA (`cla4_reg`), pre-layout NGSPICE simulation

**Bhargav Sai N, 2025102032.** Course VLSI project, Part I, TSMC 180 nm.

**What governs this step:**
- the approved proposal `04_spice/docs/step4f_cla_proposal.md` (F1, F2, F4–F8);
- the corrected F3 in `04_spice/cla4/step4f_proposal_rev1_F3.md`. Where the two differ, the revision wins.

**Pre-layout only.** There is no MAGIC extraction, no wiring capacitance, and no diffusion capacitance (`ldiff = 0`). Every value here is a schematic-level result.

**Labels used throughout:**

| Label | Meaning |
|---|---|
| **[Sim]** | an NGSPICE `.meas` value, or an NGSPICE check result (ngspice-42, batch mode), copied from `logs/` |
| **[Res]** | a sweep bound: last pass / first fail |
| **[Derived]** | arithmetic on [Sim] or [Res] values |
| **[Screen]** | Python post-processing of NGSPICE waveforms at 5 ps; used only to choose vectors, which are then re-measured as [Sim] |
| **[Prev-Sim]** | a value from Steps 4A–4E |
| **[Assump]** | an assumption |

**Common conditions:**
- Models CMOSN / CMOSP from the root `TSMC_180nm.txt`, through `.include ../../TSMC_180nm.txt` from `04_spice/cla4`. The MAGIC technology file is not included.
- VDD = 1.8 V, `.temp 27`, λ = 0.09 µm, every L = 0.18 µm.
- **Clock:** one ideal source, 50 ps ramps (0–100 %), 50 % duty, zero skew, driving all 14 clock pins (1400λ).
- **Data:** ideal PWL inputs with 50 ps edges, centred 100 ps after each falling clock edge (§10, note N1).
- **Supplies, all separate:** VDDI (9 input registers), VDDC (146T core, including C̄in), VDDO (5 output registers), VDDL (load inverters).
- No `.ic`, no reset. Checks never depend on the power-up state (§3).

---

## 1. Circuit as simulated [Design]

```
A[3:0],B[3:0],Cin → 9 × tspc11 → cla4_core (146T) → 5 × tspc11 → Sum Q[3:0] → handout INV 20λ/10λ (×4)
                                                                 → Cout Q   → FO1 INV 20λ/10λ  [Assump: measurement load]
```

**Netlists:**
- `lib/cells_4f.sp`: cell copies (§2).
- `lib/cla4_core.sp`: the proposal §4.2 pin table, exactly.
- `lib/cla4_reg.sp`: the 14 registers around the core.

**Connectivity checks [Sim-free, `check_netlist.py` → `logs/check_netlist.log`]:**

| Item asked for | Result |
|---|---|
| 1. Output-register D pins see only their intrinsic load | s0..s3, c4: **50λ each**, made only of the TSPC D pins (MP1A 40 + MN1 10). Wiring = 0 (pre-layout). |
| 2. Registered Sum Q drives the handout load | Q0..Q3: **one 20λ/10λ inverter each (30λ)**, nothing else |
| 3. Cout load documented | Cout Q: **one 20λ/10λ FO1 inverter (30λ)**. This is a measurement load, not a handout requirement [Assump]. |
| 4. Transistor count (derived, pre-layout) | **cla4_reg = 300** (core 146 + registers 154), counted from the flattened netlist. The 5 external load inverters (10 transistors) are **excluded**. |
| Other loads (all as derived in proposal §4.5) | A/B register Q 100λ; Cin register Q 190λ; C̄in 120λ; p̄1..p̄4 210/260/270/220λ; ḡ1 140λ; ḡ4 80λ; G1:0 160λ; CLK 1400λ |
| Gate-level logic of the netlist (cell Boolean functions on the actual connections) | 512 / 512 match A + B + Cin |

## 2. Library integrity (item 5) [Sim]

**Textual check (`check_lib.py` → `logs/check_lib.log`):**
- Each `.subckt` in `lib/cells_4f.sp` was compared, device line by device line, with its read-only source testbench, after replacing the cell's own size parameter with the literal value that the source's `.param` line gives.
- **0 differences in all 10 cells:** nfet, pfet, inv, nand2, nor2, aoi21, oai21, xnor2c, xor2c, tspc11.

**FO1 regression (`make_regress.py`, `regress/*_lib.sp`, `compare_regress.py` → `logs/compare_regress.log`):**
- The original Step 4A–4E testbenches were run again, unchanged, except that their local `.subckt` blocks were replaced by `.include ../lib/cells_4f.sp`.
- **Every `.meas` value is identical to the original log at the printed precision (7 significant digits):**

| Testbench | Values compared | Max difference |
|---|---|---|
| inverter (4A) | 10 | 0 |
| nand2 | 28 | 0 |
| nor2 | 28 | 0 |
| aoi21 | 56 | 0 |
| oai21 | 56 | 0 |
| xnor2 | 48 | 0 |
| xor2 | 48 | 0 |
| tspc_tcq (4E) | 26 | 0 |

- For example, TSPC tCQ = 56.92925 / 105.9534 ps, and NAND2 tpd(B↓) = 64.41783 ps.
- This also proves the two intended differences harmless:
  - the 4A inverter written as plain MOSFETs, against the library's wrapper form;
  - the Step 4E `tspc11` wrappers without `ldiff`, against the library wrappers with `ldiff = 0`.

## 3. Functional verification [Sim]

| Test | Vectors / checks | Result |
|---|---|---|
| Bare core, ideal inputs (`cla4_core_tb.sp`) | 512 vectors × 5 outputs = 2560 | **0 failures** |
| **Full `cla4_reg`, 250 MHz** (`cla4_func_c0..c3_tb.sp`, 4 chunks) | all 512 inputs (+3 overlap vectors) × 5 outputs × 2 check points = **5150** | **0 failures** |
| Verilog cross-check: existing `02_verilog/rtl/cla4_reg.v` with the same 512 vectors, order and timing (`verilog/tb_cla4_reg_spicevec.v`, iverilog) | 512 | **0 mismatches** |
| Hold race test (§6) | 330 | 0 failures |
| Each delay / power testbench at 250 MHz | 120–240 each | 0 failures |

**Order and reference:**
- The vector order is a seeded random permutation (seed 2025102032, `vectors_512.json`).
- The expected values come from integer arithmetic A + B + Cin in `gen4f.py`.

**Two check points per vector:**
1. The **core output** (output-register D) over [(k+1.2)T, (k+1.45)T].
2. The **registered output** over [(k+2.2)T, (k+2.45)T].
Either must be > 1.62 V for an expected 1, or < 0.18 V for an expected 0.

**Mutation tests:**
- One deliberately wrong expectation in the core testbench was detected (1 failure).
- One wrong entry in the Verilog vector file was detected (1 mismatch).

**Chunking:** the 512 vectors run as 4 chunks of 128 vectors, each with a 1-vector overlap, so all 511 transitions are covered. Two single long runs had aborted at about 1.91 µs with "timestep too small" (see §10, notes N1–N2). Those aborts were simulator errors, not logic failures: every check before the abort point had passed.

## 4. In-circuit clock-to-Q [Sim]

All values are measured inside `cla4_reg`, with the real loads, from the CLK 50 % crossing to the Q 50 % crossing. The tables are in `logs/cla4_tpd_table.txt`, `logs/cla4_hold_table.txt` and `logs/cla4_tpdscreen_table.txt`.

| Register | Load | tCQ, Q↑ | tCQ, Q↓ | Step 4E reference [Prev-Sim] |
|---|---|---|---|---|
| A, B (input) | 100λ | 82.8–87.4 ps | 122.5–135.0 ps | FO1 56.93 / 105.95 ps; 140λ 95.30 / 145.87 ps |
| Cin (input) | 190λ | 114.7–122.9 ps | 159.9–163.1 ps | no characterised case |
| Sum (output) | handout INV, 30λ | 57.06–57.07 ps | 106.04–106.09 ps | FO1 56.93 / 105.95 ps |
| Cout (output) | FO1 INV, 30λ | 57.21–57.22 ps | 105.56–105.57 ps | FO1 56.93 / 105.95 ps |

- The spread comes from the data pattern on the neighbouring nodes.
- [Derived] in-circuit **t_ccq = 82.8 ps** and **t_pcq = 163.06 ps**.
- The output registers reproduce Step 4E within 0.3 ps, as expected for the same FO1-size load.

## 5. Combinational propagation delay [Sim]

**Definitions:**
- **tpd:** from the 50 % crossing of the launching input-register Q to the **last** 50 % crossing of the core output (the output-register D) before the next edge. For a multi-input transition, the launch is the **latest** of the switching Qs.
- **CLK → D:** from the launch CLK 50 % crossing to that same output crossing.
- All values are at T = 4 ns with a 1 ps time step.

**Handout vector V1 (I.9): A = 1111, B = 0000, Cin toggling (`cla4_tpd_tb.sp`)**

| Output | Cin 0→1: tpd | CLK → D | Cin 1→0: tpd | CLK → D |
|---|---|---|---|---|
| s0 | 51.11 (HL) | 173.99 | 86.13 (LH) | 245.99 |
| s1 | 273.92 (HL) | 396.80 | 279.43 (LH) | 439.29 |
| s2 | 190.42 (HL) | 313.30 | 229.59 (LH) | 389.45 |
| **s3** | **422.56 (HL)** | 545.44 | 413.32 (LH) | **573.18** |
| c4 | 178.25 (LH) | 301.13 | 162.98 (HL) | 322.84 |

All values in ps. C0 = Cin register Q: tCQ 122.88 ps (Q↑) and 159.86 ps (Q↓).

**→ tpd,max for the handout vector = 422.56 ps [Sim]** (C0↑ → s3↓).

**Other single-input vectors (V2–V5, both directions).** The slowest of each:

| Vector | Slowest output | tpd (ps) |
|---|---|---|
| V2 (b0 generate) | s3 LH | 392.92 |
| V3 (a2 propagate) | c4 HL | 387.11 |
| V4 (a3, MSB propagate) | c4 HL | 346.11 |
| **V5 (a0 propagate, reverse: A 1111 → 1110, B = 0000, Cin = 1)** | **s2 LH** | **473.46** |

**Screening and the overall worst:**
- The 511 random transitions of the 512-vector run were screened ([Screen], `screen_func.py` → `logs/screen_func.txt`).
- The 8 slowest were re-measured at 1 ps (`cla4_tpdscreen_tb.sp`).

**→ Overall worst tpd,max = 490.02 ps [Sim].**
- Transition: A/B/Cin 1110/1111/0 → 0111/1001/0, launched by b2 (the latest Q, 132.17 ps after CLK).
- Output: s3 falling.
- **Worst CLK → D = 622.19 ps** (the same transition).
- The handout vector is therefore **not** the worst case. The worst is 67.5 ps (16 %) slower [Derived].
- The heavy p̄ nodes (210–270λ) and the XOR/XNOR internal gates dominate, as the proposal anticipated (R4).

**Static hazards [Sim]:**
- Outputs whose logical value does not change can glitch rail to rail during multi-input transitions. The largest seen was 0 → 1.87 V on c4 and 0 → 1.89 V on s3.
- The latest such glitch to settle (screened, `screen_glitch.py`, then re-measured at 1 ps in `cla4_glitch_tb.sp`) is on s2 for 0x0F3 → 0x116 (A/B/Cin 0011/1111/0 → 0110/0001/1). Its last 0.9 V crossing is **628.14 ps after CLK**, later than any real output transition.
- The period sweep (§7) shows this glitch is what limits the clock.

## 6. Hold check and contamination delay [Sim] (`cla4_hold_tb.sp`)

**Stimulus:** Cin toggles every cycle with A = B = 0 and with A = 0001; then the V1 vector toggles; then a0 toggles. All 330 registered and core checks pass (race test).

**Shortest path:** **Cin register Q → s0** (one XNOR2 gate), as the proposal corrected.

| Quantity | Value |
|---|---|
| Q → first 50 % crossing, shortest (Cin → s0) | **50.65 ps** (t_cd) [Sim] |
| CLK → first 50 % crossing of any core output | **171.35 ps** [Sim] |
| CLK → first 10 % deviation of any core output | **142.55 ps** [Sim] |
| t_hold (Step 4E, E5) | 22 ps [Res] |
| W&H eq. 10.7: t_cd ≥ t_hold − t_ccq | 50.65 ≥ 22 − 82.8 = −60.8 ps → **PASS** [Derived] |
| Hold margin = CLK → first change − t_hold | 149.4 ps (50 % definition); **120.6 ps** (10 % definition) [Derived] |

**Is a physical contamination measurement still needed?**
- With the ideal zero-skew clock, hold cannot fail.
- The margin above is the **clock skew the design can tolerate** (capture clock later than the launch clock). That figure needs re-checking after layout, when real clock wiring exists.

## 7. Clock limits: three separately reported results

| # | Expression | Inputs | Period | Frequency |
|---|---|---|---|---|
| 1a | **Handout I.10**, using the handout vector | 422.56 + 46 + 22 | 490.6 ps [Derived] | **2.038 GHz** |
| 1b | **Handout I.10**, using the overall worst tpd,max | 490.02 + 46 + 22 | 558.0 ps [Derived] | **1.792 GHz** |
| 2a | **Conventional (W&H eq. 10.1)**, path-based | worst CLK→D 622.19 + t_setup 46 | 668.2 ps [Derived] | 1.497 GHz |
| 2b | Conventional, including the glitch settling | 628.14 + 46 | 674.1 ps [Derived] | 1.483 GHz |
| 2c | Conventional, sum of separate worst cases | t_pcq 163.06 + tpd 490.02 + 46 | 699.1 ps [Derived] | 1.430 GHz |
| 3a | **Operational sweep, targeted worst set** (41 cycles; V1–V5 and S1–S8 in both directions) | `cla4_sweep_coarse/fine_tb.sp`, 1 ps step | **pass 650 / fail 649 ps** [Res] | — |
| 3b | **Operational, all 512 vectors** | `cla4_confirm_T*_c*_tb.sp`, 1 ps step, registered outputs | **pass 660 ps (0 / 2560 failures) / fail 655 ps (1 failure)** [Res, 5 ps] | **f_op = 1.515 GHz** |

**512-vector confirmation runs (registered-output checks) [Sim]:**

| T (ps) | Registered failures | Result |
|---|---|---|
| 558.0 (= handout f_max 1b) | **75** (2 ps step) | **FAIL** |
| 655 | **1** (s2 captured 1 instead of 0: the 0x0F3 → 0x116 glitch of §5) | **FAIL** |
| 660 | 0 / 2560 | **PASS** |
| 670 | 0 / 2560 | PASS |
| 680 | 0 / 2560 | PASS |

The core-output (D-node) check is intentionally ignored at these short periods: its window lies inside the last part of the cycle, where the D node is legitimately still settling.

**Interpretation:**
- **The handout expression (1b) predicts 1.792 GHz, but the circuit does not operate correctly there** (75 wrong registered bits).
  - The expression omits clock-to-Q (t_pcq = 163 ps in circuit).
  - It adds t_hold, which is a race constraint and does not limit the period (W&H eq. 10.7).
  - So it is optimistic by 102 ps here [Derived: 660 − 558].
- **The conventional expression (2b, 674 ps) is consistent with, and slightly pessimistic against, the real limit.** The circuit works at 660 ps, because the E5 setup time (46 ps) includes a 10 % tCQ push-out allowance.
  - The 655 ps failure leaves the glitch's falling edge 655 − 628.1 = 26.9 ps before the capture edge [Derived].
  - That matches the Step 4E **functional** setup0 boundary (pass 27 ps / fail 26 ps) [Res].
  - The 660 ps pass leaves 31.9 ps.
- **F8 (re-characterising setup/hold) was not triggered.** The sweep shows the Step 4E values are adequate: the E5 value is conservative, and the functional boundary predicts the real failure point. No new TSPC sweep was run.
- **The targeted worst-transition set (3a) under-estimated the limit by about 10 ps.** It did not contain the static-hazard transition, which only the full 512-vector confirmation found. That is why both results are reported.
- **Reported for Part I.6 ("maximum clock speed for which your design operates correctly"): f_op = 1.515 GHz (T = 660 ps), pre-layout** [Res, 5 ps resolution between 655 and 660 ps].

## 8. Power [Sim] (`cla4_power_*_tb.sp`)

**Window:** 10 clock periods, from rising edge 2 to rising edge 12, after 2 start-up cycles. P = VDD · ∫I dt / T_window (`meas INTEG`).

**Activity cases:**
- **P1** = the handout vector, A = 1111, B = 0000, with Cin toggling every cycle.
- **P2** = 10 seeded random vectors (0x1FE, 0x115, 0x11B, 0x0D5, 0x0F4, 0x04D, 0x029, 0x0F0, 0x028, 0x0AD), repeated.

| Case, frequency | Input regs | Core | Output regs | **DUT total** | Loads (VDDL) | Ideal clock source, −avg(v·i) | Data sources | Registered checks |
|---|---|---|---|---|---|---|---|---|
| P1, 250 MHz | 123.6 | 124.0 | 100.0 | **347.5** | 4.87 | 26.5 | 1.06 | 0 / 50 failures |
| P2, 250 MHz | 170.3 | 149.8 | 65.8 | **385.8** | 2.34 | 24.0 | 4.39 | 0 / 50 |
| **P1, f_op 1.515 GHz** | 738.3 | 748.7 | 645.5 | **2132.5** | 29.5 | 150.0 | 6.21 | 0 / 50 |
| **P2, f_op 1.515 GHz** | 1021.5 | 901.5 | 421.4 | **2344.3** | 14.2 | 143.5 | 25.8 | 0 / 50 |
| P1, handout f_max 1.792 GHz | 871.4 | 887.9 | 747.4 | 2506.7 | 38.8 | 175.6 | 7.30 | **12 failures: not a valid operating point** |
| P2, handout f_max 1.792 GHz | 1206.1 | 1066.8 | 506.1 | 2778.9 | 16.8 | 165.2 | 30.4 | 0 failures for this pattern |

All powers in µW.

**Not included:**
- There is **no clock buffer or clock tree.** The ideal source's net power (the "clock source" column) is not the C_clk·VDD²·f that a real driver would dissipate.
- Loads, data sources and the clock are excluded from "DUT".

**[Derived] energy and products (P1, at f_op 1.515 GHz, the verified frequency):**
- Energy per cycle = 2132.5 µW × 660 ps = **1.407 pJ**. At 250 MHz it is 347.5 µW × 4 ns = 1.390 pJ, so the energy per operation is almost independent of frequency, as expected for dynamic power.
- **PDP** = P_avg × tpd,max = 2132.5 µW × 490.02 ps = **1.045 pJ**. With the handout-vector tpd (422.56 ps) it is 0.901 pJ.
- **EDP** = P_avg × tpd,max² = **5.12 × 10⁻²² J·s** (3.81 × 10⁻²² with 422.56 ps).
- At the handout f_max, PDP = 2506.7 µW × 490.02 ps = 1.228 pJ, **but the circuit fails at that frequency**, so I recommend reporting the f_op values.

## 9. Plots (`plots/`, all titled "Bhargav 2025102032"; NGSPICE `curplottitle` set after `run`)

| File | Content |
|---|---|
| `cla4_func_excerpt.png` | first 16 of the 512 vectors: CLK, register Qs, core outputs, registered Sum0/Sum3/Cout, the expected A+B+Cin annotated, and the four supply currents |
| `cla4_V1_handout.png` | the handout vector: C0, C̄in, c1, c̄2, c̄3, s0..s3, c4, with the 50 % line |
| `cla4_worst_transition.png` | the slowest transition found (490.0 ps) |
| `cla4_period_sweep.png` | failures against period: the targeted-set sweep, the 512-vector confirmations, and the derived handout and conventional periods |

## 10. Limitations, notes and deviations (stated openly)

- **N1, data edge timing:**
  - The proposal said data change "at the falling clock edge". Centring the PWL edges exactly there made PWL and PULSE breakpoints coincide to within about 10⁻²² s, and the first 512-vector run aborted ("timestep too small" at 1.924 µs, `logs/cla4_func_tb_aborted.log`).
  - All final runs centre data edges **100 ps after** the falling edge. The setup margin for the input registers is then T/2 − 100 ps (230 ps at 660 ps), far above 46 ps.
- **N2, chunking:** the second unsplit run (with the offset) still aborted, at 1.912 µs (`logs/cla4_func_tb_aborted2.log`). This is a time-resolution limit of a 2 µs run. So the 512 vectors run in 4 chunks with overlap (§3). The aborted logs are kept as evidence.
- **N3, early 650 ps confirmation:** a first 650 ps confirmation (2 ps step, old chunking) showed 3 registered failures. It was superseded by the 1 ps runs at 655/660/670/680, which also exclude any power-up-dependent check. Those 650 ps files were deleted before delivery. The 558 ps run is kept: it used a 2 ps step and the old chunking, but its 75 failures are far beyond any step or start-up effect.
- **Pre-layout:** no wiring, no junction capacitance. Step 4D's diffusion estimate added 18–41 % to gate delays [Prev-Sim]. Post-layout values will be slower.
- **Ideal clock:** zero skew and jitter, no driver for the 1400λ clock load.
- **Corner:** typical corner, 27 °C, 1.8 V only.
- **Resolution:**
  - The worst tpd is the worst of the 10 targeted transitions plus the 8 slowest of 511 screened random transitions, not an exhaustive search over all 512 × 511 transitions.
  - The full-512 period limit has 5 ps resolution (655 fail / 660 pass).
  - The targeted-set sweep has 1 ps resolution.
- **Cout load** is an FO1 assumption (§1).
- **Size:** the large waveform files (`*.raw`, `*_waves.txt`, about 520 MB in all) are regenerated by the commands below. They were not copied to the PC; the plots and every number come from the logs.

---

## 11. Exact commands (from `04_spice/cla4`; WSL: `/mnt/c/Sem 3/vlsi_pro/04_spice/cla4`)

```bash
python3 build_lib.py                    # lib/cells_4f.sp from the read-only 4A-4E testbenches
python3 check_lib.py   > logs/check_lib.log
python3 make_regress.py
cd regress && for n in inverter nand2 nor2 aoi21 oai21 xnor2 xor2 tspc_tcq; do
  ngspice -b ${n}_lib.sp -o logs/${n}_lib.log; mv b3v32check.log logs/${n}_lib_b3v32check.log; done; cd ..
python3 compare_regress.py > logs/compare_regress.log
python3 gen4f.py lib                    # lib/cla4_core.sp, lib/cla4_reg.sp
python3 gen4f.py core && ngspice -b cla4_core_tb.sp -o logs/cla4_core_tb.log
for c in 0 1 2 3; do python3 gen4f.py func 4e-9 5e-12 func $c; ngspice -b cla4_func_c${c}_tb.sp -o logs/cla4_func_c${c}_tb.log; done
python3 check_netlist.py cla4_func_c0_tb.sp > logs/check_netlist.log
python3 verilog/make_vectors.py
iverilog -g2005 -o verilog/xcheck.out ../../02_verilog/rtl/{dff_bank,pg_block4,prefix_ks4,sum_block4,cla4_core,cla4_reg}.v verilog/tb_cla4_reg_spicevec.v
vvp verilog/xcheck.out > logs/verilog_xcheck.log
python3 gen4f.py tpd  && ngspice -b cla4_tpd_tb.sp  -o logs/cla4_tpd_tb.log
python3 analyze_trans.py logs/cla4_tpd_tb.log tpd_sequence.json > logs/cla4_tpd_table.txt
python3 gen4f.py hold && ngspice -b cla4_hold_tb.sp -o logs/cla4_hold_tb.log
python3 analyze_trans.py logs/cla4_hold_tb.log hold_sequence.json > logs/cla4_hold_table.txt
python3 screen_func.py 4e-9 > logs/screen_func.txt          # [Screen], writes screen_top.json
python3 screen_glitch.py 4e-9 > logs/screen_glitch.txt
# screen_selected.json = the 8 slowest distinct transitions of screen_top.json (S1..S8)
python3 gen4f.py tpdscreen && ngspice -b cla4_tpdscreen_tb.sp -o logs/cla4_tpdscreen_tb.log
python3 analyze_trans.py logs/cla4_tpdscreen_tb.log tpdscreen_sequence.json > logs/cla4_tpdscreen_table.txt
python3 gen4f.py glitch && ngspice -b cla4_glitch_tb.sp -o logs/cla4_glitch_tb.log
python3 gen4f.py sweep sweep_coarse 900,890,...,550 && ngspice -b cla4_sweep_coarse_tb.sp -o logs/cla4_sweep_coarse_tb.log
python3 gen4f.py sweep sweep_fine 649,648,...,641   && ngspice -b cla4_sweep_fine_tb.sp   -o logs/cla4_sweep_fine_tb.log
for P in 655 660 670 680; do for c in 0 1 2 3; do python3 gen4f.py func ${P}.0e-12 1e-12 confirm_T${P} $c conf
  ngspice -b cla4_confirm_T${P}_c${c}_tb.sp -o logs/cla4_confirm_T${P}_c${c}_tb.log; done; done
for c in 0 1 2 3; do python3 gen4f.py func 558.0e-12 2e-12 confirm_handout $c
  ngspice -b cla4_confirm_handout_c${c}_tb.sp -o logs/cla4_confirm_handout_c${c}_tb.log; done
for p in P1 P2; do for f in "250M 4e-9" "fhandout 558.0e-12" "fop 660.0e-12"; do set -- $f
  python3 gen4f.py power power_${p}_$1 $2 $p; ngspice -b cla4_power_${p}_$1_tb.sp -o logs/cla4_power_${p}_$1_tb.log; done; done
python3 summarize.py > logs/summary.txt       # results_summary.json, clock_limits.json
python3 plot_cla4.py
```

(The `...` in the two sweep lines stands for the full comma-separated list in 10 ps or 1 ps steps; the exact lists are in `sweep_coarse_sequence.json` and `sweep_fine_sequence.json`.)

## 12. Files

The new files in `04_spice/cla4/` are listed in `step4f_file_inventory.txt`, which also records the verification that every pre-existing file is unchanged.

**References:**
- [B1] N. Weste and D. Harris, *CMOS VLSI Design*, 4th ed.: eq. 10.1, eq. 10.7, §10.4.2.
- [P18] J. Yuan and C. Svensson, IEEE JSSC 24(1), 1989.
- The project handout, Part I, items 6, 9, 10 and 11.
