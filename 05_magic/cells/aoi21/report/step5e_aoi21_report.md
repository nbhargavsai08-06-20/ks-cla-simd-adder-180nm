# Step 5E AOI21 layout: results of run1_draw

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

## 1. What was done

The AOI21 cell was drawn in batch mode, with no hand editing and **no geometry change or fallback**.
- The script painted the 32 rectangles of the approved table (`aoi21/plan/make_aoi21_plan.py`, md5 22fc4af8…) in table order.
- It then added the 6 ports in the cells_4f.sp order: a, b, c, y, vdd, gnd.
- The poly contacts sit directly on the gates (decision A3). Magic accepted them: DRC reported 0 errors, so the 1 λ poly-widening fallback was **not** needed.

The run then did the following, each step on the saved cell:
1. Magic DRC, with a self-test first
2. geometry-versus-plan comparison
3. CIF contact-cut check
4. extraction, in two forms:
   - devices only (`ext2spice lvs`)
   - devices plus every capacitor (`cthresh 0`)
5. Netgen LVS
6. independent device, port, bulk, inner-input and junction checks
7. FO1 simulations, cases a, c, d and e

**Where things are:**
- All output is in `05_magic/cells/aoi21/run1_draw/`. The one-line results are in `status.log`.
- Scripts (all new) are in `05_magic/cells/gate3_scripts/`, and the runner is `run_gate_5e.sh`. The Step 5D `gate_scripts/` folder is unchanged.
- The figure script `make_gate3_layout_fig.py` is run in the cloud copy.

## 2. Layout

Figure: `aoi21_layout_run1.png`. It is drawn from the saved `aoi21.mag` and the cuts Magic generated in `aoi21.cif`, so it shows the real output files, not the plan.

| Item | Value | Label |
|---|---|---|
| Cell size | 42 × 94 λ = 3.78 × 8.46 µm = **31.98 µm²** | [Meas] bounding box 0 0 42 94 |
| Gate order | B \| A \| C. nMOS gnd–B–n1–A–y–C–gnd; pMOS p1–B–vdd–A–p1–C–y | [Meas] .ext device positions |
| Pins | a, b, c: 5 × 6 m1 pads at y 34–40 (pitch 9, ready for an m2c via); y on the output vertical x 35–38 | [Meas] port lines |
| Contact cuts | 37 active + 3 poly = 40 | [Meas] CIF |
| `aoi21.mag` md5 | 6331cc81… | [Meas] |

## 3. Verification

| Check | Result | Evidence |
|---|---|---|
| DRC self-test (1 λ poly line) | **PASS**, 1 error flagged | `magic/aoi21_drc_selftest.log` |
| DRC on aoi21 | **0 errors** (box 0 0 42 94) | `magic/aoi21_drc.log` |
| Magic log | 0 ERR lines. The console shows only the known benign tech messages ("Contact size value ignored", "OK types space in more than one plane") | `magic/aoi21_magic.log`, `magic_console.log` |
| Saved .mag vs approved plan (1 λ raster, 3 planes, labels, port indices) | **PASS**, 0 differing squares | `verify/mag_vs_plan.log` |
| Generated cuts vs plan | **PASS**: 37 CCA + 3 CCP, every position equal | `verify/cif_cuts.log` |
| Netgen LVS vs cells_4f.sp | **"Circuits match uniquely."** 6 devices, 8 nets; pin lists equivalent | `lvs/aoi21_lvs_netgen.out` |
| Independent device/port/bulk/inner/junction checks | **PASS**, 67 checks, 0 failed | `verify/device_compare.log` |
| Model-name mapping (nfet/pfet → CMOSN/CMOSP) | only field 6 changed on 6 lines (lvs and pex) | `verify/map_*_diff.log` |

### 3.1 Port order, sizes and bulks [Meas]

- **Ports:** extracted subckt `aoi21 a b c y vdd gnd`, identical to cells_4f.sp (E0-3).
- **Internal nets:** a_13_11# is mapped to n1 and a_6_43# to p1. This is the only assignment under which every device matches.

| Extracted | Type | g | d / s | bulk | W / L (µm) | Reference |
|---|---|---|---|---|---|---|
| M1002 | nfet | a | y / n1 | gnd | 1.80 / 0.18 | XNA |
| M1000 | nfet | b | n1 / gnd | gnd | 1.80 / 0.18 | XNB |
| M1004 | nfet | c | gnd / y | gnd | 0.90 / 0.18 | XNC |
| M1003 | pfet | a | p1 / vdd | vdd | 3.60 / 0.18 | XPA |
| M1001 | pfet | b | vdd / p1 | vdd | 3.60 / 0.18 | XPB |
| M1005 | pfet | c | y / p1 | vdd | 3.60 / 0.18 | XPC |

