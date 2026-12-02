// ============================================================================
// tb_cla4_reg_postsynth.v  --  POST-SYNTHESIS testbench for cla4_reg
// Author : Bhargav Sai N, 2025102032 · Step 3
//
// Simulates the Vivado post-synthesis FUNCTIONAL netlist
// (03_vivado/cla4_reg/netlist/cla4_reg_postsynth_funcsim.v) in XSim, together
// with Xilinx glbl.v. Zero-delay functional check only: says nothing about FPGA
// path delays (those are in the timing reports) or 180 nm CMOS timing.
//
// Differences from the behavioural tb (02_verilog/tb/tb_cla4_reg.v, unchanged):
//  * FPGA flip-flops have an INIT value (0) and glbl.v holds them in Global
//    Set/Reset (GSR) for the first 100 ns. So this tb NEVER expects X outputs
//    and starts checking only after GSR is released.
//  * Inputs are held at 0 from t = 0; the first check (after edge 12, t = 116 ns)
//    expects the result of 0+0+0, which is valid both for the netlist (INIT 0)
//    and for the RTL (X flushed out by edge 2).
// Everything else is the same as the behavioural tb:
//  Clock 10 ns, rising edges at 5,15,25,... ns, inputs driven at falling edges,
//  outputs checked 1 ns after a rising edge, reference = 5-bit integer addition,
//  every comparison with !==.
//  Phase 1 latency  : 7 named vectors, each held 2 cycles: after edge k still the
//                     PREVIOUS result (not early), after edge k+1 THIS result.
//  Phase 2 stream   : all 512 {Cin,B,A} back-to-back, one per cycle, each result
//                     checked one edge after capture. Phase 3: flush 1 edge.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_cla4_reg_postsynth;

    reg        clk;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    cla4_reg dut (.clk(clk), .A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    integer edge_k;
    initial begin clk = 1'b0; edge_k = 0; end
    always #5 clk = ~clk;
    always @(posedge clk) edge_k = edge_k + 1;

    integer    checks, errors, err_sum, err_cout;
    integer    n_first, n_early, n_named, n_stream, n_driven;
    reg  [4:0] exp_cur, exp_prev;
    reg        prev_valid;
    integer    i, k_cap;

    function [4:0] ref_add;
        input [3:0] a, b;
        input       c;
        begin
            ref_add = {1'b0, a} + {1'b0, b} + c;
        end
    endfunction

    task check_out;
        input [4:0]      exp;
        input [8*30-1:0] what;
        reg              bad;
        begin
            checks = checks + 1;
            bad = 1'b0;
            if (Sum  !== exp[3:0]) begin err_sum  = err_sum  + 1; bad = 1'b1; end
            if (Cout !== exp[4])   begin err_cout = err_cout + 1; bad = 1'b1; end
            if (bad) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("FAIL t=%0t edge %0d (%0s): Cout=%b Sum=%b exp %b %b",
                             $time, edge_k, what, Cout, Sum, exp[4], exp[3:0]);
            end
        end
    endtask

    task drive;
        input [3:0] a, b;
        input       c;
        begin
            A = a; B = b; Cin = c; n_driven = n_driven + 1;
        end
    endtask

    task to_after_rise; begin #6; end endtask
    task to_fall;       begin #4; end endtask

    task apply_isolated;
        input [3:0] a, b;
        input       c;
        begin
            drive(a, b, c);
            exp_cur = ref_add(a, b, c);
            if (exp_cur === exp_prev)
                $display("NOTE: same result as previous vector, not-early check not meaningful");
            to_after_rise;
            k_cap = edge_k;
            check_out(exp_prev, "not early (edge k)");   n_early = n_early + 1;
            to_fall; to_after_rise;
            check_out(exp_cur,  "result (edge k+1)");    n_named = n_named + 1;
            $display("  A=%2d B=%2d Cin=%b | captured edge %0d, result Cout=%b Sum=%2d at edge %0d, latency=%0d  %0s",
                     a, b, c, k_cap, Cout, Sum, edge_k, edge_k - k_cap,
                     ({Cout, Sum} === exp_cur) ? "ok" : "MISMATCH");
            exp_prev = exp_cur;
            to_fall;
        end
    endtask

    task apply_stream;
        input [3:0] a, b;
        input       c;
        begin
            drive(a, b, c);
            to_after_rise;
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
        $dumpfile("tb_cla4_reg_postsynth.vcd");
        $dumpvars(1, tb_cla4_reg_postsynth);
        checks = 0; errors = 0; err_sum = 0; err_cout = 0;
        n_first = 0; n_early = 0; n_named = 0; n_stream = 0; n_driven = 0;

        // ---- Phase 0: hold 0+0+0 through GSR (100 ns) -------------------------
        drive(4'd0, 4'd0, 1'b0);
        #116;                                        // t = 116 ns, after edge 12
        exp_prev = ref_add(4'd0, 4'd0, 1'b0);
        check_out(exp_prev, "first check after GSR");  n_first = n_first + 1;
        $display("Phase 0: t=%0t edge %0d: Cout=%b Sum=%b (0+0+0 result, first check after GSR release at 100 ns)",
                 $time, edge_k, Cout, Sum);
        #4;                                          // t = 120 ns, falling edge

        // ---- Phase 1: latency, isolated named vectors -------------------------
        $display("---- Phase 1: named vectors, each applied alone ----");
        apply_isolated(4'd5,  4'd3,  1'b0);   //  5 + 3      =  8
        apply_isolated(4'd15, 4'd1,  1'b0);   // 15 + 1      = 16 (carry out)
        apply_isolated(4'd15, 4'd0,  1'b0);   // 15 + 0      = 15 (all propagate)
        apply_isolated(4'd15, 4'd0,  1'b1);   // 15 + 0 + 1  = 16 (Cin ripples 4 bits)
        apply_isolated(4'd0,  4'd0,  1'b1);   //  0 + 0 + 1  =  1
        apply_isolated(4'd15, 4'd15, 1'b1);   // 15 + 15 + 1 = 31 (maximum)
        apply_isolated(4'd0,  4'd0,  1'b0);   //  0

        // ---- Phase 2: exhaustive back-to-back stream ---------------------------
        $display("---- Phase 2: exhaustive stream, 512 vectors, one per cycle ----");
        prev_valid = 1'b0;
        for (i = 0; i < 512; i = i + 1)
            apply_stream(i[3:0], i[7:4], i[8]);

        // ---- Phase 3: flush ----------------------------------------------------
        A = 4'd0; B = 4'd0; Cin = 1'b0;
        to_after_rise;
        check_out(exp_prev, "flush: last streamed vector");  n_stream = n_stream + 1;

        $display("--------------------------------------------------------------");
        $display("input vectors driven : %0d (hold 1, latency 7, exhaustive 512; flush dummy not counted)", n_driven);
        $display("output checks        : %0d = first %0d + not-early %0d + latency results %0d + exhaustive %0d",
                 checks, n_first, n_early, n_named, n_stream);
        $display("failing checks       : %0d (Sum %0d, Cout %0d)", errors, err_sum, err_cout);
        if (errors == 0 && n_stream == 512)
            $display("PASS: cla4_reg post-synthesis netlist, %0d/%0d exhaustive results, %0d/%0d checks, latency = 1 rising edge",
                     n_stream, n_stream, checks, checks);
        else
            $display("FAIL: cla4_reg post-synthesis netlist, %0d errors in %0d checks", errors, checks);
        $finish;
    end

endmodule

`default_nettype wire
