// p5_simd8_sys.v -- Part III, SIMD 8-bit adder on the Boolean board (v5).
// Bhargav Sai N, 2025102032.  DUT = simd_adder8_reg from 02_verilog (Step 2), unchanged.
//   mode 0 manual   : A = sw7..0, B = sw15..8, Cin = BTN0, simd_mode = BTN1 toggle
//   mode 1 directed : the 16 vectors of Table D2 (same operands in both modes)
//   mode 2 exhaustive: all 2^18 {simd_mode, Cin, B, A}
//   checker         : golden lanes, 2 adder clocks latency, sticky ERR
//   7-seg           : left = A B (hex), right = Cout cout0 Sum
//   LEDs            : {ERR, SLOW, EXH, DIR, Cin, SIMD, Cout, cout0, Sum[7:0]}
//   PmodA (ja)      : {clk_adder, simd, Cout, cout0, Sum[7], Sum[4], Sum[3], sync}
`timescale 1ns/1ps
`default_nettype none
module p5_simd8_sys #(
    parameter integer DIV_FAST = 50, DIV_SLOW = 16_666_667, DEB = 1_000_000,
    parameter integer REFRESH_W = 17
) (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [3:0]  btn,
    output wire [15:0] led,
    output wire [3:0]  D0_AN,
    output wire [7:0]  D0_SEG,
    output wire [3:0]  D1_AN,
    output wire [7:0]  D1_SEG,
    output reg  [7:0]  ja = 8'd0,
    output wire        clk_adder,
    output wire        ca_lvl,
    output wire        slow,
    output wire [31:0] rec
);
    wire [1:0] mode; wire tgl1, b0;
    p5_ctrl #(.DIV_FAST(DIV_FAST), .DIV_SLOW(DIV_SLOW), .DEB(DEB)) u_ctrl (
        .clk(clk), .btn(btn), .clk_adder(clk_adder), .ca_lvl(ca_lvl), .mode(mode), .slow(slow), .tgl1(tgl1), .btn0_lvl(b0));

    reg [15:0] sw_s = 16'd0; reg b0_s = 1'b0, t1_s = 1'b0;
    reg [1:0] mode_s = 2'd0, mode_old = 2'd0;
    always @(posedge clk_adder) begin sw_s <= sw; b0_s <= b0; t1_s <= tgl1; end

    // directed vectors (Table D2), {mode, Cin, B, A}
    reg [17:0] idx = 18'd0;
    reg [17:0] rom;
    always @* case (idx[3:0])
        4'd0:  rom = {2'b00,8'h00,8'h00};  4'd1:  rom = {2'b01,8'h00,8'hFF};
        4'd2:  rom = {2'b00,8'h00,8'hFF};  4'd3:  rom = {2'b11,8'h00,8'hFF};
        4'd4:  rom = {2'b10,8'h00,8'hFF};  4'd5:  rom = {2'b00,8'h01,8'h0F};
        4'd6:  rom = {2'b10,8'h01,8'h0F};  4'd7:  rom = {2'b00,8'h80,8'h80};
        4'd8:  rom = {2'b10,8'h88,8'h88};  4'd9:  rom = {2'b00,8'h88,8'h88};
        4'd10: rom = {2'b01,8'h5A,8'hA5};  4'd11: rom = {2'b11,8'h5A,8'hA5};
        4'd12: rom = {2'b00,8'h01,8'h7F};  4'd13: rom = {2'b10,8'h01,8'h7F};
        4'd14: rom = {2'b01,8'hFF,8'hFF};  default: rom = {2'b11,8'hFF,8'hFF};
    endcase

    reg [17:0] vin = 18'd0;
    reg        sync = 1'b0;
    always @(posedge clk_adder) begin
        vin  <= (mode_s == 2'd0) ? {t1_s, b0_s, sw_s[15:8], sw_s[7:0]} : (mode_s == 2'd1) ? rom : idx;
        sync <= (mode_s != 2'd0) && (idx == 18'd0);
    end
    wire [7:0] a = vin[7:0], b = vin[15:8];
    wire       cin = vin[16], smode = vin[17];
    wire [7:0] sum; wire cout, cout0;
    (* DONT_TOUCH = "TRUE" *) simd_adder8_reg u_dut (.clk(clk_adder), .A(a), .B(b), .Cin(cin),
        .simd_mode(smode), .Sum(sum), .Cout(cout), .cout0(cout0));

    wire [4:0] lo = {1'b0, a[3:0]} + {1'b0, b[3:0]} + {4'd0, cin};
    wire [4:0] hi = {1'b0, a[7:4]} + {1'b0, b[7:4]} + {4'd0, lo[4] & ~smode};
    reg  [9:0] exp1 = 0, exp2 = 0;
    reg [17:0] v_d1 = 0, v_d2 = 0;
    reg  [1:0] warm = 0;
    reg        err = 1'b0;
    always @(posedge clk_adder) begin
        mode_s <= mode; mode_old <= mode_s;
        exp1 <= {hi[4], lo[4], hi[3:0], lo[3:0]}; exp2 <= exp1;
        v_d1 <= vin; v_d2 <= v_d1;
        if (mode_s != mode_old) begin
            idx <= 18'd0; warm <= 2'd0; err <= 1'b0;
        end else begin
            idx <= (mode_s == 2'd1) ? {14'd0, idx[3:0] + 4'd1} : idx + 18'd1;
            if (warm != 2'd3) warm <= warm + 1'b1;
            else if ({cout, cout0, sum} != exp2) err <= 1'b1;
        end
    end
    wire cin1 = cout0 & ~v_d2[17];          // carry that actually enters the upper CLA

    // 7-seg: physical left (D0) = A B, physical right (D1) = Cout cout0 Sum
    p3_sevenseg8 #(.REFRESH_W(REFRESH_W)) u_7seg (.clk(clk),
        .nib({3'b000, cout, 3'b000, cout0, sum, v_d2[7:0], v_d2[15:8]}),  // D0 = physical LEFT display (seen on board Dec 2)
        .blank(8'b0000_0000),
        .D0_AN(D0_AN), .D0_SEG(D0_SEG), .D1_AN(D1_AN), .D1_SEG(D1_SEG));

    assign led = {err, slow, mode == 2'd2, mode == 2'd1, v_d2[16], v_d2[17], cout, cout0, sum};
    always @(posedge clk) ja <= {ca_lvl, smode, cout, cout0, sum[7], sum[4], sum[3], sync};

    // scope record: [7:0] A [15:8] B [23:16] SUM [24] CIN [25] SIMD [26] CIN1 [27] COUT0 [28] COUT [29] sync [30] err
    assign rec = {1'b0, err, sync, cout, cout0, cin1, smode, cin, sum, b, a};
endmodule
`default_nettype wire
