# Step 5C: INV layout results, run 1 (for review)

**Bhargav Sai N, 2025102032.** Run by Bhargav in WSL on 2026-11-08. Environment: Ubuntu 26.04.1, Magic 8.3.105, ngspice-45.2, netgen-lvs 1.5.133, Python 3.14.4.

Command used: `run_inv_5c.sh` in draw mode. All raw outputs are in `05_magic/cells/inv/run1_draw/`.

**Labels:**
- **[Meas]:** read from a Magic, Netgen or CIF output file.
- **[Sim]:** an ngspice `.meas` result.
- **[Derived]:** arithmetic on the values above.
- **[Est]:** a hand estimate.
- **[Assump]:** an assumed factor.

NAND2 and NOR2 have not been started.

## 1. Summary

| Check | Result | Evidence |
|---|---|---|
| Drawn geometry = approved rev-1 table | **PASS**: 0 differing λ squares on the well, active and metal1 planes; 4 ports in order | `verify/mag_vs_plan.log` |
| DRC | **0 errors** [Meas] | `magic/inv_drc.log` |
| DRC engine self-test | **PASS**: a deliberate 1λ poly line gave 1 error | `magic/inv_drc_selftest.log`, `inv_magic.log` |
| Generated contact cuts = plan | **PASS**: 12 active cuts and 1 poly cut, all 2×2 λ, at the planned positions | `verify/cif_cuts.log` |
| Ports | `.subckt inv in out vdd gnd`, the same as `cells_4f.sp` | `magic/inv_lvs.spice`, `inv_pex.spice` |
| Netgen LVS | **"Circuits match uniquely."** 2 devices, 4 nets, pin lists equivalent | `lvs/inv_lvs_netgen.out` |
| Independent device comparison (D8) | **PASS**, 0 failed checks | `verify/device_compare.log` |
| Junction geometry vs hand calculation | **Exact match** (table in section 3) | `verify/device_compare.log` |
| Model-name mapping (D5) | Only the model name changed, on 2 lines per netlist | `verify/map_lvs_diff.log`, `map_pex_diff.log` |
| FO1 delay, pre → post | **29.34 → 36.55 ps (+24.6 %)** [Sim] | `sim/sim_summary.md` |
| FO1 power, pre → post | **8.479 → 11.387 µW (+34.3 %)** [Sim] | `sim/sim_summary.md` |
| Existing files | Tech md5s unchanged (b67f9cb3…, 872a6ec0…); **all 549 files unchanged** | `env.log`, `md5_diff.txt` (empty) |

Cell size: bounding box (0,0)–(24,94) λ = 2.16 × 8.46 µm = **18.27 µm²** [Meas, `BBOX` line in `inv_magic.log`].

## 2. Layout

![INV layout](inv_layout_run1.png)

`inv_layout_run1.png` is drawn from the saved `inv.mag`, with the cuts taken from `inv.cif` (`make_inv_layout_fig.py`). It is not a Magic screenshot. For the report screenshot, open the cell in the Magic GUI (section 7).

Paint log [Meas, `inv_magic.log`]:
- All 19 rectangles were painted in order with no `ERR` line.
- The four labels and ports were made in the order `in, out, vdd, gnd`.

Drawn areas [Meas, `mag_vs_plan.log`]:
- Gate area: nMOS 20 λ² (2 × 10) and pMOS 40 λ² (2 × 20).
- S/D diffusion beside each gate is 1 λ, plus the 4 λ contact, which gives the planned 5 λ.

## 3. Extraction and connectivity [Meas, `magic/inv_pex.spice`]

```
.subckt inv in out vdd gnd
M1000 out in gnd gnd nfet w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.405p ps=2.7u
M1001 out in vdd vdd pfet w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.81p ps=4.5u
```

Connectivity:
- Gates on `in`, both drains on `out`.
- nMOS source and bulk on `gnd`; pMOS source and bulk on `vdd`.
- The bulks are the labelled nets, as E0 variant C intended (E0-1).
- There are no other nodes, so no floating well.

| Device | W | L | AS = AD extracted | Hand | PS = PD extracted | Hand |
|---|---|---|---|---|---|---|
| nMOS | 0.90 µm | 0.18 µm | 0.405 µm² | 0.405 µm² | 2.70 µm | 2.70 µm |
| pMOS | 1.80 µm | 0.18 µm | 0.81 µm² | 0.81 µm² | 4.50 µm | 4.50 µm |

- Extracted values are [Meas]; hand values are [Derived], from plan rev 0 §5.
- PS = 2(5 + W) λ: Magic counts the gate-side edge, as in E0.