**Bulks:** every nfet bulk is `gnd` (the p-well tied by the psc to the GND rail), and every pfet bulk is `vdd` (the n-well tied by the nsc to VDD).

### 3.2 Inner-input checks [Meas]

These checks are required because Netgen alone cannot see an A/B swap.

| Device | Terminals (lvs and pex) | Required | Result |
|---|---|---|---|
| nfet gate a | n1, y | A next to Y | **PASS** |
| nfet gate b | gnd, n1 | B next to GND | **PASS** |
| pfet gate c | p1, y | C next to Y | **PASS** |

The same check failed as expected in the container dry run when A and B were deliberately swapped.

### 3.3 Junction geometry, extracted [Meas] vs plan [Derived]

ext2spice put each node's whole area and perimeter on one terminal and 0 on the others, so each node is counted exactly once in simulation.

| Node | Extracted sum A (µm²) | Plan A | Extracted sum P (µm) | Plan P | Gate edge in P (λ) |
|---|---|---|---|---|---|
| y (n) | 0.8910 | 0.8910 (110 λ²) | 4.680 | 4.680 | 30 of 52 |
| y (p) | 1.6200 | 1.6200 (200 λ²) | 8.100 | 8.100 | 40 of 90 |
| n1 (n) | 0.9720 | 0.9720 (120 λ²) | 4.680 | 4.680 | 40 of 52 |
| p1 (p) | 3.5640 | 3.5640 (440 λ²) | 16.380 | 16.380 | 120 of 182 |
| gnd (n) | 1.2150 | 1.2150 | 7.200 | 7.200 | 30 |
| vdd (p) | 1.9440 | 1.9440 | 8.280 | 8.280 | 80 |

All six nodes equal the plan exactly. The output n-junction is 110 λ², because A and C share one drain. The Step 4C W&H estimate was 150 λ².

## 4. Extracted capacitance [Meas]

These values come from Magic's extraction style `TSMC0.18um(tsmc18)from:t11b`. The model file is from run T64H. This mismatch is an **uncertainty of unknown size, not assumed negligible**. It is the reason for case e.

| Coupling | .ext (aF) | Netlist (fF, rounded to 0.01) |
|---|---|---|
| p1 – vdd | 944.157 | 0.94 |
| y – p1 | 412.380 | 0.41 |
| gnd – y | 281.322 | 0.28 |
| y – c | 220.905 | 0.22 |
| gnd – c | 165.047 | 0.17 |
| b – a | 137.397 | 0.14 |
| a – c | 132.865 | 0.13 |
| b – p1, a – p1 | 132.189 each | 0.13 each |
| y – vdd | 130.855 | 0.13 |
| b – gnd | 115.195 | 0.12 |
| a/b/c – vdd, a – gnd | 106.947 each | 0.11 each |
| a – y | 8.248 | 0.01 |

**Totals per net (.ext):**

| Net | Total (fF) |
|---|---|
| y | **1.054** (netlist 1.05) |
| p1 | **1.621** (netlist 1.61) |
| n1 | 0.000 (diffusion only, no metal) |
| a / b / c | 0.625 / 0.492 / 0.626 |

The vdd node also has 2.46 fF to substrate. That is the n-well on an ideal supply, so it has no effect. Junction capacitance is not in these numbers: the BSIM3 model computes it from AS/AD/PS/PD.

Observations [Derived from the geometry]:
- **p1 – vdd (0.94 fF)** is the largest coupling. The two p1 contact columns (x 6–10 and x 22–26) run 34–40 λ tall, 4 λ from the vdd contact column (x 14–18), and the p1 strap runs along the bottom.
- **y – c (0.22 fF)** comes from the output strap crossing gate C (decision A5). It is a Miller term on the C edges.
- **a – y (0.01 fF)** is small. The output does not pass near pin a.

## 5. FO1 simulation

**Setup:** the Step 4C testbench (`04_spice/gates/aoi21/aoi21_tb.sp`, md5 807e8d33…) is read only. It provides the stimulus (16 edges per pattern), the FO1 load inverter on its own supply VDDL, `.tran 1p 49n` and the Run 1 `.meas` lines. All cases ran in ngspice-45.2.

