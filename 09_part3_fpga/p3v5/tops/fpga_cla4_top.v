// fpga_cla4_top.v -- Part III board-only top: 4-bit registered Kogge-Stone CLA (cla4_reg).
// Bhargav Sai N, 2025102032.  Output on LEDs + 7-segment + PmodA only.
// Controls: BTN3 mode (manual/directed/exhaustive), BTN2 fast/slow,
//           BTN1 SIMD toggle (SIMD8 only), BTN0 Cin (manual).
`timescale 1ns/1ps
`default_nettype none
module fpga_cla4_top #(
    parameter integer DIV_FAST = 50, DIV_SLOW = 16_666_667, DEB = 1_000_000
) (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [3:0]  btn,
    output wire [15:0] led,
    output wire [3:0]  D0_AN,
    output wire [7:0]  D0_SEG,
    output wire [3:0]  D1_AN,
    output wire [7:0]  D1_SEG,
    output wire [7:0]  ja
);
    wire clk_adder, ca_lvl, slow; wire [31:0] rec;
    p5_cla4_sys #(.DIV_FAST(DIV_FAST), .DIV_SLOW(DIV_SLOW), .DEB(DEB)) u_sys (
        .clk(clk), .sw(sw), .btn(btn), .led(led),
        .D0_AN(D0_AN), .D0_SEG(D0_SEG), .D1_AN(D1_AN), .D1_SEG(D1_SEG), .ja(ja),
        .clk_adder(clk_adder), .ca_lvl(ca_lvl), .slow(slow), .rec(rec));
endmodule
`default_nettype wire
