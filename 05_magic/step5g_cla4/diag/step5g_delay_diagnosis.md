# Step 5G: why the post-layout worst delay is 666.62 ps

Bhargav Sai N, 2025102032. Nov 9, 2026. Nothing was resized or redrawn. This report is new, and every number comes from `diag/run1` (WSL, ngspice-45.2) unless it is labelled otherwise.

Sources:
- `diag/run1/diag_report.txt`
- `diag/run1/nodecap_path.txt`
- `diag/run1/status.log`
- `run2/sim/post/cla4_tpdscreen_table.txt`

## 1. What exactly is 666.62 ps

| Item | Value |
|---|---|
| Vector | tpd screen k = 5 (S2_fwd): A/B/Cin 1101/0001/1 → 1001/0110/1. qa2, qb0, qb1 and qb2 all switch. |
| Startpoint | qb0 (input-register Q, falling), the **latest** of the switching Qs, at its 50 % (0.9 V) point |
| Endpoint | core output **s2** (= the D pin of output register XRS2), **last** 50 % crossing, falling |
| Definition | same as Step 4F `analyze_trans.py`: tpd = t50(s2, last) − t50(latest launch Q). It excludes tCQ and setup. CLK→D = tCQ,in 185.11 + tpd 666.62 = 851.73 ps. |
| Conditions | 250 MHz (T = 4 ns), 27 °C, 1.8 V on every supply, TT models, 1 ps maximum step, real 20λ/10λ loads on vddl |
| Check | the diag `full` variant reproduces 666.62 ps exactly, so the setup is identical to run2 [Sim] |

s2 crosses only once on this vector (tpd = tpd1st), so the 666.62 ps is a real settling delay, not a glitch.

## 2. b0 → s2 path, stage by stage [Sim]

The extraction is capacitance only: it has 0 resistors. So the interconnect contributes **no separate delay**. Wire C appears as a slower driving gate. A wire-R estimate is not needed at this size.

| Stage | Cell (net) | Pre (ps) | Junction only | Wiring only | Full post | Δ full − pre | Full slew 20–80 % |
|---|---|---|---|---|---|---|---|
| launch | input reg Q (qb0 ↓) | 0 | 0 | 0 | 0 | — | 58.4 → 77.3 |
| 1 | NAND2 XG1 (gb1 ↑) | 107.02 | 121.43 | 123.04 | 137.53 | +30.51 | 137.9 |
| 2 | OAI21 XP1 (pb1 ↓) | 98.72 | 110.24 | 117.00 | 128.41 | +29.69 | 138.1 |
| 3 | NOR2 XP21 (p21 ↑) | 90.28 | 103.04 | 110.39 | 123.06 | +32.78 | 128.4 |
| 4 | AOI21 XG20 (c2b ↓) | 82.05 | 104.04 | 99.15 | 121.30 | +39.25 | 110.5 |
| 5 | XOR2 s2, NOR2 half (z2 ↑) | 57.10 | 70.64 | 66.92 | 80.37 | +23.27 | 77.1 |
| 6 | XOR2 s2, AOI21 half (s2 ↓) | 50.00 | 67.20 | 58.92 | 75.94 | +25.94 | 67.7 |
| **total** | | **485.17** | **576.58** | **575.42** | **666.62** | **+181.45 (+37.4 %)** | |

- The same back-trace finds the same 6-stage chain in pre and post. The critical path does not change.
- Every stage slows by 23 to 39 ps. No single stage blows up.
- The extra delay is spread along the whole path and compounds, because each slower edge also makes the next stage slower: the slews grow by 20 to 30 ps.

## 3. Where the extra 181.45 ps comes from [Sim]

| Contribution (s2 tpd, same vector) | ps | Share |
|---|---|---|
| Junction C only (extracted AD/AS/PD/PS, no wiring) | +91.42 | 50 % |
| Wiring C only (all extracted C, no junctions) | +90.25 | 50 % |
| Interaction | −0.22 | 0 % |
| **Total, full − pre** | **+181.45** | |

- Check: the `bare` variant (layout devices with no parasitics) gives 485.17 ps, exactly the schematic value. So the layout devices match the schematic, and the whole increase comes from parasitic capacitance.

**Knock-outs.** Each removes all parasitics of one net from the full netlist, then measures how much s2 tpd drops. The deltas overlap, because a coupling C between two nets is removed in both knock-outs.

| Net (driver, gate fan-out) | Δ tpd removed | Static load: Cgate → Cpost [Est] | Load growth x |
|---|---|---|---|
| **p21** (NOR2 XP21, 4) | **41.99** | 21.85 → 32.70 fF | 1.50 |
| c2b (AOI21 XG20, 4) | 31.03 | 23.54 → 33.09 | 1.41 |
| gb1 (NAND2 XG1, 6) | 29.97 | 30.73 → 39.29 | 1.28 |
| pb1 (OAI21 XP1, 8) | 29.47 | 45.39 → 58.61 | 1.29 |
| z2 (XOR NOR2 half, 2) | 25.48 | 10.57 → 16.64 | 1.57 |
| 44 core-cell internal stack nodes | 25.04 | 0 → 141 fF junction + 27 fF wiring | — |
| s2 (XOR output = output-register D) | 21.57 | 10.57 → 17.96 | 1.70 |
| qb0 (input-register Q) | 16.35 | 21.85 → 28.24 | 1.29 |
| pb2, g21, qa0, qcin, pb3, gb2 (side inputs) | 0.4 to 2.7 each | | |

