# Step 4: NGSPICE model audit, inverter and FO4 delay

Bhargav Sai N, 2025102032

**Labels used in this document:**

- **[Spec]** comes from the handout.
- **[Model]** is read from TSMC_180nm.txt.
- **[Sim]** is an NGSPICE result that actually ran; the source is the log named next to it.
- **[Derived]** is arithmetic on [Sim] numbers.
- **[Est]** is an assumption or estimate.

Measurement files are in `04_spice/inverter/`:

- logs: `logs/inverter_tb.log`, `logs/fo4_tb.log`
- summary: `measurement_summary.txt`

## 1. Technology model audit

**The file.** `C:\Sem 3\vlsi_pro\TSMC_180nm.txt` is 76 lines and 5,115 bytes of ASCII text with CRLF line endings. Its md5 is `b67f9cb324395399500c2eaee7bc7d2e`. I read the whole file. It is used in place and was not copied, renamed or edited.

| Item | What the file says |
|---|---|
| Header comments | `DATE: Jul 12/06`, `LOT: T64H  WAF: 0005`, `Temperature_parameters=Default` |
| NMOS model | `.MODEL CMOSN NMOS ( LEVEL = 8  VERSION = 3.2 ...)` |
| PMOS model | `.MODEL CMOSP PMOS ( LEVEL = 8  VERSION = 3.2 ...)` |
| Model type | LEVEL 8 = BSIM3 in NGSPICE, VERSION 3.2. The NGSPICE log confirms it with "Checking parameters for BSIM 3.2 model cmosn / cmosp". |
| Nominal temperature | TNOM = 27 °C (both) |
| Oxide | TOX = 4.1 nm (both) |
| Threshold | VTH0 = 0.3823 V (N), −0.3939 V (P) |
| Mobility | U0 = 280.6 (N), 115.7 (P) cm²/V·s |
| Length/width offsets | LINT = 15.7 nm (N), 30.3 nm (P); WINT = 0.79 nm (N), 0 (P); XL = 0; XW = −10 nm |
| Capacitance model | CAPMOD = 2, XPART = 0.5. CGDO = CGSO = 7.08e-10 F/m (N) and 6.32e-10 F/m (P). Junction CJ, CJSW and CJSWG are given. |
| Other | MOBMOD = 1, RSH = 6.7 / 7.8 Ω/sq, RDSW = 105.6 / 168.6 Ω·µm |

**Include syntax.** The file has plain `.MODEL` cards and no `.LIB` sections, so it is included with `.include`, not `.lib`. Each netlist in `04_spice/inverter/` uses:

```
.include ../../TSMC_180nm.txt
```

The relative path also avoids the space in "C:\Sem 3". Netlists have to be run from inside `04_spice/inverter/` for this path to resolve.

**What the file does not state:**

- **Supply voltage.** Not in the file. VDD = 1.8 V comes from the handout [Spec].
- **Process corner.** No TT/FF/SS label. Only the lot and wafer number are given, so I can't say which corner this card represents.
- **Temperature.** Only "Default" and TNOM = 27 °C. NGSPICE simulated at TEMP = 27 °C, as the log shows ("Doing analysis at TEMP = 27.000000 and TNOM = 27.000000").
- **Binning.** There is no LMIN/LMAX/WMIN/WMAX binning, so a single card covers all sizes.
- **Not given at all:** gate-leakage, noise and diode-current parameters. NGSPICE's BSIM3 defaults apply.
- **Source/drain geometry.** AS/AD/PS/PD are instance parameters, not model parameters, and the file cannot supply them. They come from the layout, so pre-layout runs need an assumption (Section 10).

**Compatibility.** NGSPICE-42 parses both cards with **no errors**, CRLF line endings included. The only model warning is "Pd = 0 is less than W" / "Ps = 0 is less than W", explained in Section 10. The model fully supports this simulation, so nothing was substituted.

**Version used:**

- **This run.** `ngspice-42` (Ubuntu package `42+ds-3build1`, KLU solver).
- **Why not your PC.** Your PC's Linux shell that I can reach has no NGSPICE and no network access to install it. For the run, the model file was transferred read-only into my temporary workspace at the same relative path (identical md5), and every netlist `.include`s it exactly as it will on your machine.
- **To check in WSL.** Please run `ngspice --version` there. If it isn't version 42, rerun both netlists so the numbers in the report come from your installation.

## 2. Models used

