// ============================================================================
// simd_adder8_behav.v  --  BEHAVIOURAL SIMD-reconfigurable 8-bit adder
// Project : VLSI Design Course Project, Part III Q1
// Author  : Bhargav Sai N, 2025102032
//
// SIMD_MODE = 0 : one 8-bit addition,  {Cout, Sum} = A + B + Cin
// SIMD_MODE = 1 : two independent 4-bit additions; the lane-0 carry-out is
//                 forced to 0 at the lane boundary (handout Part II):
//                 {cout0, Sum[3:0]} = A[3:0] + B[3:0] + Cin
//                 {Cout,  Sum[7:4]} = A[7:4] + B[7:4] + 0
// cout0 (lane-0 carry-out) is the extra port of the structural design.
// Same register boundary as simd_adder8_reg: 18 input FFs, 10 output FFs.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none
module simd_adder8_behav (
    input  wire       clk,
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire       Cin,
    input  wire       simd_mode,
    output reg  [7:0] Sum,
    output reg        Cout,
    output reg        cout0
);
    reg [7:0] A_r, B_r;
    reg       Cin_r, mode_r;
    reg [4:0] lo, hi;          // {carry, 4-bit sum} of each lane
    reg       cin1;            // carry into the upper lane (gated)

    always @* begin
        lo   = A_r[3:0] + B_r[3:0] + Cin_r;
        cin1 = lo[4] & ~mode_r;              // carry-gating: blocked in SIMD mode
        hi   = A_r[7:4] + B_r[7:4] + cin1;
    end

    always @(posedge clk) begin
        A_r <= A;  B_r <= B;  Cin_r <= Cin;  mode_r <= simd_mode;
        Sum <= {hi[3:0], lo[3:0]};  Cout <= hi[4];  cout0 <= lo[4];
    end
endmodule
`default_nettype wire
