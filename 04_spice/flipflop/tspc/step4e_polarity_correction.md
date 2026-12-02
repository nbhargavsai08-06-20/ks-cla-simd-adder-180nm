# Step 4E: correction note on the TSPC output polarity

Bhargav Sai N, 2025102032. This is a new file. The Step 2 documents it corrects are left unchanged, because existing files are read-only.

## What Step 2 said

`02_verilog/docs/step2_architecture_review.md` says:

- §2.5 item 1: "our 9-transistor TSPC gives only Q, so we plan an inverter";
- §8 item 3: "TSPC gives Q only".

## What the source shows

The 9-transistor positive-edge circuit is Yuan & Svensson [P18], Fig. 13(a), p. 65. It is a P-C²MOS stage, then an N-precharge stage, then an N-C²MOS stage, and its output is labelled **D̄**.

The text says: "If we want a noninversion output an extra inverter can be placed at the output."

The NGSPICE functional test confirms this.
- In `logs/tspc_func_tb.log`, the 9T output node `qb9` is the complement of the captured D in all 16 qb9 checks. Q is checked 16 times as well, for 32 checks in total.
- So the original 9T circuit gives **Q̄**, not Q.

## What is used (approved decision E2)

**11T = [P18] 9T + one unit output inverter** (NMOS 10λ, PMOS 20λ), so Q = ¬qb9 = D captured at the rising edge.

- Q is true (positive), as the frozen Step 2 polarity plan and the Verilog `dff_bank` assume. Nothing in the architecture or the Verilog changes.
- **C̄in still needs its own inverter** (Step 2 §2.3 row 4). In principle the internal `qb9` node is C̄in for the Cin register. It is a dynamic, unbuffered node, though: it floats, and it is coupled to between −0.22 V and +2.02 V while CLK is low (`plots/tspc_func.png`). So it should **not** be used as a logic output. This is a design note, not a decision change.
- **Cost:** 2 transistors per flip-flop.
  - Part I: 14 flip-flops, so +28 transistors.
  - Part II: 28 flip-flops, so +56 transistors.
  - [Derived from the Step 2 flip-flop counts.]
- **Benefit:** the inverter isolates the dynamic node from the load. With the 140λ load, clock-to-qb9 is unchanged (27.0 / 75.5 ps against 26.7 / 75.4 ps at FO1) while Q slows down (`tspc_report.md` §4).

The netlist observes both outputs separately: the `qb9` (9T) and `q` (11T) ports of subcircuit `tspc11`.
