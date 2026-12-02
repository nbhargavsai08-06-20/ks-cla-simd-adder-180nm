// ============================================================================
// tb_dff_bank.v  --  self-checking testbench for dff_bank (WIDTH = 9 and 5)
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only. The DFF model has zero clock-to-Q delay and
// no setup/hold window, so this testbench CANNOT and does NOT measure setup
// time, hold time or clock-to-Q delay. Those come from NGSPICE.
//
// Clock: 10 ns period, rising edges at t = 5, 15, 25, ...
// Per cycle n (pattern P9[n] for the 9-bit bank, P5[n] for the 5-bit bank):
//   t = edge-5 (falling edge) : drive d = new pattern       (away from the rising edge)
//   t = edge-1                : CHECK q still = previous     (D changed, clk low -> no change)
//   t = edge+1                : CHECK q = new pattern        (captured on rising edge)
//   t = edge+2                : disturb d = ~pattern         (D changes while clk is high)
//   t = edge+3                : CHECK q still = pattern      (no capture without a rising edge)
// Before the first edge: CHECK q === X (no reset, approved Q3).
// Patterns: named (all-0, all-1, alternating 0101/1010, single 1 at LSB/MSB),
// then ALL 512 values of the 9-bit bank (5-bit bank gets the low 5 bits, i.e.
// every 5-bit value 16 times).
// All comparisons use !== / ===.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_dff_bank;

    reg        clk;
    reg  [8:0] d9;
    reg  [4:0] d5;
    wire [8:0] q9;
    wire [4:0] q5;

    // 9-bit bank: models the input register {Cin, B[3:0], A[3:0]}
    dff_bank #(.WIDTH(9)) u_in9  (.clk(clk), .d(d9), .q(q9));
    // 5-bit bank: models the output register {Cout, Sum[3:0]}
    dff_bank #(.WIDTH(5)) u_out5 (.clk(clk), .d(d5), .q(q5));

    reg  [8:0] prev9, pat9;
    reg  [4:0] prev5, pat5;
    integer    i, n_named;
    integer    checks, errors;
    integer    c_pre, c_capt, c_high;   // per-check-type counters

    // 10 ns clock, starts low, first rising edge at t = 5 ns
    initial clk = 1'b0;
    always #5 clk = ~clk;

    task check9;
        input [8:0] got, exp;
        input [8*24-1:0] what;
        begin
            checks = checks + 1;
            if (got !== exp) begin
                errors = errors + 1;
                $display("FAIL t=%0t  9-bit %0s : q=%b exp %b", $time, what, got, exp);
            end
        end
    endtask

    task check5;
        input [4:0] got, exp;
        input [8*24-1:0] what;
        begin
            checks = checks + 1;
            if (got !== exp) begin
                errors = errors + 1;
                $display("FAIL t=%0t  5-bit %0s : q=%b exp %b", $time, what, got, exp);
            end
        end
    endtask

    // one full clock cycle of stimulus + checks (called at a falling edge)
    task run_cycle;
        input [8:0] p9;
        input [4:0] p5;
        input       show;
        begin
            d9 = p9; d5 = p5;                      // t = edge-5: new data
            #4;                                    // t = edge-1
            check9(q9, prev9, "no change before edge");  check5(q5, prev5, "no change before edge");
            c_pre = c_pre + 2;
            #2;                                    // t = edge+1 (edge was at +5 from start)
            check9(q9, p9, "capture on posedge");   check5(q5, p5, "capture on posedge");
            c_capt = c_capt + 2;
            #1;  d9 = ~p9; d5 = ~p5;               // t = edge+2: disturb D while clk high
            #1;                                    // t = edge+3
            check9(q9, p9, "no change, clk high");  check5(q5, p5, "no change, clk high");
            c_high = c_high + 2;
            if (show)
                $display("t=%5.1f ns  d9 was %b -> q9=%b   d5 was %b -> q5=%b  %s",
                         $realtime, p9, q9, p5, q5,
                         ((q9 === p9) && (q5 === p5)) ? "ok" : "MISMATCH");
            prev9 = p9; prev5 = p5;
            #2;                                    // t = edge+5 = next falling edge
        end
    endtask

    initial begin
        $dumpfile("tb_dff_bank.vcd");
        $dumpvars(0, tb_dff_bank);
        checks = 0; errors = 0; c_pre = 0; c_capt = 0; c_high = 0;
        d9 = 9'b0; d5 = 5'b0;

        // ---- before any rising edge: no reset -> outputs must be unknown ----
        #1;
        check9(q9, 9'bx_xxxx_xxxx, "X before 1st edge");
        check5(q5, 5'bx_xxxx,      "X before 1st edge");
        prev9 = 9'bx_xxxx_xxxx;  prev5 = 5'bx_xxxx;   // expected "previous" value for cycle 1
        // Initial cycle (first rising edge at t = 5): data 0 is driven at t = 1,
        // q must still be X at t = 4, and must capture 0 at t = 6.
        d9 = 9'b0_0000_0000; d5 = 5'b0_0000;
        #3;                                          // t = 4
        check9(q9, prev9, "no change before edge");  check5(q5, prev5, "no change before edge");
        c_pre = c_pre + 2;
        #2;                                          // t = 6
        check9(q9, 9'b0, "capture on posedge"); check5(q5, 5'b0, "capture on posedge");
        c_capt = c_capt + 2;
        prev9 = 9'b0; prev5 = 5'b0;
        #4;                                          // t = 10, falling edge

        // ---- named patterns ----
        $display("---- named patterns (checked) ----");
        run_cycle(9'b1_1111_1111, 5'b1_1111, 1'b1);   // all ones
        run_cycle(9'b0_0000_0000, 5'b0_0000, 1'b1);   // all zeros
        run_cycle(9'b1_0101_0101, 5'b1_0101, 1'b1);   // alternating ...0101
        run_cycle(9'b0_1010_1010, 5'b0_1010, 1'b1);   // alternating ...1010
        run_cycle(9'b0_0000_0001, 5'b0_0001, 1'b1);   // single 1 at LSB
        run_cycle(9'b1_0000_0000, 5'b1_0000, 1'b1);   // single 1 at MSB
        run_cycle(9'b0_1111_1111, 5'b0_1111, 1'b1);   // A=B=1111, Cin=0 / Sum=1111, Cout=0
        n_named = 7;

        // ---- every 9-bit value (5-bit bank: low 5 bits) ----
        for (i = 0; i < 512; i = i + 1)
            run_cycle(i[8:0], i[4:0], 1'b0);

        $display("----------------------------------");
        $display("cycles: 1 initial + %0d named + 512 exhaustive", n_named);
        $display("checks: 2 X-before-first-edge, %0d no-change-before-edge, %0d capture, %0d no-change-while-high",
                 c_pre, c_capt, c_high);
        if (errors == 0)
            $display("PASS: dff_bank (WIDTH=9 and WIDTH=5), %0d/%0d checks correct", checks, checks);
        else
            $display("FAIL: dff_bank, %0d errors in %0d checks", errors, checks);
        $finish;
    end

endmodule

`default_nettype wire
