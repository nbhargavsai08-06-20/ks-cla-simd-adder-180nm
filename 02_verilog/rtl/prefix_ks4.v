// ============================================================================
// prefix_ks4.v  --  CLA block: 3-level Kogge-Stone parallel-prefix carry network
// Project : VLSI Design Course Project, Part I (4-bit CLA)
// Author  : Bhargav Sai N, 2025102032
//
// Position in the architecture (handout Fig. 1(ii)):
//     [ P/G block: pg_block4 ] --g[4:0],p[4:0]--> [ CLA block: prefix_ks4 ] --c[3:0]--> [ Sum block ]
//
// Indexing (FROZEN, docs/step2_architecture_review.md section 1):
//     five prefix elements, index 0 = carry-in (g[0] = cin, p[0] = 0),
//     index j = 1..4 = operand bit j-1.
//     Signal name Gi_j / Pi_j = group generate / propagate of elements i down to j
//     (written G_i:j, P_i:j in the docs).
//
// Group operator (W&H eq. 11.5):  G_i:j = G_i:k | (P_i:k & G_k-1:j)
//                                 P_i:j = P_i:k & P_k-1:j
//   black cell -> produces G and P;  gray cell -> produces G only (group reaches index 0)
//
// Outputs (carry mapping, FROZEN):
//     c[0] = c1 = G1:0   carry into operand bit 1
//     c[1] = c2 = G2:0   carry into operand bit 2
//     c[2] = c3 = G3:0   carry into operand bit 3
//     c[3] = c4 = G4:0   carry out of bit 3 (Cout)
//
// p[0] is an input for completeness of the five-element vector but is NOT used:
// every cell touching index 0 is a gray cell, which needs only G0:0 = g[0].
//
// Style: positive-logic dataflow, purely combinational.
// Transistor mapping in comments = polarity plan, review section 2.3 rows 5-16.
// In SPICE the L1 cells take COMPLEMENTED inputs (gb, pb, cin_b) and produce
// true outputs; L2 takes true and produces complemented; L3 complemented -> true.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module prefix_ks4 (
    input  wire [4:0] g,     // generate,  prefix index 0..4  (g[0] = cin)
    input  wire [4:0] p,     // propagate, prefix index 0..4  (p[0] = 0, unused)
    output wire [3:0] c      // c[0]=c1, c[1]=c2, c[2]=c3, c[3]=c4=Cout
);

    // ------------------------------------------------------------------
    // Level 1 (span 1): combine each element with its right-hand neighbour
    // ------------------------------------------------------------------
    // gray: final group 1..0  -> c1
    wire G1_0 = g[1] | (p[1] & g[0]);   // SPICE: OAI21(gb1; pb1, cin_b)  -> true
    // black: group 2..1
    wire G2_1 = g[2] | (p[2] & g[1]);   // SPICE: OAI21(gb2; pb2, gb1)    -> true
    wire P2_1 = p[2] & p[1];            // SPICE: NOR2(pb2, pb1)          -> true
    // black: group 3..2
    wire G3_2 = g[3] | (p[3] & g[2]);   // SPICE: OAI21(gb3; pb3, gb2)    -> true
    wire P3_2 = p[3] & p[2];            // SPICE: NOR2(pb3, pb2)          -> true
    // black: group 4..3
    wire G4_3 = g[4] | (p[4] & g[3]);   // SPICE: OAI21(gb4; pb4, gb3)    -> true
    wire P4_3 = p[4] & p[3];            // SPICE: NOR2(pb4, pb3)          -> true

    // ------------------------------------------------------------------
    // Level 2 (span 2): combine groups that are 2 elements apart
    // ------------------------------------------------------------------
    // gray: final group 2..0  -> c2
    wire G2_0 = G2_1 | (P2_1 & g[0]);   // SPICE: AOI21(G2_1; P2_1, cin)  -> complemented (c2_b)
    // gray: final group 3..0  -> c3
    wire G3_0 = G3_2 | (P3_2 & G1_0);   // SPICE: AOI21(G3_2; P3_2, G1_0) -> complemented (c3_b)
    // black: group 4..1 (still needs index 0 at level 3)
    wire G4_1 = G4_3 | (P4_3 & G2_1);   // SPICE: AOI21(G4_3; P4_3, G2_1) -> complemented
    wire P4_1 = P4_3 & P2_1;            // SPICE: NAND2(P4_3, P2_1)       -> complemented

    // ------------------------------------------------------------------
    // Level 3 (span 4): last gray cell
    // ------------------------------------------------------------------
    // gray: final group 4..0  -> c4 = Cout
    wire G4_0 = G4_1 | (P4_1 & g[0]);   // SPICE: OAI21(G4_1b; P4_1b, cin_b) -> true

    // ------------------------------------------------------------------
    // Final carry mapping (FROZEN)
    // ------------------------------------------------------------------
    assign c[0] = G1_0;   // c1
    assign c[1] = G2_0;   // c2
    assign c[2] = G3_0;   // c3
    assign c[3] = G4_0;   // c4 = Cout

endmodule

`default_nettype wire
