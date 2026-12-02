# Step 4D: XOR2 and XNOR2 (T2) transistor-level simulation report

**Bhargav Sai N, 2025102032.** Course VLSI project, 4-bit Kogge-Stone CLA, TSMC 180 nm.

This report covers the approved design `04_spice/docs/step4d_xor_xnor_proposal.md`, the T2 topology [B1, Fig. 11.59(b)] without its output inverter.

**Labels used throughout:**

- **[Sim]**: an NGSPICE `.meas` result (ngspice-42, batch mode).
- **[Derived]**: arithmetic on [Sim] values.
- **[Est-diff]**: Run 2 with estimated diffusion geometry, AS = AD = W·5λ and PS = PD = 2W + 10λ (W&H Fig. 8.10). This is an **estimate of diffusion sensitivity, NOT MAGIC-extracted parasitics.**
- **[Design]**: a design statement, not a measurement.
- **[Prev-Sim]**: a value quoted from Steps 4A–4C.

**Common conditions:**

- Models CMOSN / CMOSP from `TSMC_180nm.txt`, used in place through `.include ../../../TSMC_180nm.txt` from each gate folder.
- VDD = 1.8 V, TEMP = TNOM = 27 °C, L = 0.18 µm, λ = 0.09 µm.
- Ideal PWL inputs with 50 ps edges. The load is one reference inverter (Wn/Wp = 10/20λ) on a separate VDDL.
- Gate power is taken from the gate's own VDD only.
- Delays are 50 %–50 %. Rise and fall times are 10–90 % and 90–10 %.

Per-gate details are in `xnor2/xnor2_report.md` and `xor2/xor2_report.md`.

---

## 1. Topology and transistor connections [Design]

**XNOR2 = OAI21(A, B; C = x), with x = NAND2(A, B).**
- When A ≠ B, the pull-down MNC(x) in series with MNA ‖ MNB pulls Y to 0.
- When A = B, Y is pulled up either by the series pair MPA–MPB (A = B = 0) or by MPC(x) (A = B = 1, because then x = 0).

**XOR2 = AOI21(A, B; C = z), with z = NOR2(A, B).** It is the dual circuit:
- When A = B, Y is pulled down by MNA–MNB in series (A = B = 1) or by MNC(z) (A = B = 0).
- When A ≠ B, Y is pulled up by MPA ‖ MPB in series with MPC(z).

| XNOR2 device | D–G–S | W (λ) | | XOR2 device | D–G–S | W (λ) |
|---|---|---|---|---|---|---|
| MNX1 | x–a–n0 | 20 | | MNZ1 | z–a–gnd | 10 |
| MNX2 | n0–b–gnd | 20 | | MNZ2 | z–b–gnd | 10 |
| MPX1 | x–a–vdd | 20 | | MPZ1 | z–a–q0 | 40 |
| MPX2 | x–b–vdd | 20 | | MPZ2 | q0–b–vdd | 40 |
| MNC | y–x–n1 | 20 | | MNA | y–a–n1 | 20 |
| MNA | n1–a–gnd | 20 | | MNB | n1–b–gnd | 20 |
| MNB | n1–b–gnd | 20 | | MNC | y–z–gnd | 10 |
| MPA | y–a–p1 | 40 | | MPA | p1–a–vdd | 40 |
| MPB | p1–b–vdd | 40 | | MPB | p1–b–vdd | 40 |
| MPC | y–x–vdd | 20 | | MPC | y–z–p1 | 40 |

Bulks: NMOS bulks go to gnd and PMOS bulks to vdd. The netlist instance for each device is X + its name without the leading M (for example MNX1 is XNX1). Each subcircuit carries a comment block giving this mapping.

## 2. Truth-table verification [Sim]

| Test | Result |
|---|---|
| XNOR2, 4 states each checked twice (`xnor2_tb`) | **PASS (8/8)** |
| XOR2, 4 states each checked twice (`xor2_tb`) | **PASS (8/8)** |
| XNOR2 final values after simultaneous edges (`xnor2_simsw_tb`), Run 1 and Run 2 | PASS (6/6) and PASS (6/6) |
| XOR2 final values after simultaneous edges (`xor2_simsw_tb`), Run 1 and Run 2 | PASS (6/6) and PASS (6/6) |
| L0 experiment, p̄ and ḡ of all 5 circuits after all 14 edges (`l0_shared_tb`), Run 1 and Run 2 | PASS (126/126) and PASS (126/126) |

