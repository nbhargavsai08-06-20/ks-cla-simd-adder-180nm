// p5_cla4_sys.v -- Part III, 4-bit CLA on the Boolean board (v5).
// Bhargav Sai N, 2025102032.  DUT = cla4_reg from 02_verilog (Step 2), unchanged.
//   mode 0 manual   : A = sw3..0, B = sw7..4, Cin = BTN0
//   mode 1 directed : the 16 vectors of Table D1, looping
//   mode 2 exhaustive: all 512 {Cin,B,A}
//   checker         : golden A+B+Cin delayed 2 adder clocks, sticky ERR
//   7-seg           : left = A B, right = Cout Sum (inputs delayed to line up); D0 is the left display
//   LEDs            : {ERR, SLOW, EXH, DIR, Cin, 0..0, Cout, Sum[3:0]}
//   PmodA (ja)      : {clk_adder, Cin, Cout, Sum[3:0], sync} for a DSO / analyser
`timescale 1ns/1ps
`default_nettype none
module p5_cla4_sys #(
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
    // for the HDMI scope
    output wire        clk_adder,
    output wire        ca_lvl,
    output wire        slow,
    output wire [31:0] rec
);
    wire [1:0] mode; wire tgl1, b0;
    p5_ctrl #(.DIV_FAST(DIV_FAST), .DIV_SLOW(DIV_SLOW), .DEB(DEB)) u_ctrl (
        .clk(clk), .btn(btn), .clk_adder(clk_adder), .ca_lvl(ca_lvl), .mode(mode), .slow(slow), .tgl1(tgl1), .btn0_lvl(b0));

    // switches into the adder clock domain
    reg [7:0] sw_s = 8'd0; reg b0_s = 1'b0;
    reg [1:0] mode_s = 2'd0, mode_old = 2'd0;
    always @(posedge clk_adder) begin sw_s <= sw[7:0]; b0_s <= b0; end

    // directed vectors (Table D1), {Cin, B, A}
    reg [8:0] idx = 9'd0;
    reg [8:0] rom;
    always @* case (idx[3:0])
        4'd0:  rom = {1'b0,4'h0,4'h0};  4'd1:  rom = {1'b1,4'h0,4'hF};
        4'd2:  rom = {1'b0,4'h0,4'hF};  4'd3:  rom = {1'b1,4'h0,4'hF};
        4'd4:  rom = {1'b0,4'h8,4'h8};  4'd5:  rom = {1'b0,4'hA,4'h5};
        4'd6:  rom = {1'b1,4'hA,4'h5};  4'd7:  rom = {1'b0,4'h1,4'h7};
        4'd8:  rom = {1'b1,4'h1,4'hD};  4'd9:  rom = {1'b1,4'h6,4'h9};
        4'd10: rom = {1'b1,4'hF,4'hF};  4'd11: rom = {1'b1,4'h0,4'h0};
        4'd12: rom = {1'b0,4'h5,4'hA};  4'd13: rom = {1'b0,4'h3,4'h3};
        4'd14: rom = {1'b0,4'h4,4'hC};  default: rom = {1'b1,4'h9,4'h6};
    endcase

    reg [8:0] vin = 9'd0;
    reg       sync = 1'b0;
    always @(posedge clk_adder) begin
        vin  <= (mode_s == 2'd0) ? {b0_s, sw_s[7:4], sw_s[3:0]} : (mode_s == 2'd1) ? rom : idx;
        sync <= (mode_s != 2'd0) && (idx == 9'd0);
    end
    wire [3:0] a = vin[3:0], b = vin[7:4];
    wire       cin = vin[8];
    wire [3:0] sum; wire cout;
    (* DONT_TOUCH = "TRUE" *) cla4_reg u_dut (.clk(clk_adder), .A(a), .B(b), .Cin(cin), .Sum(sum), .Cout(cout));

    // golden checker (2-clock latency), delayed inputs for the displays
    reg [4:0] exp1 = 0, exp2 = 0;
    reg [8:0] v_d1 = 0, v_d2 = 0;
    reg [1:0] warm = 0;
    reg       err = 1'b0;
    always @(posedge clk_adder) begin
        mode_s <= mode; mode_old <= mode_s;
        exp1 <= a + b + cin; exp2 <= exp1;
        v_d1 <= vin; v_d2 <= v_d1;
        if (mode_s != mode_old) begin
            idx <= 9'd0; warm <= 2'd0; err <= 1'b0;
        end else begin
            idx <= (mode_s == 2'd1) ? {5'd0, idx[3:0] + 4'd1} : idx + 9'd1;
            if (warm != 2'd3) warm <= warm + 1'b1;
            else if ({cout, sum} != exp2) err <= 1'b1;
        end
    end

    // 7-segment: physical left (D0 here) = _A_B, physical right (D1) = _C_S
    p3_sevenseg8 #(.REFRESH_W(REFRESH_W)) u_7seg (.clk(clk),
        .nib({4'h0, 3'b000, cout, 4'h0, sum, 4'h0, v_d2[3:0], 4'h0, v_d2[7:4]}),  // D0 = physical LEFT display on the Boolean (seen on board Dec 2)
        .blank(8'b1010_1010),
        .D0_AN(D0_AN), .D0_SEG(D0_SEG), .D1_AN(D1_AN), .D1_SEG(D1_SEG));

    assign led = {err, slow, mode == 2'd2, mode == 2'd1, v_d2[8], 6'd0, cout, sum};
    always @(posedge clk) ja <= {ca_lvl, cin, cout, sum, sync};

    // scope record: [7:0] A [15:8] B [23:16] SUM [24] CIN [27] COUT [29] sync [30] err
    assign rec = {1'b0, err, sync, 1'b0, cout, 2'b00, cin, 4'd0, sum, 4'd0, b, 4'd0, a};
endmodule
`default_nettype wire
