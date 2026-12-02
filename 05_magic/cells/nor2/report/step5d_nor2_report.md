# Step 5D NOR2 layout: results of run1_draw

Bhargav Sai N, 2025102032. Run on 8 Nov 2026 in WSL Ubuntu 26.04.1 with Magic 8.3.105, netgen-lvs 1.5.133-1.2, ngspice-45.2 and Python 3.14.4. It was run right after the NAND2, with the same scripts (`05_magic/cells/gate_scripts/`).

**Labels used**

| Label | Meaning |
|---|---|
| [Meas] | Read from a Magic, Netgen or CIF output file |
| [Sim] | ngspice result |
| [Derived] | Calculated from other numbers |
| [Est] | Estimate |
| [Assump] | Assumption |
| [Plan check] | Result from the plan checker, not from Magic |

## 1. What was done

The flow is the same as the NAND2 (see `nand2/report/step5d_nand2_report.md`, section 1). The script drew the 26 rectangles of the approved table (`nor2/plan/make_nor2_plan.py`, md5 65a3d5ea…) in order and made the 5 ports (a b y vdd gnd). The run then did the following:
1. DRC with the self-test
2. .mag-vs-plan comparison and CIF cut check
3. extraction, devices only and devices plus all capacitors
4. Netgen and the independent checks
5. FO1 cases a, c, d and e

All output is in `05_magic/cells/nor2/run1_draw/`.

## 2. Layout

Figure: `nor2_layout_run1.png`, drawn from the saved `nor2.mag` and `nor2.cif`.

| Item | Value | Label |
|---|---|---|
| Cell size | 32 × 94 λ = 2.88 × 8.46 µm = 24.36 µm². Magic bbox `0 0 32 94`. | [Meas] |
| Row template | Same as the INV and NAND2: rails y 0–8 / 86–94, p-well y 0–37, n-well y 37–94, psc and nsc ties | [Meas] |
| nMOS (parallel) | gnd \| B \| y \| A \| gnd. W = 10 λ, L = 2 λ each. | [Meas] |
| pMOS stack | vdd \| B \| p1 \| A \| y. Gate B at x 11–13 (outer, next to vdd), gate A at x 19–21 (inner, next to y). W = 40 λ (y 43–83), L = 2 λ each. | [Meas] |
| Output strap | x 14–18, from the nMOS shared drain up to y 47, then across to the pMOS drain contact at x 22–26 | [Meas] |
| Pins | b left, a right, both at y 34–40. y label at x 14–18, y 26–30. | [Meas] |

## 3. Verification

| Check | Result | Evidence |
|---|---|---|
| DRC self-test | **PASS**, 1 error flagged | `magic/nor2_magic.log` [Meas] |
| Magic DRC on nor2, box 0 0 32 94 | **0 errors** | `magic/nor2_drc.log` [Meas]; count plus self-test is the evidence, as before |
| Magic log | 0 ERR lines | [Meas] |
| .mag vs approved table | **PASS**: 0 differing squares on all 3 planes, 5 labels and port indices correct | `verify/mag_vs_plan.log` |
| CIF cuts vs plan | **PASS**: 22 CCA + 2 CCP, all 2 × 2 λ, positions equal to the plan | `verify/cif_cuts.log` [Meas] |
| Netgen LVS | **"Circuits match uniquely."** 4 devices, 6 nets, pins equivalent | `lvs/nor2_lvs_netgen.out` [Meas] |
| Independent device check | **PASS**: 46 checks, 0 failed | `verify/device_compare.log` [Meas] |

### 3.1 Port order, sizes and bulks [Meas]

Both netlists have the header `.subckt nor2 a b y vdd gnd` and one internal net, `a_13_43#`, which maps to the reference net `p1` (the plan extractor calls it n1).

| Device | Type | d / g / s | Bulk | W, L (µm) | Reference |
|---|---|---|---|---|---|
| M1000 | nfet | y / b / gnd | gnd | 0.90, 0.18 | MNB |
| M1002 | nfet | gnd / a / y | gnd | 0.90, 0.18 | MNA |
| M1001 | pfet | p1 / **b** / vdd | vdd | 3.60, 0.18 | MPB |
| M1003 | pfet | y / **a** / p1 | vdd | 3.60, 0.18 | MPA |

The nfet bulks are gnd (p-well tied by the psc) and the pfet bulks are vdd (n-well tied by the nsc). All bulks are explicit nets.

