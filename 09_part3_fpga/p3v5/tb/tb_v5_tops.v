// tb_v5_tops.v -- v5 Part III tops: functional check + one HDMI frame to PPM.
// Bhargav Sai N, 2025102032.  iverilog + ../tb/sim_prims_stub.v.
// +define+SIMD selects fpga_simd_hdmi_top (else fpga_cla4_hdmi_top).
// plusargs: MODE=n (BTN3 presses) SLOW=1 (press BTN2) TGL=1 (press BTN1)
//           SW=v (switches) CIN=1 (hold BTN0) FAULT=1 (force a wrong Sum bit)
//           NCLK=n (adder clocks to run before the check) OUT=file.ppm (frame)
`timescale 1ns/1ps
module tb_v5_tops;
    reg clk = 0; always #5 clk = ~clk;
    reg [15:0] sw = 0; reg [3:0] btn = 0;
    wire [15:0] led; wire [3:0] a0, a1; wire [7:0] s0, s1, ja; wire [2:0] tp, tn; wire cp, cn;
`ifdef SIMD
    fpga_simd_hdmi_top #(.DIV_FAST(50), .DIV_SLOW(`DSLOW), .DEB(4)) u (
`else
    fpga_cla4_hdmi_top #(.DIV_FAST(50), .DIV_SLOW(`DSLOW), .DEB(4)) u (
`endif
        .clk(clk), .sw(sw), .btn(btn), .led(led), .D0_AN(a0), .D0_SEG(s0), .D1_AN(a1), .D1_SEG(s1),
        .ja(ja), .hdmi_tx_p(tp), .hdmi_tx_n(tn), .hdmi_clk_p(cp), .hdmi_clk_n(cn));
    integer f, npx, k, i, nclk, edges;
    reg [8*80-1:0] fname;
    task press(input integer b); begin
        btn[b] = 1; repeat (20) @(posedge clk); btn[b] = 0; repeat (20) @(posedge clk);
    end endtask
    always @(posedge u.clk_adder) edges = edges + 1;
    initial begin
        edges = 0;
        repeat (20) @(posedge clk);
        if ($value$plusargs("SW=%d", k)) sw = k;
        if ($test$plusargs("CIN")) btn[0] = 1;
        if ($value$plusargs("MODE=%d", k)) for (i = 0; i < k; i = i + 1) press(3);
        if ($test$plusargs("SLOW")) press(2);
        if ($test$plusargs("TGL")) press(1);
        if (!$value$plusargs("NCLK=%d", nclk)) nclk = 600;
        if ($test$plusargs("FAULT")) begin
            @(posedge u.clk_adder); repeat (40) @(posedge u.clk_adder);
            force u.u_sys.sum[0] = ~u.u_sys.exp2[0]; @(posedge u.clk_adder); #1 release u.u_sys.sum[0];
        end
        k = edges; wait (edges >= k + nclk);
        @(negedge u.clk_adder);
        $display("RESULT mode=%0d slow=%0d err=%0d led=%016b vin_d2=%h sum=%h cout=%b",
                 u.u_sys.mode, u.u_sys.slow, u.u_sys.err, led, u.u_sys.v_d2, u.u_sys.sum, u.u_sys.cout);
        if ($value$plusargs("OUT=%s", fname)) begin
            wait (u.u_dvi.vy == 10'd0 && u.u_dvi.hx == 10'd0); wait (u.u_dvi.vy == 10'd1);
            wait (u.u_dvi.vy == 10'd0 && u.u_dvi.hx == 10'd0);
            f = $fopen(fname, "w"); $fwrite(f, "P3\n640 480\n255\n"); npx = 0;
            while (npx < 640*480) begin
                @(posedge u.clk_pix); #1;
                if (u.u_dvi.de) begin
                    $fwrite(f, "%0d %0d %0d\n", u.rgb[23:16], u.rgb[15:8], u.rgb[7:0]); npx = npx + 1;
                end
            end
            $fclose(f); $display("wrote %0s, %0d pixels", fname, npx);
        end
        $finish;
    end
endmodule
