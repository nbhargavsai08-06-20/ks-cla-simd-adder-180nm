// ============================================================================
// tb_sum_block4.v  --  self-checking exhaustive testbench for sum_block4
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay). Says nothing about timing.
//
// For all 512 combinations of A[3:0], B[3:0], Cin:
//   * propagate inputs : p[j] = A[j-1] ^ B[j-1]   (same XOR definition as pg_block4,
//                        as the module's input contract requires)
//   * carry inputs     : computed ARITHMETICALLY, not with prefix equations:
//                        c_k = bit k of (A[k-1:0] + B[k-1:0] + Cin)
//   * reference sum    : the low 4 bits of the integer result A + B + Cin.
//     This never uses XOR, so it does not repeat the DUT's four XOR assignments.
// Only sum_block4 is instantiated (pg_block4 and prefix_ks4 are not used), so a
// failure can only come from this module.
// Comparisons use !== so X/Z outputs count as failures.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_sum_block4;

    reg  [3:0] A, B;
    reg        Cin;
    reg  [4:1] p;
    reg  [2:0] c;
    wire [3:0] sum;

    reg  [3:0] sum_ref;
    integer    i, j, k, mask, partial, total;
    integer    errors, n;

    sum_block4 dut (.p(p), .cin(Cin), .c(c), .sum(sum));

    // ------------------------------------------------------------------
    // Drive one vector: build inputs, wait, compare against the arithmetic
    // reference. Used for both the exhaustive loop and the printed samples,
    // so the printed samples are checked too (none are typed in by hand).
    // ------------------------------------------------------------------
    task apply_and_check;
        input [3:0] a_in, b_in;
        input       cin_in;
        input       show;
        begin
            A = a_in; B = b_in; Cin = cin_in;

            // propagate inputs (input contract: XOR, as in pg_block4)
            for (j = 1; j <= 4; j = j + 1)
                p[j] = A[j-1] ^ B[j-1];

            // carry inputs c1..c3: carry out of the lowest k bits, by integer addition
            for (k = 1; k <= 3; k = k + 1) begin
                mask    = (1 << k) - 1;
                partial = (A & mask) + (B & mask) + Cin;
                c[k-1]  = (partial >> k) & 1;
            end
            #1;

            // reference: low 4 bits of the full arithmetic sum
            total   = A + B + Cin;            // 0 .. 31
            sum_ref = total[3:0];

            n = n + 1;
            if (sum !== sum_ref) begin
                errors = errors + 1;
                $display("FAIL A=%b B=%b Cin=%b : p=%b c=%b sum=%b (exp %b)",
                         A, B, Cin, p, c, sum, sum_ref);
            end
            if (show)
                $display("A=%b B=%b Cin=%b : p[4:1]=%b c[2:0]=%b sum=%b (exp %b) %s",
                         A, B, Cin, p, c, sum, sum_ref, (sum === sum_ref) ? "ok" : "MISMATCH");
        end
    endtask

    initial begin
        $dumpfile("tb_sum_block4.vcd");
        $dumpvars(0, tb_sum_block4);
        errors = 0; n = 0;

        for (i = 0; i < 512; i = i + 1) begin
            apply_and_check(i[3:0], i[7:4], i[8], 1'b0);
        end

        // ---- named vectors for the report (same stimulus + check, printed) ----
        $display("---- sample vectors ----");
        apply_and_check(4'b1111, 4'b0000, 1'b0, 1'b1);  // all propagate, no carry
        apply_and_check(4'b1111, 4'b0000, 1'b1, 1'b1);  // handout worst case: all sums flip
        apply_and_check(4'b0101, 4'b0011, 1'b0, 1'b1);  // 5 + 3 = 8
        apply_and_check(4'b1111, 4'b1111, 1'b1, 1'b1);  // 15 + 15 + 1 = 31 -> low nibble F

        $display("------------------------");
        if (errors == 0)
            $display("PASS: sum_block4, %0d/%0d vectors correct (512 exhaustive + 4 named)", n, n);
        else
            $display("FAIL: sum_block4, %0d errors in %0d vectors", errors, n);
        $finish;
    end

endmodule

`default_nettype wire
