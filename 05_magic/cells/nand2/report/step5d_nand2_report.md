# Step 5D NAND2 layout: results of run1_draw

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

The NAND2 cell was drawn in batch mode, with no hand editing. The script painted the 26 rectangles of the approved table (`nand2/plan/make_nand2_plan.py`, md5 c9e98ac7…) in table order. It then added the 5 ports in the cells_4f.sp order: a, b, y, vdd, gnd.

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

All output is in `05_magic/cells/nand2/run1_draw/`. The one-line results are in `status.log`.

Scripts (all new) are in `05_magic/cells/gate_scripts/`. The runner is `run_gate_5d.sh`. The figure script `make_gate_layout_fig.py` is run in the cloud copy.

## 2. Layout

Figure: `nand2_layout_run1.png`. It is drawn from the saved `nand2.mag` and the cuts Magic generated in `nand2.cif`, so it is a picture of the real output files, not of the plan.

| Item | Value | Label |
|---|---|---|
| Cell size | 32 × 94 λ = 2.88 × 8.46 µm = 24.36 µm². Magic bbox `0 0 32 94`. | [Meas] |
| Row template | Same as the accepted INV: GND rail y 0–8, VDD rail y 86–94, p-well y 0–37, n-well y 37–94, psc tie at (6,3), nsc tie at (6,87) | [Meas] |
| nMOS stack | gnd \| B \| n1 \| A \| y. Gate B at x 11–13 (outer, next to gnd), gate A at x 19–21 (inner, next to y). W = 20 λ, L = 2 λ each. | [Meas] |
| pMOS | vdd \| B \| y \| A \| vdd. W = 20 λ, L = 2 λ each. | [Meas] |
| Pins | b metal1 pad left (x 4–11), a right (x 21–28), both at y 34–40. y label on the output strap (x 14–18). | [Meas] |

## 3. Verification

| Check | Result | Evidence |
|---|---|---|
| DRC self-test (1 λ poly line in a throw-away cell) | **PASS**, 1 error flagged | `magic/nand2_magic.log`, `magic/nand2_drc_selftest.log` [Meas] |
| Magic DRC on nand2, box 0 0 32 94 | **0 errors** | `magic/nand2_drc.log` [Meas]. In batch mode `drc listall why` returns an empty list (same as the INV), so the count plus the self-test is the evidence. |
| Magic log | 0 ERR lines; all 26 paints OK | `magic/nand2_magic.log` [Meas] |
| .mag vs approved table, 1 λ raster on 3 planes | **PASS**: 0 differing squares, 5 labels with correct box, layer and port index | `verify/mag_vs_plan.log` [Meas vs Plan check] |
| CIF cuts vs plan (`squares 09 18 36`) | **PASS**: 17 CCA + 2 CCP, all 2 × 2 λ, positions equal to the plan | `verify/cif_cuts.log` [Meas] |
| Netgen LVS vs cells_4f.sp reference | **"Circuits match uniquely."** 4 devices, 6 nets, pin lists equivalent | `lvs/nand2_lvs_netgen.out` [Meas] |
| Independent device check (both netlists) | **PASS**: 46 checks, 0 failed | `verify/device_compare.log` [Meas] |
| Model-name mapping nfet→CMOSN, pfet→CMOSP | Only field 6 changed on 4 lines | `verify/map_*_diff.log` |

### 3.1 Port order, sizes and bulks [Meas]

Both extracted netlists have the following:
- **Header:** `.subckt nand2 a b y vdd gnd`, the same port order as cells_4f.sp.
- **Internal net:** exactly one, `a_13_11#`, which maps to `n1`.
- **Devices:** the four listed in the table below.

| Device | Type | d / g / s | Bulk | W, L (µm) | Reference |
|---|---|---|---|---|---|
| M1000 | nfet | n1 / **b** / gnd | gnd | 1.80, 0.18 | MNB |
| M1002 | nfet | y / **a** / n1 | gnd | 1.80, 0.18 | MNA |
| M1001 | pfet | y / b / vdd | vdd | 1.80, 0.18 | MPB |
| M1003 | pfet | vdd / a / y | vdd | 1.80, 0.18 | MPA |

Every nfet bulk is gnd: the p-well is tied to the GND rail by the psc. Every pfet bulk is vdd: the n-well is tied by the nsc. So the bulks are explicit nets, not the floating or global defaults seen in E0.

### 3.2 Inner-input check (A nearest Y) [Meas]

> INNER | PASS | lvs: device touching y = M1002 gate a; device touching gnd = M1000 gate b
> INNER | PASS | pex: device touching y = M1002 gate a; device touching gnd = M1000 gate b

The raw `.ext` device lines agree. The fet with gate "a" is at x = 19, between n1 and y. The fet with gate "b" is at x = 11, between gnd and n1.

Netgen would also flag an A/B swap here, because a, b, y and gnd are all ports. In the dry run, the independent check caught a deliberate swap.

### 3.3 Junction geometry, extracted [Meas] vs plan [Derived]

