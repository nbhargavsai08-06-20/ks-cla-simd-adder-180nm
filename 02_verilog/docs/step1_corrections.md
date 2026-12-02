# Corrections to Step 1 document (`01_literature_review/lit_review_and_architecture.md`)
Bhargav Sai N, 2025102032

The original Step 1 file is left **unchanged** (read-only, as instructed). This file records what in it is superseded. The authoritative versions are in `02_verilog/docs/step2_architecture_review.md` (section numbers in brackets).

| # | Step 1 location | Original statement | Correction | Ref |
|---|---|---|---|---|
| 1 | §3 Candidate B, last bullet; §5 diagram | "4-bit block's carry-out leaves in inverted polarity, so gating = single NOR2(c4_b, SIMD_MODE)" | Under the frozen polarity plan, c4 is **true**. Gating is the G-B dual-rail form: cin1_b = NAND2(cout0, ¬SIMD_MODE), cin1 = INV(cin1_b). Same Boolean function cin1 = cout0 · ¬SIMD_MODE | review §3, §5 |
| 2 | §4 table, row 2; §4 "viva point" | "cin enters late in the tree, so only 1–2 cells to s3/c4" | Cin→c4 is 2 stages (INV, OAI), but **Cin→s3 is 4 stages**, the same as the a/b-launched paths. SPICE must decide the true worst case | review §2.5 |
| 3 | §4 "second point on the fmax formula" | "W&H eq. 10.2 uses Tc ≥ tpcq + tpd + tsetup" | That is **eq. 10.1**. Eq. 10.2 is the rearranged form tpd ≤ Tc − (tsetup + tpcq). Hold is eq. 10.7 | review §4.2 |
| 4 | §2.5 benchmark | "8-bit CLA, clock 1 GHz, result after 2 cycles" | The 1 GHz is a **post-layout simulation (SS, 75 °C)**. Input data rate is 500 MHz. Silicon power was measured only at 100 MHz. The ~2 ns latency is derived by us, not stated in P1 | review §6.2 |
| 5 | §2.2 P11 row | "complementary static CMOS is better than CPL in almost every respect" | Conditions: 0.6 µm, HSPICE at 3.3 V and 1.5 V. **Exceptions: full adder (at 3.3 V), MUX4, XOR** | review §6.3 |
| 6 | §2.2 P12 row | "domino about 2–3× the power of the best static family" | Paper's wording: domino 12–21% faster than DPL "at the expense of burning 300%–219% power relative to DPL" (32-bit CLA, 0.6 µm, 100 MHz) | review §6.4 |
| 7 | §2.2 P16 row | "needs pipelining (2+ cycles per add)" | 2 cycles verified only for the 8-bit PLA ANT CLA. DPANL's 1.85 GHz is a post-layout simulation (TSMC 0.35 µm, 3.3 V) | review §6.4 |
| 8 | §2.4 P19 row | "area overhead about 4.7% with a small delay penalty" | 4.7% area and **2.7% delay** penalty, 64-bit, ≈1.5 ns | review §6.4 |
| 9 | §4 table | per-gate FO4 numbers (PG ~1.5, AOI ~1.2, XOR ~2, 5-high ~4–5) | These were **unsourced estimates**. Only the FO4 ≈ 60–90 ps rule of thumb has a source (W&H §4.4.3, book p. 158). All are [Est] until replaced by logical effort or SPICE | review §6.1 |
| 10 | §3 Candidate C, point 1 | "domino gives up half the cycle" | Too absolute. Correct: "in our 1-cycle registered framing, domino needs multi-phase clocking or a multi-cycle pipeline (as P1 uses)" | review §7 |
| 11 | §5 diagram | input DFF bank drawn as ×8 originally | ×9 (a, b, cin; TA-confirmed). Already fixed in that file on 6 Nov before the read-only instruction | n/a |
