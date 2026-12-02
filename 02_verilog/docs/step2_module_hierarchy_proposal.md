# Step 2: Verilog Module Hierarchy and Interface Proposal
Bhargav Sai N, 2025102032 · VLSI Design Course Project

Status: **proposal only, no code written yet.** Waiting for your approval and for answers to the questions in section 6.

---

## 1. Guiding idea

Each Verilog module corresponds to one hardware block from the Step 1 architecture (Fig. 1(ii) of the handout: P/G → CLA → Sum). That way:
- the Verilog, SPICE netlists, and Magic layouts all use the **same block names and signal names**, which makes the report and viva consistent;
- each block can be tested on its own before integrating.

Combinational arithmetic and registers are kept **strictly separate** (as you asked): the `*_core` modules contain no clock, and the `*_reg` wrappers add only DFFs.

---

## 2. Module hierarchy

```
PART I: 4-bit CLA
cla4_reg                     (registered wrapper: Fig. 1(i))
├── dff_bank #(9)   u_in     a[3:0], b[3:0], cin  → 9 input DFFs
├── cla4_core       u_cla    purely combinational 4-bit CLA (Fig. 1(ii))
│   ├── pg_block4     u_pg   pi = ai ^ bi,  gi = ai & bi
│   ├── prefix_ks4    u_pfx  3-level Kogge-Stone carry tree → c1..c4
│   └── sum_block4    u_sum  si = pi ^ ci
└── dff_bank #(5)   u_out    sum[3:0], cout       → 5 output DFFs

PART II: SIMD-reconfigurable 8-bit adder
simd_adder8_reg              (registered wrapper)
├── dff_bank #(N_IN)  u_in   (input count depends on question Q1/Q2 below)
├── simd_adder8_core  u_simd purely combinational
│   ├── cla4_core     u_cla0 lower lane  (bits 3:0)  – same module as Part I
│   ├── carry_gate    u_gate cin1 = cout0 AND (NOT simd_mode)
│   └── cla4_core     u_cla1 upper lane  (bits 7:4)
└── dff_bank #(N_OUT) u_out

Shared:
dff_bank #(WIDTH)            parameterized bank of positive-edge D flip-flops
```

**Reuse:** `simd_adder8_core` instantiates the *same* `cla4_core` twice, exactly as the handout requires ("two instances of your previously designed 4-bit CLA module").

---

## 3. Signal interfaces

### 3.1 `pg_block4` (combinational)
| Port | Dir | Width | Meaning |
|---|---|---|---|
| a, b | in | 4 | operand bits |
| p | out | 4 | propagate, p[i] = a[i] ^ b[i] |
| g | out | 4 | generate, g[i] = a[i] & b[i] |

### 3.2 `prefix_ks4` (combinational): the CLA block
| Port | Dir | Width | Meaning |
|---|---|---|---|
| p, g | in | 4 | bitwise propagate and generate |
| cin | in | 1 | carry-in (treated as position 0 of the tree) |
| c | out | 4 | carries into bits 1..3 and cout: c[0]=c1, c[1]=c2, c[2]=c3, c[3]=c4 |

Internal tree, exactly as in Step 1 (W&H §11.2.2.8). Cin is placed at tree position 0 with G0 = cin and P0 = 0, and bit i of the operands sits at position i+1.

| Level | Cell | Equation | Note |
|---|---|---|---|
| 1 | gray | G1:0 = g0 + p0·cin | final → **c1** |
| 1 | black | G2:1 = g1 + p1·g0, P2:1 = p1·p0 | |
| 1 | black | G3:2 = g2 + p2·g1, P3:2 = p2·p1 | |
| 1 | black | G4:3 = g3 + p3·g2, P4:3 = p3·p2 | |
| 2 | gray | G2:0 = G2:1 + P2:1·cin | final → **c2** |
| 2 | gray | G3:0 = G3:2 + P3:2·G1:0 | final → **c3** |
| 2 | black | G4:1 = G4:3 + P4:3·G2:1, P4:1 = P4:3·P2:1 | |
| 3 | gray | G4:0 = G4:1 + P4:1·cin | final → **c4 = cout** |

(Here g0..g3 and p0..p3 are the bitwise signals of operand bits 0..3.)

Each cell is written as its own `assign` line with the signal name used later in SPICE (e.g. `G41`, `P41`), so you can point at any line and say which gate it becomes.

### 3.3 `sum_block4` (combinational)
| Port | Dir | Width | Meaning |
|---|---|---|---|
| p | in | 4 | propagate |
| cin | in | 1 | c0 |
| c | in | 3 | c1..c3 (from prefix tree) |
| sum | out | 4 | sum[0] = p[0]^cin, sum[i] = p[i]^c[i] |

