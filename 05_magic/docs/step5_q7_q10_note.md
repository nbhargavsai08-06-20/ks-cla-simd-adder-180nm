# Part I Q7 (floor plan and pitches) and Q10 (fmax with post-layout flip-flop numbers)

Bhargav Sai N, 2025102032. Nov 23, 2026. Nothing was re-simulated for this note. It collects numbers from the existing reports and fixes one Q10 entry. The Step 5G report is left unchanged; this note is the correction.

## Q7: floor plan of the complete circuit

Figure: `q7_floorplan/cla4_floorplan_q7.png` (drawn from the placement file `step5g_cla4/data_rev1/place_5f_g18.json` that the layout was built from; script `q7_floorplan/make_floorplan_q7.py`). Layout render: `08_report_screens/part1/magic_render/07_cla4_top_magic_plot.png`.

The layout is a **five-row, bit-sliced standard-cell floor plan**, 788 x 470 lambda = 70.92 x 42.30 um = **2999.9 um^2** [Derived from the layout bbox]:

| Row | y (lambda) | Contents | Data flow |
|---|---|---|---|
| R1 | 376-470 | A[3:0] input TSPC registers | inputs enter at the top |
| R2 | 282-376 | B[3:0] + Cin input TSPC registers | |
| R3 | 188-282 | level 0 (g-bar NAND2, p-bar OAI21/XNOR) + level 1 prefix (G21, P21, G32, P32, G43, P43, G10) + Cin inverter | P/G block |
| R4 | 94-188 | levels 2-3 prefix (G20, G30, G41, P41, G40) + sum XNOR/XOR pairs | carry + sum blocks |
| R5 | 0-94 | Sum[3:0] + Cout output TSPC registers + the 20/10 lambda handout load inverters | outputs leave at the bottom |

Bit 0 is on the right and bit 3 on the left in every row, so each bit's register, P/G gates, sum gates and output register line up vertically. The carry signals travel right to left in R3/R4, which is the direction the prefix tree combines bits.

### Pitches in the regular structures

| Pitch | Value | Where it comes from |
|---|---|---|
| **Vertical: row pitch (cell height)** | **94 lambda = 8.46 um** | every cell (INV, NAND2, NOR2, AOI21, OAI21, TSPC11) is drawn on the same 94 lambda rail-to-rail height, so all rows abut |
| Vertical: rails | metal1 rail at each row edge (8 lambda per row, e.g. R5 GND y 86-94), shared with the neighbouring row | R1, R3, R5 are mirrored (MX), so each row boundary is one shared rail: GND at y 94 and 282, VDDC at 188, VDDI at 376, GND at the top, VDDO/VDDL at the bottom (labels checked in `cla4_top_flat.mag`) |
| **Horizontal: bit-slice pitch** | **150 lambda = 13.5 um** | x of the A registers 45/195/345/495, the B registers 36/186/336/486, the g-bar NAND2s 80/230/380/530, the sum gates 80/230/380/530, the sum registers 182/332/482/632: every bit repeats 150 lambda apart |
| Horizontal: cell widths | INV 24, NAND2 32, NOR2 32, AOI21 42, OAI21 42, TSPC11 90 lambda | from the cells' `.mag` files; cells abut inside a bit slice |
| Routing tracks | 9 lambda pitch, metal2 vertical / metal3 horizontal | Step 5G routing (37 candidate horizontal tracks, y 62-404); metal1 is used inside cells and for the rails |
| Poly gate pitch inside a cell | 8 lambda (for example NAND2 gates at x 11-13 and 19-21) | gate 2 lambda + 6 lambda between gates sharing one diffusion |
| n-well spacing between differently-biased wells | 18 lambda | K2: conservative MOSIS rule 1.2 (the tech file only requires 6 lambda) |

## Q10: maximum clock frequency, handout formula, post-layout

The Step 5G report row "handout formula T = tpd,max + tsu + th" used the **schematic** flip-flop numbers (tsu 46, th 22 ps, Step 4E) in the post-layout column. The post-layout TSPC11 values are (Step 5F-T, case f, `cells/tspc11/report/step5f_t_tspc_report.md` section 5.3) **tsu = max(67, -4) = 67 ps, th = max(33, -41) = 33 ps** [Sim].

| Clock limit, post-layout | Value |
|---|---|
| Handout formula T = tpd,max + tsu + th (corrected) | 666.6 + 67 + 33 = **766.6 ps -> fmax = 1.304 GHz** [Derived] (Step 5G report said 734.6 ps / 1.361 GHz) |
| Conventional T = (CLK -> D),max + tsu | 851.7 + 67 = 918.7 ps -> 1.089 GHz [Derived] (with the functional-only setup0 of 43 ps: 894.7 ps -> 1.118 GHz) |
| **Simulated (all 512 vectors correct)** | **T = 910 ps -> f_op = 1.099 GHz** [Sim] (unchanged; 900 ps fails) |

Why the formula is optimistic: it leaves out the input-register clock-to-Q (up to 224.7 ps post-layout). The data only starts moving through the adder tCQ after the clock edge, so the real minimum period is tCQ + tpd + tsu, which is what the simulation shows. The simulated 910 ps sits between the functional-setup bound (894.7 ps) and the 10 %-tCQ-push setup bound (918.7 ps), so the three numbers are consistent. Quote 1.099 GHz as the measured fmax and show the formula value with this explanation.

Q11 (PDP at fmax) uses the simulated f_op and is unchanged: 2331.1 uW x 666.6 ps = 1.554 pJ (see `step5_closeout_K2_E0-6_Q11.md`).
