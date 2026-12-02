// ============================================================================
// cla4_core.v  --  4-bit carry-lookahead adder core (purely combinational)
// Project : VLSI Design Course Project, Part I (4-bit CLA)
// Author  : Bhargav Sai N, 2025102032
//
// Structural integration of the three verified blocks of handout Fig. 1(ii):
//
//   A,B,Cin --> [ pg_block4 ] --g[4:0],p[4:0]--> [ prefix_ks4 ] --c[3:0]
//                     |                                  |
//                     +--p[4:1]---> [ sum_block4 ] <-----+ c[2:0] (c1..c3)
//                                         |              |
//                                     Sum[3:0]           +--c[3] (c4) --> Cout
//
// Indexing (FROZEN, docs/step2_architecture_review.md section 1):
//   g[0] = Cin, p[0] = 0 (unused), index j = 1..4 = operand bit j-1
//   c[0]=c1, c[1]=c2, c[2]=c3, c[3]=c4=Cout
//
// No clock, no registers, no reset. Registers live in the separate wrapper
// (cla4_reg, a later module).
//
// Transistor level (not visible in this positive-logic Verilog): the G-B
// dual-rail carry-in (review section 3) means the SPICE version of this core
// receives both Cin and Cin_b; Cin_b is produced OUTSIDE the core (INV after
// the Cin DFF in Part I, NAND2 gating cell for CLA1 in Part II).
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module cla4_core (
    input  wire [3:0] A,      // operand A, A[0] = LSB
    input  wire [3:0] B,      // operand B, B[0] = LSB
    input  wire       Cin,    // carry-in c0
    output wire [3:0] Sum,    // sum, Sum[0] = LSB
    output wire       Cout    // carry-out c4
);

    // ---- internal nets ------------------------------------------------------
    wire [4:0] g;   // generate,  prefix index 0..4 (g[0] = Cin)
    wire [4:0] p;   // propagate, prefix index 0..4 (p[0] = 0, unused downstream)
    wire [3:0] c;   // c[0]=c1, c[1]=c2, c[2]=c3, c[3]=c4

    // ---- P/G block -------------------------------------------------------------
    pg_block4 u_pg (
        .a   (A),
        .b   (B),
        .cin (Cin),
        .g   (g),
        .p   (p)
    );

    // ---- CLA block: 3-level Kogge-Stone prefix network -------------------------
    prefix_ks4 u_pfx (
        .g (g),
        .p (p),
        .c (c)
    );

    // ---- Sum block -----------------------------------------------------------
    sum_block4 u_sum (
        .p   (p[4:1]),   // propagates of operand bits 0..3 (p[0] not needed)
        .cin (Cin),      // c0 (same net as g[0])
        .c   (c[2:0]),   // c1, c2, c3
        .sum (Sum)
    );

    // ---- carry-out: c4 comes straight from the prefix tree -------------------
    assign Cout = c[3];  // c4 = G4:0; no sum bit needs it

endmodule

`default_nettype wire
