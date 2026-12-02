// ============================================================================
// tb_fpga_tops.v -- behavioural test of the Part III board wrappers
// (fpga_cla4_top, fpga_simd8_top) with the real Step 2 DUT RTL.
// Bhargav Sai N, 2025102032.
// Debounce / divider / refresh parameters are shrunk so the run is short;
// the logic is otherwise identical to the bitstream.
// Checks: directed + exhaustive self-check PASS at every rate, the fault
// injection is caught with the exact expected error count, manual mode LEDs,
// SIMD mode toggling, and the logic-analyser sync output.
// ============================================================================
`timescale 1ns/1ps
module tb_fpga_tops;
    reg clk = 0;
    always #5 clk = ~clk;                       // 100 MHz

    reg  [15:0] sw  = 16'd0;
    reg  [3:0]  btn = 4'd0;
    wire [15:0] led4, led8;
    wire [2:0]  rgb0_4, rgb1_4, rgb0_8, rgb1_8;
    wire [3:0]  an0_4, an1_4, an0_8, an1_8;
    wire [7:0]  sg0_4, sg1_4, sg0_8, sg1_8;
    wire [7:0]  ja4, ja8;
    wire        s0_4, s1_4, s2_4, s3_4, s0_8, s1_8, s2_8, s3_8;

    localparam DB = 4, D1 = 3, D2 = 5, D3 = 7, RW = 2;

    fpga_cla4_top  #(.DB_CNT(DB), .DIV1(D1), .DIV2(D2), .DIV3(D3), .REFRESH_W(RW)) u4 (
        .clk(clk), .sw(sw), .btn(btn), .led(led4), .RGB0(rgb0_4), .RGB1(rgb1_4),
        .D0_AN(an0_4), .D0_SEG(sg0_4), .D1_AN(an1_4), .D1_SEG(sg1_4), .ja(ja4),
        .servo0(s0_4), .servo1(s1_4), .servo2(s2_4), .servo3(s3_4));
    fpga_simd8_top #(.DB_CNT(DB), .DIV1(D1), .DIV2(D2), .DIV3(D3), .REFRESH_W(RW)) u8 (
        .clk(clk), .sw(sw), .btn(btn), .led(led8), .RGB0(rgb0_8), .RGB1(rgb1_8),
        .D0_AN(an0_8), .D0_SEG(sg0_8), .D1_AN(an1_8), .D1_SEG(sg1_8), .ja(ja8),
        .servo0(s0_8), .servo1(s1_8), .servo2(s2_8), .servo3(s3_8));

    integer fails = 0, checks = 0;
    task check(input cond, input [8*72-1:0] msg);
        begin
            checks = checks + 1;
            if (cond) $display("PASS  %0s", msg);
            else begin fails = fails + 1; $display("FAIL  %0s", msg); end
        end
    endtask

    task press(input integer b);                // hold > debounce time
        begin
            btn[b] = 1'b1; repeat (DB + 8) @(posedge clk);
            btn[b] = 1'b0; repeat (DB + 8) @(posedge clk);
        end
    endtask

    task load_ctrl(input [6:0] c);
        begin sw = {9'd0, c}; press(3); end
    endtask

    integer sync_edges;
    reg     ja0_d;
    always @(posedge clk) begin
        ja0_d <= ja4[0];
        if (ja4[0] & ~ja0_d) sync_edges = sync_edges + 1;
    end

    integer i;
    initial begin
        $dumpfile("tb_fpga_tops.vcd");
        $dumpvars(1, tb_fpga_tops);     // board-level pins only (keeps the VCD small)
        sync_edges = 0;
        repeat (20) @(posedge clk);

        // ---- 1. directed loop, at-speed ---------------------------------
        load_ctrl(7'b000_00_01);
        repeat (200) @(posedge clk);
        check(led4[15] && !led4[14], "CLA4 directed @100MHz: PASS led, no ERR");
        check(led8[15] && !led8[14], "SIMD8 directed @100MHz: PASS led, no ERR");

        $dumpoff;                          // long exhaustive runs are not dumped
        // ---- 2. exhaustive, at-speed ------------------------------------
        load_ctrl(7'b000_00_10);
        repeat (3 * 512 + 50) @(posedge clk);
        check(led4[15] && !led4[14] && u4.sweeps >= 3, "CLA4 exhaustive 512 @100MHz: >=3 sweeps, 0 errors");
        repeat (262144 + 100) @(posedge clk);
        check(led8[15] && !led8[14] && u8.sweeps >= 1, "SIMD8 exhaustive 2^18 @100MHz: >=1 sweep, 0 errors");

        // ---- 3. exhaustive, slow rates (stimulus held several clocks) ----
        load_ctrl(7'b000_01_10);
        repeat (512 * D1 + 100) @(posedge clk);
        check(led4[15] && !led4[14], "CLA4 exhaustive, rate 01: PASS, no ERR");
        load_ctrl(7'b000_11_01);
        repeat (16 * D3 + 100) @(posedge clk);
        check(led4[15] && !led4[14] && led8[15] && !led8[14], "both directed, rate 11: PASS, no ERR");

        // ---- 4. fault injection must be caught --------------------------
        load_ctrl(7'b100_00_10);
        repeat (512 + 2 + 10) @(posedge clk);
        check(led4[14] && !led4[15], "CLA4 fault inject: ERR set, PASS clear");
        // after exactly one sweep the error count must be 128 (A0&B0=1 in 1/4 of 512)
        // run the counter to the end of sweep 2 and compare with 2*128
        wait (u4.sweeps == 2); @(posedge clk);
        check(u4.err_cnt == 256, "CLA4 fault inject: 256 errors after 2 sweeps (=2*512/4)");
        wait (u8.sweeps == 1); @(posedge clk);
        check(u8.err_cnt == 16'hFFFF && led8[14], "SIMD8 fault inject: 65536 (=2^18/4) errors, counter saturates at FFFF");

        // ---- 5. manual mode ---------------------------------------------
        load_ctrl(7'b000_00_00);
        $dumpon;
        // CLA4: A=sw[3:0]=B, B=sw[7:4]=7, Cin=sw[8]=1 -> 0xB+0x7+1 = 0x13
        sw = 16'b0000_0001_0111_1011;
        repeat (10) @(posedge clk);
        check(u4.dut_sum == 4'h3 && u4.dut_cout == 1'b1, "CLA4 manual B+7+1 = 0x13 (DUT outputs)");
        check(!led4[14], "CLA4 manual: no ERR");
        // SIMD8: A=0x0F B=0x01, Cin=0, mode 0 -> 0x010
        sw = 16'h010F;
        repeat (10) @(posedge clk);
        check(u8.dut_sum == 8'h10 && u8.dut_cout == 0 && u8.dut_cout0 == 1, "SIMD8 manual m0 0F+01 = 010, cout0=1");
        press(2);                                // toggle to SIMD mode
        repeat (10) @(posedge clk);
        check(u8.gM == 1 && u8.dut_sum == 8'h00 && u8.dut_cout0 == 1 && u8.dut_cout == 0,
              "SIMD8 manual m1 0F+01 -> S=00 cout0=1 (carry blocked)");
        press(1);                                // Cin = 1
        repeat (10) @(posedge clk);
        check(u8.gC == 1 && u8.dut_sum == 8'h01, "SIMD8 manual m1 Cin=1 -> F+1+1 = 11 low lane, S=01");
        check(!led8[14], "SIMD8 manual: no ERR");

        // ---- 6. logic analyser sync ---------------------------------------
        load_ctrl(7'b000_01_01);
        sync_edges = 0;
        repeat (16 * D1 * 4 + 20) @(posedge clk);
        check(sync_edges >= 3 && sync_edges <= 5, "PmodA JA1 sync: one pulse per 16-vector loop");

        $display("RESULT: %0d checks, %0d failures", checks, fails);
        $finish;
    end
endmodule
