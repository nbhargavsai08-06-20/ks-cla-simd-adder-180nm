# DRC evidence, extracted from the Magic logs

Bhargav Sai N, 2025102032. Generated Nov 23, 2026 from the Magic DRC output files listed below (text copied verbatim, nothing re-run).

Note: files named `*_drc_selftest.log` are a deliberate check: one known rule error is drawn on purpose to prove the DRC engine reports it (count 1). The real layout logs (`*_drc.log`, `*_top_drc.log`) all show count 0.

## INV

DRC: `05_magic/cells/inv/run1_draw/magic/inv_drc.log`
```
drc list count total = 0
drc listall why: (empty, no rule violated)
```
DRC: `05_magic/cells/inv/run1_draw/magic/inv_drc_selftest.log`
```
drc list count total = 1
drc listall why: (empty, no rule violated)
```

## NAND2

DRC: `05_magic/cells/nand2/run1_draw/magic/nand2_drc.log`
```
drc list count total = 0
drc listall why: (empty; in batch mode this list was empty even for the INV self-test error, so the count is the evidence)
```
DRC: `05_magic/cells/nand2/run1_draw/magic/nand2_drc_selftest.log`
```
drc list count total = 1
drc listall why: (empty; in batch mode this list was empty even for the INV self-test error, so the count is the evidence)
```

## NOR2

DRC: `05_magic/cells/nor2/run1_draw/magic/nor2_drc.log`
```
drc list count total = 0
drc listall why: (empty; in batch mode this list was empty even for the INV self-test error, so the count is the evidence)
```
DRC: `05_magic/cells/nor2/run1_draw/magic/nor2_drc_selftest.log`
```
drc list count total = 1
drc listall why: (empty; in batch mode this list was empty even for the INV self-test error, so the count is the evidence)
```

## AOI21 (pm12c, used in CLA)

DRC: `05_magic/cells/aoi21/run3_pm12c/magic/aoi21_drc.log`
```
drc list count total = 0
```
DRC: `05_magic/cells/aoi21/run3_pm12c/magic/aoi21_drc_before_edit.log`
```
drc list count total = 0
```

## OAI21 (pm12c, used in CLA)

DRC: `05_magic/cells/oai21/run3_pm12c/magic/oai21_drc.log`
```
drc list count total = 0
```
DRC: `05_magic/cells/oai21/run3_pm12c/magic/oai21_drc_before_edit.log`
```
drc list count total = 0
```

## TSPC11

DRC: `05_magic/cells/tspc11/run2_draw/magic/tspc11_drc.log`
```
drc list count total = 0
drc listall why: (empty; in batch mode this list was empty even for the INV self-test error, so the count is the evidence)
```
DRC: `05_magic/cells/tspc11/run2_draw/magic/tspc11_flat_drc.log`
```
drc list count total = 0
drc listall why: (empty; in batch mode this list was empty even for the INV self-test error, so the count is the evidence)
```

## CLA4 full (Part I)

DRC: `05_magic/step5g_cla4/run2/magic/cla4_drc_selftest.log`
```
drc list count total = 1
```
DRC: `05_magic/step5g_cla4/run2/magic/cla4_top_drc.log`
```
drc list count total = 0
```

## PG block

DRC: `05_magic/step5i_blocks/run1/magic/pg_top_drc.log`
```
drc list count total = 0
```

## Carry block

DRC: `05_magic/step5i_blocks/run1/magic/carry_top_drc.log`
```
drc list count total = 0
```

## Sum block

DRC: `05_magic/step5i_blocks/run1/magic/sum_top_drc.log`
```
drc list count total = 0
```

## SIMD8 (Part II)

DRC: `05_magic/step5h_simd8/run2/magic/simd8_top_drc.log`
```
drc list count total = 0
```
DRC: `05_magic/step5h_simd8/run2/magic/simd8_top_flat_drc.log`
```
drc list count total = 0
```

## Baseline 8-bit (Part II)

DRC: `05_magic/step5h_simd8/run2/magic/base8_top_drc.log`
```
drc list count total = 0
```
DRC: `05_magic/step5h_simd8/run2/magic/base8_top_flat_drc.log`
```
drc list count total = 0
```

## Carry-gating cell (Part II)

DRC: `05_magic/step5h_simd8/run2/magic/carry_gate_drc.log`
```
drc list count total = 0
```
DRC: `05_magic/step5h_simd8/run2/magic/carry_gate_flat_drc.log`
```
drc list count total = 0
```

