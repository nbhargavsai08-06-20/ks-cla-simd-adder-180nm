// ============================================================================
// tb_baseline_adder8_core.v  --  exhaustive self-checking testbench,
//                                baseline_adder8_core
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay). Says nothing about transistor
// delay, power, area, layout or post-layout performance.
//
// * All 256 A x 256 B x 2 Cin = 131,072 vectors.
// * Independent references (plain integer addition, extended width):
//     ref8   = {1'b0,A} + {1'b0,B} + Cin             -> Sum, Cout
//     ref_lo = {1'b0,A[3:0]} + {1'b0,B[3:0]} + Cin   -> cout0
// * Sum, Cout and cout0 each compared with !== (X/Z count as failures).
// * Named corner cases (docs/notes_08b section 5) are printed when the
//   exhaustive loop hits them; they are not checked twice.
// * VCD: display-only waveform preview of the named vectors (t = 0..80 ns),
//   then $dumpoff before the checked run. vvp is run inside sim/.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_baseline_adder8_core;

    reg  [7:0] A, B;
    reg        Cin;
    wire [7:0] Sum;
    wire       Cout, cout0;

    baseline_adder8_core dut (
        .A     (A),
        .B     (B),
        .Cin   (Cin),
        .Sum   (Sum),
        .Cout  (Cout),
        .cout0 (cout0)
    );

    reg  [8:0] ref8;
    reg  [4:0] ref_lo;

    integer a, b, ci, k;
    integer n, errors, err_sum, err_cout, err_cout0;

    function integer named_id;
        input [7:0] fa, fb;
        input       fc;
        begin
            named_id = 0;
            if      (fa==8'h0F && fb==8'h01 && fc==0) named_id = 1;
            else if (fa==8'h7F && fb==8'h01 && fc==0) named_id = 2;
            else if (fa==8'hFF && fb==8'h01 && fc==0) named_id = 3;
            else if (fa==8'hFF && fb==8'hFF && fc==1) named_id = 4;
            else if (fa==8'h55 && fb==8'hAA && fc==0) named_id = 5;
            else if (fa==8'h00 && fb==8'h00 && fc==0) named_id = 6;
            else if (fa==8'hFF && fb==8'h11 && fc==0) named_id = 7;
            else if (fa==8'hFF && fb==8'h00 && fc==1) named_id = 8;
        end
    endfunction

    reg [16:0] pv [1:8];        // {cin, A, B}
    initial begin
        pv[1] = {1'b0,8'h0F,8'h01};  pv[2] = {1'b0,8'h7F,8'h01};
        pv[3] = {1'b0,8'hFF,8'h01};  pv[4] = {1'b1,8'hFF,8'hFF};
        pv[5] = {1'b0,8'h55,8'hAA};  pv[6] = {1'b0,8'h00,8'h00};
        pv[7] = {1'b0,8'hFF,8'h11};  pv[8] = {1'b1,8'hFF,8'h00};
    end

    task check_vec;
        input [7:0] ta, tb_;
        input       tc;
        integer     id;
        reg         bad;
        begin
            A = ta; B = tb_; Cin = tc;
            #1;
            ref8   = {1'b0, A} + {1'b0, B} + Cin;
            ref_lo = {1'b0, A[3:0]} + {1'b0, B[3:0]} + Cin;

            n   = n + 1;
            bad = 1'b0;
            if (Sum   !== ref8[7:0]) begin err_sum   = err_sum   + 1; bad = 1'b1; end
            if (Cout  !== ref8[8])   begin err_cout  = err_cout  + 1; bad = 1'b1; end
            if (cout0 !== ref_lo[4]) begin err_cout0 = err_cout0 + 1; bad = 1'b1; end
            if (bad) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("FAIL A=%h B=%h Cin=%b : Sum=%h Cout=%b cout0=%b (exp %h %b %b)",
                             A, B, Cin, Sum, Cout, cout0, ref8[7:0], ref8[8], ref_lo[4]);
            end

            id = named_id(A, B, Cin);
            if (id != 0)
                $display("  [%0d] A=%h B=%h Cin=%b : Sum=%h Cout=%b cout0=%b | exp %h %b %b  %0s",
                         id, A, B, Cin, Sum, Cout, cout0,
                         ref8[7:0], ref8[8], ref_lo[4], bad ? "MISMATCH" : "ok");
            #1;
        end
    endtask

    initial begin
        n = 0; errors = 0; err_sum = 0; err_cout = 0; err_cout0 = 0;

        $dumpfile("tb_baseline_adder8_core.vcd");
        $dumpvars(0, tb_baseline_adder8_core);
        for (k = 1; k <= 8; k = k + 1) begin
            {Cin, A, B} = pv[k];
            #10;
        end
        $dumpoff;

        $display("Named corner cases (hit and checked inside the exhaustive loop):");
        for (ci = 0; ci < 2; ci = ci + 1)
            for (a = 0; a < 256; a = a + 1)
                for (b = 0; b < 256; b = b + 1)
                    check_vec(a[7:0], b[7:0], ci[0]);

        $display("---------------------------------------------------------------");
        $display("vectors checked : %0d", n);
        $display("failing vectors : %0d", errors);
        $display("per-signal errs : Sum %0d, Cout %0d, cout0 %0d", err_sum, err_cout, err_cout0);
        if (errors == 0 && n == 131072)
            $display("PASS: baseline_adder8_core, %0d/%0d vectors correct", n, n);
        else
            $display("FAIL: baseline_adder8_core, %0d errors in %0d vectors", errors, n);
        $finish;
    end

endmodule

`default_nettype wire
