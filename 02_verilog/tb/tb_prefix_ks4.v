// ============================================================================
// tb_prefix_ks4.v  --  self-checking exhaustive testbench for prefix_ks4
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay). Says nothing about timing.
//
// Part A (main test, 512 vectors): every {cin, a[3:0], b[3:0]}.
//   * Stimulus: the testbench builds the five-element g/p vectors itself from
//     the per-bit truth table of a half adder (bit sum 2 -> g, bit sum 1 -> p).
//     pg_block4 is NOT instantiated, so prefix_ks4 is tested in isolation.
//   * Reference: pure ARITHMETIC. The carry out of the lowest k bits is bit k of
//     (a[k-1:0] + b[k-1:0] + cin). No AND/OR prefix equations are used, so a
//     wrong prefix equation in the DUT cannot be repeated in the reference.
//
// Part B (robustness, 1024 vectors): every raw combination of g[4:0], p[4:0],
//   including combinations that cannot come from pg_block4 (e.g. g=p=1, p[0]=1).
//   * Reference: the serial ripple recurrence c(i+1) = g(i) | p(i)&c(i) evaluated
//     bit by bit in a loop. This is a different algorithm from the prefix tree, so it
//     checks that the tree really equals ripple carry for ANY g/p, and that p[0]
//     has no effect on the outputs.
//
// All comparisons use !== so X or Z outputs count as failures.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_prefix_ks4;

    reg  [4:0] g, p;
    wire [3:0] c;

    // stimulus/reference variables
    reg  [3:0] a, b;
    reg        cin;
    reg  [3:0] c_ref;
    reg        rip;
    integer    i, j, k, bitsum, partial, mask;
    integer    errA, errB, nA, nB;

    prefix_ks4 dut (.g(g), .p(p), .c(c));

    initial begin
        $dumpfile("tb_prefix_ks4.vcd");
        $dumpvars(0, tb_prefix_ks4);
        errA = 0; errB = 0; nA = 0; nB = 0;

        // ===================== Part A: arithmetic reference ======================
        for (i = 0; i < 512; i = i + 1) begin
            {cin, a, b} = i[8:0];

            // build valid five-element P/G vectors (half-adder truth table per bit)
            g[0] = cin;  p[0] = 1'b0;
            for (j = 1; j <= 4; j = j + 1) begin
                bitsum = a[j-1] + b[j-1];
                g[j]   = (bitsum == 2);
                p[j]   = (bitsum == 1);
            end
            #1;

            // reference: carry out of the lowest k bits = bit k of the partial sum
            for (k = 1; k <= 4; k = k + 1) begin
                mask       = (1 << k) - 1;                   // k ones
                partial    = (a & mask) + (b & mask) + cin;  // integer addition
                c_ref[k-1] = (partial >> k) & 1;
            end

            nA = nA + 1;
            if (c !== c_ref) begin
                errA = errA + 1;
                $display("FAIL-A a=%b b=%b cin=%b : c=%b (exp %b)", a, b, cin, c, c_ref);
            end
        end

        // ===================== Part B: ripple recurrence reference ===============
        for (i = 0; i < 1024; i = i + 1) begin
            {g, p} = i[9:0];
            #1;
            rip = g[0];                                   // carry-in element
            for (k = 1; k <= 4; k = k + 1) begin
                rip        = g[k] | (p[k] & rip);         // one ripple step
                c_ref[k-1] = rip;
            end
            nB = nB + 1;
            if (c !== c_ref) begin
                errB = errB + 1;
                $display("FAIL-B g=%b p=%b : c=%b (exp %b)", g, p, c, c_ref);
            end
        end

        // ===================== named vectors for the report =======================
        $display("---- sample vectors: c[3:0] = {c4,c3,c2,c1} ----");
        // handout worst case: A=1111, B=0000 -> all p=1, g[4:1]=0
        g = 5'b00000; p = 5'b11110; #1;
        $display("A=1111 B=0000 cin=0 : c=%b  (expect 0000)", c);
        g = 5'b00001; p = 5'b11110; #1;
        $display("A=1111 B=0000 cin=1 : c=%b  (expect 1111, carry runs through all levels)", c);
        // generate at bit 0, propagate above: A=0001 B=0001 -> g1=1 ; A=1111 B=0001
        g = 5'b00010; p = 5'b11100; #1;
        $display("A=1111 B=0001 cin=0 : c=%b  (expect 1111)", c);
        g = 5'b11110; p = 5'b00000; #1;
        $display("A=1111 B=1111 cin=0 : c=%b  (expect 1111, all generate)", c);
        g = 5'b00000; p = 5'b00000; #1;
        $display("A=0000 B=0000 cin=0 : c=%b  (expect 0000)", c);

        $display("--------------------------------------------------");
        $display("Part A (arithmetic reference, valid P/G) : %0d vectors, %0d errors", nA, errA);
        $display("Part B (ripple reference, all raw g/p)   : %0d vectors, %0d errors", nB, errB);
        if (errA == 0 && errB == 0)
            $display("PASS: prefix_ks4, %0d/%0d vectors correct", nA + nB, nA + nB);
        else
            $display("FAIL: prefix_ks4, %0d errors in %0d vectors", errA + errB, nA + nB);
        $finish;
    end

endmodule

`default_nettype wire
