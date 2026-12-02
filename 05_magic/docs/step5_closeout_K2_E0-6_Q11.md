# Close-out of the open Part I items: K2, E0-6, Q11 PDP (Bhargav Sai N, 2025102032), Nov 23

Bhargav's decision (Nov 23): keep the design as built and settle these items ourselves, not wait for the TA.
Nothing was re-drawn or re-simulated; existing reports are left unchanged and this file is the correction record.

## K2 n-well spacing (different supply nets): CLOSED, layout kept as built

- The deck `SCN6M_DEEP.09.tech27` has only the same-potential rule: `spacing nwell nwell 6 touching_ok`
  "N-well(at-same-potential) spacing < 6 (Mosis #1.3)" (line 13090). It has no different-potential rule.
- The CLA4 has separate supply nets (vddi, vddc, vddo, vddl) whose wells are not merged; in operation all are at
  the same VDD (1.8 V, or the same undervolted value).
- The layout keeps **18 λ** between wells of different supply nets, the MOSIS SCMOS rule 1.2 value for SUBM
  [W&H, inside back cover]. 18 λ is the strictest value either reading of the rule can need, and it also
  satisfies the deck's 6 λ same-potential rule (DRC 0 on every top cell).
- **Statement for the report:** "Wells on different supply nets are spaced 18 λ (MOSIS SCMOS rule 1.2, SUBM value),
  the conservative interpretation; the DRC deck's same-potential rule (6 λ) is also met. A tighter 6 λ spacing would
  reduce the CLA4 width from 788 λ to 710 λ (−9.9 % area) if all wells were treated as one potential."
- The word "provisional" can be dropped from the area and layout numbers. The DEEP rule table itself was not available
  locally, so cite the SUBM value as the source.

## E0-6 BSIM3v3.2 junction perimeter (does PS include the gate edge?): CLOSED, yes

- Model file `TSMC_180nm.txt`: LEVEL = 8, VERSION = 3.2, CJSWG = 3.3e-10 (n) / 4.22e-10 (p) F/m, no ACM parameter
  (so ACM = 0, the native BSIM3 junction model).
- ngspice BSIM3 source (`src/spicelib/devices/bsim3/b3ld.c`, junction capacitance, ACM = 0 branch):
  if PS < Weff: sidewall = 0 and gate-edge = CJSWG·PS; else **sidewall = CJSW·(PS − Weff), gate-edge = CJSWG·Weff**.
  `b3check.c` prints "Warning: Ps = .. is less than W" exactly in the first case.
- So in BSIM3v3.2 as implemented, PS is the **full** perimeter including the gate edge, and the model takes the
  gate edge out itself.
- Magic writes the full perimeter: INV nMOS drain AD = 0.405 pm² = 0.9 µm × 0.45 µm, PD = 2.7 µm = 2·(0.9 + 0.45) µm
  (`05_magic/cells/inv/run1_draw/magic/inv_pex.spice`). This is the convention the model expects, so the extracted
  netlists are correct with no rescaling.
- The INV 3.46 fF hand estimate used exactly this split (AD·CJ + (PD − W)·CJSW + W·CJSWG), so its method is
  confirmed. It stays an **[Est]** only because it is the zero-bias value (the switched value from power is 2.98 fF);
  it is no longer an open question. (Weff is W minus 2·dW, slightly below drawn W; the effect is < 2 % of the estimate.)

## Q11 PDP at fmax: CORRECTED value for the report

The handout asks for the power-delay product at fmax. Step 5G (`step5g_results_rev4.md` line 57) quoted it at 250 MHz.
Use these instead [Derived from Step 4F / 5G Sim numbers, no new simulation]:

| | P_avg at own fmax (P1) | tpd,max | **PDP = P·tpd** | P2 variant |
|---|---|---|---|---|
| Schematic (Step 4F, f_op 1.515 GHz, T 660 ps) | 2132.5 µW | 490.0 ps | **1.045 pJ** | 2344.3 µW → 1.149 pJ |
| Post-layout (Step 5G, fmax 1.099 GHz, T 910 ps) | 2331.1 µW | 666.6 ps | **1.554 pJ** | 2532.4 µW → 1.688 pJ |

The 250 MHz value (350.45 fJ) can stay in the report as a second line, labelled "at 250 MHz".
