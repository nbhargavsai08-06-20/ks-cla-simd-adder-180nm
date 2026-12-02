# 02_verilog: Step 2, Verilog implementation
Bhargav Sai N, 2025102032 · VLSI Design Course Project (4-bit CLA + SIMD 8-bit adder)

Behavioral (positive-logic) Verilog for Part III of the handout, built one module at a time.
Every module has a self-checking testbench.

> **Functional vs. timing:** all simulations here are zero-delay Icarus Verilog runs.
> They prove the logic is correct and that results land on the correct clock cycle.
> They give **no** delay, setup/hold, f_max, power, PDP or EDP numbers. Those come only
> from NGSPICE (Step 3 and post-layout).

## Folder structure

```
02_verilog/
├── README.md        this file
├── rtl/             synthesizable design modules (one module per file)
├── tb/              testbenches (tb_<module>.v)
├── docs/            architecture reviews, module notes, corrections, decisions
└── sim/             generated outputs: simulation executables (*.out), waveforms (*.vcd), logs (*.log)
```

`sim/` holds only generated files. Everything in it can be recreated by re-running the commands below.

## Current contents

| Folder | File | What it is | Status |
|---|---|---|---|
| rtl | `pg_block4.v` | Propagate/Generate block, outputs five-element g[4:0], p[4:0] (index 0 = cin) | done, 512/512 PASS |
| tb | `tb_pg_block4.v` | exhaustive self-checking testbench for `pg_block4` | done |
| docs | `step2_module_hierarchy_proposal.md` | module hierarchy, ports, test plan | approved |
| docs | `step2_architecture_review.md` | frozen indexing, polarity table, timing definitions, SIMD truth table, claim audit | approved |
| docs | `step1_corrections.md` | corrections to the (unmodified) Step 1 document | reference |
| docs | `notes_01_pg_block4.md` | explanation of module 1 | for review |

Planned modules, in build order: `prefix_ks4` → `sum_block4` → `cla4_core` → `dff_bank` → `cla4_reg` → `carry_gate` → `simd_adder8_core` (+ baseline 8-bit core) → `simd_adder8_reg`.

## How to compile and run (Icarus Verilog on Windows)

Always start in `C:\Sem 3\vlsi_pro\02_verilog\`. The pattern for every module is:
1. **Compile** from `02_verilog` (the executable goes into `sim\`).
2. **Run** from inside `sim\`. Testbenches write their `.vcd` into the folder `vvp` is run from, so running inside `sim\` keeps all generated files there.

General form:
```
iverilog -g2005 -Wall -o sim\sim_<module>.out rtl\<all needed rtl files> tb\tb_<module>.v
cd sim
vvp sim_<module>.out
gtkwave tb_<module>.vcd
cd ..
```

### `pg_block4`

**PowerShell** (shows the output on screen *and* saves a log):
```
cd "C:\Sem 3\vlsi_pro\02_verilog"
iverilog -g2005 -Wall -o sim\sim_pg_block4.out rtl\pg_block4.v tb\tb_pg_block4.v
cd sim
vvp sim_pg_block4.out | Tee-Object -FilePath tb_pg_block4.log
gtkwave tb_pg_block4.vcd
cd ..
```

**Command Prompt (cmd.exe)** (log saved, then shown):
```
cd /d "C:\Sem 3\vlsi_pro\02_verilog"
iverilog -g2005 -Wall -o sim\sim_pg_block4.out rtl\pg_block4.v tb\tb_pg_block4.v
cd sim
vvp sim_pg_block4.out > tb_pg_block4.log
type tb_pg_block4.log
gtkwave tb_pg_block4.vcd
cd ..
```

Expected last lines:
```
PASS: pg_block4, 512/512 exhaustive vectors correct
```

Flags used:
- `-g2005`: compile as Verilog-2005.
- `-Wall`: show all warnings. A clean compile shows none.
- `-o`: name of the compiled simulation file.

## Conventions used in all modules
- Five-element prefix indexing, carry-in at index 0 (`docs/step2_architecture_review.md` §1).
- Positive-logic `assign` statements, with comments naming the intended transistor gate (polarity plan: review §2).
- Explicitly sized signals, `` `default_nettype none `` in every file.
- Combinational modules (`*_core`, blocks) are kept separate from sequential ones (`dff_bank`, `*_reg`).
- Self-checking testbenches compare against an independent reference model and print `PASS`/`FAIL`.
