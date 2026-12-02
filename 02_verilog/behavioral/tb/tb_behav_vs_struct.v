// ============================================================================
// tb_behav_vs_struct.v  --  Part III Q1 verification (Bhargav Sai N, 2025102032)
// 1. Directed vectors (documented below), dumped to VCD for the waveform figure.
// 2. Exhaustive: every input of CLA4 (2^9 = 512) and SIMD8 (2^18 = 262,144).
// Every clock, three things are compared:
//    behavioural model == structural (gate-mapped) design == golden A+B+Cin
// The golden result is delayed by the 2-edge register latency.
// ============================================================================
`timescale 1ns/1ps
module tb_behav_vs_struct;
    reg clk = 0;
    always #5 clk = ~clk;                       // 100 MHz, 10 ns period

    // ---------------- CLA4
    reg  [3:0] a4, b4;  reg c4in;
    wire [3:0] s4_beh, s4_str;  wire co4_beh, co4_str;
    cla4_behav u_b4 (.clk(clk), .A(a4), .B(b4), .Cin(c4in), .Sum(s4_beh), .Cout(co4_beh));
    cla4_reg   u_s4 (.clk(clk), .A(a4), .B(b4), .Cin(c4in), .Sum(s4_str), .Cout(co4_str));

    // ---------------- SIMD8
    reg  [7:0] a8, b8;  reg c8in, mode;
    wire [7:0] s8_beh, s8_str;  wire co8_beh, co8_str, c0_beh, c0_str;
    simd_adder8_behav u_b8 (.clk(clk), .A(a8), .B(b8), .Cin(c8in), .simd_mode(mode),
                            .Sum(s8_beh), .Cout(co8_beh), .cout0(c0_beh));
    simd_adder8_reg   u_s8 (.clk(clk), .A(a8), .B(b8), .Cin(c8in), .simd_mode(mode),
                            .Sum(s8_str), .Cout(co8_str), .cout0(c0_str));

    // golden models, delayed 2 edges
    reg [4:0] g4_d1, g4_d2;  reg [9:0] g8_d1, g8_d2;
    function [9:0] gold8(input [7:0] a, input [7:0] b, input ci, input m);
        reg [4:0] lo, hi;
        begin
            lo = a[3:0] + b[3:0] + ci;
            hi = a[7:4] + b[7:4] + (lo[4] & ~m);
            gold8 = {hi[4], lo[4], hi[3:0], lo[3:0]};   // {Cout, cout0, Sum}
        end
    endfunction
    always @(posedge clk) begin
        g4_d1 <= a4 + b4 + c4in;              g4_d2 <= g4_d1;
        g8_d1 <= gold8(a8, b8, c8in, mode);   g8_d2 <= g8_d1;
    end

    integer err4 = 0, err8 = 0, chk4 = 0, chk8 = 0, ncyc = 0;
    reg checking = 0;
    always @(negedge clk) if (checking) begin
        chk4 = chk4 + 1;  chk8 = chk8 + 1;
        if ({co4_beh, s4_beh} !== {co4_str, s4_str} || {co4_beh, s4_beh} !== g4_d2) begin
            err4 = err4 + 1;
            if (err4 < 5) $display("CLA4 MISMATCH t=%0t beh=%h str=%h gold=%h", $time,
                                   {co4_beh, s4_beh}, {co4_str, s4_str}, g4_d2);
        end
        if ({co8_beh, c0_beh, s8_beh} !== {co8_str, c0_str, s8_str} ||
            {co8_beh, c0_beh, s8_beh} !== g8_d2) begin
            err8 = err8 + 1;
            if (err8 < 5) $display("SIMD8 MISMATCH t=%0t beh=%h str=%h gold=%h", $time,
                                   {co8_beh, c0_beh, s8_beh}, {co8_str, c0_str, s8_str}, g8_d2);
        end
    end

    // ---------------- directed vectors
    // CLA4: {A, B, Cin} and why it is chosen
    reg [8:0]  d4 [0:9];
    // SIMD8: {mode, Cin, B, A}
    reg [17:0] d8 [0:9];
    integer k;
    initial begin
        d4[0] = {4'h0, 4'h0, 1'b0};   // all zero
        d4[1] = {4'hF, 4'h0, 1'b0};   // A=1111, B=0000, C0=0 (handout worst vector, before)
        d4[2] = {4'hF, 4'h0, 1'b1};   // C0 0->1: carry through all 4 bits, S 1111->0000, C4=1
        d4[3] = {4'hD, 4'h1, 1'b1};   // own post-layout worst vector, first half (1101/0001/1)
        d4[4] = {4'h9, 4'h6, 1'b1};   // ... second half (1001/0110/1): b0 -> s2 path
        d4[5] = {4'hF, 4'hF, 1'b1};   // maximum: 15+15+1 = 31
        d4[6] = {4'hA, 4'h5, 1'b0};   // alternating, all p_i = 1, no generate
        d4[7] = {4'h8, 4'h8, 1'b0};   // only the MSB generates: Cout=1, Sum=0
        d4[8] = {4'h7, 4'h1, 1'b0};   // carry ripples from bit 0 to bit 3, Cout=0
        d4[9] = {4'h0, 4'h0, 1'b1};   // Cin only
        //         mode  Cin    B       A
        d8[0] = {1'b0, 1'b0, 8'h00, 8'h00};  // all zero
        d8[1] = {1'b0, 1'b0, 8'h00, 8'hFF};  // handout Part II vector, Cin0 = 0
        d8[2] = {1'b0, 1'b1, 8'h00, 8'hFF};  // Cin0 0->1: carry crosses both CLAs, S=00, Cout=1
        d8[3] = {1'b1, 1'b1, 8'h00, 8'hFF};  // same in SIMD mode: lane carry blocked, S=F0
        d8[4] = {1'b0, 1'b0, 8'h01, 8'hFF};  // FF+01 = 0x100 (8-bit)
        d8[5] = {1'b1, 1'b0, 8'h01, 8'hFF};  // lanes F+1=10 and F+0=F: cout0=1, Cout=0, S=F0
        d8[6] = {1'b0, 1'b0, 8'h01, 8'h0F};  // 0F+01=10: carry crosses the lane boundary
        d8[7] = {1'b1, 1'b0, 8'h01, 8'h0F};  // same in SIMD: S=00, upper lane untouched
        d8[8] = {1'b0, 1'b1, 8'hFF, 8'hFF};  // maximum 8-bit: 255+255+1 = 511
        d8[9] = {1'b1, 1'b1, 8'hFF, 8'hFF};  // maximum SIMD: lanes 1F and 1E
    end

    initial begin
        $dumpfile("sim/tb_behav_vs_struct.vcd");
        $dumpvars(0, tb_behav_vs_struct);
        a4 = 0; b4 = 0; c4in = 0; a8 = 0; b8 = 0; c8in = 0; mode = 0;
        @(negedge clk); @(negedge clk); @(negedge clk);
        checking = 1;
        $display("Directed vectors (inputs applied at a falling edge, result valid after the 2nd rising edge)");
        for (k = 0; k < 12; k = k + 1) begin
            if (k < 10) begin
                {a4, b4, c4in} = d4[k];
                {mode, c8in, b8, a8} = d8[k];
            end
            @(negedge clk);
            if (k >= 1 && k <= 10)
                $display("  vec %0d  CLA4 %h+%h+%b -> beh %b_%h str %b_%h  |  SIMD8 m%b %h+%h+%b -> beh Cout %b cout0 %b S %h, str %b %b %h",
                         k-1, d4[k-1][8:5], d4[k-1][4:1], d4[k-1][0], co4_beh, s4_beh, co4_str, s4_str,
                         d8[k-1][17], d8[k-1][7:0], d8[k-1][15:8], d8[k-1][16],
                         co8_beh, c0_beh, s8_beh, co8_str, c0_str, s8_str);
        end
        $dumpoff;
        // exhaustive
        for (k = 0; k < (1 << 18); k = k + 1) begin
            {mode, c8in, b8, a8} = k[17:0];
            {a4, b4, c4in} = k[8:0];
            @(negedge clk);
        end
        repeat (2) @(negedge clk);
        $display("CLA4 : %0d cycle checks (all 512 inputs covered), %0d errors", chk4, err4);
        $display("SIMD8: %0d cycle checks (all 262144 inputs covered), %0d errors", chk8, err8);
        if (err4 == 0 && err8 == 0) $display("RESULT: PASS (behavioural == structural == golden)");
        else                        $display("RESULT: FAIL");
        $finish;
    end
endmodule
