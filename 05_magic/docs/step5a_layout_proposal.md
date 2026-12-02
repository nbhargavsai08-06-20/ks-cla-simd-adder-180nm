# Step 5A: MAGIC layout and physical-verification readiness proposal

**Bhargav Sai N, 2025102032.** Proposal only, written 2026-11-08. Nothing in this step has been drawn, extracted, simulated or installed. No existing file was changed (Section 10 gives the proof).

**Labels used:**
- **[TechFile Lnnnn]:** read directly from `SCN6M_DEEP.09.tech27` at line nnnn.
- **[Model]:** read from `TSMC_180nm.txt`.
- **[Handout]:** from the project handout, Part I.
- **[B1 §x]:** Weste and Harris, *CMOS VLSI Design*, 4th edition.
- **[Derived]:** arithmetic on the values above.
- **[Sim-4x]:** an earlier NGSPICE result.
- **[Est]:** an estimate, not a result.
- **[Unverified]:** needs a tool run before it can be stated as fact.

---

## 1. Technology compatibility findings

### 1.1 What the tech file describes

| Item | Finding | Source |
|---|---|---|
| Tech name | `scmos` | [TechFile L2–4] |
| Description | "SCMOS: Submit as technology.lambda: SCN6M_DEEP.09 [to process: TSMC18]" | [TechFile L8] |
| Origin | "tech-file originally from MOSIS", format `version 2001a` | [TechFile L1, L7] |
| Rule set | MOSIS **Scalable CMOS, DEEP variant** (the rule messages cite "Mosis #x.y" rule numbers). Six metals (m1–m6), plus MIM, poly resistor and fill layers. | [TechFile L11–34, DRC section L12882–13915] |
| Target process | TSMC 0.18 µm, through MOSIS | [TechFile L8; extract style name "TSMC0.18um(tsmc18)from:t11b" L13918] |
| Well style | Both `nwell` and `pwell` types exist. The extractor's default substrate node is `Gnd!` for nfets and `Vdd!` for pfets. | [TechFile L36ff, `fet` lines in the extract section] |

[B1 §3.3.3] explains the status of these rules. MOSIS offers three scalable rule sets, SCMOS, SUBM and DEEP, each more conservative than the last, and DEEP is the one that supports feature sizes down to 180 nm. So this file is the textbook-recognised scalable rule set for a 180 nm TSMC flow. It is not TSMC's own (micron) rule deck.

### 1.2 Is the lambda 0.09 µm?

Every place in the file that defines a scale agrees on **λ = 0.09 µm**:

| Where | Text | Meaning |
|---|---|---|
| GDS/CIF output styles | `style lambda=0.09(p)` … `scalefactor 09` | [TechFile L520–521, all later output styles] 1 λ = 9 centimicrons = 0.09 µm |
| CIF input styles | `style lambda=0.09(p)` … `scalefactor 09` | [TechFile L2405–2406] |
| Extraction | `lambda 9`, `cscale 1` | [TechFile L13919–13920] 1 λ = 9 centimicrons = 0.09 µm |
| Poly mask layer (CPG) | `layer CPG poly,…,nfet,pfet` with no grow or shrink | [TechFile L657] |

The poly layer has no shrink, so the drawn gate of 2 λ becomes a 0.18 µm mask gate. That matters because [B1 §1.5.3, footnote 3] warns that some 180 nm lambda rule sets use λ = 0.10 µm and then shrink the gate by 20 nm when making masks. **This file is not one of those.** It uses 0.09 µm with no gate bias. This is consistent with the project's λ = 0.09 µm and with `L = 2λ = 0.18 µm` in every Step 4 netlist. [Derived]

The contact-cut geometry agrees as well. The `squares 09 18 36` lines give a 1 λ border, a 2 λ cut (0.18 µm) and a 4 λ cut pitch. [TechFile L649–650]

**Still [Unverified]:** that Magic itself reports this scale when it loads the file. Check E0 in Section 4.1 confirms it with `cif ostyle`, and by drawing a 2 λ box and reading its size in µm.

### 1.3 Key design rules (values in λ, read from the file, not invented)

