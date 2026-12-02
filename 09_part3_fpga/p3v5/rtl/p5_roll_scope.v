// p5_roll_scope.v -- HDMI "rolling scope" screen for Part III (v5), 640x480.
// Bhargav Sai N, 2025102032.  Own code; drawn with p3_font.vh (5x7 glyphs).
// Layout: two title lines + OK/ERR, a timing diagram with one 32 px column per
// adder clock (16 columns, newest on the right), the input column of one addition
// shaded 2 clocks before its result column, and the latest addition in large text.
//   FAST (1 MHz): window locked to the sync vector -> still picture
//   SLOW (3 Hz) : newest column always on the right -> rolling picture
// rec layout: [7:0] A [15:8] B [23:16] SUM [24] CIN [25] SIMD [26] CIN1
//             [27] COUT0 (CLA4: COUT) [28] COUT (SIMD) [29] sync [30] err
`timescale 1ns/1ps
`default_nettype none
module p5_roll_scope #(
    parameter            PART    = 1,      // 1 = CLA4, 2 = SIMD8
    parameter [8*32-1:0] TITLE1  = "BHARGAV SAI N 2025102032  P3-I  ",
    parameter [8*32-1:0] TITLE2S = "4-BIT CLA ADDER    ROLLING VIEW ",
    parameter [8*32-1:0] TITLE2F = "4-BIT CLA ADDER    1 MHZ, STILL "
) (
    input  wire        clk,
    input  wire        ca_lvl,
    input  wire        slow,
    input  wire [31:0] rec,
    input  wire        clk_pix,
    input  wire [9:0]  hx,
    input  wire [9:0]  vy,
    output reg  [23:0] rgb = 24'd0
);
    `include "p3_font.vh"

    // ---------------- capture: one record per adder clock ----------------
    reg [2:0] cs = 3'd0;                 // sync of ca_lvl (already clk-domain, 1 FF is enough)
    reg [3:0] ph = 4'd15;
    always @(posedge clk) begin
        cs <= {cs[1:0], ca_lvl};
        if (cs[1] && !cs[2]) ph <= 4'd0; else if (ph != 4'd15) ph <= ph + 1'b1;
    end
    wire wen = (ph == 4'd12);            // outputs settled 12 clocks after the edge
    reg [31:0] hist [0:31];
    integer k;
    initial for (k = 0; k < 32; k = k + 1) hist[k] = 32'd0;
    reg [4:0] wp = 5'd0, newest = 5'd0, trig_at = 5'd0;
    reg       prev_t = 1'b0;
    always @(posedge clk) if (wen) begin
        hist[wp] <= rec;
        newest   <= wp;
        wp       <= wp + 1'b1;
        prev_t   <= rec[29];
        if (rec[29] && !prev_t) trig_at <= wp;
    end

    // ---------------- per frame: window position, latest addition ----------
    reg        slow_p = 1'b0;
    reg  [4:0] base = 5'd0;
    reg [31:0] e_in = 0, e_out = 0;
    always @(posedge clk_pix) begin
        if (hx == 10'd0 && vy == 10'd481) begin
            slow_p <= slow;
            base   <= slow ? newest : trig_at + 5'd14;
        end
        if (hx == 10'd1 && vy == 10'd481) begin
            e_in  <= hist[base - 5'd3];
            e_out <= hist[base - 5'd1];
        end
    end

    // ---------------- geometry ----------------
    localparam X0 = 112, X1 = 624;
    localparam NR  = (PART == 2) ? 9  : 6;
    localparam RH  = (PART == 2) ? 28 : 36;
    localparam RY0 = (PART == 2) ? 66 : 68;
    localparam YH  = (PART == 2) ? 5  : 7;
    localparam YL  = (PART == 2) ? 22 : 28;
    localparam TY  = (PART == 2) ? 3  : 7;
    localparam LBY = (PART == 2) ? 2  : 6;
    localparam SEPY = (PART == 2) ? 326 : 292;

    wire        in_rows = (vy >= RY0) && (vy < RY0 + RH * NR);
    wire [9:0]  ry  = vy - RY0;
    wire [3:0]  r   = ry / RH;
    wire [5:0]  yr  = ry - r * RH;
    wire        in_plot = in_rows && (hx >= X0) && (hx < X1);
    wire [9:0]  xp  = hx - X0;
    wire [3:0]  col = xp[8:5];
    wire [4:0]  cx  = xp[4:0];
    wire [3:0]  kk  = 4'd15 - col;        // 0 = newest (right)
    wire [31:0] cur = hist[base - {1'b0, kk}];
    wire [31:0] prv = hist[base - {1'b0, kk} - 5'd1];

    // row table: kind 0 clock, 1 bit, 2 bus; src = bit (kind 1) or byte (kind 2)
    reg [1:0] kind; reg [4:0] src; reg [3:0] shk; reg [23:0] rcol; reg [8*6-1:0] rname;
    always @* begin
        kind = 2'd1; src = 5'd24; shk = 4'd0; rcol = 24'hFFFFFF; rname = "      ";
        if (PART == 2) case (r)
            4'd0: begin kind=0;            rcol=24'hA0AAB8; rname="CLK   "; end
            4'd1: begin kind=2; src=0;  shk=3; rcol=24'hA8D8FF; rname="A     "; end
            4'd2: begin kind=2; src=1;  shk=3; rcol=24'hC0FFA0; rname="B     "; end
            4'd3: begin kind=1; src=24; shk=3; rcol=24'h40E0FF; rname="CIN   "; end
            4'd4: begin kind=1; src=25; shk=3; rcol=24'hFFE040; rname="SIMD  "; end
            4'd5: begin kind=1; src=26; shk=1; rcol=24'h70FF70; rname="CIN1  "; end
            4'd6: begin kind=2; src=2;  shk=1; rcol=24'hFFFFFF; rname="SUM   "; end
            4'd7: begin kind=1; src=27; shk=1; rcol=24'hFF70FF; rname="COUT0 "; end
            default: begin kind=1; src=28; shk=1; rcol=24'h70A8FF; rname="COUT  "; end
        endcase else case (r)
            4'd0: begin kind=0;            rcol=24'hA0AAB8; rname="CLK   "; end
            4'd1: begin kind=2; src=0;  shk=3; rcol=24'hA8D8FF; rname="A     "; end
            4'd2: begin kind=2; src=1;  shk=3; rcol=24'hC0FFA0; rname="B     "; end
            4'd3: begin kind=1; src=24; shk=3; rcol=24'h40E0FF; rname="CIN   "; end
            4'd4: begin kind=2; src=2;  shk=1; rcol=24'hFFFFFF; rname="SUM   "; end
            default: begin kind=1; src=27; shk=1; rcol=24'hFF70FF; rname="COUT  "; end
        endcase
    end

    wire [7:0] bcur = (src[1:0] == 2'd0) ? cur[7:0] : (src[1:0] == 2'd1) ? cur[15:8] : cur[23:16];
    wire [7:0] bprv = (src[1:0] == 2'd0) ? prv[7:0] : (src[1:0] == 2'd1) ? prv[15:8] : prv[23:16];
    wire vcur = cur[src], vprv = prv[src];
    wire lvl_h = (yr == YH) || (yr == YH + 1);
    wire lvl_l = (yr == YL) || (yr == YL + 1);
    wire vert  = (yr >= YH) && (yr <= YL + 1);
    wire clkpix = ((cx < 5'd16) ? lvl_h : lvl_l) || (((cx == 5'd0) || (cx == 5'd16)) && vert);
    wire bitpix = (vcur ? lvl_h : lvl_l) || ((cx == 5'd0) && (vcur != vprv) && (col != 4'd0) && vert);
    wire buschg = (bcur != bprv) && (col != 4'd0);
    wire buspix = ((lvl_h || lvl_l) && !(buschg && cx < 5'd2)) || ((cx == 5'd0) && vert);
    wire trace  = in_plot && ((kind == 2'd0) ? clkpix : (kind == 2'd1) ? bitpix : buspix);
    wire shade  = in_plot && (kk == shk) && (shk != 4'd0) && (yr >= 1) && (yr < RH - 1);
    wire grid   = in_plot && (cx == 5'd0) && vy[0];
    wire sep    = (hx >= 16) && (hx < 624) && (vy == SEPY);

    // ---------------- helpers ----------------
    function [7:0] hexch(input [3:0] n); hexch = (n < 4'd10) ? (8'd48 + n) : (8'd55 + n); endfunction
    function [7:0] decch(input [8:0] v, input [1:0] d);
        reg [3:0] h, t, o;
        begin
            h = v / 100; t = (v / 10) % 10; o = v % 10;
            case (d)
                2'd0:    decch = 8'd48 + o;
                2'd1:    decch = (v >= 10)  ? 8'd48 + t : 8'd32;
                default: decch = (v >= 100) ? 8'd48 + h : 8'd32;
            endcase
        end
    endfunction
    function [7:0] s32(input [8*32-1:0] s, input [5:0] i); s32 = s[8*(31 - i) +: 8]; endfunction
    function [7:0] s40(input [8*40-1:0] s, input [5:0] i); s40 = s[8*(39 - i) +: 8]; endfunction

    // latest addition fields
    wire [7:0] eA = e_in[7:0], eB = e_in[15:8];
    wire       eC = e_in[24],  eM = e_in[25];
    wire [7:0] eS = e_out[23:16];
    wire       eC1 = e_out[26], eC0 = e_out[27], eCo = e_out[28];
    wire       errn = e_out[30];
    wire [8:0] r8  = {eCo, eS};
    wire [4:0] rlo = {eC0, eS[3:0]};
    wire [4:0] rhi = {eCo, eS[7:4]};
    wire [4:0] r4  = {eC0, eS[3:0]};       // CLA4: COUT is in bit 27

    // ---------------- text: char cell = 8x12 font units, scale s ----------------
    reg        tin;  reg [7:0] ch;  reg [23:0] tcol;
    reg  [9:0] dx, dy;  reg [2:0] sc;      // offsets inside the text block, scale
    reg  [5:0] ci;      // character index
    reg  [3:0] fx, fy;  // position inside the cell in font units (0..7, 0..11)
    always @* begin
        tin = 1'b0; ch = 8'd32; tcol = 24'hF0F0F0; dx = 0; dy = 0; sc = 3'd2; ci = 0;
        // ---- title lines ----
        if (vy >= 6 && vy < 30 && hx >= 32 && hx < 544) begin
            dx = hx - 32; dy = vy - 6; tin = 1'b1; tcol = 24'hFFE040; ci = dx[9:4]; ch = s32(TITLE1, ci);
        end else if (vy >= 34 && vy < 58 && hx >= 32 && hx < 544) begin
            dx = hx - 32; dy = vy - 34; tin = 1'b1; ci = dx[9:4];
            ch = slow_p ? s32(TITLE2S, ci) : s32(TITLE2F, ci);
        end else if (vy >= 34 && vy < 58 && hx >= 576 && hx < 624) begin
            dx = hx - 576; dy = vy - 34; tin = 1'b1; ci = dx[9:4];
            tcol = errn ? 24'hFF4848 : 24'h70FF70;
            ch = errn ? ((ci == 0) ? "E" : "R") : ((ci == 0) ? "O" : (ci == 1) ? "K" : " ");
        end else if (in_rows && hx >= 8 && hx < 104 && yr >= LBY && yr < LBY + 24) begin
            dx = hx - 8; dy = yr - LBY; tin = 1'b1; tcol = rcol; ci = dx[9:4];
            ch = rname[8*(5 - ci) +: 8];
        end else if (in_plot && kind == 2'd2 && yr >= TY && yr < TY + 24) begin
            // hex value inside a bus cell
            dy = yr - TY; tin = 1'b1; tcol = rcol;
            if (PART == 2) begin
                if (cx < 16) begin dx = cx; ch = hexch(bcur[7:4]); end
                else begin dx = cx - 16; ch = hexch(bcur[3:0]); end
            end else begin
                if (cx >= 8 && cx < 24) begin dx = cx - 8; ch = hexch(bcur[3:0]); end
                else tin = 1'b0;
            end
            ci = 0;
        end else if (PART == 2) begin
            if (vy >= 332 && vy < 356 && hx >= 32 && hx < 480) begin
                dx = hx - 32; dy = vy - 332; tin = 1'b1; tcol = 24'hFFE040; ci = dx[9:4];
                ch = eM ? s32("TWO 4-BIT ADDERS  (SIMD = 1)    ", ci) : s32("8-BIT MODE  (SIMD = 0)          ", ci);
            end else if (!eM && vy >= 366 && vy < 402 && hx >= 32 && hx < 440) begin
                dx = hx - 32; dy = vy - 366; sc = 3'd3; tin = 1'b1; ci = dx / 24;
                case (ci)
                    0: ch = hexch(eA[7:4]);  1: ch = hexch(eA[3:0]);  3: ch = "+";
                    5: ch = hexch(eB[7:4]);  6: ch = hexch(eB[3:0]);  8: ch = "+";
                    10: ch = eC ? "1" : "0"; 12: ch = "=";
                    14: ch = r8[8] ? "1" : "0"; 15: ch = hexch(r8[7:4]); 16: ch = hexch(r8[3:0]);
                    default: ch = " ";
                endcase
            end else if (!eM && vy >= 412 && vy < 436 && hx >= 32 && hx < 336) begin
                dx = hx - 32; dy = vy - 412; tin = 1'b1; tcol = 24'hB0B8C4; ci = dx[9:4];
                case (ci)
                    0: ch = decch({1'b0,eA}, 2); 1: ch = decch({1'b0,eA}, 1); 2: ch = decch({1'b0,eA}, 0); 4: ch = "+";
                    6: ch = decch({1'b0,eB}, 2); 7: ch = decch({1'b0,eB}, 1); 8: ch = decch({1'b0,eB}, 0); 10: ch = "+";
                    12: ch = eC ? "1" : "0"; 14: ch = "=";
                    16: ch = decch(r8, 2); 17: ch = decch(r8, 1); 18: ch = decch(r8, 0);
                    default: ch = " ";
                endcase
            end else if (eM && ((vy >= 368 && vy < 392) || (vy >= 408 && vy < 432)) && hx >= 16 && hx < 192) begin
                dx = hx - 16; dy = (vy >= 408) ? vy - 408 : vy - 368; tin = 1'b1; tcol = 24'hB0B8C4; ci = dx[9:4];
                ch = (vy >= 408) ? s32("SECOND HALF                     ", ci) : s32("FIRST HALF                      ", ci);
            end else if (eM && ((vy >= 362 && vy < 398) || (vy >= 402 && vy < 438)) && hx >= 208 && hx < 544) begin
                dx = hx - 208; dy = (vy >= 402) ? vy - 402 : vy - 362; sc = 3'd3; tin = 1'b1; ci = dx / 24;
                case (ci)
                    0:  ch = hexch((vy >= 402) ? eA[7:4] : eA[3:0]);  2: ch = "+";
                    4:  ch = hexch((vy >= 402) ? eB[7:4] : eB[3:0]);  6: ch = "+";
                    8:  ch = ((vy >= 402) ? eC1 : eC) ? "1" : "0";     10: ch = "=";
                    12: ch = ((vy >= 402) ? rhi[4] : rlo[4]) ? "1" : "0";
                    13: ch = hexch((vy >= 402) ? rhi[3:0] : rlo[3:0]);
                    default: ch = " ";
                endcase
            end else if (eM && vy >= 446 && vy < 470 && hx >= 32 && hx < 608) begin
                dx = hx - 32; dy = vy - 446; tin = 1'b1; tcol = 24'hB0B8C4; ci = dx[9:4];
                case (ci)
                    0:  ch = decch({5'd0,eA[3:0]}, 1); 1: ch = decch({5'd0,eA[3:0]}, 0); 3: ch = "+";
                    5:  ch = decch({5'd0,eB[3:0]}, 1); 6: ch = decch({5'd0,eB[3:0]}, 0); 8: ch = "+";
                    10: ch = eC ? "1" : "0";  12: ch = "=";
                    14: ch = decch({4'd0,rlo}, 1); 15: ch = decch({4'd0,rlo}, 0);
                    20: ch = decch({5'd0,eA[7:4]}, 1); 21: ch = decch({5'd0,eA[7:4]}, 0); 23: ch = "+";
                    25: ch = decch({5'd0,eB[7:4]}, 1); 26: ch = decch({5'd0,eB[7:4]}, 0); 28: ch = "+";
                    30: ch = eC1 ? "1" : "0"; 32: ch = "=";
                    34: ch = decch({4'd0,rhi}, 1); 35: ch = decch({4'd0,rhi}, 0);
                    default: ch = " ";
                endcase
            end
        end else begin
            if (vy >= 298 && vy < 322 && hx >= 32 && hx < 288) begin
                dx = hx - 32; dy = vy - 298; tin = 1'b1; tcol = 24'hB0B8C4; ci = dx[9:4];
                ch = s32("LATEST ADDITION                 ", ci);
            end else if (vy >= 332 && vy < 392 && hx >= 32 && hx < 592) begin
                dx = hx - 32; dy = vy - 332; sc = 3'd5; tin = 1'b1; ci = dx / 40;
                case (ci)
                    0: ch = hexch(eA[3:0]);  2: ch = "+";
                    4: ch = hexch(eB[3:0]);  6: ch = "+";
                    8: ch = eC ? "1" : "0";  10: ch = "=";
                    12: ch = r4[4] ? "1" : "0"; 13: ch = hexch(r4[3:0]);
                    default: ch = " ";
                endcase
            end else if (vy >= 402 && vy < 426 && hx >= 32 && hx < 288) begin
                dx = hx - 32; dy = vy - 402; tin = 1'b1; tcol = 24'hB0B8C4; ci = dx[9:4];
                case (ci)
                    0:  ch = decch({5'd0,eA[3:0]}, 1); 1: ch = decch({5'd0,eA[3:0]}, 0); 3: ch = "+";
                    5:  ch = decch({5'd0,eB[3:0]}, 1); 6: ch = decch({5'd0,eB[3:0]}, 0); 8: ch = "+";
                    10: ch = eC ? "1" : "0";  12: ch = "=";
                    14: ch = decch({4'd0,r4}, 1); 15: ch = decch({4'd0,r4}, 0);
                    default: ch = " ";
                endcase
            end else if (vy >= 456 && vy < 480 && hx >= 32 && hx < 608) begin
                dx = hx - 32; dy = vy - 456; tin = 1'b1; tcol = 24'hB0B8C4; ci = dx[9:4];
                ch = s40("SHADED = INPUTS, RESULT 2 CLKS LATER    ", ci);
            end
        end
    end
    // position inside the character cell, in font units
    always @* begin
        case (sc)
            3'd5:    begin fx = (dx % 40) / 5; fy = dy / 5; end
            3'd3:    begin fx = (dx % 24) / 3; fy = dy / 3; end
            default: begin fx = dx[3:1];       fy = dy[4:1]; end
        endcase
    end

    // ---------------- pipeline: stage A registers, stage B glyph ----------
    reg        a_tin = 0, a_trace = 0, a_shade = 0, a_grid = 0, a_act = 0;
    reg  [7:0] a_ch = 8'd32;
    reg  [3:0] a_fx = 0, a_fy = 0;
    reg [23:0] a_tc = 0, a_rc = 0;
    always @(posedge clk_pix) begin
        a_tin <= tin; a_ch <= ch; a_fx <= fx; a_fy <= fy; a_tc <= tcol; a_rc <= rcol;
        a_trace <= trace; a_shade <= shade; a_grid <= grid || sep;
        a_act <= (hx < 640) && (vy < 480);
    end
    wire       gx_ok = (a_fx >= 4'd1) && (a_fx <= 4'd5);
    wire       gy_ok = (a_fy >= 4'd2) && (a_fy <= 4'd8);
    wire [2:0] g_row = a_fy - 4'd2;
    wire [2:0] g_col = a_fx - 4'd1;
    wire [4:0] gbits = glyph(a_ch, g_row);
    wire       txt   = a_tin && gx_ok && gy_ok && gbits[3'd4 - g_col];
    always @(posedge clk_pix) begin
        if (!a_act)        rgb <= 24'h000000;
        else if (txt)      rgb <= a_tc;
        else if (a_trace)  rgb <= a_rc;
        else if (a_shade)  rgb <= 24'h3A2E10;
        else if (a_grid)   rgb <= 24'h3A4656;
        else               rgb <= 24'h10161E;
    end
endmodule
`default_nettype wire
