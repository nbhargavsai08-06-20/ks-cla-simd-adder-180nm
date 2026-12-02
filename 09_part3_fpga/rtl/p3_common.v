// ============================================================================
// p3_common.v -- Part III board-support blocks for the RealDigital Boolean
// board (Spartan-7 XC7S50-CSGA324).  Bhargav Sai N, 2025102032.
//
// These modules are TEST INFRASTRUCTURE only (input sync, debouncing, test-rate
// generator, seven-segment scanner).  The adders under test are the UNCHANGED
// Step 2 RTL in ..\..\02_verilog\rtl (cla4_reg, simd_adder8_reg), read in place.
//
// Board facts used (RealDigital Boolean reference manual + Boolean master XDC):
//   * 100 MHz oscillator on pin F14.
//   * Slide switches give a static 0/1; push buttons are 1 only while pressed.
//   * Discrete LEDs are active high.
//   * Two 4-digit common-anode seven-segment displays; anodes AND cathodes are
//     active LOW; cathodes are named 0..7 on the board (0 = a ... 6 = g, 7 = dp).
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

// ---------------------------------------------------------------------------
// Two-flip-flop synchroniser for asynchronous switch / button inputs
// (Weste & Harris 4e, Sec. 10.6.1 "Metastability" / synchronisers).
// ---------------------------------------------------------------------------
module p3_sync #(parameter W = 1) (
    input  wire         clk,
    input  wire [W-1:0] d,
    output wire [W-1:0] q
);
    (* ASYNC_REG = "TRUE" *) reg [W-1:0] s1 = {W{1'b0}};
    (* ASYNC_REG = "TRUE" *) reg [W-1:0] s2 = {W{1'b0}};
    always @(posedge clk) begin
        s1 <= d;
        s2 <= s1;
    end
    assign q = s2;
endmodule

// ---------------------------------------------------------------------------
// Push-button debouncer + rising-edge pulse.  The (already synchronised) input
// must be stable for CNT_MAX clock cycles before the debounced level changes.
// 1_000_000 cycles = 10 ms at 100 MHz.
// ---------------------------------------------------------------------------
module p3_debounce #(parameter CNT_MAX = 1_000_000) (
    input  wire clk,
    input  wire din,       // synchronised raw button level
    output reg  level = 1'b0,
    output wire rise       // one-clock pulse when 'level' goes 0 -> 1
);
    reg [$clog2(CNT_MAX+1)-1:0] cnt = 0;
    reg level_d = 1'b0;
    always @(posedge clk) begin
        if (din == level) cnt <= 0;
        else if (cnt == CNT_MAX - 1) begin cnt <= 0; level <= din; end
        else cnt <= cnt + 1'b1;
        level_d <= level;
    end
    assign rise = level & ~level_d;
endmodule

// ---------------------------------------------------------------------------
// Test-rate generator: 'step' is a one-clock pulse that advances the test
// vector.  rate 00: every clock (100 Mvector/s, at-speed self-check)
//               01: every DIV1 clocks (default 100     -> 1 us per vector)
//               10: every DIV2 clocks (default 1000    -> 10 us per vector)
//               11: every DIV3 clocks (default 50e6    -> 0.5 s per vector)
// The 24 MHz logic analyser samples every 41.7 ns, so rates 01/10 give
// 24 / 240 samples per vector.
// ---------------------------------------------------------------------------
module p3_stepgen #(
    parameter DIV1 = 100,
    parameter DIV2 = 1000,
    parameter DIV3 = 50_000_000
) (
    input  wire       clk,
    input  wire       rst,
    input  wire [1:0] rate,
    output reg        step = 1'b0
);
    reg [25:0] cnt = 0;
    wire [25:0] lim = (rate == 2'd1) ? DIV1 - 1 :
                      (rate == 2'd2) ? DIV2 - 1 :
                      (rate == 2'd3) ? DIV3 - 1 : 26'd0;
    always @(posedge clk) begin
        if (rst) begin
            cnt  <= 0;
            step <= 1'b0;
        end else if (cnt >= lim) begin
            cnt  <= 0;
            step <= 1'b1;
        end else begin
            cnt  <= cnt + 1'b1;
            step <= 1'b0;
        end
    end
endmodule

// ---------------------------------------------------------------------------
// Eight-digit hex display on the two 4-digit displays.
//   nib[31:28] = leftmost digit (digit 7) ... nib[3:0] = rightmost (digit 0).
//   blank[k] = 1 turns digit k off.
// Both displays are scanned in parallel: display 1 (D1_*) shows digits 7..4,
// display 0 (D0_*) shows digits 3..0.  AN[0] is assumed to be the rightmost
// digit of each display [Assumed, see hardware guide section "If the display
// looks wrong"]; set the parameter SWAP_DISP / REV_AN to fix it without
// touching anything else.
// Refresh: 2^17 clocks per digit at 100 MHz = 1.31 ms, 5.2 ms per frame
// (191 Hz), inside the 250 Hz-10 kHz DISP_CLK window and the <20 ms refresh
// rule of the RealDigital "Seven Segment Controller" note.
// ---------------------------------------------------------------------------
module p3_sevenseg8 #(
    parameter SWAP_DISP = 0,   // 1: D0 shows digits 7..4 instead of 3..0
    parameter REV_AN    = 0,   // 1: AN[3] is the rightmost digit
    parameter REFRESH_W = 17
) (
    input  wire        clk,
    input  wire [31:0] nib,
    input  wire [7:0]  blank,
    output reg  [3:0]  D0_AN  = 4'hF,
    output reg  [7:0]  D0_SEG = 8'hFF,
    output reg  [3:0]  D1_AN  = 4'hF,
    output reg  [7:0]  D1_SEG = 8'hFF
);
    reg [REFRESH_W+1:0] rc = 0;
    always @(posedge clk) rc <= rc + 1'b1;
    wire [1:0] k = rc[REFRESH_W+1:REFRESH_W];          // digit position 0..3

    // active-high font, bit0 = a ... bit6 = g
    function [6:0] font(input [3:0] h);
        case (h)
            4'h0: font = 7'h3F; 4'h1: font = 7'h06; 4'h2: font = 7'h5B; 4'h3: font = 7'h4F;
            4'h4: font = 7'h66; 4'h5: font = 7'h6D; 4'h6: font = 7'h7D; 4'h7: font = 7'h07;
            4'h8: font = 7'h7F; 4'h9: font = 7'h6F; 4'hA: font = 7'h77; 4'hB: font = 7'h7C;
            4'hC: font = 7'h39; 4'hD: font = 7'h5E; 4'hE: font = 7'h79; default: font = 7'h71;
        endcase
    endfunction

    wire [2:0] lo_idx = {1'b0, k};          // digit 0..3
    wire [2:0] hi_idx = {1'b1, k};          // digit 4..7
    wire [3:0] lo_nib = nib[lo_idx*4 +: 4];
    wire [3:0] hi_nib = nib[hi_idx*4 +: 4];
    wire [3:0] an_onehot_n = REV_AN ? ~(4'b1000 >> k) : ~(4'b0001 << k);

    wire [7:0] lo_seg = blank[lo_idx] ? 8'hFF : {1'b1, ~font(lo_nib)};   // dp off
    wire [7:0] hi_seg = blank[hi_idx] ? 8'hFF : {1'b1, ~font(hi_nib)};

    always @(posedge clk) begin
        D0_AN  <= an_onehot_n;
        D1_AN  <= an_onehot_n;
        D0_SEG <= SWAP_DISP ? hi_seg : lo_seg;
        D1_SEG <= SWAP_DISP ? lo_seg : hi_seg;
    end
endmodule

`default_nettype wire