| Rule | Value (λ) | µm [Derived] | Source |
|---|---|---|---|
| Poly width (= minimum L) | 2 | 0.18 | [TechFile L12911] |
| Poly spacing (over field) | 3 | 0.27 | [L13160] |
| Gate-to-gate spacing (poly over active) | 4 | 0.36 | [L13169] |
| Poly extension past the gate (end-cap) | 3 | 0.27 | [L13172] |
| Diffusion extension past the gate | 4 | 0.36 | [L13175] |
| Poly to unrelated diffusion | 1 | 0.09 | [L13178] |
| Active (diffusion) width | 3 | 0.27 | [L12896] |
| Active spacing | 3 | 0.27 | [L13109] |
| Diffusion contact tile (2 λ cut + 1 λ surround) | 4 | 0.36 | [L12947] |
| Poly contact tile | 4 | 0.36 | [L12926] |
| Spacing between contact tiles | 2 | 0.18 | [L13331] |
| Gate to diffusion-contact tile | 1 | 0.09 (2 λ to the cut) | [L13394] |
| Metal1 width / spacing | 3 / 3 | 0.27 / 0.27 | [L12980, L13409] |
| Metal2 width / spacing | 3 / 4 | 0.27 / 0.36 | [L13010, L13436] |
| m1–m2 via tile (m2c) | 5 | 0.45 | [L12986] |
| Metal3 spacing | 4 | 0.36 | [L13469] |
| N-well width | 12 | 1.08 | [L12884] |
| N-well overlap of p-diffusion | 6 | 0.54 | [L13121] |
| N-well to n-diffusion | 6 | 0.54 | [L13112] |
| n-diffusion to p-diffusion | 12 | 1.08 | [L13118] |
| Same-potential well spacing | 6 | 0.54 | [L13091] |
| Select overlap of diffusion | 2 | 0.18 | [L13262] |
| Bent transistors | not allowed | n/a | [L13857] |

These numbers are the published MOSIS SCMOS DEEP values (for example, poly 2 / poly spacing 3 / gate spacing 4 / diffusion contact cut 2 / metal1 3/3). **The project's smallest device, 10 λ = 0.9 µm, is far above the 3 λ minimum active width, so no approved transistor size is limited by DRC.** [Derived]

### 1.4 Extraction data in the file, and how it matches the model

| Item | File value | Check [Derived] | Source |
|---|---|---|---|
| Metal1 area cap | 0.3159 aF/λ² | ÷ 0.0081 µm²/λ² = **39 aF/µm²**, a plausible M1-to-substrate value at 180 nm | [L14016] |
| Poly area cap | 0.825 aF/λ² | **102 aF/µm²** | [L14005] |
| Sheet R (mΩ/□) | poly 7700, ndiff 6700, pdiff 7500, m1/m2/m3 80, m6 40 | 7.7 Ω/□ silicided poly, 0.08 Ω/□ metal: plausible for silicided 180 nm | [L13946–13958] |
| Contact R | ndc 12 Ω, pdc 12.5 Ω, pc 10.8 Ω, m2c 5.68 Ω | n/a | [L13960–13965] |
| Diffusion junction and gate-overlap caps | **commented out: "MODEL HANDLES THIS"** | Magic will **not** add diffusion area or perimeter caps or gate overlap. It writes AS/AD/PS/PD on each device, and the BSIM3 model computes them. | [L13975–14002] |
| Device names written | `nfet` and `pfet` | **Does not match** the model names `CMOSN` and `CMOSP`. See risk R3. | [extract `fet` lines] |

The model file has what the "MODEL HANDLES THIS" scheme needs. It defines CJ, CJSW, CJSWG, MJ, PB, CGDO and CGSO for both devices (NMOS CJ = 9.69e-4 F/m², CJSW = 2.51e-10 F/m, CGDO = 7.08e-10 F/m; PMOS CJ = 1.17e-3, CJSW = 2.24e-10, CGDO = 6.32e-10). [Model] Its geometry terms are XL = 0, XW = -1e-8, LINT = 1.57e-8 / 3.03e-8 (n/p) and WINT = 7.9e-10 / 0. Drawn L = 0.18 µm from Magic therefore gives the same effective L as the Step 4 netlists. [Derived]

**Important consequence.** Steps 4A–4F used `ldiff = 0` (AS = AD = PS = PD = 0) [Sim-4A…4F]. The extracted netlists will be the first time junction capacitance appears. Post-layout delays are therefore expected to rise from **two** sources, wiring and junctions, and the report will separate them (Section 4.5).

**Provenance mismatch.** The extraction caps are labelled "from:t11b", one MOSIS TSMC18 run. The model file is from run "LOT: T64H" [Model, line 2]. Both runs are the same TSMC 0.18 µm process, so the mismatch is small, but it is an inconsistency and the report will state it.

### 1.5 Can it legitimately be used?

**Yes, with stated limits.**
1. The handout names this exact file for MAGIC [Handout, general instruction 2], and the model file for NGSPICE.
2. Its λ (0.09 µm), its minimum gate (0.18 µm, no bias) and its target process (TSMC 0.18 µm) agree with the project and with the model file. Sections 1.2–1.4 give the evidence.
3. **Limit:** passing DRC in this file means passing the MOSIS **scalable DEEP** rules, not TSMC's native sign-off deck. The scalable rules are deliberately more conservative [B1 §3.3.3], so layouts will be somewhat larger than a native-rule layout. This is acceptable and normal for a course project, and the report will say so.

### 1.6 Evidence still missing (to collect in Step 5B check E0, not assumed)