### Wiring and coupling capacitance [Meas, `.ext`, aF; E0-2]

| Pair | .ext (aF) | ext2spice netlist |
|---|---|---|
| out–vdd | 249.844 | 0.25 fF |
| out–gnd | 224.389 | 0.22 fF |
| out–in | 82.476 | 0.08 fF |
| in–gnd | 181.680 | 0.18 fF |
| in–vdd | 154.444 | 0.15 fF |

Totals [Derived]:
- Net `out`: **556.7 aF** in the .ext file vs 0.55 fF in the netlist, a rounding loss of 6.7 aF (1.2 %).
- Net `in`: 418.6 aF vs 0.41 fF (−8.6 aF).

Substrate capacitance on `in` and `out` is ≈ 0, because every wire capacitor lands on a well, and so on `gnd` or `vdd`. The `vdd` node carries 1414 aF of n-well capacitance, which is a supply node and does not switch.

## 4. LVS

**Netgen** [Meas, `lvs/inv_lvs_netgen.out`]: extracted `inv_lvs.spice` vs `verify/inv_ref.spice`.
- `inv_ref.spice` is generated from `cells_4f.sp` lines 18–21, with the X wrappers flattened to `nfet`/`pfet` and W = 0.9/1.8 µm, L = 0.18 µm.
- Result: nfet 1 = 1, pfet 1 = 1, nets 4 = 4.
- "Netlists match uniquely", "Cell pin lists are equivalent", "Circuits match uniquely".
- W and L were compared with a 0.1 % tolerance. AS/AD/PS/PD were excluded from the Netgen comparison and checked by the device comparison instead.
- One benign console warning: `netgen command 'global' use fully-qualified name`.

**Device comparison** [Meas, `verify/device_compare.log`]: 0 failed checks. It covered:
- port order
- device count and type
- gate, source/drain pair and bulk of each device
- W and L
- AS, AD, PS and PD against the hand calculations

## 5. FO1: pre-layout vs post-layout [Sim, ngspice-45.2]

All cases use the Step 4A testbench (`04_spice/inverter/inverter_tb.sp`) unchanged: input pulse with 50 ps edges and a 4 ns period, FO1 load inverter on VDDL, `.tran 1p 21n`, measured on the 3rd period, power from I(VDD) over 5–21 ns. The diffs in `sim/make_tbs.log` show the only edits:
- the `.include` path
- including the extracted netlist
- the load inverter renamed `inv_sch`, with ports `a y vp vn`
- one extra `.meas` of I(VDDL)

The rename is needed because the extracted netlist declares `.global Vdd Gnd`. A load port named `vdd` could otherwise be tied to the DUT supply. I(VDDL) = −1.10 µA in every post case, which confirms the load is on VDDL.

| Quantity | 4A log (ngspice-42) | **a**: pre, rerun | **c**: extracted devices only | **d**: full extraction | **e**: wire C ×1.2 | **e**: wire C ×0.8 | d vs a |
|---|---|---|---|---|---|---|---|
| tpHL (ps) | 27.36 | 27.36 | 33.10 | **34.35** | 34.60 | 34.10 | +25.5 % |
| tpLH (ps) | 31.31 | 31.31 | 37.33 | **38.74** | 39.02 | 38.46 | +23.7 % |
| **tpd (ps)** | 29.34 | **29.34** | 35.22 | **36.55** | 36.81 | 36.28 | **+24.6 %** |
| trise 10–90 % (ps) | 45.75 | 45.75 | 55.32 | 57.21 | 57.59 | 56.83 | +25.0 % |
| tfall 90–10 % (ps) | 37.20 | 37.20 | 44.24 | 45.71 | 46.00 | 45.41 | +22.9 % |
| **Pavg DUT (µW)** | 8.479 | **8.479** | 10.89 | **11.387** | 11.49 | 11.29 | **+34.3 %** |

Notes on the table:
- VOH = 1.8 V and VOL ≈ 1e-8 V in every case.
- **E0-4 (same ngspice):** case a in ngspice-45.2 reproduces the 4A ngspice-42 numbers to every printed digit. So the pre/post difference is the layout, not the simulator.

![FO1 waveforms](fo1_pre_vs_post_run1.png)

In the figure, blue is case a and red is case d. Rendered from `sim/fo1_pre_vs_post.svg`.

### Why post-layout is slower and uses more power

Case c adds only the extracted AS/AD/PS/PD; case d also adds the wiring capacitors. Splitting the change between them [Derived]:

