// tb_tmds.v -- checks p3_tmds_encoder against an independent decoder (DVI 1.0
// Sec. 3.3): all 256 data values decode back exactly, the 4 control words are
// right, and the running disparity stays bounded (DC balance) over 200,000
// random pixels.  Bhargav Sai N, 2025102032.
`timescale 1ns/1ps
module tb_tmds;
    reg clk = 0; always #20 clk = ~clk;
    reg [7:0] d = 0; reg [1:0] c = 0; reg de = 0;
    wire [9:0] q;
    p3_tmds_encoder dut (.clk(clk), .d(d), .c(c), .de(de), .q(q));
    function [7:0] dec(input [9:0] w);
        reg [7:0] t; integer k;
        begin
            t = w[9] ? ~w[7:0] : w[7:0];
            dec[0] = t[0];
            for (k = 1; k < 8; k = k + 1) dec[k] = w[8] ? (t[k] ^ t[k-1]) : ~(t[k] ^ t[k-1]);
        end
    endfunction
    function integer ones10(input [9:0] w); integer k; begin ones10 = 0; for (k=0;k<10;k=k+1) ones10 = ones10 + w[k]; end endfunction
    integer i, fails = 0, disp = 0, maxd = 0;
    reg [7:0] d_prev; reg de_prev;
    initial begin
        de = 0;
        for (i = 0; i < 4; i = i + 1) begin
            c = i; @(posedge clk); #1;
            if (q !== (i==0 ? 10'b1101010100 : i==1 ? 10'b0010101011 : i==2 ? 10'b0101010100 : 10'b1010101011))
                begin fails = fails + 1; $display("FAIL control %0d -> %b", i, q); end
        end
        de = 1;
        for (i = 0; i < 256 + 200000; i = i + 1) begin
            d_prev = d;
            d = (i < 256) ? i : $random;
            @(posedge clk); #1;
            if (dec(q) !== d) begin fails = fails + 1; if (fails < 5) $display("FAIL data %h -> %b -> %h", d, q, dec(q)); end
            disp = disp + 2*ones10(q) - 10;
            if (disp > maxd) maxd = disp; if (-disp > maxd) maxd = -disp;
        end
        $display("TMDS: %0d words, final disparity %0d, max |disparity| %0d bits", 256+200000, disp, maxd);
        if (maxd > 20) begin fails = fails + 1; $display("FAIL DC balance"); end
        $display("RESULT tb_tmds: %0d failures", fails);
        $finish;
    end
endmodule