| # | Missing evidence | How to get it |
|---|---|---|
| M1 | That Magic 8.3 (container) and Bhargav's WSL Magic both load this 2001a/tech27 file without errors, and which `extract style` and `cif ostyle` are active | Load log from `magic -dnull -noconsole -T …` (E0) |
| M2 | That Magic's internal scale really is 0.09 µm/λ | Draw a 2λ×2λ box, `cif ostyle`, `box` in µm (E0) |
| M3 | That ext2spice writes `nfet`/`pfet` and AS/AD/PS/PD, and how the substrate and well nodes are named (`Gnd!`, `Vdd!` or labelled nets) | Extract a minimum inverter (E0) |
| M4 | The official MOSIS SCMOS rule document (rev. 8.00, DEEP) | Not in `Reference books` or `Research papers`. The table above is read from the tech file, cross-checked only against [B1 §1.5.3 / §3.3.3]. The PDF would let the rules be cited from a primary source. |
| M5 | Bhargav's WSL Magic version, and any `.magicrc` in `~/vlsi_assign2` | Not reachable from here. Bhargav runs `magic --version`. |
| M6 | Whether the old `~/vlsi_assign2` examples were made with this tech file | Not inspected (WSL is not reachable). Memory notes they "may have mistakes", so they are **not** used as a reference. |

---

## 2. Existing files inspected (all read-only)

| File | What was taken from it |
|---|---|
| `Project_handout.pdf` | I.5 layout of **each block** with post-layout comparison. I.7 floorplan with horizontal and vertical pitches. I.8 layout of the **complete circuit** with a schematic-vs-post-layout table. I.9 post-layout t_pd,max. I.10 post-layout f_max = 1/(t_pd,max + t_setup + t_hold). I.11 post-layout power and PDP. Each Sum drives a 20λ/10λ, L = 2λ inverter. Part II needs **layout** of two CLA instances plus the gating cell. |
| `context.txt` | TA notes: **stick diagrams are mandatory**; the mid-evaluation (Nov 14–16) covers "progress on SPICE and MAGIC layout"; WSL workflow `magic -T SCN6M_DEEP.09.tech27`, `extract all`, `ext2spice -c`. |
| `SCN6M_DEEP.09.tech27` | Section 1 (read in place on the PC, never copied). |
| `TSMC_180nm.txt` | Model names, junction and overlap parameters, LINT/XL (read in place). |
| `01_literature_review/lit_review_and_architecture.md` | Candidate B static-CMOS Kogge-Stone was chosen partly for its regular layout ([P2] Brent-Kung); regular rows support I.7 pitches. |
| `02_verilog/docs/step2_architecture_review.md` (from memory record) | Frozen polarity plan L0 NAND/XNOR → L1 OAI/NOR → L2 AOI/NAND → L3 OAI. |
| `04_spice/cla4/lib/cells_4f.sp` | Exact topology and sizes of all 8 leaf cells (Section 3.1). |
| `04_spice/cla4/lib/cla4_core.sp` | 25-cell core hierarchy: 9 OAI21, 5 NAND2, 3 AOI21, 3 NOR2, 2 XNOR2C, 2 XOR2C, 1 INV = 146 T. |
| `04_spice/cla4/cla4_report.md`, `step4f_proposal_rev1_F3.md` | 300 T [Derived, pre-layout]. Loads: Sum Q → 20/10 handout inverter; Cout Q → FO1 [Assump]; 5 load inverters on VDDL. Pre-layout targets in Section 4.5. |
| Step 4A–4E reports (`04_spice/step4_inverter_fo4.md`, `gates/*`, `flipflop/tspc/tspc_report.md`) | Pre-layout FO1 delays and TSPC characterisation used as comparison targets. |
| `Reference books/` W&H PDF | §1.5.4 Gate layouts, §1.5.5 Stick diagrams, §3.3 Layout design rules, §3.3.3 MOSIS scalable rules, §2.3.3 diffusion capacitance, §14.2.3 regularity. |
| Folder structure | No `05_magic/` existed. No `.mag`, `.ext`, `.magicrc` or other tech file anywhere in `C:\Sem 3\vlsi_pro`. |

Tool status:
- The PC device VM has **no** `magic`, `netgen` or `ngspice`.
- The cloud container has ngspice-42, and **Magic 8.3.105 and netgen-lvs 1.5.133 are available from apt but not installed**.
- Bhargav's WSL has Magic (version unknown) and ngspice.

---

## 3. Recommended layout sequence

### 3.1 Cells and topology to preserve (from `cells_4f.sp`, W in λ, L = 2λ everywhere)

