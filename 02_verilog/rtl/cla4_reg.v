// ============================================================================
// cla4_reg.v  --  registered 4-bit CLA (handout Fig. 1(i))
// Project : VLSI Design Course Project, Part I
// Author  : Bhargav Sai N, 2025102032
//
//   A[3:0],B[3:0],Cin --> [ dff_bank #(9) ] --> [ cla4_core ] --> [ dff_bank #(5) ] --> Sum[3:0],Cout
//                         input register        combinational      output register
//
// Bus packing:
//   input  register : in_d  = {Cin, B, A}            (bit 8 = Cin, 7:4 = B, 3:0 = A)
//   output register : out_d = {core_Cout, core_Sum}  (bit 4 = Cout, 3:0 = Sum)
//   14 flip-flops in total: 9 + 5 (Cin registered, TA-confirmed).
//
// Cycle semantics (one-cycle registered datapath):
//   rising edge k   : input register captures A, B, Cin.
//                     The output register, at the SAME edge, captures the core
//                     value from BEFORE the edge, i.e. the result of the input
//                     captured at edge k-1 (nonblocking update in dff_bank).
//   between k, k+1  : cla4_core computes from the input register outputs.
//   rising edge k+1 : output register captures the result for the input
//                     captured at edge k.
//   -> result appears at the outputs one rising edge after the input is captured.
//
// No reset, no enable (approved Q3). Outputs are X until a valid result has
// passed through both registers.
// FUNCTIONAL model: zero delays. Real timing (tcq, tpd, tsetup, thold, fmax)
// comes from the transistor-level circuit in NGSPICE.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module cla4_reg (
    input  wire       clk,
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);

    // ---- input register: 9 DFFs, packed {Cin, B, A} ---------------------------
    wire [8:0] in_q;                 // registered inputs

    dff_bank #(.WIDTH(9)) u_in_reg (
        .clk (clk),
        .d   ({Cin, B, A}),
        .q   (in_q)
    );

    // unpack, using the same order as the packing above
    wire [3:0] A_r   = in_q[3:0];
    wire [3:0] B_r   = in_q[7:4];
    wire       Cin_r = in_q[8];

    // ---- combinational 4-bit CLA core ------------------------------------------
    wire [3:0] core_Sum;
    wire       core_Cout;

    cla4_core u_core (
        .A    (A_r),
        .B    (B_r),
        .Cin  (Cin_r),
        .Sum  (core_Sum),
        .Cout (core_Cout)
    );

    // ---- output register: 5 DFFs, packed {core_Cout, core_Sum} -----------------
    wire [4:0] out_q;

    dff_bank #(.WIDTH(5)) u_out_reg (
        .clk (clk),
        .d   ({core_Cout, core_Sum}),
        .q   (out_q)
    );

    // unpack, using the same order as the packing above
    assign Sum  = out_q[3:0];
    assign Cout = out_q[4];

endmodule

`default_nettype wire
