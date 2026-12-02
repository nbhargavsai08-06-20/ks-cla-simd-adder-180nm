// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Fri Nov  6 22:14:40 2026
// Host        : Bhargav08 running 64-bit major release  (build 9200)
// Command     : write_verilog -mode funcsim -force {C:/Sem
//               3/vlsi_pro/03_vivado/cla4_reg/netlist/cla4_reg_postsynth_funcsim.v}
// Design      : cla4_reg
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7s50csga324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* NotValidForBitStream *)
(* \DesignAttr:TELEMETRY_DATA  = "{\n  \"Design Characteristics Data\": {\n    \"Timing Summary\": {\n      \"Status\": \"All user specified timing constraints are met.\",\n      \"Timing requirement\": \"10.000000\",\n      \"Total Hold Slack (THS)\": \"0.000000\",\n      \"Total Negative Slack (TNS)\": \"0.000000\",\n      \"Worst Hold Slack (WHS)\": \"0.138729\",\n      \"Worst Negative Slack (WNS)\": \"7.663644\"\n    },\n    \"Utilization Report\": {\n      \"BRAM\": {\n        \"Available\": \"75\",\n        \"Utilization\": \"0\"\n      },\n      \"BUFGCTRL\": {\n        \"Available\": \"32\",\n        \"Utilization\": \"1\"\n      },\n      \"DSP\": {\n        \"Available\": \"120\",\n        \"Utilization\": \"0\"\n      },\n      \"F7MUX\": {\n        \"Available\": \"16300\",\n        \"Utilization\": \"0\"\n      },\n      \"F8MUX\": {\n        \"Available\": \"8150\",\n        \"Utilization\": \"0\"\n      },\n      \"LUT\": {\n        \"Available\": \"32600\",\n        \"Utilization\": \"4\"\n      },\n      \"LUTAsLogic\": {\n        \"Available\": \"32600\",\n        \"Utilization\": \"4\"\n      },\n      \"LUTAsMem\": {\n        \"Available\": \"9600\",\n        \"Utilization\": \"0\"\n      },\n      \"MMCM\": {\n        \"Available\": \"5\",\n        \"Utilization\": \"0\"\n      },\n      \"PLL\": {\n        \"Available\": \"5\",\n        \"Utilization\": \"0\"\n      },\n      \"REG\": {\n        \"Available\": \"65200\",\n        \"Utilization\": \"14\"\n      }\n    }\n  },\n  \"Design Flow Data\": {\n    \"Design Data\": {\n      \"Design Mode\": \"Non-Project Flow\",\n      \"Top Methodology\": \"Verilog\"\n    },\n    \"Synthesis\": {\n      \"Run Time\": \"22.560000 seconds\"\n    }\n  }\n}" *) 
module cla4_reg
   (clk,
    A,
    B,
    Cin,
    Sum,
    Cout);
  input clk;
  input [3:0]A;
  input [3:0]B;
  input Cin;
  output [3:0]Sum;
  output Cout;

  wire [3:0]A;
  wire [3:0]A_IBUF;
  wire [3:0]B;
  wire [3:0]B_IBUF;
  wire Cin;
  wire Cin_IBUF;
  wire Cout;
  wire Cout_OBUF;
  wire [3:0]Sum;
  wire [3:0]Sum_OBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire core_Cout;
  wire [3:0]core_Sum;

  IBUF \A_IBUF[0]_inst 
       (.I(A[0]),
        .O(A_IBUF[0]));
  IBUF \A_IBUF[1]_inst 
       (.I(A[1]),
        .O(A_IBUF[1]));
  IBUF \A_IBUF[2]_inst 
       (.I(A[2]),
        .O(A_IBUF[2]));
  IBUF \A_IBUF[3]_inst 
       (.I(A[3]),
        .O(A_IBUF[3]));
  IBUF \B_IBUF[0]_inst 
       (.I(B[0]),
        .O(B_IBUF[0]));
  IBUF \B_IBUF[1]_inst 
       (.I(B[1]),
        .O(B_IBUF[1]));
  IBUF \B_IBUF[2]_inst 
       (.I(B[2]),
        .O(B_IBUF[2]));
  IBUF \B_IBUF[3]_inst 
       (.I(B[3]),
        .O(B_IBUF[3]));
  IBUF Cin_IBUF_inst
       (.I(Cin),
        .O(Cin_IBUF));
  OBUF Cout_OBUF_inst
       (.I(Cout_OBUF),
        .O(Cout));
  OBUF \Sum_OBUF[0]_inst 
       (.I(Sum_OBUF[0]),
        .O(Sum[0]));
  OBUF \Sum_OBUF[1]_inst 
       (.I(Sum_OBUF[1]),
        .O(Sum[1]));
  OBUF \Sum_OBUF[2]_inst 
       (.I(Sum_OBUF[2]),
        .O(Sum[2]));
  OBUF \Sum_OBUF[3]_inst 
       (.I(Sum_OBUF[3]),
        .O(Sum[3]));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  dff_bank u_in_reg
       (.CLK(clk_IBUF_BUFG),
        .D({Cin_IBUF,B_IBUF,A_IBUF}),
        .\q_reg[3]_0 ({core_Cout,core_Sum}));
  dff_bank__parameterized0 u_out_reg
       (.CLK(clk_IBUF_BUFG),
        .D({core_Cout,core_Sum}),
        .Q({Cout_OBUF,Sum_OBUF}));
