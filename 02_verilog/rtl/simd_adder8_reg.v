// ============================================================================
// simd_adder8_reg.v  --  registered SIMD-reconfigurable 8-bit adder (Part II)
// Project : VLSI Design Course Project, Part II
// Author  : Bhargav Sai N, 2025102032
//
//   A,B,Cin,simd_mode --> [ dff_bank #(18) ] --> [ simd_adder8_core ] --> [ dff_bank #(10) ] --> Sum,Cout,cout0
//                         input register         combinational           output register
//
// Bus packing:
//   input  register : in_d  = {simd_mode, Cin, B, A}
//                     in_q[7:0] = A, in_q[15:8] = B, in_q[16] = Cin, in_q[17] = simd_mode
//   output register : out_d = {core_Cout, core_cout0, core_Sum}
//                     out_q[7:0] = Sum, out_q[8] = cout0, out_q[9] = Cout
//   28 flip-flops in total: 18 + 10.
//   simd_mode is registered with the data (approved Step 2 decision Q2), so the
//   mode always belongs to the same vector as A, B, Cin.
//   cout0 is the approved extra output (decision Q1), beyond the handout interface.
//
// Cycle semantics (same as cla4_reg, one-cycle registered datapath):
//   rising edge k   : input register captures vector k. At the SAME edge the
//                     output register captures the core value from BEFORE the
//                     edge = result of vector k-1 (nonblocking update in dff_bank).
//   rising edge k+1 : output register captures the result of vector k.
//   -> latency 1 rising edge after input capture, throughput 1 result per cycle.
//
// Both banks: same positive-edge clk. No reset, no enable (approved Q3), so the
// outputs are X until the first valid result has passed through both registers.
// FUNCTIONAL model: zero delays. Real tcq, tpd, tsetup, thold, fmax come from
// the transistor-level circuit in NGSPICE.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module simd_adder8_reg (
    input  wire       clk,
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire       Cin,
    input  wire       simd_mode,
    output wire [7:0] Sum,
    output wire       Cout,
    output wire       cout0
);

    // ---- input register: 18 DFFs, packed {simd_mode, Cin, B, A} ------------
    wire [17:0] in_q;                // registered inputs

    dff_bank #(.WIDTH(18)) u_in_reg (
        .clk (clk),
        .d   ({simd_mode, Cin, B, A}),
        .q   (in_q)
    );

    // unpack, using the same order as the packing above
    wire [7:0] A_r    = in_q[7:0];
    wire [7:0] B_r    = in_q[15:8];
    wire       Cin_r  = in_q[16];
    wire       mode_r = in_q[17];

    // ---- combinational SIMD core (2 x cla4_core + carry_gate) ---------------
    wire [7:0] core_Sum;
    wire       core_Cout;
    wire       core_cout0;

    simd_adder8_core u_core (
        .A         (A_r),
        .B         (B_r),
        .Cin       (Cin_r),
        .simd_mode (mode_r),
        .Sum       (core_Sum),
        .Cout      (core_Cout),
        .cout0     (core_cout0)
    );

    // ---- output register: 10 DFFs, packed {core_Cout, core_cout0, core_Sum} -
    wire [9:0] out_q;

    dff_bank #(.WIDTH(10)) u_out_reg (
        .clk (clk),
        .d   ({core_Cout, core_cout0, core_Sum}),
        .q   (out_q)
    );

    // unpack, using the same order as the packing above
    assign Sum   = out_q[7:0];
    assign cout0 = out_q[8];
    assign Cout  = out_q[9];

endmodule

`default_nettype wire