| Cell | T | NMOS | PMOS | Layout note |
|---|---|---|---|---|
| INV | 2 | 10 | 20 | Reference cell; also the handout load |
| NAND2 | 4 | A 20 (next to Y) – B 20 series | 20 ∥ 20 | Keep **A inner** (next to Y), B outer, as in [Sim-4B] |
| NOR2 | 4 | 10 ∥ 10 | B 40 (at VDD) – A 40 (next to Y) series | A inner |
| AOI21 | 6 | A 20 – B 20 series, ∥ C 10 | (A 40 ∥ B 40) at VDD, then C 40 next to Y | W&H Fig 9.4 order [Sim-4C] |
| OAI21 | 6 | C 20 next to Y, then (A 20 ∥ B 20) at GND | A 40 – B 40 series ∥ C 20 | Dual of AOI21 |
| XNOR2C | 10 | NAND2(A,B) → x, then OAI21(A,B;C = x) | n/a | Composite of the two cells above [Sim-4D] |
| XOR2C | 10 | NOR2(A,B) → z, then AOI21(A,B;C = z) | n/a | Composite (NOR uses 10/40) |
| TSPC11 | 11 | MN1 10; MN2A/B 20; MN3A/B 20; MNO 10 | MP1A/B 40; MP2 20; MP3 20; MPO 20 | Dynamic nodes x, y, qb9: keep them short and away from CLK |

The gate order in every series stack (which input is next to the output) is part of the approved topology, because Steps 4B–4D measured different delays for inner and outer inputs. Layout must keep it. The Euler-path ordering of each cell will be derived to respect it [B1 §1.5.4].

### 3.2 Sequence and priority

| Order | Layout | Why | Mid-eval (Nov 14–16)? |
|---|---|---|---|
| E0 | Tech-load and scale check (one 2λ box, one minimum inverter, extract only) | Resolves M1–M3 before any real work | **Essential** |
| 1 | **INV** 20/10 | Learn the full DRC → extract → LVS → sim flow on the simplest cell; also the handout load | **Essential** |
| 2 | **NAND2**, **NOR2** | Basic series and parallel stacks; both are used in the core | **Essential** |
| 3 | **AOI21**, **OAI21** | 12 of the 25 core cells | Strongly recommended |
| 4 | **XNOR2C**, **XOR2C** | Sum row and L0 | After mid-eval if time is short |
| 5 | **TSPC11** | Required: handout I.5 says "each block", and the D flip-flop is a block (I.2, I.4). It is 14 of the 39 cell instances. | After mid-eval if time is short |
| 6 | Carry-path block (optional) | See 3.3 | Optional |
| 7 | **Complete `cla4_reg`** (25 core cells + 14 TSPC; the 5 load inverters on VDDL) | **Required, not optional**: handout I.7–I.11 are all post-layout on the complete circuit, and Part II reuses this layout twice | After mid-eval |

On "complete 4-bit CLA only if feasible": the handout makes the complete layout mandatory (I.8: "Make layout of the complete circuit and extract the spice netlist"). Part II also needs it as a hard macro. So the proposal treats it as required work and plans the schedule around it (Section 8).

### 3.3 Representative carry-path block (optional milestone)

Two paths are critical, and both end in the same cells:
- The **handout vector** path (V1, 422.6 ps [Sim-4F]): Cin register Q → XCI (INV) → G10 (OAI21) → G30 (AOI21) → S3 (XOR2C).
- The **worst** path (490.0 ps [Sim-4F], launched by b2): G3 (NAND2) / P3 (OAI21) → G32 (OAI21) → G30 (AOI21) → S3 (XOR2C).

Proposed block: {XCI, G3, P3, G10, G32, G30, S3}, 7 cells and 40 T [Derived]. It is simulated standalone, pre- and post-layout, with in-circuit side loads attached as schematic gate loads. This gives an early post-layout critical-path number before the full layout exists. If time is short, skip it and go straight to the full layout. The full layout supersedes it.

---

## 4. Layout and verification methodology

### 4.1 E0: tech and scale check (first 5B action)
1. Load the tech file in place. In the container that means a byte-identical, md5-verified, read-only mirror of the root file (decision D1). In WSL it means the original file by path.
2. Record `tech name`, `tech version`, `cif ostyle`, `extract style` and any load warnings.
3. Paint a 2λ × 2λ poly box and confirm 0.18 µm × 0.18 µm (`box` reports in λ; `cif` output converts it).
4. Extract a minimum inverter and confirm the device names, AS/AD/PS/PD values and substrate node names (M3).

Steps 5B and later depend on these results, so a mismatch at E0 stops the flow and gets reported.

### 4.2 Cell layout style
- **Fixed-height cell row:**
  - VDD rail at the top and GND rail at the bottom, horizontal, in metal1.
  - Poly gates vertical; n-well on the top half.
  - Inputs come in on poly or metal1 pins; the output is metal1.
  - Rows are mirrored so neighbouring rows share a rail (decision D3).
  - The row height is set by the tallest cell: 40λ PMOS (NOR2, AOI21, OAI21, XOR2C, TSPC) plus 20λ NMOS.
  - A **rule-based lower bound** on height is 40 + 12 (p-diffusion to n-diffusion) + 20 = 72 λ, plus rails, contacts and the well tie [Derived lower bound, not a dimension]. The real height is measured from the drawn INV and reported then.
