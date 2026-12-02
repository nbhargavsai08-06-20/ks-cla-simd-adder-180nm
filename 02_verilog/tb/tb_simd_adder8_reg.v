// ============================================================================
// tb_simd_adder8_reg.v  --  self-checking testbench for simd_adder8_reg
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay DFFs and logic). Measures NO delay,
// setup/hold, clock-to-Q, power or area.
//
// Clock: 10 ns period, clk starts 0, rising edges at t = 5, 15, 25, ... ns
//        (edge number k = 1, 2, 3, ... counted by edge_k).
// Inputs are always driven at a FALLING edge (t = 10, 20, ...), 5 ns away from
// any rising edge. Outputs are checked 1 ns after a rising edge.
//
// Pipeline model: a vector driven before rising edge k is CAPTURED by the input
// register at edge k; its result must appear at the outputs after edge k+1
// (and not after edge k). The testbench keeps a one-entry expected-result
// pipeline (exp_prev + prev_valid flag) to know what each edge must show.
//
// Phase 0  warm-up      : after edge 1 all 10 output bits must be X (no reset);
//                         after edge 2 the first valid result must appear.
// Phase 1  latency      : 8 named vectors, each applied alone (held 2 cycles):
//                         after edge k   -> still the PREVIOUS result (not early)
//                         after edge k+1 -> THIS vector's result (no extra cycle)
// Phase 2  mode toggle  : 8 vectors streamed back-to-back, simd_mode changing
//                         every cycle with the same operands (simd_mode must be
//                         registered with A, B, Cin).
// Phase 3  exhaustive   : all 2 x 2 x 256 x 256 = 262,144 {mode,Cin,A,B},
//                         one new vector per cycle; after edge k the output
//                         must equal the result of the vector captured at k-1.
// Phase 4  flush        : one extra edge to check the last streamed result.
//
// Reference: plain extended-width integer addition (no P/G/prefix/gate logic):
//   mode 0: ref8 = {1'b0,A}+{1'b0,B}+Cin   -> Sum=ref8[7:0], Cout=ref8[8]
//   mode 1: ref_lo={1'b0,A[3:0]}+{1'b0,B[3:0]}+Cin, ref_hi={1'b0,A[7:4]}+{1'b0,B[7:4]}
//           -> Sum={ref_hi[3:0],ref_lo[3:0]}, Cout=ref_hi[4]
//   both  : cout0 = ref_lo[4]
// Every comparison uses !== on Sum, Cout and cout0 separately.
// VCD: phases 0-2 (t = 0 .. 260 ns) dumped with full hierarchy, then $dumpoff
// so the 262,144-cycle run does not produce a huge file.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_simd_adder8_reg;

    reg        clk;
    reg  [7:0] A, B;
    reg        Cin, simd_mode;
    wire [7:0] Sum;
    wire       Cout, cout0;

    simd_adder8_reg dut (
        .clk       (clk),
        .A         (A),
        .B         (B),
        .Cin       (Cin),
        .simd_mode (simd_mode),
        .Sum       (Sum),
        .Cout      (Cout),
        .cout0     (cout0)
    );

    // ---- clock and rising-edge counter -------------------------------------
    integer edge_k;
    initial begin clk = 1'b0; edge_k = 0; end
    always #5 clk = ~clk;
    always @(posedge clk) edge_k = edge_k + 1;   // testbench bookkeeping only

    // ---- bookkeeping -------------------------------------------------------
    integer    checks, errors, err_sum, err_cout, err_cout0;
    integer    n_driven, n_warm, n_early, n_lat, n_toggle, n_stream;
    reg  [9:0] exp_cur, exp_prev;          // expected {Cout, cout0, Sum}
    reg        prev_valid;                 // pipeline valid flag
    reg        p_tog;                      // previous vector came from phase 2
    reg  [7:0] pA, pB;  reg pC, pM;        // inputs belonging to exp_prev
    integer    a, b, ci, m, k_cap, id;

    // independent arithmetic reference, returns {Cout, cout0, Sum}
    function [9:0] ref_out;
        input [7:0] fa, fb;
        input       fc, fm;
        reg   [8:0] r8;
        reg   [4:0] rlo, rhi;
        begin
            r8  = {1'b0, fa} + {1'b0, fb} + fc;
            rlo = {1'b0, fa[3:0]} + {1'b0, fb[3:0]} + fc;
            rhi = {1'b0, fa[7:4]} + {1'b0, fb[7:4]};
            if (fm == 1'b0) ref_out = {r8[8],  rlo[4], r8[7:0]};
            else            ref_out = {rhi[4], rlo[4], rhi[3:0], rlo[3:0]};
        end
    endfunction

    // named corner cases (identified in the exhaustive log, not re-counted)
    function integer named_id;
        input [7:0] fa, fb;
        input       fc, fm;
        begin
            named_id = 0;
            if      (fm==0 && fa==8'h0F && fb==8'h01 && fc==0) named_id = 1;
            else if (fm==1 && fa==8'h0F && fb==8'h01 && fc==0) named_id = 2;
            else if (fm==0 && fa==8'hFF && fb==8'h01 && fc==0) named_id = 3;
            else if (fm==0 && fa==8'hFF && fb==8'hFF && fc==1) named_id = 4;
            else if (fm==0 && fa==8'hFF && fb==8'h00 && fc==1) named_id = 5;
            else if (fm==1 && fa==8'hFF && fb==8'h00 && fc==1) named_id = 6;
            else if (fm==0 && fa==8'h55 && fb==8'hAA && fc==0) named_id = 7;
            else if (fm==1 && fa==8'hFF && fb==8'h11 && fc==0) named_id = 8;
        end
    endfunction

    task check_out;
        input [9:0]      exp;
        input [8*32-1:0] what;
        reg              bad;
        begin
            checks = checks + 1;
            bad = 1'b0;
            if (Sum   !== exp[7:0]) begin err_sum   = err_sum   + 1; bad = 1'b1; end
            if (cout0 !== exp[8])   begin err_cout0 = err_cout0 + 1; bad = 1'b1; end
            if (Cout  !== exp[9])   begin err_cout  = err_cout  + 1; bad = 1'b1; end
            if (bad) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("FAIL t=%0t edge %0d (%0s): Cout=%b cout0=%b Sum=%h, exp %b %b %h",
                             $time, edge_k, what, Cout, cout0, Sum, exp[9], exp[8], exp[7:0]);
            end
        end
    endtask

    task drive;                       // called at a falling edge
        input [7:0] ta, tb_;
        input       tc, tm;
        begin
            A = ta; B = tb_; Cin = tc; simd_mode = tm;
            n_driven = n_driven + 1;
        end
    endtask

    task to_after_rise; begin #6; end endtask   // falling edge -> 1 ns after rise
    task to_fall;       begin #4; end endtask   // 1 ns after rise -> falling edge

    // ---- Phase 1: one vector in isolation (held for 2 cycles) ---------------
    task apply_isolated;
        input [7:0] ta, tb_;
        input       tc, tm;
        begin
            drive(ta, tb_, tc, tm);
            exp_cur = ref_out(ta, tb_, tc, tm);
            if (exp_cur === exp_prev)
                $display("NOTE: same result as previous vector, not-early check not meaningful");
            to_after_rise;                                  // edge k: captured
            k_cap = edge_k;
            check_out(exp_prev, "latency: not early (edge k)");  n_early = n_early + 1;
            to_fall; to_after_rise;                         // edge k+1
            check_out(exp_cur,  "latency: result (edge k+1)");   n_lat = n_lat + 1;
            $display("  mode=%b A=%h B=%h Cin=%b | captured edge %0d, result Cout=%b cout0=%b Sum=%h at edge %0d, latency=%0d  %0s",
                     tm, ta, tb_, tc, k_cap, Cout, cout0, Sum, edge_k, edge_k - k_cap,
                     ({Cout, cout0, Sum} === exp_cur) ? "ok" : "MISMATCH");
            exp_prev = exp_cur;
            to_fall;
        end
    endtask

    // ---- Phases 2/3: stream one vector per cycle ----------------------------
    // The check at edge k belongs to the vector driven in the PREVIOUS call, so
    // it is counted in the phase that vector belonged to (p_tog).
    task apply_stream;
        input [7:0] ta, tb_;
        input       tc, tm;
        input       is_toggle;
        reg         ok;
        begin
            drive(ta, tb_, tc, tm);
            to_after_rise;                                  // edge k
            if (prev_valid) begin
                check_out(exp_prev, p_tog ? "toggle: result of edge k-1"
                                          : "stream: result of edge k-1");
                ok = ({Cout, cout0, Sum} === exp_prev);
                if (p_tog) begin
                    n_toggle = n_toggle + 1;
                    $display("  edge %0d: shows mode=%b A=%h B=%h Cin=%b -> Cout=%b cout0=%b Sum=%h (exp %b %b %h)  %0s",
                             edge_k, pM, pA, pB, pC, Cout, cout0, Sum,
                             exp_prev[9], exp_prev[8], exp_prev[7:0], ok ? "ok" : "MISMATCH");
                end else begin
                    n_stream = n_stream + 1;
                    id = named_id(pA, pB, pC, pM);
                    if (id != 0)
                        $display("  [%0d] edge %0d: mode=%b A=%h B=%h Cin=%b -> Cout=%b cout0=%b Sum=%h (exp %b %b %h)  %0s%0s",
                                 id, edge_k, pM, pA, pB, pC, Cout, cout0, Sum,
                                 exp_prev[9], exp_prev[8], exp_prev[7:0], ok ? "ok" : "MISMATCH",
                                 (pM == 1'b0 && tm == 1'b1 && !is_toggle)
                                   ? "  [9] mode 0->1 boundary: vector captured at this edge is mode 1" : "");
                end
            end
            exp_prev   = ref_out(ta, tb_, tc, tm);
            {pA, pB, pC, pM} = {ta, tb_, tc, tm};
            p_tog      = is_toggle;
            prev_valid = 1'b1;
            to_fall;
        end
    endtask

    initial begin
        $dumpfile("tb_simd_adder8_reg.vcd");
        $dumpvars(0, tb_simd_adder8_reg);
        checks = 0; errors = 0; err_sum = 0; err_cout = 0; err_cout0 = 0;
        n_driven = 0; n_warm = 0; n_early = 0; n_lat = 0; n_toggle = 0; n_stream = 0;
        a = 0; b = 0; ci = 0; m = 0; p_tog = 1'b0; prev_valid = 1'b0;

        // ---------------- Phase 0: warm-up (no reset) -------------------------
        drive(8'h00, 8'h00, 1'b0, 1'b0);            // t = 0, edge 1 at t = 5
        #6;                                          // t = 6, after edge 1
        check_out(10'bxxxxxxxxxx, "warm-up: X after edge 1");  n_warm = n_warm + 1;
        $display("Phase 0 warm-up: after edge 1 Cout=%b cout0=%b Sum=%b (must be all x: output bank captured the core's X)",
                 Cout, cout0, Sum);
        exp_prev = ref_out(8'h00, 8'h00, 1'b0, 1'b0);
        #4;                                          // t = 10, falling edge
        to_after_rise;                               // edge 2
        check_out(exp_prev, "warm-up: first valid result");     n_warm = n_warm + 1;
        $display("Phase 0 warm-up: after edge 2 Cout=%b cout0=%b Sum=%h (first valid result, vector captured at edge 1)",
                 Cout, cout0, Sum);
        to_fall;

        // ---------------- Phase 1: latency, isolated named vectors -------------
        $display("---- Phase 1: named vectors, each applied alone ----");
        apply_isolated(8'h0F, 8'h01, 1'b0, 1'b0);   // 0F+01, 8-bit       -> 010
        apply_isolated(8'h0F, 8'h01, 1'b0, 1'b1);   // 0F+01, dual        -> lanes 0,0 ; cout0=1
        apply_isolated(8'hFF, 8'h01, 1'b0, 1'b0);   // full 8-bit overflow -> 100
        apply_isolated(8'hFF, 8'h00, 1'b1, 1'b1);   // Cin=1, dual         -> F0, cout0=1
        apply_isolated(8'hFF, 8'h00, 1'b1, 1'b0);   // Cin=1, 8-bit        -> 100
        apply_isolated(8'h55, 8'hAA, 1'b0, 1'b0);   // no carry            -> 0FF
        apply_isolated(8'hFF, 8'h11, 1'b0, 1'b1);   // both lanes carry    -> 00, Cout=cout0=1
        apply_isolated(8'hFF, 8'h11, 1'b0, 1'b0);   // same operands 8-bit -> 110

        // ---------------- Phase 2: simd_mode toggling every cycle --------------
        $display("---- Phase 2: back-to-back vectors, simd_mode changes every cycle ----");
        prev_valid = 1'b0;
        apply_stream(8'h0F, 8'h01, 1'b0, 1'b0, 1'b1);
        apply_stream(8'h0F, 8'h01, 1'b0, 1'b1, 1'b1);
        apply_stream(8'h0F, 8'h01, 1'b0, 1'b0, 1'b1);
        apply_stream(8'h0F, 8'h01, 1'b0, 1'b1, 1'b1);
        apply_stream(8'hFF, 8'h11, 1'b0, 1'b0, 1'b1);
        apply_stream(8'hFF, 8'h11, 1'b0, 1'b1, 1'b1);
        apply_stream(8'hFF, 8'h00, 1'b1, 1'b1, 1'b1);
        apply_stream(8'hFF, 8'h00, 1'b1, 1'b0, 1'b1);
        // the 8th toggle vector is checked at the first edge of phase 3
        $dumpoff;

        // ---------------- Phase 3: exhaustive streaming -----------------------
        $display("---- Phase 3: exhaustive stream, 262,144 vectors, one per cycle ----");
        $display("  (first line = last toggle vector; named cases [1]-[8] and the mode 0->1 boundary [9] printed when checked)");
        for (m = 0; m < 2; m = m + 1)
            for (ci = 0; ci < 2; ci = ci + 1)
                for (a = 0; a < 256; a = a + 1)
                    for (b = 0; b < 256; b = b + 1)
                        apply_stream(a[7:0], b[7:0], ci[0], m[0], 1'b0);

        // ---------------- Phase 4: flush ---------------------------------------
        A = 8'h00; B = 8'h00; Cin = 1'b0; simd_mode = 1'b0;   // dummy, never checked
        to_after_rise;
        check_out(exp_prev, "flush: last streamed vector");  n_stream = n_stream + 1;
        $display("  flush edge %0d: last vector mode=%b A=%h B=%h Cin=%b -> Cout=%b cout0=%b Sum=%h (exp %b %b %h)",
                 edge_k, pM, pA, pB, pC, Cout, cout0, Sum, exp_prev[9], exp_prev[8], exp_prev[7:0]);

        $display("--------------------------------------------------------------------");
        $display("input vectors driven : %0d (warm-up 1, latency 8, toggle 8, exhaustive 262144; flush dummy not counted)", n_driven);
        $display("output checks        : %0d = warm-up %0d + not-early %0d + latency results %0d + toggle %0d + exhaustive %0d",
                 checks, n_warm, n_early, n_lat, n_toggle, n_stream);
        $display("failing checks       : %0d", errors);
        $display("per-signal errors    : Sum %0d, Cout %0d, cout0 %0d", err_sum, err_cout, err_cout0);
        if (errors == 0 && n_stream == 262144)
            $display("PASS: simd_adder8_reg, %0d/%0d exhaustive results correct, %0d/%0d checks in total, latency = 1 rising edge after input capture",
                     n_stream, n_stream, checks, checks);
        else
            $display("FAIL: simd_adder8_reg, %0d errors in %0d checks (exhaustive results checked: %0d)", errors, checks, n_stream);
        $finish;
    end

endmodule

`default_nettype wire
