# Step 5E OAI21 layout: results of run2_draw (rev 1 plan)

Bhargav Sai N, 2025102032. Run on 8 Nov 2026 in WSL Ubuntu 26.04.1 with Magic 8.3.105, netgen-lvs 1.5.133-1.2, ngspice-45.2 and Python 3.14.4.

**Labels used**

| Label | Meaning |
|---|---|
| [Meas] | Read from a Magic, Netgen or CIF output file |
| [Sim] | ngspice result |
| [Derived] | Calculated by hand or by script from other numbers |
| [Est] | Estimate |
| [Assump] | Assumption |
| [Plan check] | Result from the plan checker, not from Magic |

## 1. History: run1 failed DRC, one rectangle was changed, run2 passed

The OAI21 needed two runs. Run1 is kept unchanged as the documented failed attempt.

| Run | Plan | Magic DRC | Status |
|---|---|---|---|
| `oai21/run1_draw` | approved `oai21/plan/` (md5 f0071b1e…) | **1 error**: `Metal1 spacing < 3 (Mosis #7.2)`, box {35 28 37 34} [Meas] | Failed. Its numbers are not used. |
| `oai21/run2_draw` | `oai21/plan_rev1/` (md5 016344f4…), approved by you on 8 Nov | **0 errors** [Meas] | **This report** |

