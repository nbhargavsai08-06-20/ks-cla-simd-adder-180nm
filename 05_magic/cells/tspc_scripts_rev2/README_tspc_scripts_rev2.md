# tspc_scripts_rev2: TSPC11 characterisation of run 2 (Bhargav Sai N, 2025102032)

Created 8 Nov 2026 after reviewing `05_magic/cells/tspc11/run2_draw/status.log`.

## Run 2 layout results [Meas]

| Check | Result |
|---|---|
| DRC self-test | PASS (deliberate error flagged) |
| DRC, all three cells (tspc9, tspc11, tspc11_flat) | 0 |
| Netgen | "Circuits match uniquely" on both cells |
| mag vs plan, all three cells | PASS |
| Cuts | PASS |
| Device, stack-order, junction checks | PASS |
| Existing files | 1111 unchanged |
| Magic extresist (`tolerance 10 ; extresist`, first form tried) | 38 resistors, 5 on clk |

## Why a rev 2 char runner

Reading `run2_draw/magic_rc/tspc11_rc.spice` [Meas, from the file] showed that the raw Magic RC netlist cannot be used as the case f DUT. It has three problems, compared with the C-extracted netlist `verify/tspc11_sim_pex.spice` (case d):

1. Every MOSFET bulk is the global substrate name `Gnd`/`Vdd`, not the explicit `gnd`/`vdd`. With `.global` removed, as in every other case, the bulks would float.
2. After the node split, AS/AD/PS/PD are 0 on most devices. For example, M1000 has ad = as = 0 here but 2.106p / 0.405p in case d. Most of the junction capacitance would be lost, which would make case f look faster than it really is.
3. The capacitor list differs: the x/y wiring caps are missing, and some substrate caps go to `Gnd` and are marked `**FLOATING`.

So `merge_rc_tspc.py` builds the case f DUT as follows:
- **From the case d netlist:** the devices, bulks, W/L, AS/AD/PS/PD and every capacitor.
- **From the Magic RC netlist:** every device terminal is moved to the node Magic gave it, and all 38 resistors are added (clk, d, x, y, qb9, q, vdd, gnd).
- **Checks:**
  - Each device must match case d (terminals by net, W, L, type).
  - Each net's resistors must form one connected tree.
  - Every capacitor must land on an existing node.
- **Capacitor placement:** capacitors stay on the net root, as Magic places them [Assump]. x and y have no root node in the RC network, so their most-connected node is renamed x / y. This keeps the 4E probes `v(xdut.x)` and `v(xdut.y)` working.

Clock resistance from the clk pin to each clk gate [Meas, Magic extresist] compared with the hand model `clk_rc_hand.py` [Derived]:

| Gate | Magic extresist | Hand model |
|---|---|---|
| MP2 | 74.7 Ω | — |
| MN3A | 128.6 Ω | — |
| MN2B | 351.9 Ω | 368.9 Ω |
| MP1B | 513.6 Ω | 530.6 Ω |

The two agree to within 17 Ω, about 3%.

## Difference from `../tspc_scripts_rev1/run_tspc_5ft.sh` (left unchanged)

`run_tspc_char.sh` is only the `char` part of the rev 1 runner. It uses all rev 1 scripts in place. The only change is case `f_post_rc`: its DUT is `sim/f_post_rc/dut.spice` from `merge_rc_tspc.py`, with the log in `sim/f_post_rc/merge_rc.log`. Case `f_hand_clkR` is kept as the cross-check.

## Run in WSL

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/tspc_scripts_rev2/run_tspc_char.sh"
```

- The run writes only into `05_magic/cells/tspc11/run2_draw/sim/`, and refuses to start if that folder exists.
- It takes about 15–30 min (sequential ngspice runs) and about 0.5 GB of disk.
- Paste `run2_draw/sim/status_char.log` when it finishes.
