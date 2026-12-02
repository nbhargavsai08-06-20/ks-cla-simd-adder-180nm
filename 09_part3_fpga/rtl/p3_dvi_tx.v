// ============================================================================
// p3_dvi_tx.v -- 640x480 @ 60 Hz DVI-D (HDMI-compatible) transmitter for the
// Boolean board HDMI port.  Bhargav Sai N, 2025102032.
//
// Written from the specifications, not from any other student's code:
//   [S1] DDWG, "Digital Visual Interface DVI Revision 1.0" (1999), Sec. 3.3
//        TMDS encoding algorithm (8b/10b transition-minimised + DC balance)
//        and the 2-bit control-period code words.
//   [S2] AMD UG471 "7 Series FPGAs SelectIO Resources", OSERDESE2: 10:1 DDR
//        serialisation needs a MASTER + SLAVE pair (width expansion).
//   [S3] AMD UG472 "7 Series FPGAs Clocking Resources", MMCME2_BASE
//        (VCO range 600-1200 MHz for speed grade -1).
//   [S4] VESA DMT 640x480 @ 60 Hz: 800 x 525 total, h sync 96, v sync 2,
//        both sync pulses negative.  25.0 MHz is used instead of 25.175 MHz
//        (59.5 Hz frame rate), which normal monitors accept.
//
// Clocks: 100 MHz -> MMCM VCO 1000 MHz -> /40 = 25 MHz pixel clock,
//                                         /8  = 125 MHz bit clock (DDR: 250 Mb/s
//                                                = 10 bits per pixel clock).
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