### 3.4 `cla4_core` (combinational top of Part I)
| Port | Dir | Width |
|---|---|---|
| a, b | in | 4 |
| cin | in | 1 |
| sum | out | 4 |
| cout | out | 1 |

### 3.5 `dff_bank #(WIDTH)`
| Port | Dir | Width | Meaning |
|---|---|---|---|
| clk | in | 1 | positive-edge clock |
| d | in | WIDTH | data in |
| q | out | WIDTH | data out, updates on rising edge |

Behavioral `always @(posedge clk) q <= d;`. **No reset**, to match the TSPC flip-flop we'll build in SPICE, which has none (see Q3).

### 3.6 `cla4_reg` (Fig. 1(i))
| Port | Dir | Width |
|---|---|---|
| clk | in | 1 |
| a, b | in | 4 |
| cin | in | 1 |
| sum | out | 4 (registered) |
| cout | out | 1 (registered) |

Behavior: inputs applied before rising edge k, so the result appears at the outputs after rising edge k+1. That's **exactly one cycle of latency**, matching Fig. 1(iii).

### 3.7 `carry_gate` (combinational): the Part II gating cell
| Port | Dir | Width | Meaning |
|---|---|---|---|
| cout0 | in | 1 | carry-out of lower CLA |
| simd_mode | in | 1 | 0 = 8-bit, 1 = dual 4-bit |
| cin1 | out | 1 | carry into upper CLA: cin1 = cout0 & ~simd_mode |

Kept as a separate module so it maps 1:1 to the gating cell we lay out in Magic (Part II.2).

### 3.8 `simd_adder8_core` (combinational top of Part II)
| Port | Dir | Width | Meaning |
|---|---|---|---|
| a, b | in | 8 | operands. In mode 1, a[3:0]/b[3:0] are lane 0 and a[7:4]/b[7:4] are lane 1 |
| cin | in | 1 | carry into lane 0 (bit 0) |
| simd_mode | in | 1 | 0 = one 8-bit add, 1 = two independent 4-bit adds |
| sum | out | 8 | mode 0: 8-bit sum. Mode 1: {lane1 sum, lane0 sum} |
| cout | out | 1 | carry-out of upper CLA (c8 in mode 0, lane 1 carry-out in mode 1) |
| cout0 | out | 1 | lane-0 carry-out. **Proposed extra port, see Q1** |

### 3.9 `simd_adder8_reg`
Same ports as `simd_adder8_core` plus `clk`, with input and output DFF banks. The register count depends on Q1 and Q2.

---

## 4. How this maps to the architecture we studied

| Architecture element (Step 1) | Verilog element |
|---|---|
| Fig. 1(i) input DFFs ×9 (a, b, cin; TA-confirmed) | `dff_bank #(9) u_in` in `cla4_reg` |
| P/G block | `pg_block4` |
| CLA block = 3-level Kogge-Stone prefix tree | `prefix_ks4`, one `assign` per gray/black cell |
| Sum block (XOR) | `sum_block4` |
| Output DFFs ×5 | `dff_bank #(5) u_out` |
| Part II CLA0 / CLA1 | two instances of `cla4_core` |
| Carry-gating cell (NOR2 in transistor form) | `carry_gate` |

**One thing to understand, not a change to the design:** in Step 1 the transistor version uses *inverting* gates (AOI/OAI with alternating polarity), and the gating cell becomes NOR(c4_b, simd_mode). In Verilog I'll write everything in **positive logic** (`cin1 = cout0 & ~simd_mode`). The two are logically identical, since NOR(c4_b, simd_mode) = ~c4_b & ~simd_mode = cout0 & ~simd_mode. Polarity tricks are a transistor-level speed optimization, and putting them in the Verilog would only make it harder to read. I'll add a comment in the code pointing this out.

**Terminology:** the handout asks for a "behavioural description". The block modules use continuous `assign` statements (dataflow style, a subset of behavioral Verilog) and the DFFs use `always @(posedge clk)`, which is behavioral. I'm *not* using gate primitives or transistor-level switches. If your TA wants a single-line behavioral model too, the testbench's golden reference (`{cout,sum} = a + b + cin`) already is one.

---

## 5. Testbench plan (self-checking)

Every testbench compares the design against a **golden reference model** computed independently with Verilog's `+` operator, counts mismatches, and prints `PASS`/`FAIL` with the failing vector. Each also dumps a VCD (`$dumpfile/$dumpvars`) for GTKWave screenshots.

