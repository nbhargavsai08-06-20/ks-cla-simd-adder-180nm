// ============================================================================
// cla4_behav.v  --  BEHAVIOURAL 4-bit CLA, registered as in handout Fig. 1(i)
// Project : VLSI Design Course Project, Part III Q1
// Author  : Bhargav Sai N, 2025102032
//
// Behavioural description: the CLA is written with its defining equations
// (handout Part I): p_i = a_i ^ b_i, g_i = a_i & b_i, c_{i+1} = g_i | p_i c_i,
// s_i = p_i ^ c_i, using a procedural loop instead of gate instances.
// Registers: input bank (A, B, Cin) and output bank (Sum, Cout), so the result
// of inputs captured at clock edge k is available after edge k+1, exactly like
// the structural cla4_reg (02_verilog/rtl) and the transistor-level design.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none
module cla4_behav (
    input  wire       clk,
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    output reg  [3:0] Sum,
    output reg        Cout
);
    reg [3:0] A_r, B_r;
    reg       Cin_r;
    reg [3:0] p, g, s;
    reg [4:0] c;
    integer   i;

    // combinational CLA: propagate / generate, carry recurrence, sum
    always @* begin
        p = A_r ^ B_r;
        g = A_r & B_r;
        c[0] = Cin_r;
        for (i = 0; i < 4; i = i + 1)
            c[i+1] = g[i] | (p[i] & c[i]);
        s = p ^ c[3:0];
    end

    // input and output registers (positive edge)
    always @(posedge clk) begin
        A_r <= A;  B_r <= B;  Cin_r <= Cin;
        Sum <= s;  Cout <= c[4];
    end
endmodule
`default_nettype wire