**Output levels:**
- XNOR2: VOH = 1.8002 V and VOL = 0.2 µV.
- XOR2: VOH = 1.7998 V and VOL = 0.40 mV.

## 3. Transistor sizes [Design]

The sizes are unchanged from the proposal, which reuses the Step 4B and 4C unit-resistance cells.

| | XNOR2 | XOR2 |
|---|---|---|
| Internal gate | NAND2: series NMOS 20λ, parallel PMOS 20λ | NOR2: parallel NMOS 10λ, series PMOS 40λ |
| Output gate | OAI21: NMOS A/B 20λ, C 20λ; PMOS A/B 40λ, C 20λ | AOI21: NMOS A/B 20λ, C 10λ; PMOS A/B/C 40λ |
| Input capacitance per pin [Derived, gate width] | 100λ (3.33× INV) | 110λ (3.67× INV) |
| Total transistor width [Derived] | 260λ | 270λ |

## 4. The eight single-input transitions, FO1 [Sim]

These come from cycle 2 of `xnor2_tb.sp` and `xor2_tb.sp`. The path column says whether the output responds directly (one stage) or through the internal NAND2/NOR2 (two stages).

| Edge | Input | Other | AB | XNOR2 Y | XNOR2 path | XNOR2 tp (ps) | XOR2 Y | XOR2 path | XOR2 tp (ps) |
|---|---|---|---|---|---|---|---|---|---|
| e1 | A↑ | B=0 | 00→10 | ↓ | direct | 36.99 | ↑ | via z | 92.66 |
| e2 | B↑ | A=1 | 10→11 | ↑ | via x | 75.46 | ↓ | direct | 45.00 |
| e3 | A↓ | B=1 | 11→01 | ↓ | via x | 79.68 | ↑ | direct | 51.84 |
| e4 | B↓ | A=0 | 01→00 | ↑ | direct | 58.84 | ↓ | via z | 93.32 |
| e5 | B↑ | A=0 | 00→01 | ↓ | direct | 47.66 | ↑ | via z | 96.33 |
| e6 | A↑ | B=1 | 01→11 | ↑ | via x | 73.43 | ↓ | direct | 42.78 |
| e7 | B↓ | A=1 | 11→10 | ↓ | via x | 83.29 | ↑ | direct | 61.87 |
| e8 | A↓ | B=0 | 10→00 | ↑ | direct | 52.54 | ↓ | via z | 87.09 |

**Internal-node delays [Sim]:**
- XNOR2 x: 31.5–49.6 ps.
- XOR2 z: 41.3–53.4 ps.
- `xnor2_tb_edges.png` and `xor2_tb_edges.png` plot all 8 edges with the internal node. The Python re-measurement matches `.meas` within 0.01 ps.

**Fastest and slowest paths [Sim]:**
- XNOR2: fastest is e1, A↑ with B=0, at 36.99 ps (direct, inner input). Slowest is e7, B↓ with A=1, at 83.29 ps (through x). The four edges through x take 73–83 ps; the four direct edges take 37–59 ps.
- XOR2: fastest is e6, A↑ with B=1, at 42.78 ps (direct, inner NMOS). Slowest is e5, B↑ with A=0, at 96.33 ps (through z). The four edges through z take 87–96 ps; the four direct edges take 43–62 ps.
- In both gates the two-stage path through the internal gate sets the worst case. It is about 1.5–2× slower than the direct path.

## 5. Worst-case delays, FO1 [Sim]

| Gate | Worst tpHL | Worst tpLH | Worst overall |
|---|---|---|---|
| XNOR2 | **83.29 ps** (e7, B↓, A=1) | **75.46 ps** (e2, B↑, A=1) | 83.29 ps |
| XOR2 | **93.32 ps** (e4, B↓, A=0) | **96.33 ps** (e5, B↑, A=0) | 96.33 ps |

## 6. Rise and fall times, FO1 [Sim]

| Gate | Output rise t_r, 10–90 % (ps) | Output fall t_f, 90–10 % (ps) |
|---|---|---|
| XNOR2 | 59.6 (e2), 74.0 (e4), 60.0 (e6), 73.1 (e8) | 43.4 (e1), 103.0 (e3), 56.4 (e5), 50.7 (e7) |
| XOR2 | 73.8 (e1), 63.3 (e3), 66.5 (e5), 72.6 (e7) | 56.9 (e2), 53.5 (e4), 56.7 (e6), 53.6 (e8) |

