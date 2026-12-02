# Step 5B / E0 results: technology load, lambda, device names, substrate, minimum-inverter extraction

**Bhargav Sai N, 2025102032.** Run by Bhargav in WSL on 2026-11-08 (Ubuntu 26.04.1, Magic 8.3.105, ngspice-45.2). The original `SCN6M_DEEP.09.tech27` was used in place.

**Labels:**
- **[Meas]** is read from a Magic output file in `05_magic/e0/run2/`.
- **[Derived]** is arithmetic on [Meas] values.
- **[Interp]** is my interpretation, which still needs confirmation by a later run.

No project cell was drawn. The three inverters below are throwaway test structures (Wn = Wp = 4λ), not the INV that Bhargav will draw.

## 0. Runs

| Run | Files | Result |
|---|---|---|
| 1 | `e0/e0_run.sh`, `e0/e0_check.tcl` → `e0/e0_*.log` | Stopped at the first line: `invalid command name "clock"`. Magic's Tcl has no `clock`. Nothing was drawn. The tech file loaded (console log). |
| 2 | `e0/e0_run_v2.sh`, `e0/e0_check_v2.tcl` → `e0/run2/*` | Completed, exit code 0. The only change from run 1 is that the `clock` timestamps were removed. The run-1 files were left unchanged. |

Tech-file md5 before and after both runs was `872a6ec078766e6bdc6affaa2c8690d7`, unchanged. TSMC md5 was `b67f9cb3…`, also unchanged. [Meas, `e0_env.log`]

## 1. Technology loading [Meas]

| Check | Result | Source |
|---|---|---|
| File actually loaded | `tech filename` = `../../../SCN6M_DEEP.09.tech27`, the root original, loaded by `-T` with a relative path. The path with the space in `/mnt/c/Sem 3/` worked. | `e0_check.log` |
| Tech name / version | `scmos`, `2001a {SCMOS: Submit as technology.lambda: SCN6M_DEEP.09 [to process: TSMC18]}` | `e0_check.log` |
| Active styles | CIF output `lambda=0.09(p)`, CIF input `lambda=0.09(p)`, extract `TSMC0.18um(tsmc18)from:t11b`, DRC `default` | console log |
| Load messages | 1 × "line 13178: section drc: OK types "space" in more than one plane. Assuming same plane (active) as edge." 6 × "Contact size value ignored (using GDS generation rules)." **0 errors.** | console log |
| Commands missing in 8.3.105 | `units` (and the Tcl `clock`) | `e0_check.log` |

