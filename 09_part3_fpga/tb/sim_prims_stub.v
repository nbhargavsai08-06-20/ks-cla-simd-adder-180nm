// sim_prims_stub.v -- iverilog-ONLY behavioural stand-ins for the Xilinx
// primitives used by p3_dvi_tx.v (MMCME2_BASE, BUFG, OSERDESE2, OBUFDS).
// NOT used by Vivado (Vivado XSim / synthesis use the real UNISIM models).
// The MMCM stand-in makes 125 MHz / 25 MHz clocks; OSERDESE2 is a real
// 10:1 shift-out so the serial stream can be checked.  Bhargav Sai N, 2025102032.
`timescale 1ps/1ps
module MMCME2_BASE #(parameter real CLKIN1_PERIOD = 10.0, parameter integer DIVCLK_DIVIDE = 1,
    parameter real CLKFBOUT_MULT_F = 10.0, parameter real CLKOUT0_DIVIDE_F = 8.0,
    parameter integer CLKOUT1_DIVIDE = 40) (
    input CLKIN1, input CLKFBIN, output CLKFBOUT, output CLKFBOUTB,
    output reg CLKOUT0 = 0, output CLKOUT0B, output reg CLKOUT1 = 0, output CLKOUT1B,
    output CLKOUT2, output CLKOUT2B, output CLKOUT3, output CLKOUT3B,
    output CLKOUT4, output CLKOUT5, output CLKOUT6,
    output reg LOCKED = 0, input PWRDWN, input RST);
    always #4000  CLKOUT0 = ~CLKOUT0;      // 125 MHz
    always #20000 CLKOUT1 = ~CLKOUT1;      // 25 MHz
    initial #200000 LOCKED = 1;
    assign CLKFBOUT = CLKIN1;
endmodule
module BUFG (input I, output O); assign O = I; endmodule
module OBUFDS #(parameter IOSTANDARD = "DEFAULT") (input I, output O, output OB);
    assign O = I; assign OB = ~I;
endmodule
module OSERDESE2 #(parameter DATA_RATE_OQ = "DDR", parameter DATA_RATE_TQ = "SDR",
    parameter integer DATA_WIDTH = 10, parameter SERDES_MODE = "MASTER",
    parameter integer TRISTATE_WIDTH = 1, parameter TBYTE_CTL = "FALSE", parameter TBYTE_SRC = "FALSE") (
    output OQ, output OFB, output TQ, output TFB, output SHIFTOUT1, output SHIFTOUT2, output TBYTEOUT,
    input CLK, input CLKDIV, input D1, D2, D3, D4, D5, D6, D7, D8, input OCE, input RST,
    input SHIFTIN1, input SHIFTIN2, input T1, T2, T3, T4, input TBYTEIN, input TCE);
    assign OQ = 1'b0; assign SHIFTOUT1 = D3; assign SHIFTOUT2 = D4;
endmodule