**What was wrong:**
- Run1 had a 1 λ metal1 notch at x 34–35, y 28–31. It sat between the nMOS y drain contact (#9, x 30–34, y 11–31) and the output vertical (#31, x 35–38).
- The joiner (#30) only reached y 28.
- Both sides are net y, but Magic applies metal1 spacing 3 [L13408] inside one net too. My plan checker only measured spacing between separate shapes, so it missed this.

**The fix** (`oai21/fix/oai21_drc_fix_proposal.md`, approved): change rectangle #30 from (33, 24)–(38, 28) to (33, 24)–(38, **31**). It adds 15 λ² of metal1 to y and changes nothing else.

**New check:** `check_plan_notches.py` now runs in the flow. It gives 0 on nand2, nor2, aoi21 and oai21 rev 1, and found the run1 notch at the same place Magic did [Plan check].

**The saved cells differ only there:** `diff` of run1 and run2 `oai21.mag` (timestamp line ignored) shows that only the metal1 strips at x 34–38, y 24–31 changed [Meas]. Magic split the merged metal into different maximal rectangles.

## 2. What was done in run2

The cell was drawn in batch mode, with no hand editing and no other change or fallback.
- The script painted the 32 rectangles of the rev 1 table in table order.
- It then added the 6 ports in the cells_4f.sp order: a, b, c, y, vdd, gnd.
- The poly contacts sit directly on the gates (decision O3). DRC is 0, so the poly-widening fallback was **not** needed.

The run then did the following, each step on the saved cell:
1. Magic DRC, with a self-test first
2. geometry-versus-plan comparison (rev 1)
3. the new plan notch check
4. CIF contact-cut check
5. extraction, in two forms:
   - devices only (`ext2spice lvs`)
   - devices plus every capacitor (`cthresh 0`)
6. Netgen LVS
7. independent device, port, bulk, inner-input and junction checks
8. FO1 simulations, cases a, c, d and e

**Where things are:**
- All output is in `05_magic/cells/oai21/run2_draw/`. The one-line results are in `status.log`.
- Scripts are in `05_magic/cells/gate3_scripts_rev1/` (new). It is a copy of `gate3_scripts/` (unchanged), with these changes:
  - it reads `plan_rev1`
  - it writes `run2_draw`
  - it adds the notch check
- The differences are listed in its README.

## 3. Layout

Figure: `oai21_layout_run2.png`. It is drawn from the saved `oai21.mag` and the cuts Magic generated in `oai21.cif`.

| Item | Value | Label |
|---|---|---|
| Cell size | 42 × 94 λ = 3.78 × 8.46 µm = **31.98 µm²** | [Meas] bounding box 0 0 42 94 |
| Gate order | B \| A \| C. nMOS n1–B–gnd–A–n1–C–y; pMOS vdd–B–p1–A–y–C–vdd | [Meas] .ext device positions |
| Pins | a, b, c: 5 × 6 m1 pads at y 34–40 (pitch 9, ready for an m2c via); y on the output vertical x 35–38 | [Meas] port lines |
| Contact cuts | 30 active + 3 poly = 33 | [Meas] CIF |
| `oai21.mag` md5 | 436d1e6a… | [Meas] |

## 4. Verification (run2)

| Check | Result | Evidence |
|---|---|---|
| DRC self-test (1 λ poly line) | **PASS**, 1 error flagged | `magic/oai21_drc_selftest.log` |
| DRC on oai21 | **0 errors** (box 0 0 42 94) | `magic/oai21_drc.log` |
| Magic log | 0 ERR lines. The console shows only the known benign tech messages ("Contact size value ignored", "OK types space in more than one plane") | `magic/oai21_magic.log`, `magic_console.log` |
| Saved .mag vs rev 1 plan (1 λ raster, 3 planes, labels, port indices) | **PASS**, 0 differing squares. The log line says "approved oai21 plan" because the copied script reads the plan path from `plan_table.py`, which points to `plan_rev1`. The plan md5 in `status.log` (016344f4…) confirms rev 1. | `verify/mag_vs_plan.log` |
| Plan notch check (rev 1) | **PASS**, 0 gaps [Plan check] | `verify/plan_notches.log` |
| Generated cuts vs plan | **PASS**: 30 CCA + 3 CCP, every position equal | `verify/cif_cuts.log` |
| Netgen LVS vs cells_4f.sp | **"Circuits match uniquely."** 6 devices, 8 nets; pin lists equivalent | `lvs/oai21_lvs_netgen.out` |
| Independent device/port/bulk/inner/junction checks | **PASS**, 67 checks, 0 failed | `verify/device_compare.log` |
| Model-name mapping (nfet/pfet → CMOSN/CMOSP) | only field 6 changed on 6 lines (lvs and pex) | `verify/map_*_diff.log` |

### 4.1 Port order, sizes and bulks [Meas]

- **Ports:** extracted subckt `oai21 a b c y vdd gnd`, identical to cells_4f.sp (E0-3).
- **Internal nets:** a_6_11# is mapped to n1 and a_13_43# to p1. This is the only assignment under which every device matches.

| Extracted | Type | g | d / s | bulk | W / L (µm) | Reference |
|---|---|---|---|---|---|---|
| M1003 | nfet | a | n1 / gnd | gnd | 1.80 / 0.18 | MNA |
| M1000 | nfet | b | gnd / n1 | gnd | 1.80 / 0.18 | MNB |
| M1005 | nfet | c | y / n1 | gnd | 1.80 / 0.18 | MNC |
| M1004 | pfet | a | y / p1 | vdd | 3.60 / 0.18 | MPA |
| M1001 | pfet | b | p1 / vdd | vdd | 3.60 / 0.18 | MPB |
| M1002 | pfet | c | vdd / y | vdd | 1.80 / 0.18 | MPC |

**Bulks:** every nfet bulk is `gnd` (the p-well tied by the psc to the GND rail), and every pfet bulk is `vdd` (the n-well tied by the nsc to VDD).

### 4.2 Inner-input checks [Meas]

| Device | Terminals (lvs and pex) | Required | Result |
|---|---|---|---|
| pfet gate a | p1, y | A next to Y | **PASS** |
| pfet gate b | p1, vdd | B next to VDD | **PASS** |
| nfet gate c | n1, y | C next to Y | **PASS** |

### 4.3 Junction geometry, extracted [Meas] vs plan [Derived]

ext2spice put each node's whole area and perimeter on one terminal and 0 on the others, so each node is counted exactly once in simulation. The plan extractor names the p-side internal node "n2"; it is p1.

| Node | Extracted sum A (µm²) | Plan A | Extracted sum P (µm) | Plan P | Gate edge in P (λ) |
|---|---|---|---|---|---|
| y (n) | 0.8100 | 0.8100 (100 λ²) | 4.500 | 4.500 | 20 of 50 |
| y (p) | 1.7820 | 1.7820 (220 λ²) | 8.280 | 8.280 | 60 of 92 |
| n1 (n) | 1.7820 | 1.7820 (220 λ²) | 9.180 | 9.180 | 60 of 102 |
| p1 (p) | 1.9440 | 1.9440 (240 λ²) | 8.280 | 8.280 | 80 of 92 |
| gnd (n) | 0.9720 | 0.9720 | 4.680 | 4.680 | 40 |
| vdd (p) | 2.4300 | 2.4300 | 12.600 | 12.600 | 60 |

All six nodes equal the plan exactly. They are also the same as in run1, because the fix touched only metal1.

## 5. Extracted capacitance [Meas]

These values come from Magic's extraction style `TSMC0.18um(tsmc18)from:t11b`. The model file is from run T64H. This mismatch is an **uncertainty of unknown size, not assumed negligible**. It is the reason for case e.

| Coupling | .ext (aF) | Netlist (fF, rounded to 0.01) |
|---|---|---|
| n1 – gnd | 511.737 | 0.51 |
| y – vdd | 429.966 | 0.43 |
| c – vdd | 223.147 | 0.22 |
| n1 – y | 206.190 | 0.21 |
| c – y | 186.540 | 0.19 |
| a – b | 137.397 | 0.14 |
| c – a | 132.865 | 0.13 |
| n1 – a, n1 – b | 132.189 each | 0.13 each |
| b – vdd | 120.694 | 0.12 |
| y – gnd | 114.605 | 0.11 |
| a/b/c – gnd, a – vdd | 106.947 each | 0.11 each |
| a – y | 13.746 | 0.01 |

**Totals per net (.ext):**

| Net | Total (fF) |
|---|---|
| y | **0.951** (netlist 0.95) |
| n1 | **0.982** (netlist 0.98) |
| p1 | 0.000 (diffusion only, no metal) |
| a / b / c | 0.630 / 0.497 / 0.649 |

The vdd node also has 2.46 fF to substrate. That is the n-well on an ideal supply, so it has no effect. Junction capacitance is not in these numbers: the BSIM3 model computes it from AS/AD/PS/PD.

**Run2 vs run1 [Meas]:** the only capacitor that changed is y – gnd, which went from 119.670 to 114.605 aF (−5.1 aF). So y fell from 0.956 to 0.951 fF. Filling the notch made the metal outline simpler. It did not add load, unlike the "few aF more" I expected in the fix proposal [Est].

Observations [Derived from the geometry]:
- **n1 – gnd (0.51 fF)** is the largest coupling. It is the dual of AOI21's p1 – vdd:
  - the two n1 contact columns (x 6–10 and x 22–26) are 4 λ from the gnd contact column (x 14–18)
  - the n1 strap (y 28–31) runs above them
- **y – vdd (0.43 fF):** the y pMOS contact column (x 22–26) runs beside vdd-connected metal, and the y joiner (y 56–60) crosses toward the C-side vdd column.
- **c – y (0.19 fF)** comes from the output joiner crossing gate C (decision O5). It is a Miller term on the C edges.

## 6. FO1 simulation

**Setup:** the Step 4C testbench (`04_spice/gates/oai21/oai21_tb.sp`, md5 9e9c5129…) is read only. It provides:
- the stimulus (16 edges per pattern)
- the FO1 load inverter on its own supply, VDDL
- `.tran 1p 49n`
- the Run 1 `.meas` lines

All cases ran in ngspice-45.2. The cases are the same as for AOI21:

| Case | DUT |
|---|---|
| a | Full 4C testbench, pre-layout |
| c | Extracted devices only |
| d | Devices plus all extracted capacitors. **This is the post-layout result.** |
| e | d with wiring × 1.2 / × 0.8. Sensitivity only [Assump]. |

The diffs are in `sim/make_tbs.log`.

**Truth table:** PASS (8/8) in all 5 cases [Sim].

**Case a reproduces the Step 4C ngspice-42 log** (`04_spice/gates/oai21/logs/oai21_tb.log`, md5 58415357…) to every printed digit. That covers the 10 delays, 10 transition times, 6 glitch checks, levels, power and the 10 Run 2 delays (`sim/sim_summary.md`) [Sim].

### 6.1 Delay (ps) [Sim]; % [Derived]

| Edge (cycle 2) | a pre | c devices | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| e01 C↓→Y↑ | 39.70 | 50.13 | 52.57 | 53.07 | 52.09 | +32.4 % |
| e02 C↑→Y↓ | 26.19 | 32.76 | 34.21 | 34.50 | 33.92 | +30.6 % |
| e04 C↓→Y↑ | 40.30 | 50.84 | 53.31 | 53.80 | 52.81 | +32.3 % |
| e05 C↑→Y↓ | 29.96 | 37.83 | 39.52 | 39.86 | 39.18 | +31.9 % |
| e06 A↓→Y↑ (B=0, C=1) | 54.31 | 70.37 | 73.58 | 74.22 | 72.94 | +35.5 % |
| e07 A↑→Y↓ | 36.56 | 49.07 | 51.38 | 51.84 | 50.92 | +40.5 % |
| e10 C↓→Y↑ | 40.93 | 51.35 | 53.81 | 54.31 | 53.32 | +31.5 % |
| e11 C↑→Y↓ | 40.85 | 52.44 | 54.23 | 54.59 | 53.87 | +32.8 % |
| e12 B↓→Y↑ (A=0, C=1) | **60.13** | 80.21 | **83.30** | 83.92 | 82.69 | +38.5 % |
| e15 B↑→Y↓ (A=0, C=1) | **46.21** | 62.32 | **64.58** | 65.02 | 64.13 | +39.7 % |
| worst tpHL | 46.21 | 62.32 | 64.58 | 65.02 | 64.13 | +39.7 % |
| worst tpLH | 60.13 | 80.21 | 83.30 | 83.92 | 82.69 | +38.5 % |
| (tpHL + tpLH)/2, worst [Derived] | 53.17 | 71.27 | 73.94 | 74.47 | 73.41 | +39.1 % |

The edge names and conditions are those of the 4C `.meas` lines (input edge times are listed in `sim_summary.md`).

Transition times (10–90 %) rise by +30 % to +48 %. The slowest is e10: 81.2 → 116.0 ps.

**Findings:**
- **Worst edges:** B↓→Y↑ is still the worst after layout, and B↑→Y↓ is still the worst fall. Both are on the outer input B, as in Step 4C.
- **Junction share** of the worst-delay increase is (80.21 − 60.13) / (83.30 − 60.13) = **86.7 %**. For tpHL it is (62.32 − 46.21) / (64.58 − 46.21) = 87.7 %. Wiring accounts for the remaining 12–13 % [Derived]. AOI21 had 88 %.
- **Wiring ±20 %** moves the worst delay by +0.74 % / −0.73 % [Derived]. So the t11b/T64H uncertainty in *wiring* capacitance is small. The junction part is not covered (section 8).
- **W&H estimate:** the 4C Run 2 estimate (ldiff = 5 λ) gave 89.05 ps (B↓, tpLH) and 70.08 ps (B↑, tpHL) [Sim, Est inputs]. These are 6.9 % and 8.5 % above the extracted 83.30 / 64.58 ps [Derived].
- **AOI21 and OAI21 are close:** worst post-layout tp is 82.27 ps for AOI21 and 83.30 ps for OAI21, an increase of +38.8 % and +38.5 %. For OAI21 the worst rising edge charges y through the pMOS series pair, so p1 must charge as well. p1 has 240 λ² of junction and no metal. n1 is larger (220 λ² plus 0.98 fF of wiring), but it sits on the falling path, where the nMOS are faster [Derived].
- **Run2 vs run1 (non-final) [Sim]:** worst tp 83.33 → 83.30 ps and Pavg 28.20 → 28.19 µW. This confirms that the fix had a negligible electrical effect, as expected.

### 6.2 Power and levels [Sim]

| Quantity | a pre | c | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| Pavg of the gate, 17–49 ns (µW) | **18.81** | 26.98 | **28.19** | 28.43 | 27.95 | +49.9 % |
| idd_avg (µA) | −10.45 | −14.99 | −15.66 | −15.79 | −15.53 | |
| iddl_avg, load supply (µA) | not measured | −1.607 | −1.639 | −1.645 | −1.632 | |
| VOH / VOL (V) | 1.800 / 2.3e-4 | 1.800 / 4.6e-4 | 1.800 / 4.6e-4 | | | |
| Worst non-switching glitch, y high (V) | 1.709 (e13, C↓) | 1.719 | 1.714 | 1.713 | 1.715 | |
| Worst non-switching glitch, y low (V) | 0.0743 (e16, A↑) | 0.0695 | 0.0703 | 0.0704 | 0.0701 | |

- **Power** rises +49.9 %. Every edge also charges the internal junctions and the 0.98 fF of n1 wiring.
- **Load supply:** the load inverter draws about 1.6 µA on its own supply in every post case, so the load current stays out of the gate's power [Sim].
- **Glitches:** the largest change is e09 (A↓ with y low), from 0.008 to 0.046 V. That is still far below any switching threshold. The other glitches change by at most 0.01 V.

**Waveforms:** `fo1_pre_vs_post_oai21_run2.png` is rendered from `sim/fo1_pre_vs_post_oai21.svg`. It shows v(y) pre (blue) and post (red) over cycle 2, with zooms on the four slowest edges (A↓, C↓, B↓, B↑).

## 7. File safety

| Check | Result |
|---|---|
| Runner manifest of the whole of vlsi_pro, before and after (run folder excluded) | **ALL 937 UNCHANGED**; `md5_diff.txt` is empty [Meas] |
| TSMC_180nm.txt, before and after | b67f9cb3…, both times |
| SCN6M_DEEP.09.tech27, before and after | 872a6ec0…, both times |
| Rev 1 plan 016344f4…, approved plan f0071b1e…, proposal 44e3fdd9…, fix doc b9d0b581…, 4C testbench 9e9c5129… | same md5 before and after (`env.log`) |
| Accepted cells `inv.mag` ee2d7da1…, `nand2.mag` ea01d6a6…, `nor2.mag` 389799cc… | same md5 before and after |
| `oai21/plan/` and `oai21/run1_draw/` | untouched (inside the manifest) |
| New files | `gate3_scripts_rev1/` (16 files, md5 checked against my copies: the 921 earlier files were unchanged when it was added), `run2_draw/`, and this report folder. Nothing existing was edited. |

## 8. Uncertainties and open items

1. **t11b vs T64H:**
   - The extraction caps come from run t11b, while the model is run T64H.
   - This is an uncertainty of unknown size, not negligible.
   - Case e bounds only the wiring part (±0.74 % on delay). The junction part, 87 % of the increase, comes from the T64H model through AS/AD/PS/PD and is not covered by case e.
2. **E0-6 (still open):**
   - Magic's PS/PD include the edge facing the gate. That is 40 % of the y(n) perimeter, 65 % of y(p), 59 % of n1 and 87 % of p1.
   - Whether BSIM3v3.2 should get the gate edge excluded (CJSWG handling) has not been checked against the manual.
   - The "Pd/Ps = 0 is less than W" warnings are expected, not errors.
   - The 87 % junction share depends on this question [Assump].
3. **Load:** the FO1 load is the schematic inverter, as in Step 4C.
4. **Process lesson:** the plan checks did not cover same-net notches until the notch check was added. Only Magic's DRC log is evidence of DRC cleanliness, and this report relies on it.

## 9. Numbers to quote

| Quantity | Pre-layout (4C) | Post-layout (run2, case d) | Change |
|---|---|---|---|
| Worst tp (B↓→Y↑) | 60.13 ps | **83.30 ps** | +38.5 % |
| tpHL worst (B↑→Y↓) | 46.21 ps | 64.58 ps | +39.7 % |
| tpLH worst | 60.13 ps | 83.30 ps | +38.5 % |
| Pavg (17–49 ns) | 18.81 µW | **28.19 µW** | +49.9 % |
| Area | n/a | 31.98 µm² | |

Additional numbers:
- **Devices only (case c):** 80.21 ps / 26.98 µW.
- **Wiring ±20 % (case e):** 83.92 / 82.69 ps.
- **Output wiring:** 0.951 fF.
- Run1 is not quoted.