**Heavily loaded nodes.**
- The schematic path is already slow (485 ps, about 81 ps per stage) because of loading. pb1 drives 8 gate inputs (45 fF), gb1 drives 6, and pb2 and pb3 drive 10 each.
- In absolute terms, the layout adds the most to pb1 (+13 fF).
- The most delay per fF is added on p21. Its rising edge comes from the NOR2's series 40λ PMOS stack, which is the weakest pull-up on the path.

## 4. Same vector, same simulator: pre vs post [Sim]

| Output (k = 5) | Pre (ngspice-45.2) | Post | Δ |
|---|---|---|---|
| s0 | 324.20 | 432.54 | +33.4 % |
| s1 | 208.35 | 276.08 | +32.5 % |
| **s2** | **485.17** | **666.62** | **+37.4 %** |
| s3 | 429.96 | 587.03 | +36.5 % |
| c4 | 408.56 | 553.72 | +35.5 % |
| input tCQ (b0, fall) | 132.29 | 185.11 | +39.9 % |

- The pre values on ngspice-45.2 equal the 4F ngspice-42 values for this vector to 0.01 ps (4F: s2 485.17).
- The headline "+36.0 %" in `step5g_results_rev4.md` compares post k = 5 against the 4F worst, which is a **different** vector (S1_fwd, s3, 490.02). The like-for-like figure is **+37.4 %**.

## 5. Which block dominates [Sim]

| Group (full chain) | Pre | Post | Δ | Share of post tpd | Share of Δ |
|---|---|---|---|---|---|
| L0: NAND2 gb1 + OAI21 pb1 | 205.74 | 265.95 | +60.21 | 39.9 % | 33.2 % |
| Prefix: NOR2 p21 + AOI21 c2b | 172.33 | 244.36 | +72.03 | 36.7 % | 39.7 % |
| Sum XOR2 (NOR2 z2 + AOI21 s2) | 107.10 | 156.31 | +49.21 | 23.4 % | 27.1 % |

- **The prefix network dominates the increase, and L0 dominates the absolute delay. The sum XOR stage is the smallest of the three.**
- Register loading is minor inside tpd. The qb0 net is worth 16 ps and the s2/D net 22 ps.
- The input register adds +52.8 ps of tCQ fall outside tpd. That is why CLK→D (+234 ps total) and f_op suffer more than tpd alone suggests.

## 6. Optimisation options (none applied; accepted files untouched)

Ranked by expected gain on this path. All gains are [Est] until simulated.

1. **Strengthen or unload p21 (biggest single node, 42 ps of parasitic effect).**
   - Upsize the XP21 NOR2 pull-up (series PMOS 40λ → 60λ), or
   - re-route p21 away from its 0.70 fF neighbour c2b.
   - This needs a new NOR2 variant cell, or a parent route change.
2. **Cut the internal stack-node junctions (25 ps here; 141 fF across the core).**
   - The series devices in the 3-input cells sit on contacted diffusion islands.
   - Sharing uncontacted diffusion between series transistors would shrink those areas a lot.
   - This is a cell redraw, and it helps every path.
3. **Take non-critical loads off pb1 and gb1 (30 ps each).**
   - pb1 also feeds the s0 XNOR and g10.
   - A small duplicate driver for the non-critical branch would cut the critical net's load. The cost is a few transistors.
   - This is a logic and placement change.
4. **Shorter wiring on the 6 path nets** (wiring is half of the increase).
   - The pb nets carry 5–6 fF to ground.
   - Moving the XS2 and XG20 cells closer to XP21, and the L0 bit-0 cells closer to the prefix columns, cuts this directly.
   - This needs a new placement or route revision, so the layout is re-verified.
5. **Sizing for the schematic path itself**, which is already 485 ps:
   - L0 OAI21/NAND2 drivers with fan-out 6–10 sit well above the optimal stage effort.
   - Upsizing them helps pre and post alike.
   - This changes the accepted 4F sizes, so it is a design decision for you.
6. **Input register:**
   - the TSPC Q fall (185 ps) sets CLK→D and f_op more than tpd does;
   - a stronger output inverter in the TSPC11 cell would be the lever.

## Caveats

- Junction values depend on the extracted perimeters. The BSIM3 gate-edge (PS) check E0-6 is still open, so the 50/50 junction/wiring split carries that uncertainty.
- The cap data come from run t11b while the model lot is T64H (known uncertainty).
- Knock-out deltas overlap, because shared coupling C is removed twice. They rank the nets; they do not add up to the total.
- `nodecap` numbers are hand-model estimates [Est], used only to explain the simulated deltas.
- Also noticed: `step5g_results_rev4.md` computes PDP with P at 250 MHz, while the 4F report used P at f_op. The two PDP figures are not comparable as written.
