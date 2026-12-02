// ============================================================================
// simd_adder8_core.v  --  SIMD-reconfigurable 8-bit adder core (Part II)
// Project : VLSI Design Course Project, Part II (SIMD-reconfigurable 8-bit adder)
// Author  : Bhargav Sai N, 2025102032
//
//   A[3:0],B[3:0],Cin --> [ CLA0 ] --Sum[3:0]
//                            |
//                          cout0 ------------------------------> cout0 (port)
//                            |
//                            v
//          simd_mode --> [ carry_gate ] --cin1
//                                          |
//   A[7:4],B[7:4] ----------------------> [ CLA1 ] --Sum[7:4]
//                                            |
//                                           Cout
//
// simd_mode = 0 : one 8-bit addition      {Cout,Sum} = A + B + Cin
// simd_mode = 1 : two 4-bit additions     {cout0,Sum[3:0]} = A[3:0]+B[3:0]+Cin
//                                         {Cout, Sum[7:4]} = A[7:4]+B[7:4]+0
//
// cout0 is an ADDITIONAL output beyond the basic handout interface (approved
// Step 2 decision Q1): in dual mode it is the lower-lane carry-out, which would
// otherwise be lost because the gate blocks it.
//
// Purely structural, purely combinational: 2 x cla4_core + 1 x carry_gate,
// named port connections, no '+' operator, no clock, no registers.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module simd_adder8_core (
    input  wire [7:0] A,          // operand A, A[0] = LSB
    input  wire [7:0] B,          // operand B, B[0] = LSB
    input  wire       Cin,        // external carry-in (lower lane / bit 0)
    input  wire       simd_mode,  // 0 = 8-bit mode, 1 = dual 4-bit mode
    output wire [7:0] Sum,        // Sum[3:0] lower lane, Sum[7:4] upper lane
    output wire       Cout,       // 8-bit carry-out (mode 0) / upper-lane carry-out (mode 1)
    output wire       cout0       // CLA0 carry-out = lower-lane carry-out (extra port)
);

    wire cin1;   // carry-in of CLA1, produced by the gating cell

    // ---- CLA0: lower nibble, bits 3:0 ---------------------------------------
    cla4_core u_cla0 (
        .A    (A[3:0]),
        .B    (B[3:0]),
        .Cin  (Cin),
        .Sum  (Sum[3:0]),
        .Cout (cout0)
    );

    // ---- carry gate: pass (mode 0) or block (mode 1) the inter-lane carry --
    carry_gate u_gate (
        .cout0     (cout0),
        .simd_mode (simd_mode),
        .cin1      (cin1)
    );

    // ---- CLA1: upper nibble, bits 7:4 ---------------------------------------
    cla4_core u_cla1 (
        .A    (A[7:4]),
        .B    (B[7:4]),
        .Cin  (cin1),
        .Sum  (Sum[7:4]),
        .Cout (Cout)
    );

endmodule

`default_nettype wire
