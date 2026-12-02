// ============================================================================
// tb_simd_adder8_core.v  --  exhaustive self-checking testbench, simd_adder8_core
// Author : Bhargav Sai N, 2025102032
//
// FUNCTIONAL verification only (zero-delay). Says nothing about transistor
// delay, power, area, layout or post-layout performance.
//
// * All 256 A x 256 B x 2 Cin x 2 simd_mode = 262,144 vectors.
// * Independent references: plain integer addition in extended width
//   (9-bit for the 8-bit sum, 5-bit per 4-bit lane). No P/G, prefix, XOR or
//   gating equations are used in the reference.
//     mode 0 : ref8  = {1'b0,A} + {1'b0,B} + Cin            -> Sum, Cout
//              ref_lo = {1'b0,A[3:0]} + {1'b0,B[3:0]} + Cin  -> cout0
//     mode 1 : ref_lo = {1'b0,A[3:0]} + {1'b0,B[3:0]} + Cin  -> Sum[3:0], cout0
//              ref_hi = {1'b0,A[7:4]} + {1'b0,B[7:4]}        -> Sum[7:4], Cout
// * Sum, Cout and cout0 each compared with !== (X/Z count as failures).
// * Named corner cases (docs/notes_08a section 6) are NOT re-checked: the
//   exhaustive loop already checks them; it just prints them when it hits them.
// * VCD: a short waveform preview of the named corner vectors is dumped
//   (full hierarchy, t = 0..100 ns) BEFORE the checked run; dumping is then
//   switched off so the file stays small. The preview is display-only and
//   is not counted. vvp is run inside sim/, so the VCD lands in sim/.
// ============================================================================
`timescale 1ns/1ps
`default_nettype none

