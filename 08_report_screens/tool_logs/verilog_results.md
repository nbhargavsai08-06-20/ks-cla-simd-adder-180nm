# Verilog testbench results (Icarus Verilog), copied from 02_verilog/sim/*.log

Bhargav Sai N, 2025102032. Last lines of each simulation log, verbatim.

## tb_baseline_adder8_core
```
failing vectors : 0
PASS: baseline_adder8_core, 131072/131072 vectors correct
```

## tb_carry_gate
```
    0       1   |  1   (1)  | 8-bit:      carry passed
PASS: carry_gate, 4/4 truth-table rows correct
```

## tb_cla4_core
```
PASS: cla4_core, 520/520 vectors correct (512 exhaustive + 8 named), Sum and Cout checked
```

## tb_cla4_reg
```
checks: 2 warm-up, 7 not-early, 7 named results, 512 streamed results (512 vectors incl. flush)
PASS: cla4_reg, 528/528 checks correct, latency = 1 rising edge after input capture
```

## tb_dff_bank
```
checks: 2 X-before-first-edge, 1040 no-change-before-edge, 1040 capture, 1038 no-change-while-high
PASS: dff_bank (WIDTH=9 and WIDTH=5), 3120/3120 checks correct
```

## tb_prefix_ks4
```
Part A (arithmetic reference, valid P/G) : 512 vectors, 0 errors
Part B (ripple reference, all raw g/p)   : 1024 vectors, 0 errors
PASS: prefix_ks4, 1536/1536 vectors correct
```

## tb_simd_adder8_core
```
failing vectors : 0 (mode0 0, mode1 0)
PASS: simd_adder8_core, 262144/262144 vectors correct
```

## tb_simd_adder8_reg
```
output checks        : 262170 = warm-up 2 + not-early 8 + latency results 8 + toggle 8 + exhaustive 262144
failing checks       : 0
per-signal errors    : Sum 0, Cout 0, cout0 0
PASS: simd_adder8_reg, 262144/262144 exhaustive results correct, 262170/262170 checks in total, latency = 1 rising edge after input capture
```

## tb_sum_block4
```
PASS: sum_block4, 516/516 vectors correct (512 exhaustive + 4 named)
```