### 3.2 Inner-input check (A nearest Y) [Meas]

> INNER | PASS | lvs: device touching y = M1003 gate a; device touching vdd = M1001 gate b
> INNER | PASS | pex: device touching y = M1003 gate a; device touching vdd = M1001 gate b

The `.ext` agrees. The pfet with gate "a" is at x = 19, between p1 and y. The pfet with gate "b" is at x = 11, between vdd and p1.

### 3.3 Junction geometry, extracted [Meas] vs plan [Derived]

| Node | Type | Extracted area (µm²) | Plan area (λ² → µm²) | Extracted perimeter (µm) | Plan perimeter (λ → µm) | Result |
|---|---|---|---|---|---|---|
| gnd | n | 0.810 | 100 → 0.810 | 5.40 | 60 → 5.40 | PASS |
| y | n | 0.486 | 60 → 0.486 | 2.88 | 32 → 2.88 | PASS |
| y | p | 1.620 | 200 → 1.620 | 8.10 | 90 → 8.10 | PASS |
| p1 | p | 1.944 | 240 → 1.944 | 8.28 | 92 → 8.28 | PASS |
| vdd | p | 1.620 | 200 → 1.620 | 8.10 | 90 → 8.10 | PASS |

Each node is counted once, on one terminal. The output y carries 0.486 µm² of n+ and **1.620 µm² of p+** diffusion. That is 1.67 × the p+ area on the NAND2 output, because of the 40 λ pMOS [Derived]. The internal node p1, at 1.944 µm², is the largest diffusion node in the cell.

## 4. Extracted capacitance [Meas]

These values come from Magic's style `TSMC0.18um(tsmc18)from:t11b`, while the model is run T64H. This is an uncertainty, not assumed negligible.

| Coupling | .ext (aF) | Netlist (fF) |
|---|---|---|
| gnd – y | 317.464 | 0.32 |
| y – a | 227.778 | 0.23 |
| gnd – b | 181.680 | 0.18 |
| gnd – a | 181.680 | 0.18 |
| vdd – b | 178.564 | 0.18 |
| vdd – y | 165.928 | 0.17 |
| vdd – a | 123.580 | 0.12 |
| b – a | 105.756 | 0.11 |
| b – y | 82.476 | 0.08 |
| p1 – y | 17.928 | 0.02 |

**Totals per net (.ext):**

| Net | Total (fF) |
|---|---|
| y | 0.812 (netlist 0.82; rounding +8.4 aF) |
| a | 0.639 |
| b | 0.548 |
| p1 | 0.018 |

For the NAND2, y is 0.910 fF. The NOR2 output strap runs mostly over the p-well (gnd), so its largest term is gnd–y here, while for the NAND2 it was vdd–y. vdd has 1.88 fF of n-well to substrate on the ideal supply, which has no effect.

## 5. FO1 simulation

**Setup:** same as the NAND2. The 4B testbench (`04_spice/gates/nor2/nor2_tb.sp`, md5 a4e6e924…) is read only. Case a is the full 4B testbench with only the include path changed. Cases c, d and e run Run 1 only, with `inv_sch` as the load and the `i(vddl)` check added. Diffs are in `sim/make_tbs.log`.

**Truth table:** PASS (4/4) in all 5 cases [Sim].

**Case a reproduces the 4B ngspice-42 log** to every printed digit, including Run 2 [Sim].

### 5.1 Delay and transition time (ps) [Sim]; % [Derived]

| Edge (cycle 2) | a pre | c devices | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| tp A↑→Y↓ | 35.23 | 45.17 | 47.31 | 47.73 | 46.88 | +34.3 % |
| tp A↓→Y↑ (inner) | 37.82 | 46.22 | 48.55 | 49.00 | 48.07 | +28.4 % |
| tp B↑→Y↓ | **46.68** | 61.17 | **62.97** | 63.33 | 62.61 | +34.9 % |
| tp B↓→Y↑ (outer) | 44.07 | 56.78 | 58.66 | 59.02 | 58.28 | +33.1 % |
| worst tpHL | 46.68 | 61.17 | 62.97 | 63.33 | 62.61 | +34.9 % |
| worst tpLH | 44.07 | 56.78 | 58.66 | 59.02 | 58.28 | +33.1 % |
| (tpHL + tpLH)/2, worst [Derived] | 45.38 | 58.97 | 60.81 | 61.17 | 60.45 | +34.0 % |
| tfall A↑ (90–10 %) | 39.86 | 52.63 | 55.19 | 55.70 | 54.68 | +38.5 % |
| trise A↓ (10–90 %) | 56.92 | 75.23 | 78.04 | 78.68 | 77.48 | +37.1 % |
| tfall B↑ | 54.39 | 74.53 | 77.03 | 77.53 | 76.53 | +41.6 % |
| trise B↓ | 56.07 | 75.80 | 78.90 | 79.52 | 78.28 | +40.7 % |

