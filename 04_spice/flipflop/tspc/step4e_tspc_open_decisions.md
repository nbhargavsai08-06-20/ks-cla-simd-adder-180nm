# Step 4E: TSPC flip-flop, decisions needed before any netlist

Bhargav Sai N, 2025102032. **Nothing has been simulated, and no netlist has been written.** This is the only file in `04_spice/flipflop/tspc/`.

## What the existing documents fix

| Item | Fixed by | Source |
|---|---|---|
| TSPC is primary; TG master-slave is only the fallback | Step 1 decision | `01_literature_review/lit_review_and_architecture.md` §DFF choice, [P18] Yuan & Svensson |
| Positive-edge, single clock, no reset, no enable | Q3 and `dff_bank.v` | `02_verilog/docs/step2_module_hierarchy_proposal.md` Q3, `notes_05_dff_bank.md` |
| "Our **9-transistor** TSPC gives only Q"; C̄in comes from a separate INV | Step 2 polarity plan | `02_verilog/docs/step2_architecture_review.md` §2.5 item 1, §8 item 3 |
| Registers need true Q: Q = D after the rising edge | L0 polarity plan and the Verilog model | Step 2 §2.3 rows 1–4 |
| Setup, hold and clock-to-Q method | | W&H [B1] §10.4.2 (Fig. 10.35–10.36) |

## What is NOT specified anywhere (checked)

- **No transistor schematic and no sizes.**
  - Step 1 cites W&H §10.3.11 for TSPC. In the 4th edition that section is "available in the online Web Enhanced chapter" only (book p. 402), so the book in `Reference books/` has no TSPC schematic.
  - The only schematic source in the project is Yuan & Svensson, JSSC 1989 [P18], Fig. 13(a) (p. 65). It is the 9-transistor "positive transition latch", which behaves as an edge-triggered flip-flop.
- **The output polarity in Step 2 contradicts [P18].**
  - [P18] Fig. 13(a) labels its output **D̄**.
  - The text says: "If we want a noninversion output an extra inverter can be placed at the output."
  - So the 9T circuit gives **Q̄**, not Q.

My reading of [P18] Fig. 13(a), with clock φ:

| Stage | Devices (top to bottom) | When φ = 0 | When φ = 1 |
|---|---|---|---|
| 1. P-C²MOS → node X | PMOS(gate D) at VDD, then PMOS(gate φ) to X; NMOS(gate D) from X to GND | X = D̄ (transparent) | X can only be pulled low (holds otherwise) |
| 2. N-precharge → node Y | PMOS(gate φ) from VDD to Y; NMOS(gate X) next to Y, then NMOS(gate φ) at GND | Y precharged to 1 | Y = X̄ (evaluates) |
| 3. N-C²MOS → output | PMOS(gate Y) from VDD to out; NMOS(gate φ) next to out, then NMOS(gate Y) at GND | output holds | output = Ȳ = D̄ (sampled at φ↑) |

## Decisions for you

| ID | Decision | Options | My recommendation |
|---|---|---|---|
| **E1** | Topology | (a) [P18] Fig. 13(a) 9T, device order exactly as in the table above. (b) [P18] Fig. 14(a) split-output variant (fewer clocked devices, reduced internal swing). | **(a)**. It is the "9-transistor TSPC" the documents name, and it is full-swing. |
| **E2** | Output polarity: the 9T gives Q̄ | (a) **11T = 9T + output inverter (unit INV 10/20λ)**: true Q, the dynamic node is buffered from the load, and the polarity plan and Verilog are unchanged. (b) Use the 9T Q̄ directly and redo the frozen L0/C̄in polarity plan. (c) Put an inverter on D instead (adds to setup time). | **(a) 11T**. It needs a one-line correction to Step 2 ("9T gives Q̄; we use 9T + INV for Q"), which I would put in a new corrections file only. |
| **E3** | Sizing | (a) Every device unit size: NMOS 10λ, PMOS 20λ ([P18] used unit sizes). (b) **Unit-resistance, as in Steps 4B–4D**, with series stacks doubled: stage 1 PMOS 40λ + 40λ, NMOS 10λ; stage 2 PMOS 20λ, NMOS 20λ + 20λ; stage 3 PMOS 20λ, NMOS 20λ + 20λ; output INV 10/20λ. All L = 2λ. | **(b)**. It matches every characterised gate so far. Clock load = 40 (stage-1 PMOS) + 20 + 20 (stage 2) + 20 (stage 3) = 100λ of gate width [Derived]. |
| **E4** | Test conditions | **Clock edge:** 50 ps ideal PWL (as in Steps 4A–4D), plus a sensitivity run at 200 ps, because TSPC is clock-slope sensitive ([P18] §II-C; Larsson & Svensson 1994, listed in the W&H references). **Load:** primary FO1 reference inverter on VDDL; optional extra run with the real input-register load of 140λ (L0 NAND2 pin 40λ + XNOR2 pin 100λ). **Power:** 250 MHz clock (4 ns period, same as Step 4A) with D toggling every cycle (α_D = 1), DUT VDD separate from VDDL and from the clock source. | As listed. Please say if you prefer 100 MHz, the FPGA clock. |
| **E5** | Setup/hold pass criterion | (a) Capture only: Q settles to the correct value within the cycle. (b) **W&H §10.4.2:** pass if Q is correct **and** t_CQ ≤ 1.10 × the nominal t_CQ (D far from the edge). I would also report (a)'s boundary and the t_DQ minimum. | **(b)** as the headline, with (a) reported alongside. Sweep: 10 ps steps, then 1 ps near each boundary, for setup1, setup0, hold0 and hold1. Last pass, first fail and the resolution are all reported. |
| **E6** | Start-up | No `.ic`. Let the operating point pick the initial state, report it, and treat Q before the first rising edge as unknown (matches Q3). | As stated. |

**References:**
- [P18] J. Yuan and C. Svensson, "High-speed CMOS circuit technique," IEEE JSSC 24(1), 1989, Fig. 13(a) and pp. 64–65.
- [B1] Weste & Harris, 4th ed., §10.4.2 and p. 402.

**Next step:** once you approve E1–E6 (or change any of them), I'll write the netlists and run experiments A–E in this folder.