| Device | Model name | Source |
|---|---|---|
| NMOS | `CMOSN` | TSMC_180nm.txt [Model] |
| PMOS | `CMOSP` | TSMC_180nm.txt [Model] |

No other model names appear in any netlist.

## 3. Supply and transistor dimensions

| Quantity | Handout [Spec] | In µm (λ = 0.09 µm) | Netlist value |
|---|---|---|---|
| VDD | 1.8 V | | `supply=1.8` |
| λ | 0.09 µm | 0.09 | `lambda=0.09u` |
| L (Ln = Lp) | 2λ | 0.18 | `lch={2*lambda}` = 0.18u |
| Wn | 10λ | 0.90 | `wn={10*lambda}` = 0.9u |
| Wp | 20λ | 1.80 | `wp={20*lambda}` = 1.8u |

The handout gives 20λ/10λ, L = 2λ as the inverter that each sum output must drive. The same size is used here as the baseline (unit) inverter, as asked in the Step 4 instructions.

These are drawn sizes. The model shortens the channel internally by 2·LINT, which gives about 0.149 µm for NMOS and 0.119 µm for PMOS [Derived from Model, ignoring the bias-dependent terms].

## 4. Inverter schematic and operation

```
            vdd
             |
         |---+  MP  CMOSP  W=1.80u L=0.18u  (bulk = vdd)
  in ---o|
         |---+--------- out
         |---+  MN  CMOSN  W=0.90u L=0.18u  (bulk = 0)
  in ----|
             |
            gnd
```

- **Input high:** MN conducts and MP is off, so the output is pulled to 0 V.
- **Input low:** MP conducts and MN is off, so the output is pulled to VDD.
- **No static path:** only one network conducts in steady state, so there is no DC current from VDD to ground. The levels are therefore full-rail (Section 6).
- **Sizing:** the P/N width ratio of 2 partly compensates for the lower hole mobility. U0 is 280.6 for N versus 115.7 for P, a ratio of 2.4. The PMOS is still weaker, so the rising output is slower than the falling one. That is visible in both testbenches.

## 5. NGSPICE commands

Run from `04_spice/inverter/`:

```
ngspice -b inverter_tb.sp -o logs/inverter_tb.log
ngspice -b fo4_tb.sp      -o logs/fo4_tb.log
python3 plot_waves.py            # makes plots/*.png from the wrdata files
```

**Measurement commands** (inside each `.control` block, copied from the netlists):

```
* inverter_tb.sp   (3rd input period: in rises at 9 ns, falls at 11 ns)
meas tran vol AVG v(out) FROM=10n TO=10.9n
meas tran voh AVG v(out) FROM=12n TO=12.9n
meas tran trise TRIG v(out) VAL=0.18 RISE=3 TARG v(out) VAL=1.62 RISE=3
meas tran tfall TRIG v(out) VAL=1.62 FALL=3 TARG v(out) VAL=0.18 FALL=3
meas tran tphl  TRIG v(in) VAL=0.9 RISE=3 TARG v(out) VAL=0.9 FALL=3
meas tran tplh  TRIG v(in) VAL=0.9 FALL=3 TARG v(out) VAL=0.9 RISE=3
let tpd = (tphl+tplh)/2
meas tran idd_avg AVG i(vdd) FROM=5n TO=21n
let pavg = -idd_avg*1.8

* fo4_tb.sp
meas tran tpdf TRIG v(a2) VAL=0.9 RISE=3 TARG v(y) VAL=0.9 FALL=3
meas tran tpdr TRIG v(a2) VAL=0.9 FALL=3 TARG v(y) VAL=0.9 RISE=3
let fo4 = (tpdf+tpdr)/2
```

**Definitions:**

- Rise and fall times are 10 %–90 % (0.18 V and 1.62 V).
- Propagation delays are 50 %–50 % (0.9 V).

**Plot titles.** Each netlist sets `curplottitle` to `Bhargav-2025102032-Step4-...` and has a `plot` command, so you can screenshot the NGSPICE window in WSL. In batch mode, NGSPICE ignores `plot`. The PNGs in `plots/` are made by `plot_waves.py` from the same simulation data. The script also re-measures the delays from that data with its own interpolation, and they agree with the `.meas` results to 0.01 ps.

**NGSPICE-42 quirk.** Setting `curplottitle` *before* `run` made NGSPICE-42 crash in batch mode ("free(): invalid pointer"), so the netlists set it right after `run`.

