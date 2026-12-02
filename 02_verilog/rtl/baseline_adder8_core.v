// ============================================================================
// baseline_adder8_core.v  --  ordinary (non-reconfigurable) 8-bit adder core
// Project : VLSI Design Course Project, Part II (baseline for comparison)
// Author  : Bhargav Sai N, 2025102032
//
//   A[3:0],B[3:0],Cin --> [ CLA0 ] --Sum[3:0]
//                            |
//                          cout0 --------+------------------> cout0 (port)
//                                        | (plain wire, no gate)
//   A[7:4],B[7:4] ---------------------> [ CLA1 ] --Sum[7:4]
//                                            |
//                                           Cout
//
// Always computes {Cout,Sum} = A + B + Cin. Same two cla4_core instances as
// simd_adder8_core, but cout0 drives CLA1's Cin DIRECTLY: no carry_gate, no
// simd_mode. Difference between the two designs = exactly the gating cell,
// which is what Part II.4 measures (delay / power penalty of reconfigurability).
//
// cout0 is kept as an output so both cores expose the same internal carry
// (approved Step 2 decision Q1; beyond the basic handout interface).
//
// Purely structural, purely combinational, named ports, no '+' operator.
// Transistor-level note (not visible here): with the G-B dual-rail carry-in,
// the baseline cin1_b is INV(cout0) and cin1 = cout0
// (docs/step2_architecture_review.md section 3).
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module baseline_adder8_core (
    input  wire [7:0] A,      // operand A, A[0] = LSB
    input  wire [7:0] B,      // operand B, B[0] = LSB
    input  wire       Cin,    // external carry-in
    output wire [7:0] Sum,    // 8-bit sum
    output wire       Cout,   // 8-bit carry-out
    output wire       cout0   // carry out of bit 3 (CLA0), extra port
);

    // ---- CLA0: lower nibble, bits 3:0 ---------------------------------------
    cla4_core u_cla0 (
        .A    (A[3:0]),
        .B    (B[3:0]),
        .Cin  (Cin),
        .Sum  (Sum[3:0]),
        .Cout (cout0)
    );

    // ---- CLA1: upper nibble, bits 7:4; carry-in is cout0 directly ----------
    cla4_core u_cla1 (
        .A    (A[7:4]),
        .B    (B[7:4]),
        .Cin  (cout0),
        .Sum  (Sum[7:4]),
        .Cout (Cout)
    );

endmodule

`default_nettype wire