module tb_simd_adder8_core;

    reg  [7:0] A, B;
    reg        Cin, simd_mode;
    wire [7:0] Sum;
    wire       Cout, cout0;

    simd_adder8_core dut (
        .A         (A),
        .B         (B),
        .Cin       (Cin),
        .simd_mode (simd_mode),
        .Sum       (Sum),
        .Cout      (Cout),
        .cout0     (cout0)
    );

    // ---- independent references (extended width) ---------------------------
    reg  [8:0] ref8;            // {carry, 8-bit sum}
    reg  [4:0] ref_lo, ref_hi;  // {carry, 4-bit sum} per lane
    reg  [7:0] exp_sum;
    reg        exp_cout, exp_cout0;

    integer a, b, ci, m, k;
    integer n, errors, err_m0, err_m1, err_sum, err_cout, err_cout0;

    // named corner cases: returns 0 if (a,b,cin,mode) is not one of them
    function integer named_id;
        input [7:0] fa, fb;
        input       fc, fm;
        begin
            named_id = 0;
            if      (fm==0 && fa==8'h0F && fb==8'h01 && fc==0) named_id = 1;
            else if (fm==0 && fa==8'h7F && fb==8'h01 && fc==0) named_id = 2;
            else if (fm==0 && fa==8'hFF && fb==8'h01 && fc==0) named_id = 3;
            else if (fm==0 && fa==8'hFF && fb==8'hFF && fc==1) named_id = 4;
            else if (fm==0 && fa==8'h55 && fb==8'hAA && fc==0) named_id = 5;
            else if (fm==0 && fa==8'h00 && fb==8'h00 && fc==0) named_id = 6;
            else if (fm==1 && fa==8'h0F && fb==8'h01 && fc==0) named_id = 7;
            else if (fm==1 && fa==8'hFF && fb==8'h11 && fc==0) named_id = 8;
            else if (fm==0 && fa==8'hFF && fb==8'h00 && fc==1) named_id = 9;
            else if (fm==1 && fa==8'hFF && fb==8'h00 && fc==1) named_id = 10;
        end
    endfunction

    // preview vector table (same 10 cases, for the waveform only)
    reg [17:0] pv [1:10];       // {mode, cin, A, B}
    initial begin
        pv[1]  = {1'b0,1'b0,8'h0F,8'h01};  pv[2]  = {1'b0,1'b0,8'h7F,8'h01};
        pv[3]  = {1'b0,1'b0,8'hFF,8'h01};  pv[4]  = {1'b0,1'b1,8'hFF,8'hFF};
        pv[5]  = {1'b0,1'b0,8'h55,8'hAA};  pv[6]  = {1'b0,1'b0,8'h00,8'h00};
        pv[7]  = {1'b1,1'b0,8'h0F,8'h01};  pv[8]  = {1'b1,1'b0,8'hFF,8'h11};
        pv[9]  = {1'b0,1'b1,8'hFF,8'h00};  pv[10] = {1'b1,1'b1,8'hFF,8'h00};
    end

    task check_vec;
        input [7:0] ta, tb_;
        input       tc, tm;
        integer     id;
        reg         bad;
        begin
            A = ta; B = tb_; Cin = tc; simd_mode = tm;
            #1;
            ref8   = {1'b0, A} + {1'b0, B} + Cin;
            ref_lo = {1'b0, A[3:0]} + {1'b0, B[3:0]} + Cin;
            ref_hi = {1'b0, A[7:4]} + {1'b0, B[7:4]};
            if (simd_mode == 1'b0) begin
                exp_sum   = ref8[7:0];
                exp_cout  = ref8[8];
            end else begin
                exp_sum   = {ref_hi[3:0], ref_lo[3:0]};
                exp_cout  = ref_hi[4];
            end
            exp_cout0 = ref_lo[4];

            n   = n + 1;
            bad = 1'b0;
            if (Sum   !== exp_sum)   begin err_sum   = err_sum   + 1; bad = 1'b1; end
            if (Cout  !== exp_cout)  begin err_cout  = err_cout  + 1; bad = 1'b1; end
            if (cout0 !== exp_cout0) begin err_cout0 = err_cout0 + 1; bad = 1'b1; end
            if (bad) begin
                errors = errors + 1;
                if (simd_mode) err_m1 = err_m1 + 1; else err_m0 = err_m0 + 1;
                if (errors <= 10)
                    $display("FAIL mode=%b A=%h B=%h Cin=%b : Sum=%h Cout=%b cout0=%b (exp %h %b %b)",
                             simd_mode, A, B, Cin, Sum, Cout, cout0,
                             exp_sum, exp_cout, exp_cout0);
            end

            id = named_id(A, B, Cin, simd_mode);
            if (id != 0)
                $display("  [%2d] mode=%b A=%h B=%h Cin=%b : Sum=%h Cout=%b cout0=%b | exp %h %b %b  %0s",
                         id, simd_mode, A, B, Cin, Sum, Cout, cout0,
                         exp_sum, exp_cout, exp_cout0, bad ? "MISMATCH" : "ok");
            #1;
        end
    endtask

    initial begin
        n = 0; errors = 0; err_m0 = 0; err_m1 = 0;
        err_sum = 0; err_cout = 0; err_cout0 = 0;

        // ---- waveform preview (display-only, not counted) -------------------
        $dumpfile("tb_simd_adder8_core.vcd");
        $dumpvars(0, tb_simd_adder8_core);
        for (k = 1; k <= 10; k = k + 1) begin
            {simd_mode, Cin, A, B} = pv[k];
            #10;
        end
        $dumpoff;

        // ---- exhaustive checked run: 2 x 2 x 256 x 256 = 262,144 ------------
        $display("Named corner cases (hit and checked inside the exhaustive loop):");
        for (m = 0; m < 2; m = m + 1)
            for (ci = 0; ci < 2; ci = ci + 1)
                for (a = 0; a < 256; a = a + 1)
                    for (b = 0; b < 256; b = b + 1)
                        check_vec(a[7:0], b[7:0], ci[0], m[0]);

        $display("---------------------------------------------------------------");
        $display("vectors checked : %0d (mode0 %0d, mode1 %0d)", n, n/2, n/2);
        $display("failing vectors : %0d (mode0 %0d, mode1 %0d)", errors, err_m0, err_m1);
        $display("per-signal errs : Sum %0d, Cout %0d, cout0 %0d", err_sum, err_cout, err_cout0);
        if (errors == 0 && n == 262144)
            $display("PASS: simd_adder8_core, %0d/%0d vectors correct", n, n);
        else
            $display("FAIL: simd_adder8_core, %0d errors in %0d vectors", errors, n);
        $finish;
    end

endmodule

`default_nettype wire
