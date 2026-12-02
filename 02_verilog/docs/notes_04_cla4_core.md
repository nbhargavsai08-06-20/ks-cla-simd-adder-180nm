# Module 4 of 9: `cla4_core` (integrated combinational 4-bit CLA)
Bhargav Sai N, 2025102032 · Step 2, Verilog

Files created (relative to `02_verilog/`):
- `rtl/cla4_core.v`: design
- `tb/tb_cla4_core.v`: testbench
- `docs/notes_04_cla4_core.md`: this note
- `sim/sim_cla4_core.out`, `sim/tb_cla4_core.vcd`, `sim/tb_cla4_core.log`: generated outputs

Status: **written and functionally verified (zero-delay): 520/520 PASS, Sum and Cout checked, no warnings. Waiting for your review before Module 5 (`dff_bank`).**

---

## 1. Why this is a structural integration module

`cla4_core` contains **no logic of its own**, apart from one wire assignment (`Cout = c[3]`). It only *instantiates* the three verified blocks and *connects* them with internal nets. In Verilog terms that's **structural** description (a netlist of module instances), as opposed to the dataflow `assign` equations inside the blocks.

Why that matters:
- Each block was verified on its own (modules 1–3). The only new things that can go wrong here are **wiring errors**: a wrong index, a swapped bus, or a missing connection. The testbench targets exactly that (see the mutation tests in §5).
- It mirrors the physical design. The SPICE netlist and the Magic layout will be the same three sub-circuits connected the same way, so this file is also the connection plan for Step 3.
- Named port connections (`.p (p[4:1])`) make every connection explicit and order-independent, so a port can't silently shift because of argument order.

It is **purely combinational**: no clock, register, reset, or delay. The 9 input and 5 output DFFs belong to the separate wrapper `cla4_reg` (a later module), as you required.

## 2. Signal flow through the three modules

```
A[3:0], B[3:0], Cin
      │
      ▼
 ┌───────────┐  g[4:0] (g[0]=Cin)      ┌────────────┐
 │ pg_block4 │──p[4:0] (p[0]=0)───────►│ prefix_ks4 │──c[3:0]
 │  u_pg     │                         │  u_pfx     │   │
 └───────────┘                         └────────────┘   │
      │ p[4:1]                                          │
      ▼                                 c[2:0]=c1..c3   │
 ┌────────────┐◄────────────────────────────────────────┤
 │ sum_block4 │◄── Cin (c0)                             │
 │  u_sum     │                                         │ c[3]=c4
 └────────────┘                                         ▼
      │ sum[3:0]                                       Cout
      ▼
   Sum[3:0]
```

| Net | Width | Driven by | Read by | Meaning |
|---|---|---|---|---|
| `g` | 5 | `u_pg` | `u_pfx` | generate, prefix index 0..4, g[0] = Cin |
| `p` | 5 | `u_pg` | `u_pfx` (all 5), `u_sum` (p[4:1]) | propagate, p[0] = 0 |
| `c` | 4 | `u_pfx` | `u_sum` (c[2:0]), `Cout` (c[3]) | c1, c2, c3, c4 |
| `Cin` | 1 | top input | `u_pg.cin`, `u_sum.cin` | c0 |

Two notes on the connections:
- `p[0]` is driven (constant 0) but only `prefix_ks4` receives it, and that module doesn't use it either. `sum_block4` gets `p[4:1]` because its port is declared `[4:1]`, so the indices line up with no re-mapping.
- `Cin` goes to `sum_block4` directly. That's the same net as `g[0]`. I used `Cin` because it reads clearer, and both are identical by construction in `pg_block4`.

## 3. Why c4 bypasses `sum_block4`

The sum block computes Sᵢ = pᵢ ⊕ cᵢ for bits 0..3, which needs the carries **into** those bits: c0..c3. c4 is the carry **out of** bit 3. There is no bit 4 to add it to, so no sum bit uses it. It's simply the adder's carry-out, which the handout lists as a separate output (Fig. 1(i): `cout` has its own DFF).

Physically this also helps: c4 is produced at prefix level L3 (true polarity, review §2.3 row 16) and goes straight to the output DFF without passing through an XOR.

## 4. Why this testbench verifies the complete combinational adder

- **Exhaustive:** a 4-bit adder with carry-in has exactly 9 input bits, so 2⁹ = 512 combinations is *every possible input*. Testing all of them leaves no untested case. This is a complete functional proof for a combinational circuit (one without memory), not just a sample.
- **Fully independent reference:** `ref_total = A + B + Cin` is ordinary integer addition into a **5-bit** variable, so the carry-out is kept (Verilog sizes the addition to the widest operand *including* the left-hand side, here 5 bits). No P/G, prefix, or XOR equation appears in the reference, so a mistake in the design's equations cannot be copied into the expected answer.
- **Both outputs** are compared together as `{Cout, Sum} !== ref_total`. `!==` is case inequality, so X (unknown) or Z (unconnected) on any bit is a failure. That would catch, for example, a port left unconnected in the integration.
- **Black-box:** only `cla4_core` is instantiated and driven, so the three blocks and their wiring are all tested together.
- **Sample vectors use the same `apply_and_check` task**, so nothing printed is unchecked (the lesson from module 3).