endmodule

module dff_bank
   (\q_reg[3]_0 ,
    D,
    CLK);
  output [4:0]\q_reg[3]_0 ;
  input [8:0]D;
  input CLK;

  wire CLK;
  wire [8:0]D;
  wire [8:0]in_q;
  wire \q[4]_i_2_n_0 ;
  wire [4:0]\q_reg[3]_0 ;

  LUT3 #(
    .INIT(8'h96)) 
    \q[0]_i_1 
       (.I0(in_q[8]),
        .I1(in_q[0]),
        .I2(in_q[4]),
        .O(\q_reg[3]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \q[1]_i_1 
       (.I0(in_q[0]),
        .I1(in_q[4]),
        .I2(in_q[8]),
        .I3(in_q[1]),
        .I4(in_q[5]),
        .O(\q_reg[3]_0 [1]));
  LUT3 #(
    .INIT(8'h96)) 
    \q[2]_i_1 
       (.I0(\q[4]_i_2_n_0 ),
        .I1(in_q[2]),
        .I2(in_q[6]),
        .O(\q_reg[3]_0 [2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \q[3]_i_1 
       (.I0(in_q[6]),
        .I1(\q[4]_i_2_n_0 ),
        .I2(in_q[2]),
        .I3(in_q[3]),
        .I4(in_q[7]),
        .O(\q_reg[3]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    \q[4]_i_1 
       (.I0(in_q[3]),
        .I1(in_q[6]),
        .I2(\q[4]_i_2_n_0 ),
        .I3(in_q[2]),
        .I4(in_q[7]),
        .O(\q_reg[3]_0 [4]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFEEAA880)) 
    \q[4]_i_2 
       (.I0(in_q[5]),
        .I1(in_q[0]),
        .I2(in_q[4]),
        .I3(in_q[8]),
        .I4(in_q[1]),
        .O(\q[4]_i_2_n_0 ));
  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[0]),
        .Q(in_q[0]),
        .R(1'b0));
  FDRE \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[1]),
        .Q(in_q[1]),
        .R(1'b0));
  FDRE \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[2]),
        .Q(in_q[2]),
        .R(1'b0));
  FDRE \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[3]),
        .Q(in_q[3]),
        .R(1'b0));
  FDRE \q_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[4]),
        .Q(in_q[4]),
        .R(1'b0));
  FDRE \q_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[5]),
        .Q(in_q[5]),
        .R(1'b0));
  FDRE \q_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[6]),
        .Q(in_q[6]),
        .R(1'b0));
  FDRE \q_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[7]),
        .Q(in_q[7]),
        .R(1'b0));
  FDRE \q_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[8]),
        .Q(in_q[8]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "dff_bank" *) 
module dff_bank__parameterized0
   (Q,
    D,
    CLK);
  output [4:0]Q;
  input [4:0]D;
  input CLK;

  wire CLK;
  wire [4:0]D;
  wire [4:0]Q;

  FDRE \q_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE \q_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE \q_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE \q_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE \q_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(D[4]),
        .Q(Q[4]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
