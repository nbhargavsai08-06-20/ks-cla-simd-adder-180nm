// ============================================================================
// tb_cla4_reg.v  --  self-checking testbench for cla4_reg (registered 4-bit CLA)
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay DFFs and logic). Measures NO delay,
// setup/hold, clock-to-Q, power or area.
//
// Clock: 10 ns period, clk starts 0, rising edges at t = 5, 15, 25, ... ns
//        (edge number k = 1, 2, 3, ... is counted by edge_k).
// Inputs are always driven at a FALLING edge (t = 10, 20, ...), i.e. 5 ns away
// from any rising edge. Outputs are checked 1 ns after a rising edge.
//
// Latency rule being verified:
//   a vector driven before rising edge k is CAPTURED by the input register at edge k,
//   and its result is CAPTURED by the output register at edge k+1.
//
// Phase 0  warm-up      : after edge 1 the outputs must still be X (no reset; the
//                         core saw X inputs before edge 1).
// Phase 1  named vectors: each vector applied on its own, with two checks:
//                         after edge k   -> outputs still show the PREVIOUS result
//                                           (not early)
//                         after edge k+1 -> outputs show THIS vector's result
//                                           (exactly one edge of latency)
// Phase 2  exhaustive   : all 512 {A,B,Cin} streamed back-to-back, one new vector
//                         per cycle; after every edge k the output must equal the
//                         result of the vector captured at edge k-1.
// Phase 3  flush        : one extra edge so the last streamed vector's result is
//                         checked too.
// Reference: 5-bit integer arithmetic {Cout,Sum} = A + B + Cin. All checks use !==.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_cla4_reg;

    reg        clk;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    cla4_reg dut (.clk(clk), .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    // ---- clock and rising-edge counter -------------------------------------
    integer edge_k;
    initial begin clk = 1'b0; edge_k = 0; end
    always #5 clk = ~clk;
    always @(posedge clk) edge_k = edge_k + 1;   // testbench bookkeeping only

    // ---- bookkeeping -------------------------------------------------------
    integer    checks, errors;
    integer    n_warm, n_early, n_named, n_stream;
    reg  [4:0] exp_cur, exp_prev;      // expected {Cout,Sum}
    reg  [3:0] pA, pB;  reg pCin;      // previous streamed vector (for messages)
    reg        prev_valid;
    integer    i, k_cap;

    function [4:0] ref_add;            // independent arithmetic reference
        input [3:0] a, b;
        input       c;
        begin
            ref_add = a + b + c;       // 5-bit result keeps the carry-out
        end
    endfunction

    task check_out;
        input [4:0] exp;
        input [8*30-1:0] what;
        begin
            checks = checks + 1;
            if ({Cout, Sum} !== exp) begin
                errors = errors + 1;
                $display("FAIL t=%0t edge %0d (%0s): {Cout,Sum}=%b exp %b",
                         $time, edge_k, what, {Cout, Sum}, exp);
            end
        end
    endtask

    // wait from a falling edge to 1 ns after the next rising edge
    task to_after_rise;  begin #6; end  endtask
    // wait from 1 ns after a rising edge to the next falling edge
    task to_fall;        begin #4; end  endtask

    // ------------------------------------------------------------------------
    // Phase 1 task: apply ONE vector in isolation and prove 1-edge latency.
    // Called at a falling edge, with the outputs currently showing exp_prev.
    // ------------------------------------------------------------------------
    task apply_isolated;
        input [3:0] a, b;
        input       c;
        begin
            A = a; B = b; Cin = c;                 // drive at falling edge
            exp_cur = ref_add(a, b, c);
            to_after_rise;                         // edge k: input captured here
            k_cap = edge_k;
            check_out(exp_prev, "not early (edge k)");     n_early = n_early + 1;
            to_fall;  to_after_rise;               // edge k+1: result captured here
            check_out(exp_cur,  "result (edge k+1)");      n_named = n_named + 1;
            $display("A=%b B=%b Cin=%b  input captured at edge %0d, result %b_%b (Cout_Sum) at edge %0d  latency=%0d edge  %s",
                     a, b, c, k_cap, Cout, Sum, edge_k, edge_k - k_cap,
                     ({Cout, Sum} === exp_cur) ? "ok" : "MISMATCH");
            exp_prev = exp_cur;
            to_fall;
        end
    endtask

    // ------------------------------------------------------------------------
    // Phase 2 task: stream one vector per cycle. Called at a falling edge.
    // After the next rising edge (edge k) the output must hold the result of the
    // vector captured at edge k-1, i.e. the one driven in the previous call.
    // ------------------------------------------------------------------------
    task apply_stream;
        input [3:0] a, b;
        input       c;
        begin
            A = a; B = b; Cin = c;
            to_after_rise;                         // edge k
            if (prev_valid) begin
                check_out(exp_prev, "stream: result of edge k-1");
                n_stream = n_stream + 1;
            end
            exp_prev   = ref_add(a, b, c);
            prev_valid = 1'b1;
            to_fall;
        end
    endtask

    initial begin
        $dumpfile("tb_cla4_reg.vcd");
        $dumpvars(0, tb_cla4_reg);
        checks = 0; errors = 0;
        n_warm = 0; n_early = 0; n_named = 0; n_stream = 0;

        // ---------------- Phase 0: warm-up (no reset) -----------------------
        // t=0: drive the first vector immediately (edge 1 is at t=5)
        A = 4'b0000; B = 4'b0000; Cin = 1'b0;
        #6;                                        // t = 6, after edge 1
        check_out(5'bxxxxx, "warm-up: X after edge 1");  n_warm = n_warm + 1;
        exp_prev = ref_add(4'b0000, 4'b0000, 1'b0);
        #4;                                        // t = 10, falling edge
        // keep 0+0+0 for one more cycle so its result reaches the output at edge 2
        to_after_rise;                             // edge 2
        check_out(exp_prev, "warm-up: first valid result");  n_warm = n_warm + 1;
        to_fall;

        // ---------------- Phase 1: named vectors ----------------------------
        // consecutive results differ, so every "not early" check is meaningful
        $display("---- named vectors (each applied alone) ----");
        apply_isolated(4'b0101, 4'b0011, 1'b0);    //  5 + 3     =  8
        apply_isolated(4'b1111, 4'b0001, 1'b0);    // 15 + 1     = 16  (overflow, Cout=1)
        apply_isolated(4'b1111, 4'b0000, 1'b0);    // 15 + 0     = 15  (handout worst case, cin=0)
        apply_isolated(4'b1111, 4'b0000, 1'b1);    // 15 + 0 + 1 = 16  (handout worst case, cin 0->1)
        apply_isolated(4'b0000, 4'b0000, 1'b1);    //  0 + 0 + 1 =  1  (cin only)
        apply_isolated(4'b1111, 4'b1111, 1'b1);    // 15 + 15 + 1 = 31 (maximum)
        apply_isolated(4'b0000, 4'b0000, 1'b0);    //  0           (zero)

        // ---------------- Phase 2: exhaustive streaming ---------------------
        prev_valid = 1'b0;   // the first streamed vector has no predecessor in this phase
        for (i = 0; i < 512; i = i + 1)
            apply_stream(i[3:0], i[7:4], i[8]);

        // ---------------- Phase 3: flush the last vector --------------------
        A = 4'b0000; B = 4'b0000; Cin = 1'b0;      // dummy input
        to_after_rise;
        check_out(exp_prev, "flush: last streamed vector");  n_stream = n_stream + 1;

        $display("--------------------------------------------");
        $display("checks: %0d warm-up, %0d not-early, %0d named results, %0d streamed results (512 vectors incl. flush)",
                 n_warm, n_early, n_named, n_stream);
        if (errors == 0)
            $display("PASS: cla4_reg, %0d/%0d checks correct, latency = 1 rising edge after input capture", checks, checks);
        else
            $display("FAIL: cla4_reg, %0d errors in %0d checks", errors, checks);
        $finish;
    end

endmodule

`default_nettype wire
