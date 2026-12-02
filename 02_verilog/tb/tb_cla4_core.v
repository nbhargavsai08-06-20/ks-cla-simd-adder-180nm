// ============================================================================
// tb_cla4_core.v  --  self-checking exhaustive testbench for cla4_core
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay). Says nothing about timing,
// power, area or layout.
//
// * Instantiates ONLY cla4_core (the three blocks are inside it).
// * All 2^9 = 512 combinations of A[3:0], B[3:0], Cin.
// * Reference: ordinary integer arithmetic {Cout, Sum} = A + B + Cin (5 bits).
//   No P/G, prefix or XOR equations are used in the reference.
// * Checks Sum AND Cout with !== (X/Z count as failures).
// * Named sample vectors go through the SAME checking task as the exhaustive loop.
// * VCD: written as tb_cla4_core.vcd in the folder vvp is run from; the
//   documented commands run vvp inside sim/, so the file lands in sim/.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_cla4_core;

    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    reg  [4:0] ref_total;          // 5-bit reference: {Cout, Sum}
    integer    i, errors, n;

    cla4_core dut (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    task apply_and_check;
        input [3:0] a_in, b_in;
        input       cin_in;
        input       show;
        begin
            A = a_in; B = b_in; Cin = cin_in;
            #1;
            ref_total = A + B + Cin;        // context is 5 bits wide: no overflow lost
            n = n + 1;
            if ({Cout, Sum} !== ref_total) begin
                errors = errors + 1;
                $display("FAIL A=%b B=%b Cin=%b : Cout=%b Sum=%b (exp Cout=%b Sum=%b)",
                         A, B, Cin, Cout, Sum, ref_total[4], ref_total[3:0]);
            end
            if (show)
                $display("A=%b(%2d) B=%b(%2d) Cin=%b : Cout=%b Sum=%b  exp %b %b  %s",
                         A, A, B, B, Cin, Cout, Sum, ref_total[4], ref_total[3:0],
                         ({Cout, Sum} === ref_total) ? "ok" : "MISMATCH");
        end
    endtask

    initial begin
        $dumpfile("tb_cla4_core.vcd");
        $dumpvars(0, tb_cla4_core);
        errors = 0; n = 0;

        // ---- exhaustive: all 512 input combinations ----
        for (i = 0; i < 512; i = i + 1)
            apply_and_check(i[3:0], i[7:4], i[8], 1'b0);

        // ---- named vectors (also checked) ----
        $display("---- sample vectors ----");
        apply_and_check(4'b0000, 4'b0000, 1'b0, 1'b1);  // zero
        apply_and_check(4'b0101, 4'b0011, 1'b0, 1'b1);  // normal: 5 + 3 = 8
        apply_and_check(4'b1111, 4'b0001, 1'b0, 1'b1);  // carry ripples through all bits, overflow
        apply_and_check(4'b1111, 4'b0000, 1'b0, 1'b1);  // handout worst case, before cin edge
        apply_and_check(4'b1111, 4'b0000, 1'b1, 1'b1);  // handout worst case, after cin 0->1
        apply_and_check(4'b0000, 4'b0000, 1'b1, 1'b1);  // cin only
        apply_and_check(4'b1000, 4'b1000, 1'b0, 1'b1);  // MSB generate -> Cout only
        apply_and_check(4'b1111, 4'b1111, 1'b1, 1'b1);  // maximum: 15 + 15 + 1 = 31

        $display("------------------------");
        if (errors == 0)
            $display("PASS: cla4_core, %0d/%0d vectors correct (512 exhaustive + 8 named), Sum and Cout checked", n, n);
        else
            $display("FAIL: cla4_core, %0d errors in %0d vectors", errors, n);
        $finish;
    end

endmodule

`default_nettype wire