| Case | DUT |
|---|---|
| a | Full 4C testbench (Run 1 and Run 2). Only the `.include` path changed. |
| c | Extracted devices only (W/L/AS/AD/PS/PD, no wiring C). Run 1 only. |
| d | Extracted devices plus all extracted capacitors. **This is the post-layout result.** Run 1 only. |
| e | As d, with every wiring capacitor × 1.2 or × 0.8. Sensitivity only [Assump]. |

In c, d and e:
- the schematic AOI21 is replaced by the extracted one
- the load inverter is renamed `inv_sch`
- `i(vddl)` is measured as a check

The diffs are in `sim/make_tbs.log`.

**Truth table:** PASS (8/8) in all 5 cases [Sim].

**Case a reproduces the Step 4C ngspice-42 log** (`aoi21_tb.log`, md5 aa8942ab…) to every printed digit. That covers all 10 delays, 10 transition times, 6 glitch checks, levels, power, and the 10 Run 2 delays [Sim].

### 5.1 Delay (ps) [Sim]; % [Derived]

| Edge (cycle 2) | a pre | c devices | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| e01 C↑→Y↓ (AB 00) | 35.60 | 46.82 | 49.31 | 49.81 | 48.81 | +38.5 % |
| e02 C↓→Y↑ (AB 00) | 32.00 | 39.86 | 41.79 | 42.17 | 41.40 | +30.6 % |
| e04 C↑→Y↓ (AB 01) | 36.54 | 47.68 | 50.14 | 50.64 | 49.65 | +37.2 % |
| e05 C↓→Y↑ (AB 01) | 38.74 | 47.87 | 50.10 | 50.54 | 49.65 | +29.3 % |
| e06 A↑→Y↓ (B=1) | 44.17 | 59.36 | 61.68 | 62.14 | 61.21 | +39.7 % |
| e07 A↓→Y↑ (B=1) | 49.56 | 66.67 | 69.53 | 70.10 | 68.96 | +40.3 % |
| e10 C↑→Y↓ (AB 10) | 37.09 | 48.25 | 50.72 | 51.21 | 50.23 | +36.7 % |
| e11 C↓→Y↑ (AB 10) | 49.56 | 61.98 | 64.24 | 64.69 | 63.79 | +29.6 % |
| e12 B↑→Y↓ (A=1) | **45.89** | 63.26 | **65.54** | 66.00 | 65.09 | +42.8 % |
| e15 B↓→Y↑ (A=1) | **59.29** | 79.50 | **82.27** | 82.82 | 81.72 | +38.8 % |
| worst tpHL | 45.89 | 63.26 | 65.54 | 66.00 | 65.09 | +42.8 % |
| worst tpLH | 59.29 | 79.50 | 82.27 | 82.82 | 81.72 | +38.8 % |
| (tpHL + tpLH)/2, worst [Derived] | 52.59 | 71.38 | 73.91 | 74.41 | 73.40 | +40.5 % |

Transition times (10–90 %) rise by +37 % to +51 %. The slowest is trise on e15: 69.68 → 102.5 ps. The full table is in `sim/sim_summary.md`.

**Findings:**
- **Worst edge:** B↓→Y↑ (A=1, C=0) is still the worst after layout, and B↑→Y↓ is still the worst fall. Both are on the outer input B, as in Step 4C.
- **Junction share** of the worst-delay increase is (79.50 − 59.29) / (82.27 − 59.29) = **88 %**. For tpHL it is (63.26 − 45.89) / (65.54 − 45.89) = 88 %. Wiring accounts for about 12 % [Derived]. For comparison, NAND2 was 84 %, NOR2 89 % and INV 82 %.
- **Wiring ±20 %** moves the worst delay by only +0.67 % / −0.67 % [Derived]. So the t11b/T64H uncertainty in *wiring* capacitance is small for this cell. The junction-model uncertainty is not covered by this test (section 7).
- **W&H estimate:** the 4C Run 2 estimate (ldiff = 5 λ) gave 87.12 ps (tpLH) and 69.13 ps (tpHL) [Sim, Est inputs]. These are 5.9 % and 5.5 % above the extracted 82.27 / 65.54 ps [Derived].
- **Why AOI21 grows more than NAND2** (+38.8 % against +29.0 %) [Derived from the geometry]: on the worst rising edges the output charges through the pMOS series pair, so p1 must charge too. p1 carries the largest junction (440 λ², 3.56 µm²) plus 1.62 fF of wiring. p1 has two end-type diffusion regions because of the Euler path in the approved order. Any reduction would be a new layout decision, so nothing was changed.

