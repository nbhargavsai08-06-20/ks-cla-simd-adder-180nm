// ============================================================================
// tb_pg_block4.v  --  self-checking, exhaustive testbench for pg_block4
// Author : Bhargav Sai N, 2025102032
//
// What it verifies (FUNCTIONAL ONLY, zero-delay; says nothing about timing):
//   * all 2^9 = 512 combinations of a[3:0], b[3:0], cin
//   * g[0] == cin and p[0] == 0  (prefix element 0)
//   * g[j], p[j] for j=1..4 against an INDEPENDENT reference: the arithmetic
//     sum of the two input bits (2 -> generate, 1 -> propagate). This does not
//     reuse the & and ^ operators of the design, so a copy-paste error in the
//     design would not also be in the reference.
//   * no X or Z on any output (=== / !== are 4-state comparisons)
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_pg_block4;

    reg  [3:0] a, b;
    reg        cin;
    wire [4:0] g, p;

    reg  [4:0] g_ref, p_ref;
    integer    i, j, bitsum;
    integer    errors;
    integer    checks;

    // Device under test
    pg_block4 dut (.a(a), .b(b), .cin(cin), .g(g), .p(p));

    initial begin
        $dumpfile("tb_pg_block4.vcd");
        $dumpvars(0, tb_pg_block4);

        errors = 0;
        checks = 0;

        for (i = 0; i < 512; i = i + 1) begin
            {cin, b, a} = i[8:0];          // drive all 9 inputs from the loop counter
            #1;                            // let the continuous assigns settle

            // ---- independent reference model --------------------------------
            g_ref[0] = cin;
            p_ref[0] = 1'b0;
            for (j = 1; j <= 4; j = j + 1) begin
                bitsum   = a[j-1] + b[j-1];          // 0, 1 or 2
                g_ref[j] = (bitsum == 2);
                p_ref[j] = (bitsum == 1);
            end

            // ---- compare (4-state: also catches X/Z) -------------------------
            checks = checks + 1;
            if ((g !== g_ref) || (p !== p_ref)) begin
                errors = errors + 1;
                $display("FAIL a=%b b=%b cin=%b : g=%b (exp %b)  p=%b (exp %b)",
                         a, b, cin, g, g_ref, p, p_ref);
            end
        end

        // ---- a few named vectors printed for the report ----------------------
        $display("---- sample vectors (prefix index 4..0) ----");
        {cin, a, b} = {1'b0, 4'b1111, 4'b0000}; #1;
        $display("A=1111 B=0000 cin=0 : g=%b p=%b  (all propagate: handout worst case)", g, p);
        {cin, a, b} = {1'b1, 4'b1111, 4'b0000}; #1;
        $display("A=1111 B=0000 cin=1 : g=%b p=%b  (only g[0] changes)", g, p);
        {cin, a, b} = {1'b0, 4'b1111, 4'b1111}; #1;
        $display("A=1111 B=1111 cin=0 : g=%b p=%b  (all generate)", g, p);
        {cin, a, b} = {1'b0, 4'b0101, 4'b1010}; #1;
        $display("A=0101 B=1010 cin=0 : g=%b p=%b", g, p);

        $display("--------------------------------------------");
        if (errors == 0)
            $display("PASS: pg_block4, %0d/%0d exhaustive vectors correct", checks, checks);
        else
            $display("FAIL: pg_block4, %0d errors in %0d vectors", errors, checks);
        $finish;
    end

endmodule

`default_nettype wire