- **No folding in the first pass (decision D4):**
  - Each W is one diffusion strip, so the extracted W equals the schematic W exactly.
  - Folding a 40λ device into 2 × 20λ would change AS/AD and the parasitics, but not the topology. It is offered as an optional later optimisation.
- **Well and substrate ties** go in every cell (n-well contact to VDD, p-substrate contact to GND). This keeps wells biased and avoids the `Vdd!`/`Gnd!` defaults.
- **Labels and ports:** metal1 labels `A B C Y vdd gnd` (and `D CLK Q` for TSPC), made into ports with `port make`. This lets ext2spice write a `.subckt` with the same pin order as `cells_4f.sp`.

### 4.3 DRC
- Interactive work happens in the GUI; the logged result comes from batch mode:
  `drc catchup`, `drc count total`, `drc listall why` → `<cell>_drc.log`.
- **Pass criterion: 0 errors**, written in the log. A cell is never called DRC-clean without that log.

### 4.4 Extraction
- **C extraction (all cells and the full layout):**
  - `extract all`
  - `ext2spice format ngspice`
  - `ext2spice scale off`
  - `ext2spice cthresh 0`
  - `ext2spice -o <cell>_pex.spice`

  This gives wire capacitance to substrate and coupling capacitance (from the file's areacap/perimc/sideoverlap), plus device AS/AD/PS/PD.
- **R extraction** (carry-path block and full layout only, decision D7):
  - `ext2sim labels on`, `ext2sim`
  - `extresist tolerance 10`, `extresist all`
  - `ext2spice extresist on`, then `ext2spice -o <cell>_pexrc.spice`

  The inside of one cell is tiny, so R is expected to matter only on long inter-row routes and the clock. That is a claim to check, not an assumption: the report will compare C-only with RC.
- **Every extracted number is labelled [Ext]** (read from the extracted netlist): total C per net, AS/AD, R per segment. The pre-layout values stay [Sim-4x], and any estimate stays [Est].

### 4.5 Connectivity check (LVS) and extraction sanity
1. **Layout netlist:** `ext2spice lvs` followed by `ext2spice -o <cell>_lvs.spice`, with parasitics off.
2. **Reference netlist:** a new, flattened, numeric netlist generated mechanically from `cells_4f.sp`, with `{20*lambda}` expanded to 1.8u. It uses the device names `nfet`/`pfet` so it can be compared with Magic's output.
3. **Compare with `netgen -batch lvs`.** This needs netgen-lvs installed in the container (decision D8). A small new setup file permutes the parallel transistors and compares W/L.
4. **Independent second check:** a new script that lists every device (type, W, L, terminal nets) from both netlists and checks they are the same. It works the same way as `check_netlist.py` from Step 4F.
5. **Pass criterion:** netgen reports "Circuits match uniquely" *and* the script reports 0 differences. **No LVS success is claimed before these logs exist.**

### 4.6 Post-layout simulation and comparison
- **Model-name mapping (risk R3):**
  - The extracted netlists use `nfet`/`pfet`, but the model file defines `CMOSN`/`CMOSP`, and the model file may not be edited or copied.
  - Fix: a new script writes `<cell>_pex_sim.spice` from `<cell>_pex.spice` by renaming only the model names. It writes a diff log showing nothing else changed.
  - Netlists still use `.include` with a relative path to the root `TSMC_180nm.txt`.
  - (An alternative, an ngspice subcircuit named `nfet` wrapping `CMOSN`, will be tested at E0 and used only if ngspice accepts an M-line calling a subcircuit.)
- **Same testbenches, same stimuli:** each post-layout run reuses the Step 4A–4F stimulus, load and measurement scripts unchanged. Only the DUT subcircuit changes, so differences come from layout alone. Every plot keeps `set curplottitle=Bhargav 2025102032-…` after `run`.
- **Separating wiring from junction effects:** a third run uses the **pre-layout** netlist with the **extracted** AS/AD/PS/PD inserted (new generated file). This gives three columns:
  - Schematic (ldiff = 0) [Sim-4x]
  - Schematic + extracted junctions [Sim-5]
  - Full extracted [Sim-5]

  The difference between the last two is wiring; the difference between the first two is junctions.
- **Comparison table (handout I.5/I.8):**

| Quantity | Pre-layout [Sim-4x] | Post-layout [Sim-5] | Δ % |
|---|---|---|---|
| INV FO1 tpHL / tpLH | 27.4 / 31.3 ps [Sim-4A] | to measure | |
| NAND2 FO1 worst HL / LH | 30.1 / 47.2 ps [Sim-4B] | to measure | |
| NOR2 FO1 worst HL / LH | 46.7 / 44.1 ps [Sim-4B] | to measure | |
| AOI21 / OAI21 FO1 worst LH | 59.3 / 60.1 ps [Sim-4C] | to measure | |
| XNOR2 / XOR2 FO1 worst | 83.3 / 96.3 ps [Sim-4D] | to measure | |
| TSPC tCQ rise / fall (FO1, 50 ps clock) | 56.9 / 106.0 ps [Sim-4E] | to measure | |
| TSPC t_setup / t_hold | 46 / 22 ps [Sim-4E] | to measure | |
| CLA t_pd (V1 handout vector) | 422.6 ps [Sim-4F] | to measure | |
| CLA t_pd,max (worst) | 490.0 ps [Sim-4F] | to measure | |
| f_max (handout formula) | 1.792 GHz [Sim-4F] | to measure | |
| f_op (all 512 vectors pass) | 1.515 GHz (660 ps) [Sim-4F] | to measure | |
| DUT P_avg at f_op | P1 2132.5 / P2 2344.3 µW [Sim-4F] | to measure | |
| PDP / EDP | 1.045 pJ / 5.12e-22 J·s [Derived-4F] | to derive | |
| Area | n/a | from layout [Ext] | |

The only prediction allowed in advance is the Step 4A estimate: FO4 rose from 95.3 to 102.0 ps (+7 %) with W&H-estimated diffusion [Est-4A]. It is kept labelled [Est] and is checked against the post-layout result, not used in its place.

### 4.7 Post-layout CLA timing, f_max and power
- **t_pd:** the full extracted `cla4_reg` runs the same Step 4F flow: the V1 handout vector, the 512-vector screen that finds the worst transition, glitch settling, and hold (Cin → s0).
- **f_max:** reported two ways, as in 4F. The handout formula uses post-layout t_pd,max and the TSPC t_setup/t_hold. Verified f_op comes from a period sweep with all 512 vectors.
  - If the post-layout margin at the failure point no longer matches the TSPC setup boundary, the TSPC setup/hold is re-characterised post-layout. This is the same rule as F8.
- **Power:** P1 and P2 as defined in 4F (DUT VDD only; VDDL loads excluded), at 250 MHz, at post-layout f_op and at the handout f_max.
  - PDP = P_avg × t_pd,max and EDP = P_avg × t_pd,max² [Derived].

---

## 5. Floorplanning and reporting

### 5.1 Floorplan (complete `cla4_reg`)
Proposed bit-sliced floorplan [B1 §14.2.3 regularity]. Four bit columns, numbered 3 down to 0, with Cin as an extra column at index 0. Cell rows from top to bottom:

| Row | Contents |
|---|---|
| R1 | Input TSPCs: a3..a0, b3..b0, cin (9) |
| R2 | L0: NAND2 + OAI21 per bit (8 cells), plus XCI |
| R3 | L1: G10, G21/P21, G32/P32, G43/P43 |
| R4 | L2: G20, G30, G41/P41 |
| R5 | L3: G40 |
| R6 | Sum: S0..S3 |
| R7 | Output TSPCs: S0..S3, Cout (5), plus the 5 load inverters on a **separate VDDL rail** |

Rows R3–R5 are short. A merged prefix row (R3+R4+R5 as one or two rows) will be compared against this floorplan on area, and the choice is recorded.

**Pitches (handout I.7):**
- Horizontal pitch = bit-column width.
- Vertical pitch = row height.

Both are measured from the drawn layout. They are not estimated here.

### 5.2 Routing
- Metal1 inside cells.
- Metal2 vertical (between rows within a bit column).
- Metal3 horizontal (the Kogge-Stone lateral wires span 1 bit at L1 and 2 bits at L2).
- Metal4 for the clock spine to the 14 TSPCs, if metal3 gets congested.

This is the usual alternating-direction scheme. The Kogge-Stone wiring cost noted in Step 1 is limited here (n = 4).

### 5.3 Power and ground
- Shared M1 rails, with mirrored rows.
- Vertical M2/M3 straps at the cell-array edges join VDD and GND.
- The load inverters' VDDL is kept a **separate** net, as in 4F, so P1/P2 stay comparable.
- Rail width will be chosen above minimum and stated. IR drop is checked with RC extraction on the full layout.

### 5.4 Pins
- Inputs a[3:0], b[3:0] and cin on the top edge (metal2/3 labels).
- Outputs S[3:0] and Cout on the bottom edge.
- CLK enters from the left.
- VDD, GND and VDDL on the side straps.

The pins also go on the abutment edges that Part II will need, so that two instances can join with CLA0's Cout facing CLA1's carry input.

### 5.5 Stick diagrams (TA: mandatory)
- One per cell (INV, NAND2, NOR2, AOI21, OAI21, XNOR2C, XOR2C, TSPC11) plus the floorplan.
- They use the W&H colour convention [B1 §1.5.5] and show the Euler-path gate order that keeps the inner and outer inputs of Section 3.1.
- **Each stick diagram is drawn and approved before its layout,** so the layout follows the stick diagram and not the other way round. Who draws them is decision D9.

### 5.6 Area and reporting
- **Cell area:** bounding box from Magic (`select top cell`, `box`) in λ, converted with 1 λ² = 0.0081 µm² [Derived]. Area is reported per cell and for the full layout, with the active (transistor) area alongside for comparison.
- **Report tables** are labelled [Ext]/[Sim-5]/[Derived]:
  - schematic vs post-layout delay (Section 4.6)
  - f_max and f_op
  - power P1/P2
  - PDP and EDP
  - area
- **Required screenshots:** each layout, DRC result and LVS result, taken by Bhargav per the plot rule. A `curplottitle` goes on every NGSPICE plot.

---

## 6. Required tools and commands

| Tool | Where | Status |
|---|---|---|
| Magic 8.3.105 | container: `apt-get install magic` | available, **not installed** (needs approval with this proposal) |
| netgen-lvs 1.5.133 | container: `apt-get install netgen-lvs` | available, not installed |
| ngspice-42 | container | installed (Steps 4A–4F) |
| Magic + ngspice | Bhargav's WSL | present, versions to confirm (M5) |

**Proposed commands** (paths shown for a cell folder `05_magic/cells/inv/`; the root is three levels up):

```
# E0 / DRC (batch, no GUI)
magic -dnull -noconsole -T ../../../SCN6M_DEEP.09.tech27 ../../scripts/drc_one.tcl
#   drc_one.tcl: load inv ; select top cell ; drc catchup ; drc count total ; drc listall why

# Extraction (C only) and LVS netlist
#   extract all
#   ext2spice lvs ;               ext2spice -o inv_lvs.spice
#   ext2spice format ngspice ; ext2spice scale off ; ext2spice cthresh 0
#   ext2spice -o inv_pex.spice

# LVS
netgen -batch lvs "inv_lvs.spice inv" "inv_ref.spice inv" ../../scripts/netgen_setup.tcl inv_lvs.log

# Post-layout simulation (model names mapped by script; models included in place)
python3 ../../scripts/map_models.py inv_pex.spice inv_pex_sim.spice   # nfet->CMOSN, pfet->CMOSP, diff logged
cd ../../sim/inv && ngspice -b inv_fo1_post_tb.sp -o logs/inv_fo1_post_tb.log
#   testbench: .include ../../../TSMC_180nm.txt  and  .include ../../cells/inv/inv_pex_sim.spice
```

In WSL, the root path contains a space (`/mnt/c/Sem 3/vlsi_pro`). Relative `-T ../../../SCN6M_DEEP.09.tech27` avoids quoting problems. Whether Magic's `-T` accepts a name ending in `.tech27` rather than `.tech` is part of check E0. TA notes say it worked for Bhargav from the same folder.

---

## 7. Expected new files and folder structure (all new; created only after approval)

```
05_magic/
  docs/step5a_layout_proposal.md        <- this file (the only file created now)
  docs/step5b_tech_check.md             E0 results
  scripts/  drc_one.tcl, extract_one.tcl, netgen_setup.tcl, make_ref_netlist.py,
            map_models.py, compare_devices.py, area.tcl
  stick/    <cell>_stick.(svg|png|pdf), floorplan_stick
  cells/<cell>/  <cell>.mag, <cell>_drc.log, <cell>.ext, <cell>_lvs.spice,
                 <cell>_ref.spice, <cell>_lvs.log, <cell>_pex.spice,
                 <cell>_pex_sim.spice, <cell>_area.txt
                 (cell = inv, nand2, nor2, aoi21, oai21, xnor2c, xor2c, tspc11)
  sim/<cell>/   post-layout testbenches (stimuli reused from Step 4), logs/
  blocks/carry_path/   (optional) layout, extract, sims
  cla4/        floorplan.md, cla4_reg.mag (hierarchical, uses cells/*), extract,
               LVS, post-layout tpd / hold / sweep / power testbenches and logs
  compare/     pre_vs_post.md (+ .json), area_table.md
  step5_report.md, step5_file_inventory.txt
```

No file outside `05_magic/` will be created or changed. Neither technology file is copied into the project.

---

## 8. Risks and unresolved decisions

### 8.1 Risks

| # | Risk | Mitigation |
|---|---|---|
| R1 | DRC-clean here means clean against the MOSIS scalable DEEP rules, not TSMC native rules | State it in the report (Section 1.5) |
| R2 | Extraction cap data (run t11b) and the model (run T64H) come from different MOSIS runs | State it; same process, small effect |
| R3 | Extracted device names `nfet`/`pfet` ≠ model names `CMOSN`/`CMOSP` | Scripted rename into a new file, with a diff log (D5) |
| R4 | Substrate/well defaults `Gnd!`/`Vdd!` if ties or labels are missing | A tie in every cell; check names at E0 |
| R5 | Post-layout delays rise from junction caps that pre-layout ignored (ldiff = 0), so f_op will drop below 1.515 GHz | Expected and reported; the three-column method in 4.6 separates the causes |
| R6 | Schedule: mid-eval in 6 days; about 300 T, 8 distinct cells, then Part II | Priorities in Section 3.2: INV/NAND2/NOR2 (+AOI/OAI) by mid-eval |
| R7 | TSPC layout is sensitive (dynamic nodes, clock coupling) | Short dynamic nodes; recheck setup/hold post-layout |
| R8 | Magic version differences between the container and WSL | Record versions; .mag files are plain text and portable; run DRC in both before the report |
| R9 | The WSL path contains a space | Relative `-T` path |
| R10 | The 512-vector post-layout runs get slower with parasitic nodes | Same chunking as 4F; time one chunk first |

### 8.2 Decisions for Bhargav

| # | Decision | Options | Recommendation |
|---|---|---|---|
| D1 | Where Magic runs | (a) container, reading a **byte-identical, md5-verified, read-only transfer mirror** of the root tech file, the same mechanism already used for `TSMC_180nm.txt` in Steps 4A–4F; never written to the project, and the root file is md5-checked before and after; (b) only Bhargav's WSL, with the original | **(a) for the batch DRC/extract/LVS runs, plus (b) to reproduce each result in WSL.** Because the rule is "never make copies", this needs an explicit yes. |
| D2 | Installing Magic and netgen-lvs in the container (apt) | yes / no | Yes; nothing is installed on the PC |
| D3 | Cell style | fixed-height rows with shared rails / free-form minimum-area cells | Fixed height (abutment, clean pitches for I.7, reuse in Part II) |
| D4 | Folding 40λ devices | none / fold to 2 × 20λ | None in the first pass (W stays identical to SPICE) |
| D5 | Model-name mapping | scripted rename / ngspice subcircuit alias (if it works) | Scripted rename with a diff log |
| D6 | Handout load inverters in post-layout runs | laid out (same INV cell, VDDL rail) / schematic instances attached to the extracted netlist | Laid out in the full CLA. Cell-level comparisons keep the schematic FO1 load as in Step 4. |
| D7 | Parasitic scope | C everywhere + RC on the block and full CLA / RC everywhere | C everywhere, RC on the block and full CLA |
| D8 | LVS method | netgen + device-list script / script only | Both |
| D9 | Who draws | (a) Bhargav draws in the GUI with the rule table and stick diagrams from here; (b) layouts written as Magic Tcl paint scripts by me, which Bhargav reviews in the GUI; (c) hybrid | **(c)**: Bhargav draws the INV (and ideally NAND2) himself for viva understanding; the rest are scripted from approved stick diagrams and reviewed |
| D10 | Optional carry-path block (3.3) | do it / skip | Do it only if the cells are done before the mid-eval |

---

## 9. Prioritised execution plan (after approval)

| # | Step | Output | Target |
|---|---|---|---|
| 1 | E0 tech/scale/extraction check (M1–M3, D5 test) | `docs/step5b_tech_check.md` | Nov 9 |
| 2 | Stick diagrams: INV, NAND2, NOR2 (then AOI/OAI) | `stick/` | Nov 9–10 |
| 3 | INV: layout → DRC 0 → LVS match → C-extract → FO1/FO4 post-layout vs 4A | `cells/inv`, `sim/inv` | Nov 10 |
| 4 | NAND2, NOR2: same flow, vs 4B | | Nov 11 |
| 5 | AOI21, OAI21: same flow, vs 4C | | Nov 12–13 |
| 6 | Mid-eval package: layouts, DRC/LVS logs, stick diagrams, partial pre-vs-post table | `compare/pre_vs_post.md` | **Nov 13** |
| 7 | XNOR2C, XOR2C (vs 4D), TSPC11 (vs 4E, tCQ/setup/hold re-measured) | | Nov 17–19 |
| 8 | (Optional) carry-path block | `blocks/carry_path` | Nov 19 |
| 9 | Floorplan stick + full `cla4_reg` layout, DRC, LVS against the 300 T reference | `cla4/` | Nov 20–23 |
| 10 | Post-layout 4F flow: functional 512, t_pd (V1, worst), hold, glitch, period sweep, power, PDP/EDP | `cla4/logs` | Nov 23–25 |
| 11 | Step 5 report + inventory + md5 check of all existing files | `step5_report.md` | Nov 25 |

Part II layout (two CLA instances plus the gating cell) follows on the same flow. Each numbered step stops for Bhargav's review, as in Steps 4A–4F.

---

## 10. File-safety confirmation

- Before this proposal, an md5 snapshot of all **500** files under `C:\Sem 3\vlsi_pro` was taken (`before_s5a.md5`, held in the device VM's private home folder, outside the project).
- The tech file and the model file were only **read** in place on the PC (with `sed`, `grep` and `head`), never copied into the project or the container, and never written.
- The handout PDF was read from the existing container snapshot; the W&H PDF was converted to text in the device VM's home folder, outside the project.
- The only file created is this one. The result of the after-write md5 check is reported with the proposal in the thread reply.