ext2spice puts each diffusion node's full area and perimeter on the first device terminal that touches it, and 0 on the others. The table below therefore compares node totals. The perimeters include the edge facing the gate, as Magic did for the INV.

| Node | Type | Extracted area (µm²) | Plan area (λ² → µm²) | Extracted perimeter (µm) | Plan perimeter (λ → µm) | Result |
|---|---|---|---|---|---|---|
| gnd | n | 0.810 | 100 → 0.810 | 4.50 | 50 → 4.50 | PASS |
| n1 | n | 0.972 | 120 → 0.972 | 4.68 | 52 → 4.68 | PASS |
| y | n | 0.810 | 100 → 0.810 | 4.50 | 50 → 4.50 | PASS |
| y | p | 0.972 | 120 → 0.972 | 4.68 | 52 → 4.68 | PASS |
| vdd | p | 1.620 | 200 → 1.620 | 9.00 | 100 → 9.00 | PASS |

Each node is counted once, so no junction is double-counted in simulation. The output node y carries 0.810 µm² of n+ and 0.972 µm² of p+ diffusion [Meas].

## 4. Extracted capacitance [Meas]

These values come from Magic's extraction style `TSMC0.18um(tsmc18)from:t11b`. The model file is from run T64H. This mismatch is an **uncertainty of unknown size**, not assumed negligible. It is the reason for case e.

| Coupling | .ext (aF) | Netlist (fF, ext2spice rounds to 0.01 fF) |
|---|---|---|
| vdd – y | 435.994 | 0.44 |
| a – y | 227.778 | 0.23 |
| gnd – b | 178.564 | 0.18 |
| vdd – a | 154.444 | 0.15 |
| vdd – b | 154.444 | 0.15 |
| gnd – y | 145.888 | 0.15 |
| gnd – a | 123.580 | 0.12 |
| b – y | 82.476 | 0.08 |
| b – a | 67.986 | 0.07 |
| n1 – y | 17.928 | 0.02 |

**Totals per net (.ext):**

| Net | Total (fF) |
|---|---|
| y | 0.910 (netlist 0.92; rounding +9.9 aF) |
| a | 0.574 |
| b | 0.483 |
| n1 | 0.018 |

The vdd node also has 1.88 fF to substrate. That is the n-well, and it sits on an ideal supply, so it has no effect. Junction capacitance is not in these numbers: the BSIM3 model computes it from AS/AD/PS/PD ("MODEL HANDLES THIS" in the tech file).

The a–y coupling, 0.23 fF, is larger than b–y, 0.08 fF. The A gate and pad sit next to the output strap and the nMOS drain contact. That coupling is a Miller term on the A edges [Derived from geometry].

## 5. FO1 simulation

**Setup:** the Step 4B testbench (`04_spice/gates/nand2/nand2_tb.sp`, md5 f402e5c0…) is read only. It provides the stimulus, the FO1 load inverter on its own supply VDDL, `.tran 1p 25n` and the Run 1 `.meas` lines. All cases ran in ngspice-45.2.

| Case | DUT |
|---|---|
| a | Full 4B testbench (Run 1 and Run 2). Only the `.include` path changed. |
| c | Extracted devices only (W/L/AS/AD/PS/PD, no wiring C). Run 1 only. |
| d | Extracted devices plus all extracted capacitors. **This is the post-layout result.** Run 1 only. |
| e | As d, with every wiring capacitor × 1.2 or × 0.8. Sensitivity only [Assump]. |

In c, d and e:
- the schematic NAND2 is replaced by the extracted one
- the load inverter is renamed `inv_sch` (ports a y vp vn), so the `.global Vdd` cannot move load current into the DUT measurement
- `i(vddl)` is measured as a check

The diffs are in `sim/make_tbs.log`.

**Truth table:** PASS (4/4) in all 5 cases [Sim].

**Case a reproduces the Step 4B ngspice-42 log** to every printed digit: every delay, transition time, glitch, level and power value, and also Run 2. So the ngspice version change (E0-4) has no visible effect on this cell [Sim].

### 5.1 Delay and transition time (ps) [Sim]; % [Derived]

| Edge (cycle 2) | a pre | c devices | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| tp B↑→Y↓ (outer) | 30.10 | 38.28 | 39.87 | 40.18 | 39.55 | +32.4 % |
| tp B↓→Y↑ (outer) | **47.21** | 58.75 | **60.92** | 61.35 | 60.48 | +29.0 % |
| tp A↑→Y↓ (inner) | 28.30 | 34.22 | 36.15 | 36.53 | 35.76 | +27.7 % |
| tp A↓→Y↑ (inner) | 37.63 | 46.05 | 48.62 | 49.14 | 48.11 | +29.2 % |
| worst tpHL | 30.10 | 38.28 | 39.87 | 40.18 | 39.55 | +32.4 % |
| worst tpLH | 47.21 | 58.75 | 60.92 | 61.35 | 60.48 | +29.0 % |
| (tpHL + tpLH)/2, worst [Derived] | 38.66 | 48.52 | 50.39 | 50.77 | 50.02 | +30.3 % |
| tfall B↑ (90–10 %) | 39.47 | 48.92 | 51.21 | 51.67 | 50.75 | +29.8 % |
| trise B↓ (10–90 %) | 60.43 | 79.14 | 82.77 | 83.49 | 82.04 | +37.0 % |
| tfall A↑ | 41.05 | 50.04 | 52.12 | 52.55 | 51.71 | +27.0 % |
| trise A↓ | 50.62 | 64.34 | 67.90 | 68.65 | 67.16 | +34.1 % |