## 6. Inverter results: `inverter_tb.sp`

**Test setup:**

- **Load:** the DUT drives one identical inverter (FO1).
- **Separate supply for the load:** the load inverter runs from its own supply `VDDL`, so `i(VDD)` contains only the DUT.
- **Input:** `PULSE(0 1.8 1n 50p 50p 1.95n 4n)`. That is 50 ps 0–100 % edges (40.0 ps 10–90 %, measured), a 4 ns period (250 MHz) and about 50 % duty.
- **Analysis:** `.tran 1p 21n`.
- **Window:** every measurement uses the 3rd period, after the start-up period.

| Quantity | Result [Sim] |
|---|---|
| VOL | 1.14 × 10⁻⁸ V (≈ 0 V) |
| VOH | 1.800 V |
| Rise time, 10–90 % | 45.75 ps |
| Fall time, 90–10 % | 37.20 ps |
| tpLH (output rising) | 31.31 ps |
| tpHL (output falling) | 27.36 ps |
| tpd = (tpLH + tpHL)/2 | 29.34 ps |

**Caveat: the input edge is ideal.** The 50 ps source edge is faster than a real gate output, and the load is only FO1. These delays are therefore optimistic and describe this test condition only. The FO4 numbers below are the representative gate delay.

**Overshoot.** The output briefly overshoots to about 1.92 V and undershoots to about −0.08 V when the input switches (see `plots/inverter_tb_transient.png`). This is gate-drain (Miller) coupling of the fast input edge.

## 7. FO4 testbench: `fo4_tb.sp`

**Definition.** FO4 delay is the delay of a reference inverter that drives a load equal to the input capacitance of four identical inverters, with a realistic input edge [B1, Sec. 8.2.4, Fig. 8.9–8.10, pp. 295–296]. Every inverter in the netlist is the same unit inverter (Section 3).

```
VIN -> S1 --a1--> S2 --a2--> DUT --y--> L1 L2 L3 L4 --z1..z4--> M1..M16
        \-> 3 dummies \-> 3 dummies
```

**The circuit, stage by stage:**

- **Reference inverter:** the DUT, with input `a2` and output `y`.
- **The four-inverter load:** the gates of four separate unit inverters L1–L4 all connect to `y`. Each Li has its own output z1–z4.
- **Load on the load:** each of z1–z4 drives four more unit inverters (M1–M16). This lets L1–L4 switch at a realistic rate, so the Miller-multiplied gate-drain capacitance they present to `y` is realistic too. W&H uses the X5 stage for the same purpose.
- **Input shaping:** the DUT input is driven through two shaping stages, S1 and S2. Each one drives the next stage plus three dummy inverters, so each is itself at FO4. The DUT therefore sees an FO4-like input edge:
  - 151 ps rise and 133 ps fall (10–90 %) at `a2` [Sim]
  - instead of the 40 ps edge of the ideal source.
- **Why this is not just a chain.** This is not "four cascaded inverters". The DUT's capacitive load really is four inverter inputs in parallel.
- **Relation to W&H's deck.** W&H's deck scales the stages by M = 4ⁿ. Using separate identical unit inverters gives the same fanout, and W&H itself prefers parallel copies to wider transistors.

**What is measured** (3rd input period):

- **tpdf:** from `a2` rising through 0.9 V to `y` falling through 0.9 V.
- **tpdr:** from `a2` falling through 0.9 V to `y` rising through 0.9 V.
- **FO4 convention used:** FO4 = (tpdf + tpdr)/2, the same as tpd in W&H Fig. 8.10. The rising and falling delays are also reported separately.

## 8. FO4 results

| Quantity | Run 1: no diffusion cap (primary) [Sim] | Run 2: diffusion estimate [Sim, Est geometry] |
|---|---|---|
| tpdf (y falling) | 90.43 ps | 97.49 ps |
| tpdr (y rising) | 100.26 ps | 106.45 ps |
| **FO4 = average** | **95.34 ps** | **101.97 ps** |
| y rise / fall time (10–90 %) | 152.8 / 120.8 ps | not measured |
| y levels | VOL ≈ 0 V, VOH = 1.800 V | not measured |

**Diffusion estimate in Run 2.** It uses the W&H Fig. 8.10 convention: AS = AD = W·5λ and PS = PD = 2W + 10λ [B1, Sec. 8.2.3–8.2.4, Fig. 8.10]. The geometry is an estimate; the simulation itself is real. The diffusion capacitance adds about 7 % to FO4. The real value will come from the MAGIC extraction.

