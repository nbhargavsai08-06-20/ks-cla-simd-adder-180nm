// tb_part3_q1.v -- Part III Q1 behavioural simulations for the result plots.
// Bhargav Sai N, 2025102032.
//   3.1  cla4_core          : the 16 directed vectors of Table D1, one per 10 ns
//   3.2  simd_adder8_core   : the 16 directed vectors of Table D2, one per 10 ns
//   3.3  cla4_reg + simd_adder8_reg : 100 MHz clock, shows the 2-clock register latency
// Every vector is compared with a golden behavioural adder.  Samples go to CSV
// files that scripts/plot_part3_q1.py turns into the PNGs in results/.
`timescale 1ns/1ps
module tb_part3_q1;
    // ---------------- 3.1 CLA4 directed --------------------------------------
    reg  [3:0] a4, b4; reg c4;
    wire [3:0] s4; wire co4;
    cla4_core u_c4 (.A(a4), .B(b4), .Cin(c4), .Sum(s4), .Cout(co4));
    reg [8:0] d1 [0:15];                 // {Cin, B, A}
    // ---------------- 3.2 SIMD8 directed -------------------------------------
    reg  [7:0] a8, b8; reg c8, m8;
    wire [7:0] s8; wire co8, co0;
    simd_adder8_core u_s8 (.A(a8), .B(b8), .Cin(c8), .simd_mode(m8), .Sum(s8), .Cout(co8), .cout0(co0));
    reg [17:0] d2 [0:15];                // {mode, Cin, B, A}
    // ---------------- 3.3 registered ----------------------------------------
    reg clk = 0;
    reg  [7:0] ra, rb; reg rc, rm;
    wire [3:0] rs4; wire rco4;
    wire [7:0] rs8; wire rco8, rco0;
    cla4_reg        u_r4 (.clk(clk), .A(ra[3:0]), .B(rb[3:0]), .Cin(rc), .Sum(rs4), .Cout(rco4));
    simd_adder8_reg u_r8 (.clk(clk), .A(ra), .B(rb), .Cin(rc), .simd_mode(rm), .Sum(rs8), .Cout(rco8), .cout0(rco0));

    integer i, f, fails = 0, checks = 0;
    reg [4:0] g4; reg [4:0] lo, hi; reg [9:0] g8;
    initial begin
        d1[0]={1'b0,4'h0,4'h0}; d1[1]={1'b1,4'h0,4'hF}; d1[2]={1'b0,4'h0,4'hF}; d1[3]={1'b1,4'h0,4'hF};
        d1[4]={1'b0,4'h8,4'h8}; d1[5]={1'b0,4'hA,4'h5}; d1[6]={1'b1,4'hA,4'h5}; d1[7]={1'b0,4'h1,4'h7};
        d1[8]={1'b1,4'h1,4'hD}; d1[9]={1'b1,4'h6,4'h9}; d1[10]={1'b1,4'hF,4'hF}; d1[11]={1'b1,4'h0,4'h0};
        d1[12]={1'b0,4'h5,4'hA}; d1[13]={1'b0,4'h3,4'h3}; d1[14]={1'b0,4'h4,4'hC}; d1[15]={1'b1,4'h9,4'h6};
        d2[0]={2'b00,8'h00,8'h00}; d2[1]={2'b01,8'h00,8'hFF}; d2[2]={2'b00,8'h00,8'hFF}; d2[3]={2'b11,8'h00,8'hFF};
        d2[4]={2'b10,8'h00,8'hFF}; d2[5]={2'b00,8'h01,8'h0F}; d2[6]={2'b10,8'h01,8'h0F}; d2[7]={2'b00,8'h80,8'h80};
        d2[8]={2'b10,8'h88,8'h88}; d2[9]={2'b00,8'h88,8'h88}; d2[10]={2'b01,8'h5A,8'hA5}; d2[11]={2'b11,8'h5A,8'hA5};
        d2[12]={2'b00,8'h01,8'h7F}; d2[13]={2'b10,8'h01,8'h7F}; d2[14]={2'b01,8'hFF,8'hFF}; d2[15]={2'b11,8'hFF,8'hFF};

        // ---- 3.1 -------------------------------------------------------------
        f = $fopen("q1_cla4_directed.csv", "w");
        $fdisplay(f, "t,idx,A,B,Cin,S,Cout");
        for (i = 0; i < 16; i = i + 1) begin
            {c4, b4, a4} = d1[i];
            #5;
            g4 = a4 + b4 + c4; checks = checks + 1;
            if ({co4, s4} !== g4) begin fails = fails + 1; $display("FAIL 3.1 idx %0d", i); end
            $fdisplay(f, "%0d,%0d,%0d,%0d,%0d,%0d,%0d", i*10, i, a4, b4, c4, s4, co4);
            #5;
        end
        $fclose(f);
        // ---- 3.2 -------------------------------------------------------------
        f = $fopen("q1_simd8_directed.csv", "w");
        $fdisplay(f, "t,idx,mode,A,B,Cin,S,cout0,Cout");
        for (i = 0; i < 16; i = i + 1) begin
            {m8, c8, b8, a8} = d2[i];
            #5;
            lo = a8[3:0] + b8[3:0] + c8;
            hi = a8[7:4] + b8[7:4] + (lo[4] & ~m8);
            checks = checks + 1;
            if ({co8, co0, s8} !== {hi[4], lo[4], hi[3:0], lo[3:0]}) begin fails = fails + 1; $display("FAIL 3.2 idx %0d", i); end
            $fdisplay(f, "%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d", i*10, i, m8, a8, b8, c8, s8, co0, co8);
            #5;
        end
        $fclose(f);
        // ---- 3.3 -------------------------------------------------------------
        $display("RESULT: %0d directed checks, %0d failures", checks, fails);
    end

    // 3.3: inputs change 2 ns after each rising edge; sample every 0.5 ns
    always #5 clk = ~clk;
    reg [17:0] rv [0:7];
    integer k, fr;
    initial begin
        rv[0]={2'b00,8'h00,8'h00}; rv[1]={2'b01,8'h81,8'h24}; rv[2]={2'b10,8'h8D,8'h0D}; rv[3]={2'b00,8'h0D,8'h01};
        rv[4]={2'b11,8'h8C,8'hED}; rv[5]={2'b10,8'hAA,8'hC5}; rv[6]={2'b01,8'h8F,8'h12}; rv[7]={2'b00,8'h00,8'h00};
        {rm, rc, rb, ra} = rv[0];
        #400;                                // after 3.1 / 3.2
        fr = $fopen("q1_registered.csv", "w");
        $fdisplay(fr, "t,clk,A,B,Cin,mode,S4,Cout4,S8,cout0,Cout8");
        fork
            begin
                for (k = 1; k < 8; k = k + 1) begin
                    @(posedge clk); #2; {rm, rc, rb, ra} = rv[k];
                end
            end
            begin
                repeat (200) begin
                    $fdisplay(fr, "%0.1f,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d", $realtime - 400.0, clk, ra, rb, rc, rm, rs4, rco4, rs8, rco0, rco8);
                    #0.5;
                end
            end
        join
        $fclose(fr);
        $finish;
    end
endmodule