**Findings:**
- **Worst edge:** B↓→Y↑ is still the worst after layout. The outer input B must also charge n1 through the A device.
- **Junction share** of the worst-delay increase is (58.75 − 47.21) / (60.92 − 47.21) = **84 %**. Wiring accounts for 16 % [Derived]. For the INV it was 82 %.
- **Wiring ±20 %** moves the worst delay by only +0.71 % / −0.72 % [Derived]. So the t11b/T64H uncertainty in *wiring* capacitance is small for this cell. The uncertainty in the junction model is not covered by this test (see section 7).
- **W&H estimate:** the 4B Run 2 junction estimate (W&H ldiff = 5 λ) gave a worst delay of 64.42 ps [Sim, Est inputs]. That is 5.7 % above the extracted 60.92 ps [Derived]. The real diffusion is smaller than the 5 λ rule of thumb, because contacts are 4 λ wide and n1 is 6 λ wide.

### 5.2 Power and levels [Sim]

| Quantity | a pre | c | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| Pavg of the gate, 9–25 ns (µW) | **12.06** | 16.47 | **17.30** | 17.47 | 17.14 | +43.5 % |
| idd_avg (µA) | −6.699 | −9.150 | −9.613 | −9.706 | −9.521 | |
| iddl_avg, load supply (µA) | not measured | −1.182 | −1.205 | −1.209 | −1.200 | |
| VOH / VOL (V) | 1.800 / 4.5e-7 | 1.800 / 1.0e-7 | 1.800 / 1.6e-8 | | | |
| Non-switching glitches (V) | 1.699 (worst, A↓ in AB 00) | 1.707 | 1.701 | 1.700 | 1.703 | |

The load inverter draws about 1.2 µA on its own supply in every post case, close to the INV's −1.10 µA. This confirms that the load current is kept out of the gate's power [Sim]. The glitches change by at most 0.018 V.

Waveforms: `fo1_pre_vs_post_nand2_run1.png`. It is rendered from `sim/fo1_pre_vs_post_nand2.svg` and shows v(y) pre (blue) and post (red), with zooms on all four edges.

## 6. File safety

| Check | Result |
|---|---|
| Runner manifest of the whole of vlsi_pro, before and after (run folder excluded) | **ALL 639 UNCHANGED**; `md5_diff.txt` is empty [Meas] |
| TSMC_180nm.txt, before and after | b67f9cb3…, both times |
| SCN6M_DEEP.09.tech27, before and after | 872a6ec0…, both times |
| Approved plan c9e98ac7…, 4B testbench f402e5c0…, accepted `inv/run1_draw/magic/inv.mag` ee2d7da1… | Same md5 before and after (`env.log`) |
| Scripts | Written as new files only. The 625 files present before the copy were re-checked and unchanged. |

One note from my side: while preparing the Step 5D proposals, I overwrote my own **cloud copy** of `04_spice/cla4/lib/cells_4f.sp` with an identical copy (same md5 a1c8b783…). Your PC file was never touched, and its md5 is unchanged.

## 7. Uncertainties and open items

1. **t11b vs T64H:** extraction caps come from run t11b, while the model is run T64H. This is reported as an uncertainty, not as negligible. Case e bounds only the wiring part (±0.7 % on delay).
2. **E0-6 (still open):** Magic's PS/PD include the gate edge (n1: 52 λ, of which 40 λ face gates). Whether BSIM3v3.2 in this model should get the gate edge excluded (CJSWG handling) has not been checked against the manual. ngspice prints "Pd/Ps = 0 is less than W" warnings for the zero-assigned shared terminals and for the schematic load. The junction share of the delay (84 %) depends on this, so the post-layout delay carries this open question [Assump]. The 3.46 fF INV estimate stays [Est], as agreed in C3.
3. **Load:** the FO1 load is the schematic inverter with no junctions, as in 4B. A laid-out INV load would add delay.

## 8. Numbers to quote

| Quantity | Pre-layout | Post-layout | Change |
|---|---|---|---|
| Worst tp (B↓→Y↑) | 47.21 ps | 60.92 ps | +29.0 % |
| tpHL worst | 30.10 ps | 39.87 ps | |
| tpLH worst | 47.21 ps | 60.92 ps | |
| Pavg | 12.06 µW | 17.30 µW | +43.5 % |

Additional numbers:
- Devices-only (case c): 58.75 ps / 16.47 µW
- Wiring ±20 %: 61.35 / 60.48 ps
- Area: 24.36 µm²