### Named vectors and what each one shows
| Vector | Purpose |
|---|---|
| 0 + 0 + 0 | trivial zero |
| 5 + 3 + 0 = 8 | normal addition with internal carries |
| 15 + 1 + 0 = 16 | carry ripples through every bit → Sum 0000, **Cout 1 (overflow)** |
| 15 + 0 + 0, then 15 + 0 + 1 | **handout Part I.9 worst case**: Cin 0→1 flips Sum 1111→0000 and Cout 0→1 |
| 0 + 0 + 1 | Cin alone reaches Sum[0] |
| 8 + 8 + 0 | only the MSB generates → Cout without any propagation |
| 15 + 15 + 1 = 31 | maximum input |

## 5. Verification results

**Tool:** Icarus Verilog version 12.0 (stable)

**Exact commands** (run in my environment, from `02_verilog/`):
```
iverilog -g2005 -Wall -o sim/sim_cla4_core.out rtl/pg_block4.v rtl/prefix_ks4.v rtl/sum_block4.v rtl/cla4_core.v tb/tb_cla4_core.v
cd sim
vvp sim_cla4_core.out
```
**Compile warnings:** none (exit code 0).

**Output** (`sim/tb_cla4_core.log`):
```
---- sample vectors ----
A=0000( 0) B=0000( 0) Cin=0 : Cout=0 Sum=0000  exp 0 0000        ok
A=0101( 5) B=0011( 3) Cin=0 : Cout=0 Sum=1000  exp 0 1000        ok
A=1111(15) B=0001( 1) Cin=0 : Cout=1 Sum=0000  exp 1 0000        ok
A=1111(15) B=0000( 0) Cin=0 : Cout=0 Sum=1111  exp 0 1111        ok
A=1111(15) B=0000( 0) Cin=1 : Cout=1 Sum=0000  exp 1 0000        ok
A=0000( 0) B=0000( 0) Cin=1 : Cout=0 Sum=0001  exp 0 0001        ok
A=1000( 8) B=1000( 8) Cin=0 : Cout=1 Sum=0000  exp 1 0000        ok
A=1111(15) B=1111(15) Cin=1 : Cout=1 Sum=1111  exp 1 1111        ok
------------------------
PASS: cla4_core, 520/520 vectors correct (512 exhaustive + 8 named), Sum and Cout checked
```

**Mutation tests (integration wiring bugs, scratch copies only):**
| Deliberate bug in `cla4_core` | Result |
|---|---|
| carries to `sum_block4` swapped: `{c[2], c[0], c[1]}` instead of `c[2:0]` | `FAIL: 128 errors in 520` |
| `Cout = c[2]` (c3) instead of `c[3]` (c4) | `FAIL: 130 errors in 520` |

So the testbench catches the kind of mistakes integration can introduce.

## 6. What this simulation does **not** prove

This is a **zero-delay functional (behavioral) simulation**. It proves that the Boolean function of the integrated design is exactly 4-bit addition for every input. It does **not** tell us:
- **Timing:** t_pd,max, tpLH/tpHL, which path is actually critical (Cin vs A/B launched, review §2.5), setup/hold, or f_max. In this simulation every gate switches in 0 time.
- **Power:** dynamic or leakage power, PDP, EDP.
- **Area:** transistor count, sizing, or layout area.
- **Layout effects:** parasitic capacitance and resistance, post-layout delay, DRC/LVS correctness.
- **Transistor-level correctness of the polarity plan:** that the SPICE netlist with inverted signals (review §2) behaves like this positive-logic model. That was checked Booleanly by script, but the real circuit must be verified in NGSPICE.
- **Glitches/hazards:** temporary wrong values while signals settle. With zero delay they can't appear here.

All of those come from NGSPICE (pre-layout in Step 3, post-layout later). Synthesis timing on the FPGA would be a separate, FPGA-specific number, not our transistor-level result.

## 7. How to run on your PC (from `C:\Sem 3\vlsi_pro\02_verilog\`)

PowerShell:
```
iverilog -g2005 -Wall -o sim\sim_cla4_core.out rtl\pg_block4.v rtl\prefix_ks4.v rtl\sum_block4.v rtl\cla4_core.v tb\tb_cla4_core.v
cd sim
vvp sim_cla4_core.out | Tee-Object -FilePath tb_cla4_core.log
gtkwave tb_cla4_core.vcd
cd ..
```
cmd.exe: replace the `vvp` line with `vvp sim_cla4_core.out > tb_cla4_core.log` then `type tb_cla4_core.log`.

In GTKWave you can expand `tb_cla4_core → dut → u_pg / u_pfx / u_sum` to see every internal net.

## Notes for your review
1. **`cin_b` (G-B dual rail):** per your interface, `cla4_core` has only `Cin`. I did **not** add an internal `cin_b` wire (you said no additional functionality). The dual-rail carry-in exists only at transistor level and is documented in the header comment. This closes the open point from `notes_01` §"Assumptions" item 2.
2. **VCD location:** the testbench writes `tb_cla4_core.vcd` to the folder `vvp` is run from (same convention as modules 1–3). Running from `sim\` puts it in `sim\`. I didn't hard-code `sim/` in the path, because then running from `sim\` would look for `sim\sim\`.
3. `README.md` was not changed and doesn't yet list modules 2–4.