| Testbench | DUT | What it checks |
|---|---|---|
| `tb_pg_block4`, `tb_prefix_ks4`, `tb_sum_block4` | each block | Unit tests. Each block is checked against its own equations, exhaustively (≤ 512 cases each) |
| `tb_cla4_core` | `cla4_core` | **Exhaustive**: all 2⁹ = 512 combinations of a, b, cin, so every carry and Cin case is covered. Plus a **named directed set** for the report: 0+0, 1+1, 0101+1010, carry ripple 1111+0001, the handout's worst case (1111+0000 with cin 0→1), overflow 1111+1111+1, cin-only tests |
| `tb_cla4_reg` | `cla4_reg` | Checks the result appears **exactly one rising edge** after inputs are captured (not earlier, not later), back-to-back vectors on consecutive cycles, and cin passing through its DFF |
| `tb_simd_adder8_core` | `simd_adder8_core` | **Exhaustive in both modes**: 2¹⁷ = 131,072 cases per mode (fast in iverilog). Mode 0 is checked against the 8-bit reference a+b+cin. Mode 1 is checked against two independent 4-bit references: lane0 = a[3:0]+b[3:0]+cin, lane1 = a[7:4]+b[7:4]+0. Directed: 0xFF+0x00 with cin 0→1 (Part II worst case), 0x0F+0x01 in both modes (shows the carry crossing in mode 0 and being blocked in mode 1), 0xFF+0xFF+1 |
| `tb_simd_adder8_reg` | `simd_adder8_reg` | One-cycle latency, plus **mode switching on consecutive cycles** with the same operands to prove the gate works cycle by cycle |

**Behavioral vs. timing verification:** these simulations run with zero delay and only prove **logical correctness** (right answer, right cycle). They say **nothing** about tpd, setup/hold, fmax, or power. Those come only from NGSPICE transistor-level simulation (Step 3 and post-layout). I'll state this in every result summary.

---

## 6. Questions before I write code

**Q1: Lane-0 carry-out in SIMD mode.** In dual 4-bit mode the handout forces cin1 = 0, so lane 0's carry-out would be lost: e.g. lane 0 computing 1111+0001 gives 0000 with nowhere to report the carry. I propose adding an output `cout0` so each lane has its own carry-out (a real SIMD unit would need this). The handout doesn't mention it, so this is your call. Options: **(a) add `cout0` (recommended)**, or (b) keep strictly to the handout with one `cout`.

**Q2: Should `simd_mode` be registered too?** It's a control input. If it arrives through a DFF like the operands, the mode and the data always change together on the same edge, which is cleaner and consistent with cin being registered. I recommend **registering it**. Input DFF count for Part II would then be 8 + 8 + 1 (cin) + 1 (mode) = 18, and output DFFs 8 + 1 (+1 if `cout0`).

**Q3: No reset on the DFFs.** I propose no reset, to match the transistor-level TSPC flip-flop. In simulation the outputs will show X (unknown) for the first cycle, which the testbench ignores until valid data has gone through. For the FPGA later we may want a reset button, but we'll decide that in the FPGA step. OK?

**Q4: Baseline 8-bit adder.** Part II.4 needs a "baseline direct 8-bit CLA" (no gate) for the SPICE penalty comparison. Should I also write a small `adder8_baseline_core` (two `cla4_core`, cout0 wired straight to cin1) in Verilog now, so the SPICE netlist has a verified reference? It costs about 10 lines. I'd say yes, but it's optional.

---

## 7. Files I will create (all new, inside a new folder; none of your existing files are touched)

*Updated 6 Nov after the folder reorganisation; see `../README.md` for the current layout and commands.*

```
C:\Sem 3\vlsi_pro\02_verilog\
├── README.md
├── rtl\   pg_block4.v  prefix_ks4.v  sum_block4.v  cla4_core.v
│          dff_bank.v   cla4_reg.v    carry_gate.v  simd_adder8_core.v  simd_adder8_reg.v
│          (+ baseline 8-bit core, approved Q4)
├── tb\    tb_pg_block4.v  tb_prefix_ks4.v  tb_sum_block4.v  tb_cla4_core.v
│          tb_cla4_reg.v   tb_simd_adder8_core.v  tb_simd_adder8_reg.v
├── docs\  (this file, architecture review, module notes, corrections)
└── sim\   (executables, VCDs, logs)
```

Commands you'll run on Windows (from `02_verilog`), e.g.:
```
iverilog -g2005 -Wall -o sim\sim_cla4_core.out rtl\pg_block4.v rtl\prefix_ks4.v rtl\sum_block4.v rtl\cla4_core.v tb\tb_cla4_core.v
cd sim
vvp sim_cla4_core.out
gtkwave tb_cla4_core.vcd
```

Implementation order after approval, one module at a time and each tested before the next: `pg_block4` → `prefix_ks4` → `sum_block4` → `cla4_core` → `dff_bank` → `cla4_reg` → `carry_gate` → `simd_adder8_core` → `simd_adder8_reg`.