The slowest XNOR2 fall (103 ps, e3) shows a two-step shape (see the e3 panel of `xnor2_tb_edges.png`). My interpretation, not a separate measurement:
- Y can only fall once x has risen enough to turn MNC on.
- When A falls, it turns on MPA, the PMOS next to Y, while MPB is off. That adds the internal node p1 to Y's capacitance, and the falling A also couples into Y through MPA's gate–drain capacitance, which causes the small initial dip.
- On e7, MPA stays off, so the fall time there is only 50.7 ps.

## 7. Power [Sim]

| Gate | Interval | Activity | I_avg | P_avg Run 1 | P_avg Run 2 [Est-diff] | Energy per output transition [Derived] |
|---|---|---|---|---|---|---|
| XNOR2 | 9–25 ns | 8 output transitions per 8 ns | 25.00 µA | **45.00 µW** | 69.21 µW | 45.0 fJ |
| XOR2 | 9–25 ns | same | 27.17 µA | **48.90 µW** | 75.57 µW | 48.9 fJ |

These figures include switching of the internal node and short-circuit current. They exclude the load inverter, which is on VDDL.

## 8. Simultaneous-switching glitch measurements [Sim]

Both inputs switch at the same instant, with no skew. "Band" means the 10 % band around the correct static value (above 1.62 V for a 1, below 0.18 V for a 0). Duration is the time the output spends outside that band.

| Gate | Edge | Correct Y | Peak v(y) Run 1 | Glitch amplitude | Duration Run 1 | Run 2 [Est-diff] peak / duration | Final value |
|---|---|---|---|---|---|---|---|
| XNOR2 | 00→11 | 1 | 1.175 V | **0.625 V (34.7 % VDD)** | 44.8 ps | 1.311 V / 58.2 ps | correct |
| XNOR2 | 11→00 | 1 | 1.595 V | 0.205 V | 11.4 ps | 1.664 V / inside band | correct |
| XNOR2 | 01→10 | 0 | 0.069 V | 0.069 V | inside band | 0.051 V | correct |
| XNOR2 | 10→01 | 0 | 0.073 V | 0.073 V | inside band | 0.152 V | correct |
| XOR2 | 00→11 | 0 | 0.100 V | 0.100 V | inside band | 0.189 V / 13.0 ps | correct |
| XOR2 | 11→00 | 0 | 0.544 V | **0.544 V (30.2 % VDD)** | 39.1 ps | 0.273 V / 30.5 ps | correct |
| XOR2 | 01→10 | 1 | 1.717 V | 0.083 V | inside band | 1.669 V | correct |
| XOR2 | 10→01 | 1 | 1.745 V | 0.055 V | inside band | 1.774 V | correct |

**Source of the glitches:**
- The direct inputs reach the OAI21/AOI21 one NAND2/NOR2 delay (about 30–38 ps [Sim]) before the C input does.
- **XNOR2, 00→11:** MNA ‖ MNB turn on while MNC is still on, because x has not yet fallen. Y is pulled toward 0 until x falls.
- **XOR2, 11→00:** MPA ‖ MPB turn on while MPC is still on, because z has not yet risen. Y is pulled toward 1 until z rises.
- The internal NAND2/NOR2 output never glitches. It is a single stage.
- No glitch reaches 50 % of VDD at FO1, and every final value is correct, so none counts as a truth-table failure.

**Possible effect on the next stage:**
- A glitch on p̄ goes into the L1 OAI21 and NOR2 gates. It could make a spurious pulse there if it is deep and long enough.
- Section 10 measures this with the real L1 and sum loads: the glitch does not propagate.
- Where it matters in this design:
  - The sum gates normally see the carry change after p̄ has settled, so they rarely see truly simultaneous inputs.
  - At L0, a and b come from DFFs clocked on the same edge, so 00→11 really can happen there. This is why Sections 9 and 10 repeat the test on the L0 configuration.

## 9. L0 shared-NAND experiment (`xnor2/l0_shared_tb.sp`) [Sim]

