// ============================================================================
// dff_bank.v  --  parameterized bank of positive-edge-triggered D flip-flops
// Project : VLSI Design Course Project (registers of handout Fig. 1(i))
// Author  : Bhargav Sai N, 2025102032
//
// Behavior: on every rising edge of clk, q takes the value d had just before the
//           edge. Between rising edges q holds its value, whatever d does.
// No reset, no enable, no asynchronous inputs (approved Q3: matches the planned
// transistor-level TSPC flip-flop, which has none). Consequence: q is unknown (X)
// in simulation until the first rising edge.
//
// Uses in this project:
//   dff_bank #(9)  : input  register  {Cin, B[3:0], A[3:0]}   (Part I)
//   dff_bank #(5)  : output register  {Cout, Sum[3:0]}         (Part I)
//   (Part II widths, 18 in / 10 out, come later in simd_adder8_reg)
//
// FUNCTIONAL model only: zero clock-to-Q delay, no setup/hold window.
// Real tsetup, thold, tcq come from the transistor-level TSPC DFF in NGSPICE.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module dff_bank #(
    parameter WIDTH = 1                 // number of flip-flops in the bank
) (
    input  wire             clk,        // positive-edge clock
    input  wire [WIDTH-1:0] d,          // data in
    output reg  [WIDTH-1:0] q           // data out (registered)
);

    // One always block describes WIDTH flip-flops in parallel.
    // Nonblocking (<=): q is updated after all posedge-triggered blocks have
    // read their inputs, so chained registers behave like real hardware.
    always @(posedge clk)
        q <= d;

endmodule

`default_nettype wire