| Source | Δtpd | Share of the delay increase | ΔP | Equivalent switched C = ΔP / (V²f), V = 1.8 V, f = 250 MHz |
|---|---|---|---|---|
| Junction (diffusion) capacitance, a → c | +5.88 ps | **82 %** | +2.41 µW | 2.98 fF |
| Wiring capacitance, c → d | +1.33 ps | 18 % | +0.50 µW | 0.61 fF |
| Total | +7.21 ps | | +2.91 µW | 3.59 fF |

1. **The Step 4A schematic had no diffusion capacitance** (AS = AD = PS = PD = 0, which is why BSIM3 printed the "Pd = 0 is less than W" warnings). The layout adds the two drain junctions on `out`. The source junctions sit on the rails and do not switch.
   - The zero-bias drain junction capacitance on `out` is about **3.46 fF** [Est, from the model file]:
     - nMOS: AD·CJ = 0.392 fF; (PD − W)·CJSW = 0.452 fF; W·CJSWG = 0.297 fF.
     - pMOS: 0.949 fF, 0.606 fF and 0.760 fF.
   - The power gives an effective 2.98 fF. That is smaller, as expected, because a reverse-biased junction has less capacitance than at zero bias.
   - The split of PS into a sidewall part and a gate-edge part (CJSWG) is the BSIM3v3.2 convention. It agrees with ngspice's "Ps is less than W" warning, which implies PS includes the gate edge. **E0-6 (checking this against the BSIM3v3.2 manual) is still open, so the 3.46 fF is [Est].**
2. **Wiring capacitance** on `out` is 0.557 fF [Meas]. The 0.61 fF from power agrees within the rounding and Miller effects. It is small because the cell is only 24 λ wide.
3. **Power rises more than delay** (34 % vs 25 %). Power scales with all the switched capacitance. Delay also depends on the load gate capacitance and the input slope, which do not change.

### Extraction / model run mismatch (t11b vs T64H): sensitivity, not a correction

Wiring capacitors scaled by ±20 % [Assump] move tpd by **+0.26 / −0.27 ps (±0.7 %)** and power by **±0.9 %** [Derived]. The junction capacitance, the larger effect, comes from the model (T64H), so this mismatch does not affect it. The real size of the mismatch remains **unquantified**, because the parametric data of the two runs is not available.

## 6. Limitations and things I noticed

- **`drc listall why` is empty in batch mode, even for the self-test cell that had 1 error.** So the per-rule list cannot be used as evidence. The DRC evidence is the count (0), backed by the self-test that proves the count works. The empty `Magic` and `DRC style` fields in the DRC log headers are cosmetic: those commands returned nothing in `-dnull` mode.
- The post-layout logs still show "Pd/Ps = 0 is less than W". These come from the schematic load inverter, which keeps the Step 4A sizing with no diffusion geometry, as in 4A. ngspice checks each model once.
- The plot titles and `curplottitle` inside the generated testbenches are still the Step 4A ones, because those lines were deliberately left unchanged.
- The post-layout load is still a schematic inverter, so its own wiring and junction capacitance at `out2` are not included. That matches the 4A conditions.

## 7. Screenshots for the report (yours to take)

1. **Magic layout**, from WSL. Quit without saving, so that the run file stays unchanged:
   ```
   cd "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/inv/run1_draw/magic"
   magic -T ../../../../../SCN6M_DEEP.09.tech27 inv
   ```
   For a clean view, type `expand` and `see allSame`.
2. **Waveform with a Step 5C title**, run in `run1_draw/sim/d_post_pex` with `ngspice tb.sp`, then:
   ```
   plot v(in) v(out) xlimit 8.9n 11.3n title 'Bhargav-2025102032-Step5C-inv-post-layout'
   ```

## 8. Files

New files:
- `05_magic/cells/inv/scripts/` (13 files)
- `05_magic/cells/inv/run1_draw/` (written by your run)
- `05_magic/cells/inv/report/`: this report, `inv_layout_run1.png`, `fo1_pre_vs_post_run1.png`, `make_inv_layout_fig.py`

No existing file was modified.

## 9. Decisions for you

| # | Question | Recommendation |
|---|---|---|
| C1 | Accept `run1_draw/magic/inv.mag` as the project INV cell | Yes. It passes DRC, LVS and the device check, and equals the approved rev-1 plan. |
| C2 | Which FO1 numbers to quote | Pre 29.34 ps / 8.479 µW (case a) and post 36.55 ps / 11.387 µW (case d), with case c to show the junction-capacitance share and the ±20 % line as the wiring-cap uncertainty. |
| C3 | E0-6 (BSIM3 gate-edge perimeter) | Check the BSIM3v3.2 manual before the 3.46 fF estimate goes into the report. The simulated numbers do not depend on it. |
