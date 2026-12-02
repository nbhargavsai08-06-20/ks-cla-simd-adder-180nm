# gate3_scripts_rev1: OAI21 rerun with the approved rev 1 plan (Bhargav Sai N, 2025102032)

Created 8 Nov 2026 after Bhargav approved the fix in `../oai21/fix/oai21_drc_fix_proposal.md`
(plan rectangle #30 extended from y 28 to y 31, which closes the 1 λ metal1 notch Magic reported in `oai21/run1_draw`).

This folder is a copy of `../gate3_scripts/` (left unchanged) with only these differences:

| File | Difference |
|---|---|
| `plan_table.py` | reads `<cell>/plan_rev1/make_<cell>_plan.py` instead of `<cell>/plan/` |
| `run_gate_5e.sh` | default run name `run2`; accepts `oai21` only; required files and md5 lines include `oai21/plan_rev1/` and the fix proposal; Tcl and Netgen paths point to `gate3_scripts_rev1/`; adds the plan notch check (`plan_notches.log`) |
| `check_plan_notches.py` | same file as in `gate3_scripts/` |

Not copied: `README_gate3_scripts.md`, `make_gate3_layout_fig.py` (report figure tool, used from `gate3_scripts/`).

Run in WSL:

```
bash "/mnt/c/Sem 3/vlsi_pro/05_magic/cells/gate3_scripts_rev1/run_gate_5e.sh" oai21
```

It writes only into `05_magic/cells/oai21/run2_draw/` and refuses to start if that folder exists.
`oai21/plan/`, `oai21/run1_draw/` and both technology files are only read.
