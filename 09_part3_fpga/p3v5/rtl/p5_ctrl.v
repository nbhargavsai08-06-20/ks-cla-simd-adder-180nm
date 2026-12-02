// p5_ctrl.v -- Boolean board controls for Part III (v5, board-style UI).
// Bhargav Sai N, 2025102032.
//   BTN3 : cycle mode 0 manual -> 1 directed -> 2 exhaustive -> 0
//   BTN2 : toggle FAST (1 MHz adder clock) / SLOW (about 3 Hz, rolling view)
//   BTN1 : toggle (SIMD8: manual simd_mode)
//   BTN0 : Cin in manual mode (level)
// clk_adder is a divided clock made by a toggle FF; it is put on a BUFG.
`timescale 1ns/1ps
`default_nettype none
module p5_ctrl #(
    parameter integer DIV_FAST = 50,          // 100 MHz / (2*50)  = 1 MHz
    parameter integer DIV_SLOW = 16_666_667,  // 100 MHz / (2*16.7M) = 3 Hz
    parameter integer DEB      = 1_000_000    // 10 ms debounce
) (
    input  wire       clk,
    input  wire [3:0] btn,
    output wire       clk_adder,
    output wire       ca_lvl,          // same signal as data (for edge detection)
    output reg  [1:0] mode = 2'd0,
    output reg        slow = 1'b0,
    output reg        tgl1 = 1'b0,
    output wire       btn0_lvl
);
    // ---- buttons: 2-FF sync + debounce ----
    wire [3:0] bs;
    p3_sync #(.W(4)) u_sync (.clk(clk), .d(btn), .q(bs));
    wire [3:0] lvl, rise;
    genvar i;
    generate for (i = 0; i < 4; i = i + 1) begin : g_db
        p3_debounce #(.CNT_MAX(DEB)) u_db (.clk(clk), .din(bs[i]), .level(lvl[i]), .rise(rise[i]));
    end endgenerate
    assign btn0_lvl = lvl[0];
    always @(posedge clk) begin
        if (rise[3]) mode <= (mode == 2'd2) ? 2'd0 : mode + 2'd1;
        if (rise[2]) slow <= ~slow;
        if (rise[1]) tgl1 <= ~tgl1;
    end
    // ---- adder clock ----
    reg [24:0] cnt = 25'd0;
    reg        ca  = 1'b0;
    always @(posedge clk) begin
        if (cnt >= (slow ? DIV_SLOW : DIV_FAST) - 1) begin
            cnt <= 25'd0; ca <= ~ca;
        end else cnt <= cnt + 1'b1;
    end
    BUFG u_bufg (.I(ca), .O(clk_adder));
    assign ca_lvl = ca;
endmodule
`default_nettype wire