At L0, p̄_j = OAI21(a, b; ḡ_j) reuses the existing ḡ_j = NAND2(a, b) (proposal Sec. 3.4). The NAND2 is **not** duplicated.

Five circuits share the same a and b sources. Each has its own gate supply (VDD0–VDD4), and every load is on VDDL.

| Circuit | Description |
|---|---|
| **C0 standalone** | `xnor2c` with its own NAND2, FO1. A repeat of `xnor2_tb`; it agrees within 0.5 ps (different pattern history). |
| **C1 shared, FO1** | One NAND2 gives ḡ, which drives the existing L1 OAI21 C pin and the L0 OAI21 C pin. p̄ drives FO1. |
| **C2 shared, realistic** | As C1, with the realistic p̄ load of Section 10. |
| **C3 NAND only** | ḡ drives only the L1 OAI21 C pin. This is the baseline for ḡ without sharing. |
| **C4 bit-2 full load** | **Supplementary**; see Section 10. |

**p̄ delay, FO1, standalone (C0) against shared (C1), Run 1 [Sim]:**

| Edge | e1 | e2 | e3 | e4 | e5 | e6 | e7 | e8 | Worst |
|---|---|---|---|---|---|---|---|---|---|
| C0 standalone (ps) | 37.29 | 74.97 | 79.71 | 58.78 | 47.63 | 73.01 | 83.22 | 52.48 | 83.22 |
| C1 shared (ps) | 36.88 | 88.40 | 100.07 | 58.85 | 47.25 | 86.75 | 100.08 | 52.63 | **100.08** |

- Only the four edges that pass through ḡ (e2, e3, e6, e7) slow down: worst +16.9 ps, or +20.3 % [Derived].
- The direct edges are unchanged.
- **Cost on ḡ itself [Sim]:**
  - ḡ fall: 30.47 ps in C3 against 42.08 ps in C1, which is +38 %.
  - ḡ rise: 47.92 ps in C3 against 63.78 ps in C1, which is +33 %.
  - These figures are worst over the e2/e3/e6/e7 edges.
- **Power and area [Sim/Derived]:**
  - Shared L0 pair (C1): 43.31 µW.
  - Separate gates (standalone XNOR2 C0 plus its own ḡ NAND2 C3): 37.80 + 9.85 = 47.65 µW.
  - Sharing saves **4.3 µW (9 %)** and **4 transistors per bit** (16 in the 4-bit CLA).
  - This is for the 14-edge pattern, 15–43 ns.
  - Run 2 [Est-diff]: C1 65.94 µW against C0 + C3 = 60.44 + 15.73 = 76.17 µW.

**Simultaneous switching at L0 [Sim]** (worst edge 00→11; 11→00 shown second):

| Circuit | 00→11 p̄ minimum | Time below 1.62 V | 11→00 p̄ minimum | Run 2 00→11 [Est-diff] |
|---|---|---|---|---|
| C0 standalone, FO1 | 1.099 V | 48.3 ps | 1.596 V (11.0 ps) | 1.082 V (76.4 ps) |
| C1 shared, FO1 | **0.797 V (below 50 %, 17.8 ps under 0.9 V)** | 72.4 ps | 1.585 V (15.5 ps) | 0.878 V (101.1 ps; 12.3 ps under 0.9 V) |
| C2 shared, realistic | 1.468 V | 69.3 ps | 1.664 V (inside band) | 1.415 V (100.8 ps) |
| C4 bit-2 full | 1.362 V | 116.8 ps | 1.670 V (inside band) | 1.333 V (148.8 ps) |

- Sharing makes the 00→11 hazard deeper, because the shared ḡ is slower (it carries an extra 40λ C-pin load). At FO1 it reaches 0.80 V.
- With the realistic p̄ load the extra capacitance filters the dip to 1.47 V.
- On 01↔10, p̄ stays below 73 mV in every circuit.
- `plots/l0_shared_simsw.png` shows all four simultaneous edges.

## 10. Realistic L0 load results [Sim]

**C2, as in the approved proposal (bit 1, p̄1):**
- p̄ drives:
  - the L1 OAI21 G1:0 parallel pin (B), whose C pin is ḡ1 itself;
  - the L1 NOR2 P2:1 B pin;
  - the sum s0 XNOR2 B input, which is its NAND2 pin plus its OAI21 pin.