[Interp] The line-13178 message comes from the "Poly spacing to Diffusion" rule (MOSIS #3.5). Magic resolves it by checking that rule on the active plane, which is where diffusion is. The "contact size ignored" messages mean contact cuts are written by the CIF/GDS `squares` rules (2λ cut, 4λ pitch) rather than by the `contact` section. Neither message changes DRC on the layers we use. This interpretation should be confirmed when the first real cell with a poly contact next to diffusion passes DRC.

## 2. Lambda = 0.09 µm: three independent checks [Meas → Derived]

Test: one 2λ × 2λ poly square (`e0_box.mag`: `rect 0 0 2 2`).

| Output | Raw value | Converted |
|---|---|---|
| CIF (`e0_box.cif`) | `DS 1 2 4;` → 0.5 centimicron per unit. `L CPG; B 36 36 18 18;` | 36 × 0.5 = 18 cµm = **0.18 µm** square, on the poly mask layer CPG |
| GDS (`e0_box.gds`, hex) | database unit 1e-9 m, user unit 1e-3. Boundary corners (0,0)–(180,180) | **180 nm × 180 nm** |
| Extraction (`e0_inv_*.ext`) | `scale 1000 1 9` | 9 centimicrons per λ = **0.09 µm/λ** |
| ext2spice | gate drawn 2λ long, 4λ wide | `l=0.18u w=0.36u` |

**Conclusion: λ = 0.09 µm, and a 2λ gate is written as 0.18 µm with no bias.** This matches the project λ and the L = 0.18 µm of every Step 4 netlist. [Derived]

## 3. The three test inverters

All three share one body (coordinates in λ):
- nMOS: ndiff 12 × 4; gate at x = 5..7; ndc contacts at both ends.
- pMOS: the same at y = 16..20, inside an n-well with 6λ overlap.
- Poly: 3λ end-caps, and a poly contact for the input.
- Metal1: rails at y = −12..−8 (gnd) and 28..32 (vdd), with labels and ports `in out gnd vdd`.

| Variant | Ties | DRC [Meas] | Bounding box [Meas] |
|---|---|---|---|
| A | none | **0 errors** | (−10,−12)–(18,32) = 28 × 44 λ |
| B | n-well tie (nsc → vdd), p-substrate tie (psc → gnd), no p-well | **0 errors** | 29 × 44 λ |
| C | as B, plus a p-well drawn under the nMOS and the p-tie | **0 errors** | 29 × 44 λ |

(These are test structures. Their size says nothing about the real INV.)

## 4. Device names and bulk (substrate) connections [Meas]

| Variant | pMOS line | nMOS line | What it shows |
|---|---|---|---|
| A | `M1000 out in vdd w_n6_10# pfet` | `M1001 out in gnd Gnd nfet` | **The n-well floats** as its own node `w_n6_10#`. The nMOS bulk goes to the **global default `Gnd`**, not to the labelled `gnd`. |
| B | `… vdd vdd pfet` | `… gnd Gnd nfet` | The n-well tie works: pMOS bulk = `vdd`. The nMOS bulk is **still the global `Gnd`**, even with the p-tie, because no p-well region is drawn. |
| C | `… vdd vdd pfet` | `… gnd gnd nfet` | **Both bulks are explicit labelled nets** (`vdd`, `gnd`). |

Every netlist starts with `.global Vdd Gnd`.

**Findings:**
1. **Device names are `nfet` / `pfet`**, as predicted from the tech file. The model file defines `CMOSN` / `CMOSP`, so the approved D5 rename script is required.
2. **A substrate convention is required.** Without ties the n-well floats (A). Without a drawn p-well the nMOS bulk becomes a global `Gnd` that is a different net from the labelled `gnd` (A, B). Only variant C gives 4-terminal devices whose bulks match the reference netlist (nMOS bulk = gnd, pMOS bulk = vdd). Netgen LVS compares all four terminals, so this matters.
3. **Name collision.** ngspice is case-insensitive, so it treats `Gnd`/`gnd` and `Vdd`/`vdd` as the same node. ngspice also treats the name `gnd` as ground (node 0). In ngspice, variant B would therefore *look* correct even though its nMOS bulk is not connected to the `gnd` net in the layout. That error would only show up in LVS, or in the full CLA, where `vddl` is separate. This is a further reason to use the C convention, and to check bulks in the device-list comparison (D8).

## 5. Extraction contents [Meas → Derived]

**Junction geometry is written for each device.** The value is `ad = as = 0.162p`, `pd = ps = 1.62u` for a 4λ-wide device.
- Check: the source/drain region is 5λ × 4λ (the 4λ contact plus 1λ to the gate) = 20λ² × 0.0081 µm²/λ² = **0.162 µm²** ✓.
- Perimeter: 2 × (5 + 4) λ = 18λ = **1.62 µm** ✓. [Derived]
- The perimeter includes the gate-side edge. How BSIM3v3.2 treats the gate-edge part (CJSWG) has to be checked before diffusion capacitance is quoted. **Open item, not assumed.**

**Wiring and coupling capacitances.** In variant C, which has explicit bulks:

| Pair | Value |
|---|---|
| in–out | 54.98 aF |
| in–vdd | 116.63 aF |
| in–gnd | 116.63 aF |
| out–vdd | 68.86 aF |
| out–gnd | 68.86 aF |

[Meas, `.ext`, in aF]
- In B the same totals appear, but split between `gnd` and the global substrate `Gnd`. For example, out: 41.24 aF to gnd + 27.62 aF to substrate = 68.86 aF. [Derived] So B and C carry the same capacitance; only the node it lands on differs.
- **Precision loss in ext2spice:** the SPICE files print these capacitances rounded to 0.01 fF (`0.05fF`, `0.07fF`, `0.12fF`). For small cells that is up to about ±10–20 % rounding on each capacitor [Derived: ±0.005 fF on 0.03–0.07 fF]. The `.ext` file keeps aF resolution.

**Mode check.** `ext2spice lvs` output has no capacitors, and the `pex` output (`cthresh 0`) has all of them, as intended.

## 6. Fabrication-run mismatch: an uncertainty, not assumed negligible

E0 confirms that the two kinds of capacitance come from different sources:
- **Wiring and coupling capacitance** come from the extract style `TSMC0.18um(tsmc18)from:t11b` (MOSIS run T11B).
- **Junction and gate-overlap capacitance** come from the BSIM3 model's CJ/CJSW/CJSWG/CGDO, which is `LOT: T64H`.

The parametric test data of the two runs is not in the project folder, so **the size of the difference cannot be measured from available evidence**. It will be reported as an unquantified uncertainty.

Proposed way to bound its effect (not a correction): rerun the post-layout delay with only the extracted wiring capacitances scaled by a stated factor (for example ±20 %) and report how much t_pd moves. This answers "how sensitive is the result to the wiring-cap data", which the report can state honestly. The factor itself would be an assumption [Assump], and it would be labelled so.

## 7. Decisions needed before any cell is drawn

| # | Question | Recommendation |
|---|---|---|
| E0-1 | Substrate convention for every cell | **Variant C**: draw the p-well under all nMOS, and put an n-well tie and a p-substrate tie in every cell. All bulks then become explicit `vdd`/`gnd` and match the reference netlist. (C passed DRC with 0 errors.) |
| E0-2 | Capacitance precision | Keep the ext2spice netlist for simulation, and also total each net's capacitance from the `.ext` file (aF resolution) in the comparison script. Report both, and report the rounding difference. |
| E0-3 | Port order | Use `port make` in the `cells_4f.sp` pin order (INV: `in out vdd gnd`), so the extracted `.subckt` drops straight into the Step 4 testbenches. E0 shows the port numbers follow the order of `port make`. |
| E0-4 | ngspice version (WSL 45.2 vs container 42 used in 4A–4F) | For a fair pre/post comparison, run pre- and post-layout netlists **in the same ngspice**. Either rerun the Step 4 reference testbenches in WSL 45.2 alongside, or run post-layout in container ngspice-42 (only the generated netlists and testbenches would go there, never the tech file). |
| E0-5 | Install `netgen-lvs` in WSL (`sudo apt install netgen-lvs`; **not** `netgen`) | Needed before the first LVS. Needs your permission. |
| E0-6 | BSIM3 PS/PD gate-edge handling | Check against the BSIM3v3.2 manual before quoting junction capacitance. |