// ---------------------------------------------------------------------------
// TMDS 8b/10b encoder, one per colour channel [S1].
// ---------------------------------------------------------------------------
module p3_tmds_encoder (
    input  wire       clk,
    input  wire [7:0] d,      // pixel data
    input  wire [1:0] c,      // control bits {c1, c0} (hsync/vsync on blue)
    input  wire       de,     // 1 = active video, 0 = control period
    output reg  [9:0] q = 10'd0
);
    function [3:0] ones8(input [7:0] v);
        integer i;
        begin
            ones8 = 4'd0;
            for (i = 0; i < 8; i = i + 1) ones8 = ones8 + v[i];
        end
    endfunction

    // stage 1: transition-minimising XOR/XNOR chain
    wire [3:0] n1d   = ones8(d);
    wire       use_n = (n1d > 4'd4) || ((n1d == 4'd4) && (d[0] == 1'b0));
    wire [8:0] qm;
    assign qm[0] = d[0];
    genvar k;
    generate
        for (k = 1; k < 8; k = k + 1) begin : g_chain
            assign qm[k] = use_n ? ~(qm[k-1] ^ d[k]) : (qm[k-1] ^ d[k]);
        end
    endgenerate
    assign qm[8] = ~use_n;

    // stage 2: DC balance with a running disparity counter
    wire [3:0] n1q = ones8(qm[7:0]);
    wire [3:0] n0q = 4'd8 - n1q;
    reg  signed [5:0] cnt  = 6'sd0;            // running disparity (ones - zeros)
    wire signed [5:0] diff = $signed({2'b00, n1q}) - $signed({2'b00, n0q});

    always @(posedge clk) begin
        if (!de) begin
            cnt <= 6'sd0;
            case (c)
                2'b00: q <= 10'b1101010100;
                2'b01: q <= 10'b0010101011;
                2'b10: q <= 10'b0101010100;
                default: q <= 10'b1010101011;
            endcase
        end else if ((cnt == 0) || (n1q == n0q)) begin
            q   <= {~qm[8], qm[8], qm[8] ? qm[7:0] : ~qm[7:0]};
            cnt <= qm[8] ? (cnt + diff) : (cnt - diff);
        end else if ((cnt > 0 && n1q > n0q) || (cnt < 0 && n0q > n1q)) begin
            q   <= {1'b1, qm[8], ~qm[7:0]};
            cnt <= cnt + $signed({4'b0000, qm[8], 1'b0}) - diff;
        end else begin
            q   <= {1'b0, qm[8], qm[7:0]};
            cnt <= cnt - $signed({4'b0000, ~qm[8], 1'b0}) + diff;
        end
    end
endmodule

// ---------------------------------------------------------------------------
// 10:1 DDR serialiser + TMDS_33 differential output [S2].
// q[0] is sent first, as required by [S1].
// ---------------------------------------------------------------------------
module p3_tmds_serialiser (
    input  wire       clk_bit,   // 125 MHz
    input  wire       clk_pix,   // 25 MHz
    input  wire       rst,
    input  wire [9:0] q,
    output wire       out_p,
    output wire       out_n
);
    wire s_out, cas1, cas2;
    OSERDESE2 #(
        .DATA_RATE_OQ("DDR"), .DATA_RATE_TQ("SDR"), .DATA_WIDTH(10),
        .SERDES_MODE("MASTER"), .TRISTATE_WIDTH(1), .TBYTE_CTL("FALSE"), .TBYTE_SRC("FALSE")
    ) u_ms (
        .OQ(s_out), .OFB(), .TQ(), .TFB(), .SHIFTOUT1(), .SHIFTOUT2(), .TBYTEOUT(),
        .CLK(clk_bit), .CLKDIV(clk_pix), .OCE(1'b1), .RST(rst),
        .D1(q[0]), .D2(q[1]), .D3(q[2]), .D4(q[3]), .D5(q[4]), .D6(q[5]), .D7(q[6]), .D8(q[7]),
        .SHIFTIN1(cas1), .SHIFTIN2(cas2),
        .T1(1'b0), .T2(1'b0), .T3(1'b0), .T4(1'b0), .TBYTEIN(1'b0), .TCE(1'b0)
    );
    OSERDESE2 #(
        .DATA_RATE_OQ("DDR"), .DATA_RATE_TQ("SDR"), .DATA_WIDTH(10),
        .SERDES_MODE("SLAVE"), .TRISTATE_WIDTH(1), .TBYTE_CTL("FALSE"), .TBYTE_SRC("FALSE")
    ) u_sl (
        .OQ(), .OFB(), .TQ(), .TFB(), .SHIFTOUT1(cas1), .SHIFTOUT2(cas2), .TBYTEOUT(),
        .CLK(clk_bit), .CLKDIV(clk_pix), .OCE(1'b1), .RST(rst),
        .D1(1'b0), .D2(1'b0), .D3(q[8]), .D4(q[9]), .D5(1'b0), .D6(1'b0), .D7(1'b0), .D8(1'b0),
        .SHIFTIN1(1'b0), .SHIFTIN2(1'b0),
        .T1(1'b0), .T2(1'b0), .T3(1'b0), .T4(1'b0), .TBYTEIN(1'b0), .TCE(1'b0)
    );
    OBUFDS #(.IOSTANDARD("TMDS_33")) u_ob (.I(s_out), .O(out_p), .OB(out_n));
endmodule

// ---------------------------------------------------------------------------
// Clocking + 640x480 timing + three encoders + four serialisers.
// The pixel source is outside: it gets (hx, vy) one cycle ahead and returns
// rgb with a fixed latency of LAT pixel clocks; syncs are delayed to match.
// ---------------------------------------------------------------------------
module p3_dvi_tx #(parameter LAT = 3) (
    input  wire        clk100,
    output wire        clk_pix,
    output reg  [9:0]  hx = 10'd0,     // 0..799
    output reg  [9:0]  vy = 10'd0,     // 0..524
    input  wire [23:0] rgb,            // {R, G, B}, valid LAT clocks after (hx, vy)
    output wire [2:0]  tx_p,
    output wire [2:0]  tx_n,
    output wire        tclk_p,
    output wire        tclk_n
);
    wire fb_o, fb_i, c0_o, c1_o, locked, clk_bit;
    MMCME2_BASE #(
        .CLKIN1_PERIOD(10.000), .DIVCLK_DIVIDE(1), .CLKFBOUT_MULT_F(10.000),
        .CLKOUT0_DIVIDE_F(8.000),    // 125 MHz
        .CLKOUT1_DIVIDE(40)          // 25 MHz
    ) u_mmcm (
        .CLKIN1(clk100), .CLKFBIN(fb_i), .CLKFBOUT(fb_o), .CLKFBOUTB(),
        .CLKOUT0(c0_o), .CLKOUT0B(), .CLKOUT1(c1_o), .CLKOUT1B(),
        .CLKOUT2(), .CLKOUT2B(), .CLKOUT3(), .CLKOUT3B(), .CLKOUT4(), .CLKOUT5(), .CLKOUT6(),
        .LOCKED(locked), .PWRDWN(1'b0), .RST(1'b0)
    );
    BUFG u_bg_fb  (.I(fb_o), .O(fb_i));
    BUFG u_bg_bit (.I(c0_o), .O(clk_bit));
    BUFG u_bg_pix (.I(c1_o), .O(clk_pix));

    // serialiser reset: held until the MMCM locks, released on clk_pix
    reg [3:0] rst_sh = 4'hF;
    always @(posedge clk_pix or negedge locked)
        if (!locked) rst_sh <= 4'hF; else rst_sh <= {rst_sh[2:0], 1'b0};
    wire ser_rst = rst_sh[3];

    // VESA 640x480 timing [S4]
    always @(posedge clk_pix) begin
        if (hx == 10'd799) begin
            hx <= 10'd0;
            vy <= (vy == 10'd524) ? 10'd0 : vy + 10'd1;
        end else hx <= hx + 10'd1;
    end
    wire de0 = (hx < 10'd640) && (vy < 10'd480);
    wire hs0 = ~((hx >= 10'd656) && (hx < 10'd752));   // negative pulse
    wire vs0 = ~((vy >= 10'd490) && (vy < 10'd492));   // negative pulse
    reg [LAT-1:0] de_d = 0, hs_d = {LAT{1'b1}}, vs_d = {LAT{1'b1}};
    always @(posedge clk_pix) begin
        de_d <= {de_d[LAT-2:0], de0};
        hs_d <= {hs_d[LAT-2:0], hs0};
        vs_d <= {vs_d[LAT-2:0], vs0};
    end
    wire de = de_d[LAT-1], hs = hs_d[LAT-1], vs = vs_d[LAT-1];

    wire [9:0] qb, qg, qr;
    p3_tmds_encoder u_eb (.clk(clk_pix), .d(rgb[7:0]),   .c({vs, hs}), .de(de), .q(qb));
    p3_tmds_encoder u_eg (.clk(clk_pix), .d(rgb[15:8]),  .c(2'b00),    .de(de), .q(qg));
    p3_tmds_encoder u_er (.clk(clk_pix), .d(rgb[23:16]), .c(2'b00),    .de(de), .q(qr));

    p3_tmds_serialiser u_s0 (.clk_bit(clk_bit), .clk_pix(clk_pix), .rst(ser_rst), .q(qb), .out_p(tx_p[0]), .out_n(tx_n[0]));
    p3_tmds_serialiser u_s1 (.clk_bit(clk_bit), .clk_pix(clk_pix), .rst(ser_rst), .q(qg), .out_p(tx_p[1]), .out_n(tx_n[1]));
    p3_tmds_serialiser u_s2 (.clk_bit(clk_bit), .clk_pix(clk_pix), .rst(ser_rst), .q(qr), .out_p(tx_p[2]), .out_n(tx_n[2]));
    p3_tmds_serialiser u_sc (.clk_bit(clk_bit), .clk_pix(clk_pix), .rst(ser_rst), .q(10'b0000011111), .out_p(tclk_p), .out_n(tclk_n));
endmodule

`default_nettype wire