**How this compares to W&H.** W&H Table 8.5 [B1, p. 312] lists 75.6 ps FO4 for a TSMC 180 nm process. That number comes from a different TSMC model, at 70 °C TTTT, and with different widths. It is only a sanity check: our 95–102 ps is the same order of magnitude, but the two numbers are not directly comparable.

## 9. Average power (`inverter_tb.sp`)

**Measurement interval:** 5 ns to 21 ns. That is 4 whole input periods at 250 MHz, after the first period, so start-up is excluded.

| Quantity | Value |
|---|---|
| Average i(VDD) | −4.711 µA [Sim] |
| Pavg = −i(VDD) × 1.8 V | **8.48 µW** [Sim] |
| Energy per cycle = Pavg / f | 33.9 fJ [Derived] |
| Equivalent switched capacitance = Pavg / (VDD² f) | 10.5 fF [Derived] |

**What is included:**

- **Counted:** the DUT's switching power (charging its output node: the load inverter's gate plus the DUT's own overlap capacitance), its short-circuit current during the edges, and its leakage.
- **Not counted:** the load inverter, which has its own supply, and the input source.

The supply-current trace is in `plots/inverter_tb_supply_current.png`.

**Frequency and slope dependence.** Power scales with frequency, and the short-circuit part depends on the input slope. So this is the power at 250 MHz with 50 ps input edges, not a general number.

## 10. Warnings, assumptions, unresolved items

1. **Warning "Pd = 0 is less than W" / "Ps = 0 is less than W".** It appears for both models in every run without diffusion capacitance; the full text is in `logs/*_b3v32check.log`. AD/AS/PD/PS are not given before layout, so they default to 0 and junction (diffusion) capacitance is omitted. This is the reason for the FO4 Run 2 sensitivity check (+7 %). The post-layout netlists from MAGIC will contain the real values.
2. **"plot is not available during batch simulation".** This is expected in batch mode. The plots are produced by `plot_waves.py` instead. Run the netlists interactively in WSL to get the NGSPICE plot window for screenshots.
3. **No errors** in any run.
4. **Temperature:** 27 °C, the NGSPICE default and equal to TNOM. The handout doesn't specify one. [Est]
5. **Process corner:** not stated in the model file (Section 1).
6. **NGSPICE version:** your WSL version is not yet confirmed (Section 1).
7. **FO4 to quote: needs your decision.** Choose whether the report quotes Run 1 (pure schematic, 95.3 ps) or Run 2 (W&H diffusion estimate, 102.0 ps) as the pre-layout FO4.
8. **Model names in MAGIC (to check later).** In the MAGIC step, check that `ext2spice` writes `CMOSN`/`CMOSP`. If it writes a different device name, map it in the post-layout netlist without changing the model file.

## 11. Files created (all new, all under `04_spice/`)

| File | Contents |
|---|---|
| `step4_inverter_fo4.md` | this document |
| `inverter/inverter_tb.sp` | inverter testbench |
| `inverter/fo4_tb.sp` | FO4 testbench (Run 1 and Run 2) |
| `inverter/plot_waves.py` | makes the PNGs and cross-checks the delays |
| `inverter/measurement_summary.txt` | all measured numbers |
| `inverter/logs/inverter_tb.log`, `inverter/logs/fo4_tb.log` | NGSPICE output with `.meas` results |
| `inverter/logs/inverter_tb_b3v32check.log`, `inverter/logs/fo4_tb_b3v32check.log` | BSIM3 parameter-check warnings |
| `inverter/inverter_tb.raw`, `inverter/fo4_tb.raw` | NGSPICE binary raw waveforms |
| `inverter/inverter_tb_waves.txt`, `inverter/fo4_tb_waves.txt` | waveform data as text (wrdata) |
| `inverter/plots/inverter_tb_transient.png` | inverter input/output, with zoomed edges |
| `inverter/plots/inverter_tb_supply_current.png` | DUT supply current |
| `inverter/plots/fo4_tb_transient.png` | FO4 chain waveforms, with zoomed DUT edges |

**Reference:** [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design: A Circuits and Systems Perspective*, 4th ed., Sec. 8.2.4 (FO4 deck, Fig. 8.9–8.10) and Table 8.5.
