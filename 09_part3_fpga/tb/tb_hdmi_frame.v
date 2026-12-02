// tb_hdmi_frame.v -- renders one complete 640x480 HDMI frame of the logic-scope
// screen to a PPM image, straight from the pixel stream that feeds the TMDS
// encoders (iverilog + sim_prims_stub.v).  Lets us check the screen before the
// board is connected.  Bhargav Sai N, 2025102032.
// +define+SIMD selects fpga_simd8_top; CTRL = control word loaded with BTN3.
`timescale 1ns/1ps
module tb_hdmi_frame;
    reg clk = 0; always #5 clk = ~clk;
    reg [15:0] sw = 0; reg [3:0] btn = 0;
    wire [15:0] led; wire [2:0] r0, r1, tp, tn; wire [3:0] a0, a1; wire [7:0] s0, s1, ja;
    wire v0, v1, v2, v3, cp, cn;
`ifdef SIMD
    fpga_simd8_top #(.DB_CNT(4), .DIV1(3), .DIV2(5), .DIV3(7), .REFRESH_W(2), .HOLD(100000000), .SNAP_W(10)) u (
`else
    fpga_cla4_top  #(.DB_CNT(4), .DIV1(3), .DIV2(5), .DIV3(7), .REFRESH_W(2), .HOLD(100000000), .SNAP_W(10)) u (
`endif
        .clk(clk), .sw(sw), .btn(btn), .led(led), .RGB0(r0), .RGB1(r1), .D0_AN(a0), .D0_SEG(s0),
        .D1_AN(a1), .D1_SEG(s1), .ja(ja), .servo0(v0), .servo1(v1), .servo2(v2), .servo3(v3),
        .hdmi_tx_p(tp), .hdmi_tx_n(tn), .hdmi_clk_p(cp), .hdmi_clk_n(cn));
    integer f, npx, k;
    reg [8*64-1:0] fname;
    initial begin
        if (!$value$plusargs("OUT=%s", fname)) fname = "frame.ppm";
        if (!$value$plusargs("CTRL=%d", k)) k = 5;
        repeat (20) @(posedge clk);
        sw = k; btn[3] = 1; repeat (12) @(posedge clk); btn[3] = 0; repeat (12) @(posedge clk);
        sw = 0;
        wait (u.u_scope.st == 2'd2);
        $display("capture frozen at %0t", $time);
        // optional: pick which captured column the dashboard shows (normally steps once per second)
        if ($value$plusargs("SHOW=%d", k)) force u.u_scope.q_idx = k;
        // two frames so that the snapshot + per-frame decimal digits are settled
        repeat (2) begin
            wait (u.u_dvi.vy == 10'd0 && u.u_dvi.hx == 10'd0);
            wait (u.u_dvi.vy == 10'd1);
        end
        wait (u.u_dvi.vy == 10'd0 && u.u_dvi.hx == 10'd0);
        f = $fopen(fname, "w");
        $fwrite(f, "P3\n640 480\n255\n");
        npx = 0;
        while (npx < 640*480) begin
            @(posedge u.clk_pix); #1;
            if (u.u_dvi.de) begin
                $fwrite(f, "%0d %0d %0d\n", u.pix_rgb[23:16], u.pix_rgb[15:8], u.pix_rgb[7:0]);
                npx = npx + 1;
            end
        end
        $fclose(f);
        $display("wrote %0s, %0d pixels", fname, npx);
        $finish;
    end
endmodule
