# gate3_scripts_pm12c: Option C verification (Bhargav Sai N, 2025102032)

Created Nov 9, 2026, after Bhargav chose Option C of `05_magic/docs/step5g_routing_recovery_proposal.md` ("Proceed with Option C verification").

These scripts make a **new** pm12c variant of each accepted AOI21/OAI21 cell and verify it. In each cell, the a and c poly contacts (4×4 pc) become stacked poly-metal1-metal2 contacts (5×5 pm12c), so the parent can land metal2 on them.

| Pin | Erased pc | Painted pm12c |
|---|---|---|
| a | (18,35,22,39) | (18,35,23,40) |
| c | (27,35,31,39) | (27,35,32,40) |

Nothing else changes: same transistors, diffusion, metal1, outline and ports.

## Run in WSL (one cell at a time)

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts_pm12c/run_gate_pm12c.sh" aoi21
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts_pm12c/run_gate_pm12c.sh" oai21
```

Each run writes only to the new folder `05_magic/cells/<cell>/run3_pm12c/` and refuses to start if that folder already exists. It also refuses to start unless the accepted .mag still has its accepted md5:

| Cell | Accepted .mag | md5 |
|---|---|---|
| AOI21 | `aoi21/run1_draw` | 6331cc81… |
| OAI21 | `oai21/run2_draw` | 436d1e6a… |

The accepted cell is copied into the run folder, and only that copy is edited. Both tech files, the accepted runs and the 5E helper scripts (in `gate3_scripts/` for AOI21 and `gate3_scripts_rev1/` for OAI21) are used in place and never changed. A full md5 manifest is taken before and after each run.

## What it checks

| Step | File | Pass condition |
|---|---|---|
| Magic build + DRC | `pm12c_variant_verify.tcl` | self-test 1 (1 λ poly) and self-test 2 (two pm12c 3 λ apart) both flag; the accepted copy has 0 DRC errors before the edit; the variant has 0 DRC errors |
| Geometry diff | `check_variant_diff.py` | pixel compare of variant vs accepted .mag shows only the approved edit; CIF cut counts unchanged except 2 new via1 cuts |
| Netlist checks | 5E helpers | reference netlist, model map, device/port/bulk/inner-input/junction compare, cap totals (variant and accepted) |
| LVS | Netgen | "Circuits match uniquely" |
| FO1 | 4C testbench | 5 sims (pre, post devices, post PEX, wire ±20%), truth tables 8/8, variant vs accepted worst tp and power |
| K9 | `k9_parent_test.tcl` + `check_k9.py` | parent metal2 on the new contacts gives 0 errors hierarchical and flattened (CTRL, E, EW, W5, H); NEG self-test flags; EW extraction connects parent na/nc to child a/c. V3 (3-wide partial landing) is reported for information only |

Send back `status.log` from both run folders, or the whole `run3_pm12c` folders.
