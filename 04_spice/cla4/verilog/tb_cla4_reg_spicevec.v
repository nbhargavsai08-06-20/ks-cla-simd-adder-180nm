// tb_cla4_reg_spicevec.v - Step 4F cross-check (Bhargav Sai N, 2025102032)
// Drives the EXISTING, unchanged 02_verilog/rtl/cla4_reg.v with the same 512 vectors, in the
// same order and with the same timing as the NGSPICE run (verilog/vectors_512.hex):
//   vector j applied at 4j ns, captured at the rising edge 4j+2 ns, result captured by the
//   output register at 4j+6 ns, checked at 4j+8 ns against the integer expectation {Cout,Sum}.
`timescale 1ns/1ps
module tb_cla4_reg_spicevec;
    reg clk = 0; reg [3:0] A = 0, B = 0; reg Cin = 0;
    wire [3:0] Sum; wire Cout;
    reg [8:0] vin [0:511]; reg [4:0] vexp [0:511];
    integer i, j, fails = 0, fd, r;   // i: stimulus loop, j: check loop
    cla4_reg dut (.clk(clk), .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));
    initial begin #2; forever begin clk = 1; #2; clk = 0; #2; end end   // rising edges at 2, 6, 10 ns
    initial begin
        fd = $fopen("verilog/vectors_512.hex", "r");
        for (i = 0; i < 512; i = i + 1) r = $fscanf(fd, "%h %h\n", vin[i], vexp[i]);
        $fclose(fd);
        for (i = 0; i < 512; i = i + 1) begin {Cin, B, A} = vin[i]; #4; end
    end
    initial begin
        #8;
        for (j = 0; j < 512; j = j + 1) begin
            if ({Cout, Sum} !== vexp[j]) begin
                fails = fails + 1;
                $display("MISMATCH j=%0d in=%h got=%b exp=%b", j, vin[j], {Cout, Sum}, vexp[j]);
            end
            #4;
        end
        $display("VERILOG_XCHECK vectors=512 mismatches=%0d -> %s", fails, fails ? "FAIL" : "PASS");
        $finish;
    end
endmodule
