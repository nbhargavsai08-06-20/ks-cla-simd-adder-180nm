// ============================================================================
// pg_block4.v  --  Propagate/Generate (P/G) block of the 4-bit CLA
// Project : VLSI Design Course Project, Part I (4-bit CLA)
// Author  : Bhargav Sai N, 2025102032
//
// Position in the architecture (handout Fig. 1(ii)):
//     a, b, cin --> [ P/G block ] --> p, g --> [ CLA block = prefix_ks4 ] --> [ Sum block ]
//
// Indexing convention (FROZEN, step2_architecture_review.md section 1):
//     Five prefix elements, carry-in at index 0.
//       index 0      : carry-in element   G0:0 = cin,       P0:0 = 0
//       index j=1..4 : operand bit j-1    Gj:j = a[j-1]&b[j-1], Pj:j = a[j-1]^b[j-1]
//     So the Verilog index of g/p equals the prefix index (no offset in prefix_ks4).
//
// Style: positive-logic dataflow (continuous assign), purely combinational,
//        no clock, no registers.
//
// Transistor-level mapping (polarity plan, review section 2.3 rows 1-4).
// The Verilog below is positive logic; the SPICE circuit produces the
// COMPLEMENTED signals at level L0, which is logically equivalent:
//     g[j], j=1..4  ->  NAND2(a[j-1], b[j-1]) gives gb[j]   (complemented)
//     p[j], j=1..4  ->  XNOR2(a[j-1], b[j-1]) gives pb[j]   (complemented)
//     g[0] = cin    ->  wire from the cin DFF Q (true). With the G-B dual-rail
//                       carry-in, cin_b is driven outside this block
//                       (INV after the cin DFF in Part I; NAND2 gating cell for
//                       CLA1 in Part II).
//     p[0] = 0      ->  constant, no transistors. It is never used by a
//                       gate, because every cell that touches index 0 is a gray
//                       cell (it needs only G0:0).
// ============================================================================
`timescale 1ns/1ps
`default_nettype none   // catch typos: an undeclared name becomes an error

module pg_block4 (
    input  wire [3:0] a,     // operand A, a[0] = LSB
    input  wire [3:0] b,     // operand B, b[0] = LSB
    input  wire       cin,   // carry-in c0 (prefix element 0)
    output wire [4:0] g,     // generate,  prefix index 0..4
    output wire [4:0] p      // propagate, prefix index 0..4
);

    // ---- prefix element 0 : the carry-in --------------------------------
    assign g[0] = cin;       // G0:0 = cin
    assign p[0] = 1'b0;      // P0:0 = 0 (a carry-in cannot "propagate" a carry from below)

    // ---- prefix elements 1..4 : operand bits 0..3 ------------------------
    // Bitwise operators on 4-bit vectors act on each bit position in parallel.
    // The part-select g[4:1] receives bit 0 of (a & b) in g[1], ..., bit 3 in g[4].
    assign g[4:1] = a & b;   // Gj:j = a[j-1] & b[j-1]   (L0: NAND2 -> gb)
    assign p[4:1] = a ^ b;   // Pj:j = a[j-1] ^ b[j-1]   (L0: XNOR2 -> pb)

endmodule

`default_nettype wire
