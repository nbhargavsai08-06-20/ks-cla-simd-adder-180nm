// ============================================================================
// sum_block4.v  --  Sum block of the 4-bit CLA
// Project : VLSI Design Course Project, Part I (4-bit CLA)
// Author  : Bhargav Sai N, 2025102032
//
// Position in the architecture (handout Fig. 1(ii)):
//   [ P/G: pg_block4 ] --p[4:1]------------------------------> [ Sum: sum_block4 ] --> sum[3:0]
//                      --g[0]=cin--> [ CLA: prefix_ks4 ] --c[2:0]=c1..c3-->
//
// Indexing (FROZEN, docs/step2_architecture_review.md section 1):
//   p[j], j = 1..4 : propagate of operand bit j-1   (p[j] = a[j-1] ^ b[j-1])
//   cin            : c0, the carry into operand bit 0 (= g[0] of pg_block4)
//   c[0] = c1, c[1] = c2, c[2] = c3  (carries INTO operand bits 1, 2, 3)
//   c4 (Cout) is NOT used here; it goes from prefix_ks4.c[3] to cla4_core.cout.
//
// Equation (handout):  S_i = P_i XOR C_i, where C_i is the carry INTO bit i.
//   With prefix index = operand bit + 1  ->  sum[k] = p[k+1] ^ c_k
//
// Style: positive-logic dataflow, purely combinational.
// Transistor mapping (polarity plan, review section 2.4). In SPICE only the
// complemented propagates pb are available, and c2, c3 arrive complemented:
//   sum[0] : XNOR2(pb1, cin)     sum[1] : XNOR2(pb2, c1)
//   sum[2] : XOR2 (pb3, c2_b)    sum[3] : XOR2 (pb4, c3_b)
// All four give TRUE sum outputs, which drive the 20λ/10λ load inverters.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module sum_block4 (
    input  wire [4:1] p,     // propagate, prefix index 1..4 (= operand bits 0..3)
    input  wire       cin,   // c0: original carry-in (= g[0])
    input  wire [2:0] c,     // c[0]=c1, c[1]=c2, c[2]=c3 from prefix_ks4
    output wire [3:0] sum    // sum[0] = LSB
);

    // operand bit 0: its incoming carry is the external carry-in c0
    assign sum[0] = p[1] ^ cin;    // SPICE: XNOR2(pb1, cin)
    // operand bit 1: incoming carry c1 = G1:0 (carry out of bit 0)
    assign sum[1] = p[2] ^ c[0];   // SPICE: XNOR2(pb2, c1)
    // operand bit 2: incoming carry c2 = G2:0 (carry out of bits 1..0 + cin)
    assign sum[2] = p[3] ^ c[1];   // SPICE: XOR2(pb3, c2_b)
    // operand bit 3: incoming carry c3 = G3:0 (carry out of bits 2..0 + cin)
    assign sum[3] = p[4] ^ c[2];   // SPICE: XOR2(pb4, c3_b)

endmodule

`default_nettype wire