- Static ties: Cin = 1, C̄in = 0 and p̄2 = 0, so every load gate is sensitive to p̄.
- Each load gate drives one reference inverter.
- [Derived] p̄ load = 60 + 50 + 40 + 60 = **210λ of gate width (7× INV)**, against 30λ at FO1.

**C4, supplementary (not in the proposal): the full bit-2 load from the Step 2 polarity table (§2.3).**
- p̄2 drives G2:1, NOR2 P2:1, NOR2 P3:2 and the s1 XNOR2. That is 260λ.
- ḡ2 drives the G2:1 C pin, a G3:2 parallel pin and the L0 OAI21 C pin. That is 40 + 60 + 40 = 140λ.

**Correction note:** the proposal (Sec. 3.4) said ḡ_j's fanout rises "from 1 to 2". The Step 2 table (row 1: "L1 OAI21s") shows that ḡ1–ḡ3 each already feed **two** L1 OAI21s:
- the C pin of G_j:j−1;
- a parallel pin of G_j+1:j.

So with sharing their fanout is 3. Only ḡ4 goes from 1 to 2. C4 quantifies this case. The proposal file is left unchanged, as instructed.

**p̄ delay against FO1, Run 1 [Sim]:**

| Edge | e1 | e2 | e3 | e4 | e5 | e6 | e7 | e8 | Worst tpHL | Worst tpLH |
|---|---|---|---|---|---|---|---|---|---|---|
| C1 shared, FO1 (ps) | 36.88 | 88.40 | 100.07 | 58.85 | 47.25 | 86.75 | 100.08 | 52.63 | 100.08 | 88.40 |
| **C2 realistic (ps)** | 88.54 | 167.27 | 151.63 | 133.81 | 97.67 | 164.17 | 157.49 | 129.33 | **157.49** | **167.27** |
| C4 bit-2 full (ps) | 101.61 | 219.17 | 207.24 | 154.94 | 110.77 | 216.61 | 210.62 | 150.73 | 210.62 | 219.17 |

- C2 compared with the shared FO1 case (C1): the worst delay rises from 100.08 to 167.27 ps, or **1.67×** [Derived].
- Compared with the standalone FO1 XNOR2 (83.29 ps), it is **2.0×** [Derived].
- **p̄ transition times, realistic load [Sim]:**
  - C2: rise 211–236 ps and fall 157–181 ps.
  - C1: rise 63–74 ps and fall 43–125 ps.
  - C4: up to 287 ps.
- **Run 2 [Est-diff], worst p̄:** C0 117.14 ps, C1 134.91 ps, C2 196.59 ps and C4 247.55 ps.
- **Power [Sim], 15–43 ns:** C2 89.92 µW and C4 115.77 µW. These cover the L0 pair driving the real load; the load gates themselves are on VDDL.

**Does the glitch propagate (C2, 00→11 and 11→00) [Sim]?**

| Downstream node | Should | Observed during 00→11 | Observed during 11→00 |
|---|---|---|---|
| P2:1 = NOR2(0, p̄) | stay 0 | max 4.6 mV | max 3.3 mV |
| s0 = XNOR2(1, p̄) = p̄ | stay 1 | min 1.796 V | min 1.799 V |
| G1:0 = ¬(p̄·ḡ) | goes 0→1 / 1→0 | changes cleanly | changes cleanly |

- G1:0 shows no hazard. During 00→11 the p̄ dip and the falling ḡ both push G1:0 toward its correct final value 1.
- **The p̄ hazard is absorbed by the realistic load.** At most it costs some glitch energy. [Sim, for this bias case: the other inputs were tied to make each load gate sensitive.]

## 11. Diffusion sensitivity [Est-diff]

Run 2 uses `alterparam ldiff=0.45u`, with AS = AD = W·5λ and PS = PD = 2W + 10λ (W&H Fig. 8.10), the same as Steps 4B and 4C. **These are estimates, not MAGIC-extracted values.**

| Quantity | Run 1 | Run 2 [Est-diff] | Change |
|---|---|---|---|
| XNOR2 worst tp | 83.29 ps | 117.19 ps | +41 % |
| XNOR2 edge range | 37.0–83.3 ps | 54.4–117.2 ps | +37 to +50 % |
| XOR2 worst tp | 96.33 ps | 133.61 ps | +39 % |
| XOR2 edge range | 42.8–96.3 ps | 63.0–133.6 ps | +32 to +53 % |
| XNOR2 power | 45.00 µW | 69.21 µW | +54 % |
| XOR2 power | 48.90 µW | 75.57 µW | +55 % |
| L0 realistic (C2) worst p̄ | 167.27 ps | 196.59 ps | +18 % |

