// ============================================================================
// tb_carry_gate.v  --  exhaustive self-checking testbench for carry_gate
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay); no delay, power or area.
// All 4 input combinations, checked against an EXPLICIT truth table stored as
// a constant (no AND/NOT expression is used in the reference).
// Truth table (index = {simd_mode, cout0}):
//   simd_mode cout0 | cin1
//       0       0   |  0     8-bit mode, no carry to pass
//       0       1   |  1     8-bit mode, carry crosses into CLA1
//       1       0   |  0     dual mode, nothing to block
//       1       1   |  0     dual mode, carry BLOCKED
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_carry_gate;

    reg  cout0, simd_mode;
    wire cin1;

    carry_gate dut (.cout0(cout0), .simd_mode(simd_mode), .cin1(cin1));

    // explicit truth table: bit [ {simd_mode, cout0} ] = expected cin1
    //                         index:  3 2 1 0
    localparam [3:0] TT_CIN1 = 4'b0_0_1_0;

    integer i, errors, n;
    reg     exp_cin1;

    initial begin
        $dumpfile("tb_carry_gate.vcd");
        $dumpvars(0, tb_carry_gate);
        errors = 0; n = 0;

        $display("simd_mode cout0 | cin1 (exp) | mode");
        for (i = 0; i < 4; i = i + 1) begin
            {simd_mode, cout0} = i[1:0];
            #1;
            exp_cin1 = TT_CIN1[i];
            n = n + 1;
            if (cin1 !== exp_cin1) errors = errors + 1;
            $display("    %b       %b   |  %b   (%b)  | %0s %0s",
                     simd_mode, cout0, cin1, exp_cin1,
                     simd_mode ? "dual 4-bit:" : "8-bit:     ",
                     (cin1 !== exp_cin1) ? "MISMATCH" :
                     (simd_mode && cout0) ? "carry blocked" :
                     (cout0)              ? "carry passed"  : "no carry");
            #4;
        end

        $display("---------------------------------------");
        if (errors == 0)
            $display("PASS: carry_gate, %0d/%0d truth-table rows correct", n, n);
        else
            $display("FAIL: carry_gate, %0d errors in %0d rows", errors, n);
        $finish;
    end

endmodule

`default_nettype wire