### 5.2 Power and levels [Sim]

| Quantity | a pre | c | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| Pavg of the gate, 17–49 ns (µW) | **18.69** | 27.16 | **28.48** | 28.74 | 28.21 | +52.4 % |
| idd_avg (µA) | −10.38 | −15.09 | −15.82 | −15.97 | −15.67 | |
| iddl_avg, load supply (µA) | not measured | −1.620 | −1.653 | −1.660 | −1.647 | |
| VOH / VOL (V) | 1.800 / 3.9e-7 | 1.800 / 1.7e-7 | 1.800 / 1.2e-7 | | | |
| Worst non-switching glitch, y high (V) | 1.703 (A↓ in ABC 100→000) | 1.712 | 1.712 | 1.711 | 1.712 | |
| Worst non-switching glitch, y low (V) | 0.0709 (C↑ in 110→111) | 0.0647 | 0.0696 | 0.0705 | 0.0686 | |

- **Power** rises more than delay. Every edge now also charges the internal junctions (p1 440 λ², n1 120 λ²) and the p1 wiring.
- **Load supply:** the load inverter draws about 1.6 µA on its own supply in every post case, so the load current stays out of the gate's power [Sim].
- **Glitches** change by at most 0.009 V.

**Waveforms:** `fo1_pre_vs_post_aoi21_run1.png` is rendered from `sim/fo1_pre_vs_post_aoi21.svg`. It shows v(y) pre (blue) and post (red) over cycle 2, with zooms on the four slowest edges (A↓, C↓ with AB 10, B↑, B↓).

## 6. File safety

| Check | Result |
|---|---|
| Runner manifest of the whole of vlsi_pro, before and after (run folder excluded) | **ALL 791 UNCHANGED**; `md5_diff.txt` is empty [Meas] |
| TSMC_180nm.txt, before and after | b67f9cb3…, both times |
| SCN6M_DEEP.09.tech27, before and after | 872a6ec0…, both times |
| Approved plan 22fc4af8…, approved proposal 2f298907…, 4C testbench 807e8d33… | same md5 before and after (`env.log`) |
| Accepted cells `inv.mag` ee2d7da1…, `nand2.mag` ea01d6a6…, `nor2.mag` 389799cc… | same md5 before and after (`env.log`) |
| New files outside the run folder | `gate3_scripts/` (15 files, md5 checked against my copies), `gate3_scripts/make_gate3_layout_fig.py`, and this report folder. All new; nothing existing was edited. |

## 7. Uncertainties and open items

1. **t11b vs T64H:**
   - The extraction caps come from run t11b, while the model is run T64H.
   - This is reported as an uncertainty of unknown size, not as negligible.
   - Case e bounds only the wiring part (±0.67 % on delay). The junction capacitance, 88 % of the increase, comes from the T64H model through AS/AD/PS/PD and is not covered by case e.
2. **E0-6 (still open):**
   - Magic's PS/PD include the edge facing the gate. That is 58 % of the y(n) perimeter, 44 % of y(p), 77 % of n1 and 66 % of p1.
   - Whether BSIM3v3.2 in this model should get the gate edge excluded (CJSWG handling) has not been checked against the manual.
   - ngspice prints "Pd/Ps = 0 is less than W" for the terminals that ext2spice set to zero and for the schematic load. These are expected warnings, not errors.
   - The 88 % junction share depends on this question, so the post-layout delay carries it [Assump]. The 3.46 fF INV estimate stays [Est] (C3).
3. **Load:** the FO1 load is the schematic inverter with no junctions, as in Step 4C. A laid-out INV load would add delay.

## 8. Numbers to quote

| Quantity | Pre-layout (4C) | Post-layout (case d) | Change |
|---|---|---|---|
| Worst tp (B↓→Y↑, A=1, C=0) | 59.29 ps | **82.27 ps** | +38.8 % |
| tpHL worst (B↑→Y↓) | 45.89 ps | 65.54 ps | +42.8 % |
| tpLH worst | 59.29 ps | 82.27 ps | +38.8 % |
| Pavg (17–49 ns) | 18.69 µW | **28.48 µW** | +52.4 % |
| Area | n/a | 31.98 µm² | |

Additional numbers:
- **Devices only (case c):** 79.50 ps / 27.16 µW.
- **Wiring ±20 % (case e):** 82.82 / 81.72 ps.
- **Output wiring:** 1.054 fF.