- The relative increase is smaller under the realistic load, because the gate-capacitance load dominates there.
- The glitch amplitudes change by up to 0.27 V (XOR2 11→00 falls from 0.544 V to 0.273 V; Section 8). All final values still pass.

## 12. Comparison with Steps 4A–4C (FO1, Run 1, no diffusion)

| Gate | Worst tpHL (ps) | Worst tpLH (ps) | Fastest (ps) | P_avg (µW), own pattern | Source |
|---|---|---|---|---|---|
| INV (unit) | 27.36 | 31.31 | — | 8.48 (250 MHz) | [Prev-Sim] 4A |
| NAND2 | 30.10 | 47.21 | 28.30 | 12.06 | [Prev-Sim] 4B |
| NOR2 | 46.68 | 44.07 | 35.23 | 13.21 | [Prev-Sim] 4B |
| AOI21 | 45.89 | 59.29 | 32.00 | 18.69 | [Prev-Sim] 4C |
| OAI21 | 46.21 | 60.13 | 26.19 | 18.81 | [Prev-Sim] 4C |
| **XNOR2 (T2)** | **83.29** | **75.46** | 36.99 | 45.00 | [Sim] 4D |
| **XOR2 (T2)** | **93.32** | **96.33** | 42.78 | 48.90 | [Sim] 4D |

**Delay [Derived]:**
- XNOR2's worst delay is about the NAND2 worst plus the OAI21 C-pin delay. Its direct-path edges are close to the OAI21 numbers.
- XOR2's worst is about the NOR2 delay plus the AOI21 C-pin delay. It is slower than XNOR2 because the NOR2's series PMOS is slower on the internal node.
- Both are about 1.4–1.6× the worst OAI21/AOI21, and about 3× the unit inverter.

**Power:** the patterns differ, so these power numbers cannot be compared directly.
- [Derived] energy per output transition: AOI21 18.69 µW × 16 ns / 10 = 29.9 fJ and OAI21 30.1 fJ.
- Against XNOR2 45.0 fJ and XOR2 48.9 fJ, the T2 XOR/XNOR costs about 1.5× a compound gate per transition, because its internal node also switches.

## 13. Implications for the CLA sum and prefix paths [Design, based on the Sim values above]

1. **Pin rule D3 is confirmed, by a small margin.**
   - Sum XNOR2 (s0, s1) with the late carry on A: the worst A edge is 79.68 ps, against a worst B edge of 83.29 ps.
   - Sum XOR2 (s2, s3): the worst A edge is 92.66 ps, against a worst B edge of 96.33 ps.
   - So the late carry goes on A and p̄ on B.
   - The worst sum delay depends mainly on whether the carry edge goes through the internal gate:
     - XNOR: when p̄ = 1, i.e. B = 1 (e3/e6).
     - XOR: when p̄ = 0 (e1/e8).
2. **The L0 XNOR is the heaviest-loaded gate measured so far.** With its real load, p̄ takes 157–167 ps (bit 1) and up to 219 ps (bits 2/3), about 2× FO1. p̄ lies on the a/b → p̄ → G → Ḡ → s path. Following proposal D4, the next design iteration should consider:
   - upsizing the L0 OAI21;
   - giving ḡ a stronger NAND2, since ḡ1–ḡ3 drive three pins.

   Those are new sizing choices and have **not** been made here.
3. **Sharing ḡ is worth it** (D2). It saves 4 transistors and 9 % power per bit, at a cost of +17 ps on the slowest p̄ edges at FO1. The ḡ penalty grows when ḡ fans out to 3 pins (C4).
4. **The simultaneous-switching hazard is real but harmless here.**
   - It reaches 0.80 V on a lightly loaded shared p̄. With the real load it is 1.36–1.47 V and does not propagate into P2:1 or s0.
   - Its only measurable cost is glitch energy.
   - The output DFFs sample after settling, so it does not affect correctness.