**Findings:**
- **Worst edge:** B↑→Y↓ is still the worst edge after layout. At B↑, A is low, so the inner pMOS A stays on and the single nMOS must discharge p1 (1.944 µm² of p+) through it, as well as y [Derived from the netlist]. At A↑, the pMOS A turns off and isolates p1.
- **Junction share** of the worst-delay increase is (61.17 − 46.68) / (62.97 − 46.68) = **89 %** [Derived]. This is higher than the NAND2 (84 %) and the INV (82 %), because the wide pMOS puts 1.62 µm² of p+ on y.
- **Wiring ±20 %:** +0.57 % / −0.57 % on the worst delay [Derived].
- **Post-layout increase** is +34.9 % on the worst delay. That is more than the NAND2 (+29.0 %) and the INV (+24.6 %).
- **W&H estimate:** the 4B Run 2 estimate (ldiff = 5 λ) gave 66.56 ps worst [Sim, Est inputs]. That is 5.7 % above the extracted 62.97 ps [Derived].

### 5.2 Power and levels [Sim]

| Quantity | a pre | c | d post | e +20 % | e −20 % | d vs a |
|---|---|---|---|---|---|---|
| Pavg of the gate, 9–25 ns (µW) | **13.21** | 18.14 | **18.88** | 19.03 | 18.73 | +42.9 % |
| idd_avg (µA) | −7.338 | −10.08 | −10.49 | −10.57 | −10.41 | |
| iddl_avg, load supply (µA) | not measured | −1.238 | −1.261 | −1.265 | −1.256 | |
| VOH / VOL (V) | 1.800 / 3.8e-7 | 1.800 / 1.3e-7 | 1.800 / 9.8e-8 | | | |
| Worst non-switching glitch, A↑ in AB 01 (V) | 0.0714 | 0.0667 | 0.0709 | 0.0717 | 0.0701 | |

The load current stays on VDDL (about 1.26 µA), so it is out of the gate's power. The glitch is essentially unchanged [Sim].

Waveforms: `fo1_pre_vs_post_nor2_run1.png`, rendered from `sim/fo1_pre_vs_post_nor2.svg`.

## 6. File safety

| Check | Result |
|---|---|
| Runner manifest of the whole of vlsi_pro, before and after | **ALL 699 UNCHANGED**; `md5_diff.txt` is empty [Meas]. The 699 includes the NAND2 run folder written just before. |
| TSMC_180nm.txt, before and after | b67f9cb3…, both times |
| SCN6M_DEEP.09.tech27, before and after | 872a6ec0…, both times |
| Approved plan 65a3d5ea…, 4B testbench a4e6e924…, `inv.mag` ee2d7da1… | Unchanged |

The cloud-copy note about `cells_4f.sp` (identical content, PC untouched) is in the NAND2 report, section 6.

## 7. Uncertainties and open items

The open items are the same as for the NAND2:
1. **t11b vs T64H:** an uncertainty, not assumed negligible. Case e bounds only the wiring part.
2. **E0-6 (gate edge in PS/PD for BSIM3v3.2):** still open. It matters more here, because junctions are 89 % of the delay increase. The p1 perimeter is 92 λ, of which 80 λ face the gates.
3. **Load:** the FO1 load is the schematic inverter.

## 8. Numbers to quote

| Quantity | Pre-layout | Post-layout | Change |
|---|---|---|---|
| Worst tp (B↑→Y↓) | 46.68 ps | 62.97 ps | +34.9 % |
| tpHL worst | 46.68 ps | 62.97 ps | |
| tpLH worst | 44.07 ps | 58.66 ps | |
| Pavg | 13.21 µW | 18.88 µW | +42.9 % |

Additional numbers:
- Devices-only (case c): 61.17 ps / 18.14 µW
- Wiring ±20 %: 63.33 / 62.61 ps
- Area: 24.36 µm²
