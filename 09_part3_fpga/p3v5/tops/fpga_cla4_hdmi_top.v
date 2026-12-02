// fpga_cla4_hdmi_top.v -- Part III board + monitor top: 4-bit registered Kogge-Stone CLA (cla4_reg).
// Bhargav Sai N, 2025102032.  Same board behaviour as fpga_cla4_top, plus the
// 640x480 HDMI rolling-scope screen (p5_roll_scope) on the HDMI TX port.
`timescale 1ns/1ps
`default_nettype none
module fpga_cla4_hdmi_top #(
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
    output wire [7:0]  ja,
    output wire [2:0]  hdmi_tx_p,
    output wire [2:0]  hdmi_tx_n,
    output wire        hdmi_clk_p,
    output wire        hdmi_clk_n
);
    wire clk_adder, ca_lvl, slow; wire [31:0] rec;
    p5_cla4_sys #(.DIV_FAST(DIV_FAST), .DIV_SLOW(DIV_SLOW), .DEB(DEB)) u_sys (
        .clk(clk), .sw(sw), .btn(btn), .led(led),
        .D0_AN(D0_AN), .D0_SEG(D0_SEG), .D1_AN(D1_AN), .D1_SEG(D1_SEG), .ja(ja),
        .clk_adder(clk_adder), .ca_lvl(ca_lvl), .slow(slow), .rec(rec));

    wire clk_pix; wire [9:0] hx, vy; wire [23:0] rgb;
    p3_dvi_tx #(.LAT(2)) u_dvi (.clk100(clk), .clk_pix(clk_pix), .hx(hx), .vy(vy), .rgb(rgb),
        .tx_p(hdmi_tx_p), .tx_n(hdmi_tx_n), .tclk_p(hdmi_clk_p), .tclk_n(hdmi_clk_n));
    p5_roll_scope #(.PART(1), .TITLE1("BHARGAV SAI N 2025102032  P3-I  "), .TITLE2S("4-BIT CLA ADDER    ROLLING VIEW "), .TITLE2F("4-BIT CLA ADDER    1 MHZ, STILL ")) u_scope (
        .clk(clk), .ca_lvl(ca_lvl), .slow(slow), .rec(rec),
        .clk_pix(clk_pix), .hx(hx), .vy(vy), .rgb(rgb));
endmodule
`default_nettype wire