5. **For the stage-count paths of Step 2:**
   - The sum XNOR/XOR adds 75–96 ps at FO1. Every sum bit only drives one 20λ/10λ inverter, as the handout requires, so FO1 is the right load for the sum gates.
   - The p̄ figure to use in path estimates is the realistic-load one (Section 10), not FO1.

## 14. New files (Step 4D simulation)

`04_spice/gates/xnor2/`:

| Group | Files |
|---|---|
| Netlists | `xnor2_tb.sp`, `xnor2_simsw_tb.sp`, `l0_shared_tb.sp` |
| Logs | `logs/xnor2_tb.log`, `logs/xnor2_tb_b3v32check.log`, `logs/xnor2_simsw_tb.log`, `logs/xnor2_simsw_tb_b3v32check.log`, `logs/l0_shared_tb.log`, `logs/l0_shared_tb_b3v32check.log` |
| Waveforms | `xnor2_tb.raw`, `xnor2_tb_waves.txt`, `xnor2_tb_waves_run2.txt`, `xnor2_simsw_tb.raw`, `xnor2_simsw_tb_waves.txt`, `xnor2_simsw_tb_waves_run2.txt`, `l0_shared_tb.raw`, `l0_shared_tb_waves.txt` |
| Plot scripts | `plot_xnor2.py`, `plot_l0_shared.py` |
| Plots | `plots/xnor2_tb_transient.png`, `plots/xnor2_tb_edges.png`, `plots/xnor2_simsw.png`, `plots/l0_shared_transient.png`, `plots/l0_shared_edges.png`, `plots/l0_shared_simsw.png` |
| Report | `xnor2_report.md` |

`04_spice/gates/xor2/`:

| Group | Files |
|---|---|
| Netlists | `xor2_tb.sp`, `xor2_simsw_tb.sp` |
| Logs | `logs/xor2_tb.log`, `logs/xor2_tb_b3v32check.log`, `logs/xor2_simsw_tb.log`, `logs/xor2_simsw_tb_b3v32check.log` |
| Waveforms | `xor2_tb.raw`, `xor2_tb_waves.txt`, `xor2_tb_waves_run2.txt`, `xor2_simsw_tb.raw`, `xor2_simsw_tb_waves.txt`, `xor2_simsw_tb_waves_run2.txt` |
| Plot script | `plot_xor2.py` |
| Plots | `plots/xor2_tb_transient.png`, `plots/xor2_tb_edges.png`, `plots/xor2_simsw.png` |
| Report | `xor2_report.md` |

`04_spice/gates/`: `step4d_xor_xnor_report.md` (this file).

## 15. Exact commands

```
cd "04_spice/gates/xnor2"
ngspice -b xnor2_tb.sp       -o logs/xnor2_tb.log       && mv b3v32check.log logs/xnor2_tb_b3v32check.log
ngspice -b xnor2_simsw_tb.sp -o logs/xnor2_simsw_tb.log && mv b3v32check.log logs/xnor2_simsw_tb_b3v32check.log
ngspice -b l0_shared_tb.sp   -o logs/l0_shared_tb.log   && mv b3v32check.log logs/l0_shared_tb_b3v32check.log
python3 plot_xnor2.py
python3 plot_l0_shared.py
cd "../xor2"
ngspice -b xor2_tb.sp        -o logs/xor2_tb.log        && mv b3v32check.log logs/xor2_tb_b3v32check.log
ngspice -b xor2_simsw_tb.sp  -o logs/xor2_simsw_tb.log  && mv b3v32check.log logs/xor2_simsw_tb_b3v32check.log
python3 plot_xor2.py
```

**Run details:**
- NGSPICE: ngspice-42.
- The logs contain no errors. The only warnings are `Pd/Ps = 0 is less than W`, in Run 1, where PD = PS = 0 is deliberate. Steps 4B and 4C show the same warnings.
- In WSL, the same commands work from `/mnt/c/Sem 3/vlsi_pro/04_spice/gates/<gate>`.

**References:** [B1] N. H. E. Weste and D. M. Harris, *CMOS VLSI Design*, 4th ed.:
- Sec. 11.7.4 and Fig. 11.59 (XOR designs)
- Sec. 9.2.1.2 and Fig. 9.4 (compound gates)
- Sec. 9.2.1.3 (input ordering)
- Sec. 8.2.3 and Fig. 8.10 (diffusion estimate)
- Sec. 4.4.1 (unit sizing)
