// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Sat Dec  5 16:00:34 2026
// Host        : Manjula running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/University/fyp2/fpga_rx/vivado/fyp_rx.gen/sources_1/bd/rx_bd/ip/rx_bd_fe_0/rx_bd_fe_0_sim_netlist.v
// Design      : rx_bd_fe_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "rx_bd_fe_0,rx_frontend,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "rx_frontend,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module rx_bd_fe_0
   (aclk,
    aresetn,
    dc_bypass,
    dc_shift,
    start_skip,
    cp_len,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready,
    s_axis_tlast,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tlast,
    sat,
    sym_count);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s_axis:m_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  input dc_bypass;
  input [4:0]dc_shift;
  input [15:0]start_skip;
  input [11:0]cp_len;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [31:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TLAST" *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TLAST" *) output m_axis_tlast;
  output sat;
  output [31:0]sym_count;

  wire aclk;
  wire aresetn;
  wire [11:0]cp_len;
  wire dc_bypass;
  wire [4:0]dc_shift;
  wire [31:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire n_0_637;
  wire [31:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire sat;
  wire [15:0]start_skip;
  wire [31:0]sym_count;

  LUT1 #(
    .INIT(2'h1)) 
    i_637
       (.I0(aresetn),
        .O(n_0_637));
  rx_bd_fe_0_rx_frontend inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .cp_len(cp_len),
        .dc_bypass(dc_bypass),
        .dc_shift(dc_shift),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid_reg_0(m_axis_tvalid),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid),
        .sat(sat),
        .start_skip(start_skip),
        .sym_count(sym_count));
endmodule

(* ORIG_REF_NAME = "rx_frontend" *) 
module rx_bd_fe_0_rx_frontend
   (m_axis_tdata,
    sym_count,
    m_axis_tvalid_reg_0,
    s_axis_tready,
    m_axis_tlast,
    sat,
    s_axis_tdata,
    dc_shift,
    aclk,
    aresetn,
    m_axis_tready,
    s_axis_tvalid,
    start_skip,
    cp_len,
    dc_bypass);
  output [31:0]m_axis_tdata;
  output [31:0]sym_count;
  output m_axis_tvalid_reg_0;
  output s_axis_tready;
  output m_axis_tlast;
  output sat;
  input [31:0]s_axis_tdata;
  input [4:0]dc_shift;
  input aclk;
  input aresetn;
  input m_axis_tready;
  input s_axis_tvalid;
  input [15:0]start_skip;
  input [11:0]cp_len;
  input dc_bypass;

  wire [39:0]acc_i;
  wire acc_i0__0_carry__0_i_10_n_0;
  wire acc_i0__0_carry__0_i_11_n_0;
  wire acc_i0__0_carry__0_i_12_n_0;
  wire acc_i0__0_carry__0_i_13_n_0;
  wire acc_i0__0_carry__0_i_14_n_0;
  wire acc_i0__0_carry__0_i_15_n_0;
  wire acc_i0__0_carry__0_i_16_n_0;
  wire acc_i0__0_carry__0_i_1_n_0;
  wire acc_i0__0_carry__0_i_2_n_0;
  wire acc_i0__0_carry__0_i_3_n_0;
  wire acc_i0__0_carry__0_i_4_n_0;
  wire acc_i0__0_carry__0_i_5_n_0;
  wire acc_i0__0_carry__0_i_6_n_0;
  wire acc_i0__0_carry__0_i_7_n_0;
  wire acc_i0__0_carry__0_i_8_n_0;
  wire acc_i0__0_carry__0_i_9_n_0;
  wire acc_i0__0_carry__0_n_0;
  wire acc_i0__0_carry__0_n_1;
  wire acc_i0__0_carry__0_n_2;
  wire acc_i0__0_carry__0_n_3;
  wire acc_i0__0_carry__0_n_4;
  wire acc_i0__0_carry__0_n_5;
  wire acc_i0__0_carry__0_n_6;
  wire acc_i0__0_carry__0_n_7;
  wire acc_i0__0_carry__1_i_10_n_0;
  wire acc_i0__0_carry__1_i_11_n_0;
  wire acc_i0__0_carry__1_i_12_n_0;
  wire acc_i0__0_carry__1_i_13_n_0;
  wire acc_i0__0_carry__1_i_14_n_0;
  wire acc_i0__0_carry__1_i_15_n_0;
  wire acc_i0__0_carry__1_i_16_n_0;
  wire acc_i0__0_carry__1_i_1_n_0;
  wire acc_i0__0_carry__1_i_2_n_0;
  wire acc_i0__0_carry__1_i_3_n_0;
  wire acc_i0__0_carry__1_i_4_n_0;
  wire acc_i0__0_carry__1_i_5_n_0;
  wire acc_i0__0_carry__1_i_6_n_0;
  wire acc_i0__0_carry__1_i_7_n_0;
  wire acc_i0__0_carry__1_i_8_n_0;
  wire acc_i0__0_carry__1_i_9_n_0;
  wire acc_i0__0_carry__1_n_0;
  wire acc_i0__0_carry__1_n_1;
  wire acc_i0__0_carry__1_n_2;
  wire acc_i0__0_carry__1_n_3;
  wire acc_i0__0_carry__1_n_4;
  wire acc_i0__0_carry__1_n_5;
  wire acc_i0__0_carry__1_n_6;
  wire acc_i0__0_carry__1_n_7;
  wire acc_i0__0_carry__2_i_10_n_0;
  wire acc_i0__0_carry__2_i_11_n_0;
  wire acc_i0__0_carry__2_i_12_n_0;
  wire acc_i0__0_carry__2_i_13_n_0;
  wire acc_i0__0_carry__2_i_14_n_0;
  wire acc_i0__0_carry__2_i_1_n_0;
  wire acc_i0__0_carry__2_i_2_n_0;
  wire acc_i0__0_carry__2_i_3_n_0;
  wire acc_i0__0_carry__2_i_4_n_0;
  wire acc_i0__0_carry__2_i_5_n_0;
  wire acc_i0__0_carry__2_i_6_n_0;
  wire acc_i0__0_carry__2_i_7_n_0;
  wire acc_i0__0_carry__2_i_8_n_0;
  wire acc_i0__0_carry__2_i_9_n_0;
  wire acc_i0__0_carry__2_n_0;
  wire acc_i0__0_carry__2_n_1;
  wire acc_i0__0_carry__2_n_2;
  wire acc_i0__0_carry__2_n_3;
  wire acc_i0__0_carry__2_n_4;
  wire acc_i0__0_carry__2_n_5;
  wire acc_i0__0_carry__2_n_6;
  wire acc_i0__0_carry__2_n_7;
  wire acc_i0__0_carry__3_i_10_n_0;
  wire acc_i0__0_carry__3_i_11_n_0;
  wire acc_i0__0_carry__3_i_12_n_0;
  wire acc_i0__0_carry__3_i_13_n_0;
  wire acc_i0__0_carry__3_i_14_n_0;
  wire acc_i0__0_carry__3_i_15_n_0;
  wire acc_i0__0_carry__3_i_16_n_0;
  wire acc_i0__0_carry__3_i_17_n_0;
  wire acc_i0__0_carry__3_i_18_n_0;
  wire acc_i0__0_carry__3_i_19_n_0;
  wire acc_i0__0_carry__3_i_1_n_0;
  wire acc_i0__0_carry__3_i_20_n_0;
  wire acc_i0__0_carry__3_i_2_n_0;
  wire acc_i0__0_carry__3_i_3_n_0;
  wire acc_i0__0_carry__3_i_4_n_0;
  wire acc_i0__0_carry__3_i_5_n_0;
  wire acc_i0__0_carry__3_i_6_n_0;
  wire acc_i0__0_carry__3_i_7_n_0;
  wire acc_i0__0_carry__3_i_8_n_0;
  wire acc_i0__0_carry__3_i_9_n_0;
  wire acc_i0__0_carry__3_n_0;
  wire acc_i0__0_carry__3_n_1;
  wire acc_i0__0_carry__3_n_2;
  wire acc_i0__0_carry__3_n_3;
  wire acc_i0__0_carry__3_n_4;
  wire acc_i0__0_carry__3_n_5;
  wire acc_i0__0_carry__3_n_6;
  wire acc_i0__0_carry__3_n_7;
  wire acc_i0__0_carry__4_i_10_n_0;
  wire acc_i0__0_carry__4_i_11_n_0;
  wire acc_i0__0_carry__4_i_12_n_0;
  wire acc_i0__0_carry__4_i_13_n_0;
  wire acc_i0__0_carry__4_i_14_n_0;
  wire acc_i0__0_carry__4_i_15_n_0;
  wire acc_i0__0_carry__4_i_16_n_0;
  wire acc_i0__0_carry__4_i_17_n_0;
  wire acc_i0__0_carry__4_i_18_n_0;
  wire acc_i0__0_carry__4_i_19_n_0;
  wire acc_i0__0_carry__4_i_1_n_0;
  wire acc_i0__0_carry__4_i_20_n_0;
  wire acc_i0__0_carry__4_i_2_n_0;
  wire acc_i0__0_carry__4_i_3_n_0;
  wire acc_i0__0_carry__4_i_4_n_0;
  wire acc_i0__0_carry__4_i_5_n_0;
  wire acc_i0__0_carry__4_i_6_n_0;
  wire acc_i0__0_carry__4_i_7_n_0;
  wire acc_i0__0_carry__4_i_8_n_0;
  wire acc_i0__0_carry__4_i_9_n_0;
  wire acc_i0__0_carry__4_n_0;
  wire acc_i0__0_carry__4_n_1;
  wire acc_i0__0_carry__4_n_2;
  wire acc_i0__0_carry__4_n_3;
  wire acc_i0__0_carry__4_n_4;
  wire acc_i0__0_carry__4_n_5;
  wire acc_i0__0_carry__4_n_6;
  wire acc_i0__0_carry__4_n_7;
  wire acc_i0__0_carry__5_i_10_n_0;
  wire acc_i0__0_carry__5_i_11_n_0;
  wire acc_i0__0_carry__5_i_12_n_0;
  wire acc_i0__0_carry__5_i_13_n_0;
  wire acc_i0__0_carry__5_i_14_n_0;
  wire acc_i0__0_carry__5_i_15_n_0;
  wire acc_i0__0_carry__5_i_16_n_0;
  wire acc_i0__0_carry__5_i_17_n_0;
  wire acc_i0__0_carry__5_i_18_n_0;
  wire acc_i0__0_carry__5_i_19_n_0;
  wire acc_i0__0_carry__5_i_1_n_0;
  wire acc_i0__0_carry__5_i_20_n_0;
  wire acc_i0__0_carry__5_i_2_n_0;
  wire acc_i0__0_carry__5_i_3_n_0;
  wire acc_i0__0_carry__5_i_4_n_0;
  wire acc_i0__0_carry__5_i_5_n_0;
  wire acc_i0__0_carry__5_i_6_n_0;
  wire acc_i0__0_carry__5_i_7_n_0;
  wire acc_i0__0_carry__5_i_8_n_0;
  wire acc_i0__0_carry__5_i_9_n_0;
  wire acc_i0__0_carry__5_n_0;
  wire acc_i0__0_carry__5_n_1;
  wire acc_i0__0_carry__5_n_2;
  wire acc_i0__0_carry__5_n_3;
  wire acc_i0__0_carry__5_n_4;
  wire acc_i0__0_carry__5_n_5;
  wire acc_i0__0_carry__5_n_6;
  wire acc_i0__0_carry__5_n_7;
  wire acc_i0__0_carry__6_i_10_n_0;
  wire acc_i0__0_carry__6_i_11_n_0;
  wire acc_i0__0_carry__6_i_12_n_0;
  wire acc_i0__0_carry__6_i_13_n_0;
  wire acc_i0__0_carry__6_i_14_n_0;
  wire acc_i0__0_carry__6_i_15_n_0;
  wire acc_i0__0_carry__6_i_16_n_0;
  wire acc_i0__0_carry__6_i_17_n_0;
  wire acc_i0__0_carry__6_i_18_n_0;
  wire acc_i0__0_carry__6_i_1_n_0;
  wire acc_i0__0_carry__6_i_2_n_0;
  wire acc_i0__0_carry__6_i_3_n_0;
  wire acc_i0__0_carry__6_i_4_n_0;
  wire acc_i0__0_carry__6_i_5_n_0;
  wire acc_i0__0_carry__6_i_6_n_0;
  wire acc_i0__0_carry__6_i_7_n_0;
  wire acc_i0__0_carry__6_i_8_n_0;
  wire acc_i0__0_carry__6_i_9_n_0;
  wire acc_i0__0_carry__6_n_0;
  wire acc_i0__0_carry__6_n_1;
  wire acc_i0__0_carry__6_n_2;
  wire acc_i0__0_carry__6_n_3;
  wire acc_i0__0_carry__6_n_4;
  wire acc_i0__0_carry__6_n_5;
  wire acc_i0__0_carry__6_n_6;
  wire acc_i0__0_carry__6_n_7;
  wire acc_i0__0_carry__7_i_10_n_0;
  wire acc_i0__0_carry__7_i_11_n_0;
  wire acc_i0__0_carry__7_i_12_n_0;
  wire acc_i0__0_carry__7_i_13_n_0;
  wire acc_i0__0_carry__7_i_14_n_0;
  wire acc_i0__0_carry__7_i_15_n_0;
  wire acc_i0__0_carry__7_i_16_n_0;
  wire acc_i0__0_carry__7_i_1_n_0;
  wire acc_i0__0_carry__7_i_2_n_0;
  wire acc_i0__0_carry__7_i_3_n_0;
  wire acc_i0__0_carry__7_i_4_n_0;
  wire acc_i0__0_carry__7_i_5_n_0;
  wire acc_i0__0_carry__7_i_6_n_0;
  wire acc_i0__0_carry__7_i_7_n_0;
  wire acc_i0__0_carry__7_i_8_n_0;
  wire acc_i0__0_carry__7_i_9_n_0;
  wire acc_i0__0_carry__7_n_0;
  wire acc_i0__0_carry__7_n_1;
  wire acc_i0__0_carry__7_n_2;
  wire acc_i0__0_carry__7_n_3;
  wire acc_i0__0_carry__7_n_4;
  wire acc_i0__0_carry__7_n_5;
  wire acc_i0__0_carry__7_n_6;
  wire acc_i0__0_carry__7_n_7;
  wire acc_i0__0_carry__8_i_10_n_0;
  wire acc_i0__0_carry__8_i_11_n_0;
  wire acc_i0__0_carry__8_i_12_n_0;
  wire acc_i0__0_carry__8_i_1_n_0;
  wire acc_i0__0_carry__8_i_2_n_0;
  wire acc_i0__0_carry__8_i_3_n_0;
  wire acc_i0__0_carry__8_i_4_n_0;
  wire acc_i0__0_carry__8_i_5_n_0;
  wire acc_i0__0_carry__8_i_6_n_0;
  wire acc_i0__0_carry__8_i_7_n_0;
  wire acc_i0__0_carry__8_i_8_n_0;
  wire acc_i0__0_carry__8_i_9_n_0;
  wire acc_i0__0_carry__8_n_1;
  wire acc_i0__0_carry__8_n_2;
  wire acc_i0__0_carry__8_n_3;
  wire acc_i0__0_carry__8_n_4;
  wire acc_i0__0_carry__8_n_5;
  wire acc_i0__0_carry__8_n_6;
  wire acc_i0__0_carry__8_n_7;
  wire acc_i0__0_carry_i_10_n_0;
  wire acc_i0__0_carry_i_11_n_0;
  wire acc_i0__0_carry_i_12_n_0;
  wire acc_i0__0_carry_i_13_n_0;
  wire acc_i0__0_carry_i_14_n_0;
  wire acc_i0__0_carry_i_15_n_0;
  wire acc_i0__0_carry_i_16_n_0;
  wire acc_i0__0_carry_i_17_n_0;
  wire acc_i0__0_carry_i_18_n_0;
  wire acc_i0__0_carry_i_19_n_0;
  wire acc_i0__0_carry_i_1_n_0;
  wire acc_i0__0_carry_i_20_n_0;
  wire acc_i0__0_carry_i_21_n_0;
  wire acc_i0__0_carry_i_22_n_0;
  wire acc_i0__0_carry_i_23_n_0;
  wire acc_i0__0_carry_i_24_n_0;
  wire acc_i0__0_carry_i_2_n_0;
  wire acc_i0__0_carry_i_3_n_0;
  wire acc_i0__0_carry_i_4_n_0;
  wire acc_i0__0_carry_i_5_n_0;
  wire acc_i0__0_carry_i_6_n_0;
  wire acc_i0__0_carry_i_7_n_0;
  wire acc_i0__0_carry_i_8_n_0;
  wire acc_i0__0_carry_i_9_n_0;
  wire acc_i0__0_carry_n_0;
  wire acc_i0__0_carry_n_1;
  wire acc_i0__0_carry_n_2;
  wire acc_i0__0_carry_n_3;
  wire acc_i0__0_carry_n_4;
  wire acc_i0__0_carry_n_5;
  wire acc_i0__0_carry_n_6;
  wire acc_i0__0_carry_n_7;
  wire [39:0]acc_q;
  wire acc_q0__0_carry__0_i_10_n_0;
  wire acc_q0__0_carry__0_i_11_n_0;
  wire acc_q0__0_carry__0_i_12_n_0;
  wire acc_q0__0_carry__0_i_13_n_0;
  wire acc_q0__0_carry__0_i_14_n_0;
  wire acc_q0__0_carry__0_i_15_n_0;
  wire acc_q0__0_carry__0_i_16_n_0;
  wire acc_q0__0_carry__0_i_1_n_0;
  wire acc_q0__0_carry__0_i_2_n_0;
  wire acc_q0__0_carry__0_i_3_n_0;
  wire acc_q0__0_carry__0_i_4_n_0;
  wire acc_q0__0_carry__0_i_5_n_0;
  wire acc_q0__0_carry__0_i_6_n_0;
  wire acc_q0__0_carry__0_i_7_n_0;
  wire acc_q0__0_carry__0_i_8_n_0;
  wire acc_q0__0_carry__0_i_9_n_0;
  wire acc_q0__0_carry__0_n_0;
  wire acc_q0__0_carry__0_n_1;
  wire acc_q0__0_carry__0_n_2;
  wire acc_q0__0_carry__0_n_3;
  wire acc_q0__0_carry__0_n_4;
  wire acc_q0__0_carry__0_n_5;
  wire acc_q0__0_carry__0_n_6;
  wire acc_q0__0_carry__0_n_7;
  wire acc_q0__0_carry__1_i_10_n_0;
  wire acc_q0__0_carry__1_i_11_n_0;
  wire acc_q0__0_carry__1_i_12_n_0;
  wire acc_q0__0_carry__1_i_13_n_0;
  wire acc_q0__0_carry__1_i_14_n_0;
  wire acc_q0__0_carry__1_i_15_n_0;
  wire acc_q0__0_carry__1_i_16_n_0;
  wire acc_q0__0_carry__1_i_1_n_0;
  wire acc_q0__0_carry__1_i_2_n_0;
  wire acc_q0__0_carry__1_i_3_n_0;
  wire acc_q0__0_carry__1_i_4_n_0;
  wire acc_q0__0_carry__1_i_5_n_0;
  wire acc_q0__0_carry__1_i_6_n_0;
  wire acc_q0__0_carry__1_i_7_n_0;
  wire acc_q0__0_carry__1_i_8_n_0;
  wire acc_q0__0_carry__1_i_9_n_0;
  wire acc_q0__0_carry__1_n_0;
  wire acc_q0__0_carry__1_n_1;
  wire acc_q0__0_carry__1_n_2;
  wire acc_q0__0_carry__1_n_3;
  wire acc_q0__0_carry__1_n_4;
  wire acc_q0__0_carry__1_n_5;
  wire acc_q0__0_carry__1_n_6;
  wire acc_q0__0_carry__1_n_7;
  wire acc_q0__0_carry__2_i_10_n_0;
  wire acc_q0__0_carry__2_i_11_n_0;
  wire acc_q0__0_carry__2_i_12_n_0;
  wire acc_q0__0_carry__2_i_13_n_0;
  wire acc_q0__0_carry__2_i_14_n_0;
  wire acc_q0__0_carry__2_i_1_n_0;
  wire acc_q0__0_carry__2_i_2_n_0;
  wire acc_q0__0_carry__2_i_3_n_0;
  wire acc_q0__0_carry__2_i_4_n_0;
  wire acc_q0__0_carry__2_i_5_n_0;
  wire acc_q0__0_carry__2_i_6_n_0;
  wire acc_q0__0_carry__2_i_7_n_0;
  wire acc_q0__0_carry__2_i_8_n_0;
  wire acc_q0__0_carry__2_i_9_n_0;
  wire acc_q0__0_carry__2_n_0;
  wire acc_q0__0_carry__2_n_1;
  wire acc_q0__0_carry__2_n_2;
  wire acc_q0__0_carry__2_n_3;
  wire acc_q0__0_carry__2_n_4;
  wire acc_q0__0_carry__2_n_5;
  wire acc_q0__0_carry__2_n_6;
  wire acc_q0__0_carry__2_n_7;
  wire acc_q0__0_carry__3_i_10_n_0;
  wire acc_q0__0_carry__3_i_11_n_0;
  wire acc_q0__0_carry__3_i_12_n_0;
  wire acc_q0__0_carry__3_i_13_n_0;
  wire acc_q0__0_carry__3_i_14_n_0;
  wire acc_q0__0_carry__3_i_15_n_0;
  wire acc_q0__0_carry__3_i_16_n_0;
  wire acc_q0__0_carry__3_i_17_n_0;
  wire acc_q0__0_carry__3_i_18_n_0;
  wire acc_q0__0_carry__3_i_19_n_0;
  wire acc_q0__0_carry__3_i_1_n_0;
  wire acc_q0__0_carry__3_i_20_n_0;
  wire acc_q0__0_carry__3_i_2_n_0;
  wire acc_q0__0_carry__3_i_3_n_0;
  wire acc_q0__0_carry__3_i_4_n_0;
  wire acc_q0__0_carry__3_i_5_n_0;
  wire acc_q0__0_carry__3_i_6_n_0;
  wire acc_q0__0_carry__3_i_7_n_0;
  wire acc_q0__0_carry__3_i_8_n_0;
  wire acc_q0__0_carry__3_i_9_n_0;
  wire acc_q0__0_carry__3_n_0;
  wire acc_q0__0_carry__3_n_1;
  wire acc_q0__0_carry__3_n_2;
  wire acc_q0__0_carry__3_n_3;
  wire acc_q0__0_carry__3_n_4;
  wire acc_q0__0_carry__3_n_5;
  wire acc_q0__0_carry__3_n_6;
  wire acc_q0__0_carry__3_n_7;
  wire acc_q0__0_carry__4_i_10_n_0;
  wire acc_q0__0_carry__4_i_11_n_0;
  wire acc_q0__0_carry__4_i_12_n_0;
  wire acc_q0__0_carry__4_i_13_n_0;
  wire acc_q0__0_carry__4_i_14_n_0;
  wire acc_q0__0_carry__4_i_15_n_0;
  wire acc_q0__0_carry__4_i_16_n_0;
  wire acc_q0__0_carry__4_i_17_n_0;
  wire acc_q0__0_carry__4_i_18_n_0;
  wire acc_q0__0_carry__4_i_19_n_0;
  wire acc_q0__0_carry__4_i_1_n_0;
  wire acc_q0__0_carry__4_i_20_n_0;
  wire acc_q0__0_carry__4_i_2_n_0;
  wire acc_q0__0_carry__4_i_3_n_0;
  wire acc_q0__0_carry__4_i_4_n_0;
  wire acc_q0__0_carry__4_i_5_n_0;
  wire acc_q0__0_carry__4_i_6_n_0;
  wire acc_q0__0_carry__4_i_7_n_0;
  wire acc_q0__0_carry__4_i_8_n_0;
  wire acc_q0__0_carry__4_i_9_n_0;
  wire acc_q0__0_carry__4_n_0;
  wire acc_q0__0_carry__4_n_1;
  wire acc_q0__0_carry__4_n_2;
  wire acc_q0__0_carry__4_n_3;
  wire acc_q0__0_carry__4_n_4;
  wire acc_q0__0_carry__4_n_5;
  wire acc_q0__0_carry__4_n_6;
  wire acc_q0__0_carry__4_n_7;
  wire acc_q0__0_carry__5_i_10_n_0;
  wire acc_q0__0_carry__5_i_11_n_0;
  wire acc_q0__0_carry__5_i_12_n_0;
  wire acc_q0__0_carry__5_i_13_n_0;
  wire acc_q0__0_carry__5_i_14_n_0;
  wire acc_q0__0_carry__5_i_15_n_0;
  wire acc_q0__0_carry__5_i_16_n_0;
  wire acc_q0__0_carry__5_i_17_n_0;
  wire acc_q0__0_carry__5_i_18_n_0;
  wire acc_q0__0_carry__5_i_19_n_0;
  wire acc_q0__0_carry__5_i_1_n_0;
  wire acc_q0__0_carry__5_i_20_n_0;
  wire acc_q0__0_carry__5_i_2_n_0;
  wire acc_q0__0_carry__5_i_3_n_0;
  wire acc_q0__0_carry__5_i_4_n_0;
  wire acc_q0__0_carry__5_i_5_n_0;
  wire acc_q0__0_carry__5_i_6_n_0;
  wire acc_q0__0_carry__5_i_7_n_0;
  wire acc_q0__0_carry__5_i_8_n_0;
  wire acc_q0__0_carry__5_i_9_n_0;
  wire acc_q0__0_carry__5_n_0;
  wire acc_q0__0_carry__5_n_1;
  wire acc_q0__0_carry__5_n_2;
  wire acc_q0__0_carry__5_n_3;
  wire acc_q0__0_carry__5_n_4;
  wire acc_q0__0_carry__5_n_5;
  wire acc_q0__0_carry__5_n_6;
  wire acc_q0__0_carry__5_n_7;
  wire acc_q0__0_carry__6_i_10_n_0;
  wire acc_q0__0_carry__6_i_11_n_0;
  wire acc_q0__0_carry__6_i_12_n_0;
  wire acc_q0__0_carry__6_i_13_n_0;
  wire acc_q0__0_carry__6_i_14_n_0;
  wire acc_q0__0_carry__6_i_15_n_0;
  wire acc_q0__0_carry__6_i_16_n_0;
  wire acc_q0__0_carry__6_i_17_n_0;
  wire acc_q0__0_carry__6_i_18_n_0;
  wire acc_q0__0_carry__6_i_1_n_0;
  wire acc_q0__0_carry__6_i_2_n_0;
  wire acc_q0__0_carry__6_i_3_n_0;
  wire acc_q0__0_carry__6_i_4_n_0;
  wire acc_q0__0_carry__6_i_5_n_0;
  wire acc_q0__0_carry__6_i_6_n_0;
  wire acc_q0__0_carry__6_i_7_n_0;
  wire acc_q0__0_carry__6_i_8_n_0;
  wire acc_q0__0_carry__6_i_9_n_0;
  wire acc_q0__0_carry__6_n_0;
  wire acc_q0__0_carry__6_n_1;
  wire acc_q0__0_carry__6_n_2;
  wire acc_q0__0_carry__6_n_3;
  wire acc_q0__0_carry__6_n_4;
  wire acc_q0__0_carry__6_n_5;
  wire acc_q0__0_carry__6_n_6;
  wire acc_q0__0_carry__6_n_7;
  wire acc_q0__0_carry__7_i_10_n_0;
  wire acc_q0__0_carry__7_i_11_n_0;
  wire acc_q0__0_carry__7_i_12_n_0;
  wire acc_q0__0_carry__7_i_13_n_0;
  wire acc_q0__0_carry__7_i_14_n_0;
  wire acc_q0__0_carry__7_i_15_n_0;
  wire acc_q0__0_carry__7_i_16_n_0;
  wire acc_q0__0_carry__7_i_1_n_0;
  wire acc_q0__0_carry__7_i_2_n_0;
  wire acc_q0__0_carry__7_i_3_n_0;
  wire acc_q0__0_carry__7_i_4_n_0;
  wire acc_q0__0_carry__7_i_5_n_0;
  wire acc_q0__0_carry__7_i_6_n_0;
  wire acc_q0__0_carry__7_i_7_n_0;
  wire acc_q0__0_carry__7_i_8_n_0;
  wire acc_q0__0_carry__7_i_9_n_0;
  wire acc_q0__0_carry__7_n_0;
  wire acc_q0__0_carry__7_n_1;
  wire acc_q0__0_carry__7_n_2;
  wire acc_q0__0_carry__7_n_3;
  wire acc_q0__0_carry__7_n_4;
  wire acc_q0__0_carry__7_n_5;
  wire acc_q0__0_carry__7_n_6;
  wire acc_q0__0_carry__7_n_7;
  wire acc_q0__0_carry__8_i_10_n_0;
  wire acc_q0__0_carry__8_i_11_n_0;
  wire acc_q0__0_carry__8_i_12_n_0;
  wire acc_q0__0_carry__8_i_1_n_0;
  wire acc_q0__0_carry__8_i_2_n_0;
  wire acc_q0__0_carry__8_i_3_n_0;
  wire acc_q0__0_carry__8_i_4_n_0;
  wire acc_q0__0_carry__8_i_5_n_0;
  wire acc_q0__0_carry__8_i_6_n_0;
  wire acc_q0__0_carry__8_i_7_n_0;
  wire acc_q0__0_carry__8_i_8_n_0;
  wire acc_q0__0_carry__8_i_9_n_0;
  wire acc_q0__0_carry__8_n_1;
  wire acc_q0__0_carry__8_n_2;
  wire acc_q0__0_carry__8_n_3;
  wire acc_q0__0_carry__8_n_4;
  wire acc_q0__0_carry__8_n_5;
  wire acc_q0__0_carry__8_n_6;
  wire acc_q0__0_carry__8_n_7;
  wire acc_q0__0_carry_i_10_n_0;
  wire acc_q0__0_carry_i_11_n_0;
  wire acc_q0__0_carry_i_12_n_0;
  wire acc_q0__0_carry_i_13_n_0;
  wire acc_q0__0_carry_i_14_n_0;
  wire acc_q0__0_carry_i_15_n_0;
  wire acc_q0__0_carry_i_16_n_0;
  wire acc_q0__0_carry_i_17_n_0;
  wire acc_q0__0_carry_i_18_n_0;
  wire acc_q0__0_carry_i_19_n_0;
  wire acc_q0__0_carry_i_1_n_0;
  wire acc_q0__0_carry_i_20_n_0;
  wire acc_q0__0_carry_i_21_n_0;
  wire acc_q0__0_carry_i_22_n_0;
  wire acc_q0__0_carry_i_23_n_0;
  wire acc_q0__0_carry_i_24_n_0;
  wire acc_q0__0_carry_i_2_n_0;
  wire acc_q0__0_carry_i_3_n_0;
  wire acc_q0__0_carry_i_4_n_0;
  wire acc_q0__0_carry_i_5_n_0;
  wire acc_q0__0_carry_i_6_n_0;
  wire acc_q0__0_carry_i_7_n_0;
  wire acc_q0__0_carry_i_8_n_0;
  wire acc_q0__0_carry_i_9_n_0;
  wire acc_q0__0_carry_n_0;
  wire acc_q0__0_carry_n_1;
  wire acc_q0__0_carry_n_2;
  wire acc_q0__0_carry_n_3;
  wire acc_q0__0_carry_n_4;
  wire acc_q0__0_carry_n_5;
  wire acc_q0__0_carry_n_6;
  wire acc_q0__0_carry_n_7;
  wire aclk;
  wire aresetn;
  wire clear;
  wire [11:0]cp_len;
  wire [39:0]d_i0;
  wire d_i0_carry__0_i_1_n_0;
  wire d_i0_carry__0_i_2_n_0;
  wire d_i0_carry__0_i_3_n_0;
  wire d_i0_carry__0_i_4_n_0;
  wire d_i0_carry__0_n_0;
  wire d_i0_carry__0_n_1;
  wire d_i0_carry__0_n_2;
  wire d_i0_carry__0_n_3;
  wire d_i0_carry__1_i_1_n_0;
  wire d_i0_carry__1_i_2_n_0;
  wire d_i0_carry__1_i_3_n_0;
  wire d_i0_carry__1_i_4_n_0;
  wire d_i0_carry__1_n_0;
  wire d_i0_carry__1_n_1;
  wire d_i0_carry__1_n_2;
  wire d_i0_carry__1_n_3;
  wire d_i0_carry__2_i_1_n_0;
  wire d_i0_carry__2_i_2_n_0;
  wire d_i0_carry__2_i_3_n_0;
  wire d_i0_carry__2_i_4_n_0;
  wire d_i0_carry__2_i_5_n_0;
  wire d_i0_carry__2_i_6_n_0;
  wire d_i0_carry__2_i_7_n_0;
  wire d_i0_carry__2_i_8_n_0;
  wire d_i0_carry__2_i_9_n_0;
  wire d_i0_carry__2_n_0;
  wire d_i0_carry__2_n_1;
  wire d_i0_carry__2_n_2;
  wire d_i0_carry__2_n_3;
  wire d_i0_carry__3_i_1_n_0;
  wire d_i0_carry__3_i_2_n_0;
  wire d_i0_carry__3_i_3_n_0;
  wire d_i0_carry__3_i_4_n_0;
  wire d_i0_carry__3_i_5_n_0;
  wire d_i0_carry__3_i_6_n_0;
  wire d_i0_carry__3_i_7_n_0;
  wire d_i0_carry__3_i_8_n_0;
  wire d_i0_carry__3_n_0;
  wire d_i0_carry__3_n_1;
  wire d_i0_carry__3_n_2;
  wire d_i0_carry__3_n_3;
  wire d_i0_carry__4_i_1_n_0;
  wire d_i0_carry__4_i_2_n_0;
  wire d_i0_carry__4_i_3_n_0;
  wire d_i0_carry__4_i_4_n_0;
  wire d_i0_carry__4_i_5_n_0;
  wire d_i0_carry__4_i_6_n_0;
  wire d_i0_carry__4_i_7_n_0;
  wire d_i0_carry__4_i_8_n_0;
  wire d_i0_carry__4_n_0;
  wire d_i0_carry__4_n_1;
  wire d_i0_carry__4_n_2;
  wire d_i0_carry__4_n_3;
  wire d_i0_carry__5_i_1_n_0;
  wire d_i0_carry__5_i_2_n_0;
  wire d_i0_carry__5_i_3_n_0;
  wire d_i0_carry__5_i_4_n_0;
  wire d_i0_carry__5_i_5_n_0;
  wire d_i0_carry__5_i_6_n_0;
  wire d_i0_carry__5_i_7_n_0;
  wire d_i0_carry__5_i_8_n_0;
  wire d_i0_carry__5_n_0;
  wire d_i0_carry__5_n_1;
  wire d_i0_carry__5_n_2;
  wire d_i0_carry__5_n_3;
  wire d_i0_carry__6_i_1_n_0;
  wire d_i0_carry__6_i_2_n_0;
  wire d_i0_carry__6_i_3_n_0;
  wire d_i0_carry__6_i_4_n_0;
  wire d_i0_carry__6_i_5_n_0;
  wire d_i0_carry__6_i_6_n_0;
  wire d_i0_carry__6_i_7_n_0;
  wire d_i0_carry__6_i_8_n_0;
  wire d_i0_carry__6_n_0;
  wire d_i0_carry__6_n_1;
  wire d_i0_carry__6_n_2;
  wire d_i0_carry__6_n_3;
  wire d_i0_carry__7_i_1_n_0;
  wire d_i0_carry__7_i_2_n_0;
  wire d_i0_carry__7_i_3_n_0;
  wire d_i0_carry__7_i_4_n_0;
  wire d_i0_carry__7_i_5_n_0;
  wire d_i0_carry__7_i_6_n_0;
  wire d_i0_carry__7_i_7_n_0;
  wire d_i0_carry__7_i_8_n_0;
  wire d_i0_carry__7_n_0;
  wire d_i0_carry__7_n_1;
  wire d_i0_carry__7_n_2;
  wire d_i0_carry__7_n_3;
  wire d_i0_carry__8_i_1_n_0;
  wire d_i0_carry__8_i_2_n_0;
  wire d_i0_carry__8_i_3_n_0;
  wire d_i0_carry__8_i_4_n_0;
  wire d_i0_carry__8_i_5_n_0;
  wire d_i0_carry__8_i_6_n_0;
  wire d_i0_carry__8_i_7_n_0;
  wire d_i0_carry__8_n_1;
  wire d_i0_carry__8_n_2;
  wire d_i0_carry__8_n_3;
  wire d_i0_carry_i_1_n_0;
  wire d_i0_carry_i_2_n_0;
  wire d_i0_carry_i_3_n_0;
  wire d_i0_carry_i_4_n_0;
  wire d_i0_carry_n_0;
  wire d_i0_carry_n_1;
  wire d_i0_carry_n_2;
  wire d_i0_carry_n_3;
  wire [39:0]d_q0;
  wire d_q0_carry__0_i_1_n_0;
  wire d_q0_carry__0_i_2_n_0;
  wire d_q0_carry__0_i_3_n_0;
  wire d_q0_carry__0_i_4_n_0;
  wire d_q0_carry__0_n_0;
  wire d_q0_carry__0_n_1;
  wire d_q0_carry__0_n_2;
  wire d_q0_carry__0_n_3;
  wire d_q0_carry__1_i_1_n_0;
  wire d_q0_carry__1_i_2_n_0;
  wire d_q0_carry__1_i_3_n_0;
  wire d_q0_carry__1_i_4_n_0;
  wire d_q0_carry__1_n_0;
  wire d_q0_carry__1_n_1;
  wire d_q0_carry__1_n_2;
  wire d_q0_carry__1_n_3;
  wire d_q0_carry__2_i_1_n_0;
  wire d_q0_carry__2_i_2_n_0;
  wire d_q0_carry__2_i_3_n_0;
  wire d_q0_carry__2_i_4_n_0;
  wire d_q0_carry__2_i_5_n_0;
  wire d_q0_carry__2_i_6_n_0;
  wire d_q0_carry__2_i_7_n_0;
  wire d_q0_carry__2_i_8_n_0;
  wire d_q0_carry__2_i_9_n_0;
  wire d_q0_carry__2_n_0;
  wire d_q0_carry__2_n_1;
  wire d_q0_carry__2_n_2;
  wire d_q0_carry__2_n_3;
  wire d_q0_carry__3_i_1_n_0;
  wire d_q0_carry__3_i_2_n_0;
  wire d_q0_carry__3_i_3_n_0;
  wire d_q0_carry__3_i_4_n_0;
  wire d_q0_carry__3_i_5_n_0;
  wire d_q0_carry__3_i_6_n_0;
  wire d_q0_carry__3_i_7_n_0;
  wire d_q0_carry__3_i_8_n_0;
  wire d_q0_carry__3_n_0;
  wire d_q0_carry__3_n_1;
  wire d_q0_carry__3_n_2;
  wire d_q0_carry__3_n_3;
  wire d_q0_carry__4_i_1_n_0;
  wire d_q0_carry__4_i_2_n_0;
  wire d_q0_carry__4_i_3_n_0;
  wire d_q0_carry__4_i_4_n_0;
  wire d_q0_carry__4_i_5_n_0;
  wire d_q0_carry__4_i_6_n_0;
  wire d_q0_carry__4_i_7_n_0;
  wire d_q0_carry__4_i_8_n_0;
  wire d_q0_carry__4_n_0;
  wire d_q0_carry__4_n_1;
  wire d_q0_carry__4_n_2;
  wire d_q0_carry__4_n_3;
  wire d_q0_carry__5_i_1_n_0;
  wire d_q0_carry__5_i_2_n_0;
  wire d_q0_carry__5_i_3_n_0;
  wire d_q0_carry__5_i_4_n_0;
  wire d_q0_carry__5_i_5_n_0;
  wire d_q0_carry__5_i_6_n_0;
  wire d_q0_carry__5_i_7_n_0;
  wire d_q0_carry__5_i_8_n_0;
  wire d_q0_carry__5_n_0;
  wire d_q0_carry__5_n_1;
  wire d_q0_carry__5_n_2;
  wire d_q0_carry__5_n_3;
  wire d_q0_carry__6_i_1_n_0;
  wire d_q0_carry__6_i_2_n_0;
  wire d_q0_carry__6_i_3_n_0;
  wire d_q0_carry__6_i_4_n_0;
  wire d_q0_carry__6_i_5_n_0;
  wire d_q0_carry__6_i_6_n_0;
  wire d_q0_carry__6_i_7_n_0;
  wire d_q0_carry__6_i_8_n_0;
  wire d_q0_carry__6_n_0;
  wire d_q0_carry__6_n_1;
  wire d_q0_carry__6_n_2;
  wire d_q0_carry__6_n_3;
  wire d_q0_carry__7_i_1_n_0;
  wire d_q0_carry__7_i_2_n_0;
  wire d_q0_carry__7_i_3_n_0;
  wire d_q0_carry__7_i_4_n_0;
  wire d_q0_carry__7_i_5_n_0;
  wire d_q0_carry__7_i_6_n_0;
  wire d_q0_carry__7_i_7_n_0;
  wire d_q0_carry__7_i_8_n_0;
  wire d_q0_carry__7_n_0;
  wire d_q0_carry__7_n_1;
  wire d_q0_carry__7_n_2;
  wire d_q0_carry__7_n_3;
  wire d_q0_carry__8_i_1_n_0;
  wire d_q0_carry__8_i_2_n_0;
  wire d_q0_carry__8_i_3_n_0;
  wire d_q0_carry__8_i_4_n_0;
  wire d_q0_carry__8_i_5_n_0;
  wire d_q0_carry__8_i_6_n_0;
  wire d_q0_carry__8_i_7_n_0;
  wire d_q0_carry__8_n_1;
  wire d_q0_carry__8_n_2;
  wire d_q0_carry__8_n_3;
  wire d_q0_carry_i_1_n_0;
  wire d_q0_carry_i_2_n_0;
  wire d_q0_carry_i_3_n_0;
  wire d_q0_carry_i_4_n_0;
  wire d_q0_carry_n_0;
  wire d_q0_carry_n_1;
  wire d_q0_carry_n_2;
  wire d_q0_carry_n_3;
  wire dc_bypass;
  wire [4:0]dc_shift;
  wire fire;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__1_i_7_n_0;
  wire i__carry__1_i_8_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [31:0]m_axis_tdata;
  wire \m_axis_tdata[0]_i_1_n_0 ;
  wire \m_axis_tdata[10]_i_1_n_0 ;
  wire \m_axis_tdata[11]_i_1_n_0 ;
  wire \m_axis_tdata[12]_i_1_n_0 ;
  wire \m_axis_tdata[13]_i_1_n_0 ;
  wire \m_axis_tdata[1]_i_1_n_0 ;
  wire \m_axis_tdata[2]_i_1_n_0 ;
  wire \m_axis_tdata[31]_i_1_n_0 ;
  wire \m_axis_tdata[3]_i_1_n_0 ;
  wire \m_axis_tdata[4]_i_1_n_0 ;
  wire \m_axis_tdata[5]_i_1_n_0 ;
  wire \m_axis_tdata[6]_i_1_n_0 ;
  wire \m_axis_tdata[7]_i_1_n_0 ;
  wire \m_axis_tdata[8]_i_1_n_0 ;
  wire \m_axis_tdata[9]_i_1_n_0 ;
  wire m_axis_tlast;
  wire m_axis_tlast_i_1_n_0;
  wire m_axis_tready;
  wire m_axis_tvalid0;
  wire m_axis_tvalid0_carry__0_i_1_n_0;
  wire m_axis_tvalid0_carry__0_i_2_n_0;
  wire m_axis_tvalid0_carry__0_i_3_n_0;
  wire m_axis_tvalid0_carry__0_i_4_n_0;
  wire m_axis_tvalid0_carry__0_i_5_n_0;
  wire m_axis_tvalid0_carry__0_n_2;
  wire m_axis_tvalid0_carry__0_n_3;
  wire m_axis_tvalid0_carry_i_1_n_0;
  wire m_axis_tvalid0_carry_i_2_n_0;
  wire m_axis_tvalid0_carry_i_3_n_0;
  wire m_axis_tvalid0_carry_i_4_n_0;
  wire m_axis_tvalid0_carry_i_5_n_0;
  wire m_axis_tvalid0_carry_i_6_n_0;
  wire m_axis_tvalid0_carry_i_7_n_0;
  wire m_axis_tvalid0_carry_i_8_n_0;
  wire m_axis_tvalid0_carry_n_0;
  wire m_axis_tvalid0_carry_n_1;
  wire m_axis_tvalid0_carry_n_2;
  wire m_axis_tvalid0_carry_n_3;
  wire m_axis_tvalid_i_1_n_0;
  wire m_axis_tvalid_reg_0;
  wire ovf0_carry__0_i_1_n_0;
  wire ovf0_carry__0_i_2_n_0;
  wire ovf0_carry__0_i_3_n_0;
  wire ovf0_carry__0_i_4_n_0;
  wire ovf0_carry__0_i_5_n_0;
  wire ovf0_carry__0_i_6_n_0;
  wire ovf0_carry__0_i_7_n_0;
  wire ovf0_carry__0_i_8_n_0;
  wire ovf0_carry__0_n_0;
  wire ovf0_carry__0_n_1;
  wire ovf0_carry__0_n_2;
  wire ovf0_carry__0_n_3;
  wire ovf0_carry__1_i_1_n_0;
  wire ovf0_carry__1_i_2_n_0;
  wire ovf0_carry__1_i_3_n_0;
  wire ovf0_carry__1_i_4_n_0;
  wire ovf0_carry__1_i_5_n_0;
  wire ovf0_carry__1_i_6_n_0;
  wire ovf0_carry__1_i_7_n_0;
  wire ovf0_carry__1_i_8_n_0;
  wire ovf0_carry__1_n_0;
  wire ovf0_carry__1_n_1;
  wire ovf0_carry__1_n_2;
  wire ovf0_carry__1_n_3;
  wire ovf0_carry__2_i_1_n_0;
  wire ovf0_carry__2_i_2_n_0;
  wire ovf0_carry_i_1_n_0;
  wire ovf0_carry_i_2_n_0;
  wire ovf0_carry_i_3_n_0;
  wire ovf0_carry_i_4_n_0;
  wire ovf0_carry_i_5_n_0;
  wire ovf0_carry_i_6_n_0;
  wire ovf0_carry_i_7_n_0;
  wire ovf0_carry_i_8_n_0;
  wire ovf0_carry_n_0;
  wire ovf0_carry_n_1;
  wire ovf0_carry_n_2;
  wire ovf0_carry_n_3;
  wire ovf1_carry__0_n_0;
  wire ovf1_carry__0_n_1;
  wire ovf1_carry__0_n_2;
  wire ovf1_carry__0_n_3;
  wire ovf1_carry__1_n_0;
  wire ovf1_carry__1_n_1;
  wire ovf1_carry__1_n_2;
  wire ovf1_carry__1_n_3;
  wire ovf1_carry_i_1__0_n_0;
  wire ovf1_carry_i_1__1_n_0;
  wire ovf1_carry_i_1__2_n_0;
  wire ovf1_carry_i_1_n_0;
  wire ovf1_carry_i_2__0_n_0;
  wire ovf1_carry_i_2__1_n_0;
  wire ovf1_carry_i_2__2_n_0;
  wire ovf1_carry_i_2_n_0;
  wire ovf1_carry_i_3__0_n_0;
  wire ovf1_carry_i_3__1_n_0;
  wire ovf1_carry_i_3_n_0;
  wire ovf1_carry_i_4__0_n_0;
  wire ovf1_carry_i_4__1_n_0;
  wire ovf1_carry_i_4_n_0;
  wire ovf1_carry_i_5__0_n_0;
  wire ovf1_carry_i_5__1_n_0;
  wire ovf1_carry_i_5_n_0;
  wire ovf1_carry_i_6__0_n_0;
  wire ovf1_carry_i_6__1_n_0;
  wire ovf1_carry_i_6_n_0;
  wire ovf1_carry_i_7__0_n_0;
  wire ovf1_carry_i_7__1_n_0;
  wire ovf1_carry_i_7_n_0;
  wire ovf1_carry_i_8__0_n_0;
  wire ovf1_carry_i_8__1_n_0;
  wire ovf1_carry_i_8_n_0;
  wire ovf1_carry_n_0;
  wire ovf1_carry_n_1;
  wire ovf1_carry_n_2;
  wire ovf1_carry_n_3;
  wire ovf2_carry__0_i_1_n_0;
  wire ovf2_carry__0_i_2_n_0;
  wire ovf2_carry__0_i_3_n_0;
  wire ovf2_carry__0_i_4_n_0;
  wire ovf2_carry__0_i_5_n_0;
  wire ovf2_carry__0_i_6_n_0;
  wire ovf2_carry__0_i_7_n_0;
  wire ovf2_carry__0_i_8_n_0;
  wire ovf2_carry__0_n_0;
  wire ovf2_carry__0_n_1;
  wire ovf2_carry__0_n_2;
  wire ovf2_carry__0_n_3;
  wire ovf2_carry__1_i_1_n_0;
  wire ovf2_carry__1_i_2_n_0;
  wire ovf2_carry__1_i_3_n_0;
  wire ovf2_carry__1_i_4_n_0;
  wire ovf2_carry__1_i_5_n_0;
  wire ovf2_carry__1_i_6_n_0;
  wire ovf2_carry__1_i_7_n_0;
  wire ovf2_carry__1_i_8_n_0;
  wire ovf2_carry__1_n_0;
  wire ovf2_carry__1_n_1;
  wire ovf2_carry__1_n_2;
  wire ovf2_carry__1_n_3;
  wire ovf2_carry__2_i_1_n_0;
  wire ovf2_carry__2_i_2_n_0;
  wire ovf2_carry_i_1_n_0;
  wire ovf2_carry_i_2_n_0;
  wire ovf2_carry_i_3_n_0;
  wire ovf2_carry_i_4_n_0;
  wire ovf2_carry_i_5_n_0;
  wire ovf2_carry_i_6_n_0;
  wire ovf2_carry_i_7_n_0;
  wire ovf2_carry_i_8_n_0;
  wire ovf2_carry_n_0;
  wire ovf2_carry_n_1;
  wire ovf2_carry_n_2;
  wire ovf2_carry_n_3;
  wire \ovf2_inferred__0/i__carry__0_n_0 ;
  wire \ovf2_inferred__0/i__carry__0_n_1 ;
  wire \ovf2_inferred__0/i__carry__0_n_2 ;
  wire \ovf2_inferred__0/i__carry__0_n_3 ;
  wire \ovf2_inferred__0/i__carry__1_n_0 ;
  wire \ovf2_inferred__0/i__carry__1_n_1 ;
  wire \ovf2_inferred__0/i__carry__1_n_2 ;
  wire \ovf2_inferred__0/i__carry__1_n_3 ;
  wire \ovf2_inferred__0/i__carry_n_0 ;
  wire \ovf2_inferred__0/i__carry_n_1 ;
  wire \ovf2_inferred__0/i__carry_n_2 ;
  wire \ovf2_inferred__0/i__carry_n_3 ;
  wire [31:14]p_1_in;
  wire pos0_carry__0_i_1_n_0;
  wire pos0_carry__0_n_3;
  wire pos0_carry_i_10_n_0;
  wire pos0_carry_i_11_n_0;
  wire pos0_carry_i_12_n_0;
  wire pos0_carry_i_13_n_0;
  wire pos0_carry_i_14_n_0;
  wire pos0_carry_i_15_n_0;
  wire pos0_carry_i_16_n_0;
  wire pos0_carry_i_17_n_0;
  wire pos0_carry_i_18_n_0;
  wire pos0_carry_i_1_n_0;
  wire pos0_carry_i_2_n_0;
  wire pos0_carry_i_3_n_0;
  wire pos0_carry_i_4_n_0;
  wire pos0_carry_i_5_n_2;
  wire pos0_carry_i_5_n_3;
  wire pos0_carry_i_6_n_0;
  wire pos0_carry_i_6_n_1;
  wire pos0_carry_i_6_n_2;
  wire pos0_carry_i_6_n_3;
  wire pos0_carry_i_7_n_0;
  wire pos0_carry_i_7_n_1;
  wire pos0_carry_i_7_n_2;
  wire pos0_carry_i_7_n_3;
  wire pos0_carry_i_8_n_0;
  wire pos0_carry_i_9_n_0;
  wire pos0_carry_n_0;
  wire pos0_carry_n_1;
  wire pos0_carry_n_2;
  wire pos0_carry_n_3;
  wire [12:1]pos1;
  wire \pos[0]_i_1_n_0 ;
  wire \pos[0]_i_2_n_0 ;
  wire \pos[0]_i_4_n_0 ;
  wire \pos[0]_i_5_n_0 ;
  wire \pos[0]_i_6_n_0 ;
  wire \pos[0]_i_7_n_0 ;
  wire [12:0]pos_reg;
  wire \pos_reg[0]_i_3_n_0 ;
  wire \pos_reg[0]_i_3_n_1 ;
  wire \pos_reg[0]_i_3_n_2 ;
  wire \pos_reg[0]_i_3_n_3 ;
  wire \pos_reg[0]_i_3_n_4 ;
  wire \pos_reg[0]_i_3_n_5 ;
  wire \pos_reg[0]_i_3_n_6 ;
  wire \pos_reg[0]_i_3_n_7 ;
  wire \pos_reg[12]_i_1_n_7 ;
  wire \pos_reg[4]_i_1_n_0 ;
  wire \pos_reg[4]_i_1_n_1 ;
  wire \pos_reg[4]_i_1_n_2 ;
  wire \pos_reg[4]_i_1_n_3 ;
  wire \pos_reg[4]_i_1_n_4 ;
  wire \pos_reg[4]_i_1_n_5 ;
  wire \pos_reg[4]_i_1_n_6 ;
  wire \pos_reg[4]_i_1_n_7 ;
  wire \pos_reg[8]_i_1_n_0 ;
  wire \pos_reg[8]_i_1_n_1 ;
  wire \pos_reg[8]_i_1_n_2 ;
  wire \pos_reg[8]_i_1_n_3 ;
  wire \pos_reg[8]_i_1_n_4 ;
  wire \pos_reg[8]_i_1_n_5 ;
  wire \pos_reg[8]_i_1_n_6 ;
  wire \pos_reg[8]_i_1_n_7 ;
  wire [31:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire sat;
  wire sat161;
  wire sat1610_in;
  wire sat1611_in;
  wire sat1612_in;
  wire [13:0]sat16_return;
  wire sat_i_1_n_0;
  wire sat_i_2_n_0;
  wire \skip_cnt[0]_i_1_n_0 ;
  wire \skip_cnt[0]_i_3_n_0 ;
  wire \skip_cnt[0]_i_4_n_0 ;
  wire \skip_cnt[0]_i_5_n_0 ;
  wire \skip_cnt[0]_i_6_n_0 ;
  wire \skip_cnt[0]_i_7_n_0 ;
  wire \skip_cnt[0]_i_8_n_0 ;
  wire \skip_cnt[12]_i_2_n_0 ;
  wire \skip_cnt[12]_i_3_n_0 ;
  wire \skip_cnt[12]_i_4_n_0 ;
  wire \skip_cnt[12]_i_5_n_0 ;
  wire \skip_cnt[4]_i_2_n_0 ;
  wire \skip_cnt[4]_i_3_n_0 ;
  wire \skip_cnt[4]_i_4_n_0 ;
  wire \skip_cnt[4]_i_5_n_0 ;
  wire \skip_cnt[8]_i_2_n_0 ;
  wire \skip_cnt[8]_i_3_n_0 ;
  wire \skip_cnt[8]_i_4_n_0 ;
  wire \skip_cnt[8]_i_5_n_0 ;
  wire [15:0]skip_cnt_reg;
  wire \skip_cnt_reg[0]_i_2_n_0 ;
  wire \skip_cnt_reg[0]_i_2_n_1 ;
  wire \skip_cnt_reg[0]_i_2_n_2 ;
  wire \skip_cnt_reg[0]_i_2_n_3 ;
  wire \skip_cnt_reg[0]_i_2_n_4 ;
  wire \skip_cnt_reg[0]_i_2_n_5 ;
  wire \skip_cnt_reg[0]_i_2_n_6 ;
  wire \skip_cnt_reg[0]_i_2_n_7 ;
  wire \skip_cnt_reg[12]_i_1_n_1 ;
  wire \skip_cnt_reg[12]_i_1_n_2 ;
  wire \skip_cnt_reg[12]_i_1_n_3 ;
  wire \skip_cnt_reg[12]_i_1_n_4 ;
  wire \skip_cnt_reg[12]_i_1_n_5 ;
  wire \skip_cnt_reg[12]_i_1_n_6 ;
  wire \skip_cnt_reg[12]_i_1_n_7 ;
  wire \skip_cnt_reg[4]_i_1_n_0 ;
  wire \skip_cnt_reg[4]_i_1_n_1 ;
  wire \skip_cnt_reg[4]_i_1_n_2 ;
  wire \skip_cnt_reg[4]_i_1_n_3 ;
  wire \skip_cnt_reg[4]_i_1_n_4 ;
  wire \skip_cnt_reg[4]_i_1_n_5 ;
  wire \skip_cnt_reg[4]_i_1_n_6 ;
  wire \skip_cnt_reg[4]_i_1_n_7 ;
  wire \skip_cnt_reg[8]_i_1_n_0 ;
  wire \skip_cnt_reg[8]_i_1_n_1 ;
  wire \skip_cnt_reg[8]_i_1_n_2 ;
  wire \skip_cnt_reg[8]_i_1_n_3 ;
  wire \skip_cnt_reg[8]_i_1_n_4 ;
  wire \skip_cnt_reg[8]_i_1_n_5 ;
  wire \skip_cnt_reg[8]_i_1_n_6 ;
  wire \skip_cnt_reg[8]_i_1_n_7 ;
  wire [15:0]start_skip;
  wire [31:0]sym_count;
  wire \sym_count[31]_i_1_n_0 ;
  wire \sym_count[3]_i_2_n_0 ;
  wire \sym_count_reg[11]_i_1_n_0 ;
  wire \sym_count_reg[11]_i_1_n_1 ;
  wire \sym_count_reg[11]_i_1_n_2 ;
  wire \sym_count_reg[11]_i_1_n_3 ;
  wire \sym_count_reg[11]_i_1_n_4 ;
  wire \sym_count_reg[11]_i_1_n_5 ;
  wire \sym_count_reg[11]_i_1_n_6 ;
  wire \sym_count_reg[11]_i_1_n_7 ;
  wire \sym_count_reg[15]_i_1_n_0 ;
  wire \sym_count_reg[15]_i_1_n_1 ;
  wire \sym_count_reg[15]_i_1_n_2 ;
  wire \sym_count_reg[15]_i_1_n_3 ;
  wire \sym_count_reg[15]_i_1_n_4 ;
  wire \sym_count_reg[15]_i_1_n_5 ;
  wire \sym_count_reg[15]_i_1_n_6 ;
  wire \sym_count_reg[15]_i_1_n_7 ;
  wire \sym_count_reg[19]_i_1_n_0 ;
  wire \sym_count_reg[19]_i_1_n_1 ;
  wire \sym_count_reg[19]_i_1_n_2 ;
  wire \sym_count_reg[19]_i_1_n_3 ;
  wire \sym_count_reg[19]_i_1_n_4 ;
  wire \sym_count_reg[19]_i_1_n_5 ;
  wire \sym_count_reg[19]_i_1_n_6 ;
  wire \sym_count_reg[19]_i_1_n_7 ;
  wire \sym_count_reg[23]_i_1_n_0 ;
  wire \sym_count_reg[23]_i_1_n_1 ;
  wire \sym_count_reg[23]_i_1_n_2 ;
  wire \sym_count_reg[23]_i_1_n_3 ;
  wire \sym_count_reg[23]_i_1_n_4 ;
  wire \sym_count_reg[23]_i_1_n_5 ;
  wire \sym_count_reg[23]_i_1_n_6 ;
  wire \sym_count_reg[23]_i_1_n_7 ;
  wire \sym_count_reg[27]_i_1_n_0 ;
  wire \sym_count_reg[27]_i_1_n_1 ;
  wire \sym_count_reg[27]_i_1_n_2 ;
  wire \sym_count_reg[27]_i_1_n_3 ;
  wire \sym_count_reg[27]_i_1_n_4 ;
  wire \sym_count_reg[27]_i_1_n_5 ;
  wire \sym_count_reg[27]_i_1_n_6 ;
  wire \sym_count_reg[27]_i_1_n_7 ;
  wire \sym_count_reg[31]_i_2_n_1 ;
  wire \sym_count_reg[31]_i_2_n_2 ;
  wire \sym_count_reg[31]_i_2_n_3 ;
  wire \sym_count_reg[31]_i_2_n_4 ;
  wire \sym_count_reg[31]_i_2_n_5 ;
  wire \sym_count_reg[31]_i_2_n_6 ;
  wire \sym_count_reg[31]_i_2_n_7 ;
  wire \sym_count_reg[3]_i_1_n_0 ;
  wire \sym_count_reg[3]_i_1_n_1 ;
  wire \sym_count_reg[3]_i_1_n_2 ;
  wire \sym_count_reg[3]_i_1_n_3 ;
  wire \sym_count_reg[3]_i_1_n_4 ;
  wire \sym_count_reg[3]_i_1_n_5 ;
  wire \sym_count_reg[3]_i_1_n_6 ;
  wire \sym_count_reg[3]_i_1_n_7 ;
  wire \sym_count_reg[7]_i_1_n_0 ;
  wire \sym_count_reg[7]_i_1_n_1 ;
  wire \sym_count_reg[7]_i_1_n_2 ;
  wire \sym_count_reg[7]_i_1_n_3 ;
  wire \sym_count_reg[7]_i_1_n_4 ;
  wire \sym_count_reg[7]_i_1_n_5 ;
  wire \sym_count_reg[7]_i_1_n_6 ;
  wire \sym_count_reg[7]_i_1_n_7 ;
  wire [3:3]NLW_acc_i0__0_carry__8_CO_UNCONNECTED;
  wire [3:3]NLW_acc_q0__0_carry__8_CO_UNCONNECTED;
  wire [3:3]NLW_d_i0_carry__8_CO_UNCONNECTED;
  wire [3:3]NLW_d_q0_carry__8_CO_UNCONNECTED;
  wire [3:0]NLW_m_axis_tvalid0_carry_O_UNCONNECTED;
  wire [3:3]NLW_m_axis_tvalid0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_m_axis_tvalid0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_ovf0_carry_O_UNCONNECTED;
  wire [3:0]NLW_ovf0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_ovf0_carry__1_O_UNCONNECTED;
  wire [3:1]NLW_ovf0_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_ovf0_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_ovf1_carry_O_UNCONNECTED;
  wire [3:0]NLW_ovf1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_ovf1_carry__1_O_UNCONNECTED;
  wire [3:1]NLW_ovf1_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_ovf1_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_ovf2_carry_O_UNCONNECTED;
  wire [3:0]NLW_ovf2_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_ovf2_carry__1_O_UNCONNECTED;
  wire [3:1]NLW_ovf2_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_ovf2_carry__2_O_UNCONNECTED;
  wire [3:0]\NLW_ovf2_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_ovf2_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_ovf2_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:1]\NLW_ovf2_inferred__0/i__carry__2_CO_UNCONNECTED ;
  wire [3:0]\NLW_ovf2_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:0]NLW_pos0_carry_O_UNCONNECTED;
  wire [3:1]NLW_pos0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_pos0_carry__0_O_UNCONNECTED;
  wire [2:2]NLW_pos0_carry_i_5_CO_UNCONNECTED;
  wire [3:3]NLW_pos0_carry_i_5_O_UNCONNECTED;
  wire [3:0]\NLW_pos_reg[12]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_pos_reg[12]_i_1_O_UNCONNECTED ;
  wire [3:3]\NLW_skip_cnt_reg[12]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_sym_count_reg[31]_i_2_CO_UNCONNECTED ;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry
       (.CI(1'b0),
        .CO({acc_i0__0_carry_n_0,acc_i0__0_carry_n_1,acc_i0__0_carry_n_2,acc_i0__0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry_i_1_n_0,acc_i0__0_carry_i_2_n_0,acc_i0__0_carry_i_3_n_0,acc_i0__0_carry_i_4_n_0}),
        .O({acc_i0__0_carry_n_4,acc_i0__0_carry_n_5,acc_i0__0_carry_n_6,acc_i0__0_carry_n_7}),
        .S({acc_i0__0_carry_i_5_n_0,acc_i0__0_carry_i_6_n_0,acc_i0__0_carry_i_7_n_0,acc_i0__0_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__0
       (.CI(acc_i0__0_carry_n_0),
        .CO({acc_i0__0_carry__0_n_0,acc_i0__0_carry__0_n_1,acc_i0__0_carry__0_n_2,acc_i0__0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__0_i_1_n_0,acc_i0__0_carry__0_i_2_n_0,acc_i0__0_carry__0_i_3_n_0,acc_i0__0_carry__0_i_4_n_0}),
        .O({acc_i0__0_carry__0_n_4,acc_i0__0_carry__0_n_5,acc_i0__0_carry__0_n_6,acc_i0__0_carry__0_n_7}),
        .S({acc_i0__0_carry__0_i_5_n_0,acc_i0__0_carry__0_i_6_n_0,acc_i0__0_carry__0_i_7_n_0,acc_i0__0_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__0_i_1
       (.I0(acc_i0__0_carry__0_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_10_n_0),
        .I3(acc_i[6]),
        .I4(s_axis_tdata[6]),
        .O(acc_i0__0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__0_i_10
       (.I0(acc_i0__0_carry_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry_i_23_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry_i_16_n_0),
        .I5(acc_i0__0_carry__0_i_15_n_0),
        .O(acc_i0__0_carry__0_i_10_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__0_i_11
       (.I0(acc_i0__0_carry_i_19_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry_i_18_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry_i_20_n_0),
        .I5(acc_i0__0_carry__0_i_13_n_0),
        .O(acc_i0__0_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__0_i_12
       (.I0(acc_i0__0_carry_i_16_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__0_i_15_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry_i_23_n_0),
        .I5(acc_i0__0_carry__0_i_16_n_0),
        .O(acc_i0__0_carry__0_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__0_i_13
       (.I0(acc_i[35]),
        .I1(acc_i[19]),
        .I2(dc_shift[3]),
        .I3(acc_i[27]),
        .I4(dc_shift[4]),
        .I5(acc_i[11]),
        .O(acc_i0__0_carry__0_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__0_i_14
       (.I0(acc_i[37]),
        .I1(acc_i[21]),
        .I2(dc_shift[3]),
        .I3(acc_i[29]),
        .I4(dc_shift[4]),
        .I5(acc_i[13]),
        .O(acc_i0__0_carry__0_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__0_i_15
       (.I0(acc_i[36]),
        .I1(acc_i[20]),
        .I2(dc_shift[3]),
        .I3(acc_i[28]),
        .I4(dc_shift[4]),
        .I5(acc_i[12]),
        .O(acc_i0__0_carry__0_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__0_i_16
       (.I0(acc_i[38]),
        .I1(acc_i[22]),
        .I2(dc_shift[3]),
        .I3(acc_i[30]),
        .I4(dc_shift[4]),
        .I5(acc_i[14]),
        .O(acc_i0__0_carry__0_i_16_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__0_i_2
       (.I0(acc_i0__0_carry__0_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_11_n_0),
        .I3(acc_i[5]),
        .I4(s_axis_tdata[5]),
        .O(acc_i0__0_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__0_i_3
       (.I0(acc_i0__0_carry__0_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry_i_12_n_0),
        .I3(acc_i[4]),
        .I4(s_axis_tdata[4]),
        .O(acc_i0__0_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE2E200)) 
    acc_i0__0_carry__0_i_4
       (.I0(acc_i0__0_carry_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry_i_12_n_0),
        .I3(acc_i[3]),
        .I4(s_axis_tdata[3]),
        .O(acc_i0__0_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__0_i_5
       (.I0(acc_i0__0_carry__0_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_9_n_0),
        .I3(acc_i0__0_carry__0_i_1_n_0),
        .I4(s_axis_tdata[7]),
        .I5(acc_i[7]),
        .O(acc_i0__0_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__0_i_6
       (.I0(acc_i0__0_carry__0_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_10_n_0),
        .I3(acc_i0__0_carry__0_i_2_n_0),
        .I4(s_axis_tdata[6]),
        .I5(acc_i[6]),
        .O(acc_i0__0_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__0_i_7
       (.I0(acc_i0__0_carry__0_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_11_n_0),
        .I3(acc_i0__0_carry__0_i_3_n_0),
        .I4(s_axis_tdata[5]),
        .I5(acc_i[5]),
        .O(acc_i0__0_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__0_i_8
       (.I0(acc_i0__0_carry__0_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry_i_12_n_0),
        .I3(acc_i0__0_carry__0_i_4_n_0),
        .I4(s_axis_tdata[4]),
        .I5(acc_i[4]),
        .O(acc_i0__0_carry__0_i_8_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__0_i_9
       (.I0(acc_i0__0_carry_i_20_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__0_i_13_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry_i_18_n_0),
        .I5(acc_i0__0_carry__0_i_14_n_0),
        .O(acc_i0__0_carry__0_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__1
       (.CI(acc_i0__0_carry__0_n_0),
        .CO({acc_i0__0_carry__1_n_0,acc_i0__0_carry__1_n_1,acc_i0__0_carry__1_n_2,acc_i0__0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__1_i_1_n_0,acc_i0__0_carry__1_i_2_n_0,acc_i0__0_carry__1_i_3_n_0,acc_i0__0_carry__1_i_4_n_0}),
        .O({acc_i0__0_carry__1_n_4,acc_i0__0_carry__1_n_5,acc_i0__0_carry__1_n_6,acc_i0__0_carry__1_n_7}),
        .S({acc_i0__0_carry__1_i_5_n_0,acc_i0__0_carry__1_i_6_n_0,acc_i0__0_carry__1_i_7_n_0,acc_i0__0_carry__1_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__1_i_1
       (.I0(acc_i0__0_carry__1_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_10_n_0),
        .I3(acc_i[10]),
        .I4(s_axis_tdata[10]),
        .O(acc_i0__0_carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__1_i_10
       (.I0(acc_i0__0_carry_i_23_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__0_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry__0_i_15_n_0),
        .I5(acc_i0__0_carry__1_i_15_n_0),
        .O(acc_i0__0_carry__1_i_10_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__1_i_11
       (.I0(acc_i0__0_carry_i_18_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__0_i_14_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry__0_i_13_n_0),
        .I5(acc_i0__0_carry__1_i_13_n_0),
        .O(acc_i0__0_carry__1_i_11_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__1_i_12
       (.I0(acc_i0__0_carry__0_i_15_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__1_i_15_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry__0_i_16_n_0),
        .I5(acc_i0__0_carry__1_i_16_n_0),
        .O(acc_i0__0_carry__1_i_12_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_i0__0_carry__1_i_13
       (.I0(acc_i[23]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[31]),
        .I4(dc_shift[4]),
        .I5(acc_i[15]),
        .O(acc_i0__0_carry__1_i_13_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_i0__0_carry__1_i_14
       (.I0(acc_i[25]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[33]),
        .I4(dc_shift[4]),
        .I5(acc_i[17]),
        .O(acc_i0__0_carry__1_i_14_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_i0__0_carry__1_i_15
       (.I0(acc_i[24]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[32]),
        .I4(dc_shift[4]),
        .I5(acc_i[16]),
        .O(acc_i0__0_carry__1_i_15_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_i0__0_carry__1_i_16
       (.I0(acc_i[26]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[34]),
        .I4(dc_shift[4]),
        .I5(acc_i[18]),
        .O(acc_i0__0_carry__1_i_16_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__1_i_2
       (.I0(acc_i0__0_carry__1_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_11_n_0),
        .I3(acc_i[9]),
        .I4(s_axis_tdata[9]),
        .O(acc_i0__0_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__1_i_3
       (.I0(acc_i0__0_carry__1_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_12_n_0),
        .I3(acc_i[8]),
        .I4(s_axis_tdata[8]),
        .O(acc_i0__0_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__1_i_4
       (.I0(acc_i0__0_carry__0_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_9_n_0),
        .I3(acc_i[7]),
        .I4(s_axis_tdata[7]),
        .O(acc_i0__0_carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__1_i_5
       (.I0(acc_i0__0_carry__1_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_9_n_0),
        .I3(acc_i0__0_carry__1_i_1_n_0),
        .I4(s_axis_tdata[11]),
        .I5(acc_i[11]),
        .O(acc_i0__0_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__1_i_6
       (.I0(acc_i0__0_carry__1_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_10_n_0),
        .I3(acc_i0__0_carry__1_i_2_n_0),
        .I4(s_axis_tdata[10]),
        .I5(acc_i[10]),
        .O(acc_i0__0_carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__1_i_7
       (.I0(acc_i0__0_carry__1_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_11_n_0),
        .I3(acc_i0__0_carry__1_i_3_n_0),
        .I4(s_axis_tdata[9]),
        .I5(acc_i[9]),
        .O(acc_i0__0_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__1_i_8
       (.I0(acc_i0__0_carry__1_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_12_n_0),
        .I3(acc_i0__0_carry__1_i_4_n_0),
        .I4(s_axis_tdata[8]),
        .I5(acc_i[8]),
        .O(acc_i0__0_carry__1_i_8_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__1_i_9
       (.I0(acc_i0__0_carry__0_i_13_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__1_i_13_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry__0_i_14_n_0),
        .I5(acc_i0__0_carry__1_i_14_n_0),
        .O(acc_i0__0_carry__1_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__2
       (.CI(acc_i0__0_carry__1_n_0),
        .CO({acc_i0__0_carry__2_n_0,acc_i0__0_carry__2_n_1,acc_i0__0_carry__2_n_2,acc_i0__0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__2_i_1_n_0,acc_i0__0_carry__2_i_2_n_0,acc_i0__0_carry__2_i_3_n_0,acc_i0__0_carry__2_i_4_n_0}),
        .O({acc_i0__0_carry__2_n_4,acc_i0__0_carry__2_n_5,acc_i0__0_carry__2_n_6,acc_i0__0_carry__2_n_7}),
        .S({acc_i0__0_carry__2_i_5_n_0,acc_i0__0_carry__2_i_6_n_0,acc_i0__0_carry__2_i_7_n_0,acc_i0__0_carry__2_i_8_n_0}));
  LUT3 #(
    .INIT(8'h69)) 
    acc_i0__0_carry__2_i_1
       (.I0(acc_i[15]),
        .I1(s_axis_tdata[15]),
        .I2(acc_i0__0_carry__2_i_9_n_0),
        .O(acc_i0__0_carry__2_i_1_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__2_i_10
       (.I0(acc_i0__0_carry__0_i_16_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__1_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry__1_i_15_n_0),
        .I5(acc_i0__0_carry__2_i_13_n_0),
        .O(acc_i0__0_carry__2_i_10_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry__2_i_11
       (.I0(acc_i0__0_carry__0_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry__1_i_14_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry__1_i_13_n_0),
        .I5(acc_i0__0_carry__2_i_14_n_0),
        .O(acc_i0__0_carry__2_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h74)) 
    acc_i0__0_carry__2_i_12
       (.I0(d_i0_carry__2_i_7_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__2_i_10_n_0),
        .O(acc_i0__0_carry__2_i_12_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_i0__0_carry__2_i_13
       (.I0(acc_i[28]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[36]),
        .I4(dc_shift[4]),
        .I5(acc_i[20]),
        .O(acc_i0__0_carry__2_i_13_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_i0__0_carry__2_i_14
       (.I0(acc_i[27]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[35]),
        .I4(dc_shift[4]),
        .I5(acc_i[19]),
        .O(acc_i0__0_carry__2_i_14_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__2_i_2
       (.I0(acc_i0__0_carry__2_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__2_i_11_n_0),
        .I3(acc_i[13]),
        .I4(s_axis_tdata[13]),
        .O(acc_i0__0_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__2_i_3
       (.I0(acc_i0__0_carry__2_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_12_n_0),
        .I3(acc_i[12]),
        .I4(s_axis_tdata[12]),
        .O(acc_i0__0_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_i0__0_carry__2_i_4
       (.I0(acc_i0__0_carry__1_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_9_n_0),
        .I3(acc_i[11]),
        .I4(s_axis_tdata[11]),
        .O(acc_i0__0_carry__2_i_4_n_0));
  LUT6 #(
    .INIT(64'h9696966996696969)) 
    acc_i0__0_carry__2_i_5
       (.I0(acc_i0__0_carry__2_i_9_n_0),
        .I1(s_axis_tdata[15]),
        .I2(acc_i[15]),
        .I3(s_axis_tdata[14]),
        .I4(acc_i[14]),
        .I5(acc_i0__0_carry__2_i_12_n_0),
        .O(acc_i0__0_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    acc_i0__0_carry__2_i_6
       (.I0(acc_i0__0_carry__2_i_2_n_0),
        .I1(s_axis_tdata[14]),
        .I2(acc_i[14]),
        .I3(acc_i0__0_carry__2_i_12_n_0),
        .O(acc_i0__0_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__2_i_7
       (.I0(acc_i0__0_carry__2_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__2_i_11_n_0),
        .I3(acc_i0__0_carry__2_i_3_n_0),
        .I4(s_axis_tdata[13]),
        .I5(acc_i[13]),
        .O(acc_i0__0_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_i0__0_carry__2_i_8
       (.I0(acc_i0__0_carry__2_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_12_n_0),
        .I3(acc_i0__0_carry__2_i_4_n_0),
        .I4(s_axis_tdata[12]),
        .I5(acc_i[12]),
        .O(acc_i0__0_carry__2_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__2_i_9
       (.I0(d_i0_carry__2_i_6_n_0),
        .I1(dc_shift[0]),
        .I2(d_i0_carry__2_i_7_n_0),
        .O(acc_i0__0_carry__2_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__3
       (.CI(acc_i0__0_carry__2_n_0),
        .CO({acc_i0__0_carry__3_n_0,acc_i0__0_carry__3_n_1,acc_i0__0_carry__3_n_2,acc_i0__0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__3_i_1_n_0,acc_i0__0_carry__3_i_2_n_0,acc_i0__0_carry__3_i_3_n_0,acc_i0__0_carry__3_i_4_n_0}),
        .O({acc_i0__0_carry__3_n_4,acc_i0__0_carry__3_n_5,acc_i0__0_carry__3_n_6,acc_i0__0_carry__3_n_7}),
        .S({acc_i0__0_carry__3_i_5_n_0,acc_i0__0_carry__3_i_6_n_0,acc_i0__0_carry__3_i_7_n_0,acc_i0__0_carry__3_i_8_n_0}));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__3_i_1
       (.I0(acc_i0__0_carry__3_i_9_n_0),
        .I1(acc_i[18]),
        .I2(acc_i0__0_carry__3_i_10_n_0),
        .I3(acc_i[17]),
        .O(acc_i0__0_carry__3_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__3_i_10
       (.I0(acc_i0__0_carry__3_i_14_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__3_i_15_n_0),
        .O(acc_i0__0_carry__3_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__3_i_11
       (.I0(acc_i0__0_carry__3_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(d_i0_carry__2_i_6_n_0),
        .O(acc_i0__0_carry__3_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__3_i_12
       (.I0(acc_i0__0_carry__3_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__3_i_13_n_0),
        .O(acc_i0__0_carry__3_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__3_i_13
       (.I0(acc_i0__0_carry__3_i_17_n_0),
        .I1(d_i0_carry__2_i_9_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__3_i_18_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__2_i_14_n_0),
        .O(acc_i0__0_carry__3_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__3_i_14
       (.I0(acc_i0__0_carry__3_i_19_n_0),
        .I1(acc_i0__0_carry__2_i_13_n_0),
        .I2(dc_shift[1]),
        .I3(d_i0_carry__2_i_8_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__1_i_16_n_0),
        .O(acc_i0__0_carry__3_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__3_i_15
       (.I0(acc_i0__0_carry__3_i_18_n_0),
        .I1(acc_i0__0_carry__2_i_14_n_0),
        .I2(dc_shift[1]),
        .I3(d_i0_carry__2_i_9_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__1_i_14_n_0),
        .O(acc_i0__0_carry__3_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__3_i_16
       (.I0(acc_i0__0_carry__3_i_20_n_0),
        .I1(d_i0_carry__2_i_8_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__3_i_19_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__2_i_13_n_0),
        .O(acc_i0__0_carry__3_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__3_i_17
       (.I0(acc_i[33]),
        .I1(dc_shift[3]),
        .I2(acc_i[25]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__3_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__3_i_18
       (.I0(acc_i[31]),
        .I1(dc_shift[3]),
        .I2(acc_i[23]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__3_i_18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__3_i_19
       (.I0(acc_i[32]),
        .I1(dc_shift[3]),
        .I2(acc_i[24]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__3_i_19_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__3_i_2
       (.I0(acc_i0__0_carry__3_i_10_n_0),
        .I1(acc_i[17]),
        .I2(acc_i0__0_carry__3_i_11_n_0),
        .I3(acc_i[16]),
        .O(acc_i0__0_carry__3_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__3_i_20
       (.I0(acc_i[34]),
        .I1(dc_shift[3]),
        .I2(acc_i[26]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__3_i_20_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__3_i_3
       (.I0(acc_i0__0_carry__3_i_11_n_0),
        .I1(acc_i[16]),
        .I2(s_axis_tdata[15]),
        .I3(acc_i[15]),
        .O(acc_i0__0_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h06)) 
    acc_i0__0_carry__3_i_4
       (.I0(acc_i[15]),
        .I1(s_axis_tdata[15]),
        .I2(acc_i0__0_carry__2_i_9_n_0),
        .O(acc_i0__0_carry__3_i_4_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__3_i_5
       (.I0(acc_i0__0_carry__3_i_12_n_0),
        .I1(acc_i[19]),
        .I2(acc_i0__0_carry__3_i_9_n_0),
        .I3(acc_i[18]),
        .I4(acc_i0__0_carry__3_i_1_n_0),
        .O(acc_i0__0_carry__3_i_5_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__3_i_6
       (.I0(acc_i0__0_carry__3_i_9_n_0),
        .I1(acc_i[18]),
        .I2(acc_i0__0_carry__3_i_10_n_0),
        .I3(acc_i[17]),
        .I4(acc_i0__0_carry__3_i_2_n_0),
        .O(acc_i0__0_carry__3_i_6_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__3_i_7
       (.I0(acc_i0__0_carry__3_i_10_n_0),
        .I1(acc_i[17]),
        .I2(acc_i0__0_carry__3_i_11_n_0),
        .I3(acc_i[16]),
        .I4(acc_i0__0_carry__3_i_3_n_0),
        .O(acc_i0__0_carry__3_i_7_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__3_i_8
       (.I0(acc_i0__0_carry__3_i_11_n_0),
        .I1(acc_i[16]),
        .I2(s_axis_tdata[15]),
        .I3(acc_i[15]),
        .I4(acc_i0__0_carry__3_i_4_n_0),
        .O(acc_i0__0_carry__3_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__3_i_9
       (.I0(acc_i0__0_carry__3_i_13_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__3_i_14_n_0),
        .O(acc_i0__0_carry__3_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__4
       (.CI(acc_i0__0_carry__3_n_0),
        .CO({acc_i0__0_carry__4_n_0,acc_i0__0_carry__4_n_1,acc_i0__0_carry__4_n_2,acc_i0__0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__4_i_1_n_0,acc_i0__0_carry__4_i_2_n_0,acc_i0__0_carry__4_i_3_n_0,acc_i0__0_carry__4_i_4_n_0}),
        .O({acc_i0__0_carry__4_n_4,acc_i0__0_carry__4_n_5,acc_i0__0_carry__4_n_6,acc_i0__0_carry__4_n_7}),
        .S({acc_i0__0_carry__4_i_5_n_0,acc_i0__0_carry__4_i_6_n_0,acc_i0__0_carry__4_i_7_n_0,acc_i0__0_carry__4_i_8_n_0}));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__4_i_1
       (.I0(acc_i0__0_carry__4_i_9_n_0),
        .I1(acc_i[22]),
        .I2(acc_i0__0_carry__4_i_10_n_0),
        .I3(acc_i[21]),
        .O(acc_i0__0_carry__4_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__4_i_10
       (.I0(acc_i0__0_carry__4_i_14_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__4_i_15_n_0),
        .O(acc_i0__0_carry__4_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__4_i_11
       (.I0(acc_i0__0_carry__4_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__3_i_16_n_0),
        .O(acc_i0__0_carry__4_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__4_i_12
       (.I0(acc_i0__0_carry__4_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__4_i_13_n_0),
        .O(acc_i0__0_carry__4_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__4_i_13
       (.I0(acc_i0__0_carry__4_i_17_n_0),
        .I1(acc_i0__0_carry__3_i_17_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__4_i_18_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__3_i_18_n_0),
        .O(acc_i0__0_carry__4_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__4_i_14
       (.I0(acc_i0__0_carry__4_i_19_n_0),
        .I1(acc_i0__0_carry__3_i_19_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__3_i_20_n_0),
        .I4(dc_shift[2]),
        .I5(d_i0_carry__2_i_8_n_0),
        .O(acc_i0__0_carry__4_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__4_i_15
       (.I0(acc_i0__0_carry__4_i_18_n_0),
        .I1(acc_i0__0_carry__3_i_18_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__3_i_17_n_0),
        .I4(dc_shift[2]),
        .I5(d_i0_carry__2_i_9_n_0),
        .O(acc_i0__0_carry__4_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__4_i_16
       (.I0(acc_i0__0_carry__4_i_20_n_0),
        .I1(acc_i0__0_carry__3_i_20_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__4_i_19_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__3_i_19_n_0),
        .O(acc_i0__0_carry__4_i_16_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__4_i_17
       (.I0(acc_i[37]),
        .I1(dc_shift[3]),
        .I2(acc_i[29]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__4_i_17_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__4_i_18
       (.I0(acc_i[35]),
        .I1(dc_shift[3]),
        .I2(acc_i[27]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__4_i_18_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__4_i_19
       (.I0(acc_i[36]),
        .I1(dc_shift[3]),
        .I2(acc_i[28]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__4_i_19_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__4_i_2
       (.I0(acc_i0__0_carry__4_i_10_n_0),
        .I1(acc_i[21]),
        .I2(acc_i0__0_carry__4_i_11_n_0),
        .I3(acc_i[20]),
        .O(acc_i0__0_carry__4_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_i0__0_carry__4_i_20
       (.I0(acc_i[38]),
        .I1(dc_shift[3]),
        .I2(acc_i[30]),
        .I3(dc_shift[4]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__4_i_20_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__4_i_3
       (.I0(acc_i0__0_carry__4_i_11_n_0),
        .I1(acc_i[20]),
        .I2(acc_i0__0_carry__3_i_12_n_0),
        .I3(acc_i[19]),
        .O(acc_i0__0_carry__4_i_3_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__4_i_4
       (.I0(acc_i0__0_carry__3_i_12_n_0),
        .I1(acc_i[19]),
        .I2(acc_i0__0_carry__3_i_9_n_0),
        .I3(acc_i[18]),
        .O(acc_i0__0_carry__4_i_4_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__4_i_5
       (.I0(acc_i0__0_carry__4_i_12_n_0),
        .I1(acc_i[23]),
        .I2(acc_i0__0_carry__4_i_9_n_0),
        .I3(acc_i[22]),
        .I4(acc_i0__0_carry__4_i_1_n_0),
        .O(acc_i0__0_carry__4_i_5_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__4_i_6
       (.I0(acc_i0__0_carry__4_i_9_n_0),
        .I1(acc_i[22]),
        .I2(acc_i0__0_carry__4_i_10_n_0),
        .I3(acc_i[21]),
        .I4(acc_i0__0_carry__4_i_2_n_0),
        .O(acc_i0__0_carry__4_i_6_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__4_i_7
       (.I0(acc_i0__0_carry__4_i_10_n_0),
        .I1(acc_i[21]),
        .I2(acc_i0__0_carry__4_i_11_n_0),
        .I3(acc_i[20]),
        .I4(acc_i0__0_carry__4_i_3_n_0),
        .O(acc_i0__0_carry__4_i_7_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__4_i_8
       (.I0(acc_i0__0_carry__4_i_11_n_0),
        .I1(acc_i[20]),
        .I2(acc_i0__0_carry__3_i_12_n_0),
        .I3(acc_i[19]),
        .I4(acc_i0__0_carry__4_i_4_n_0),
        .O(acc_i0__0_carry__4_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__4_i_9
       (.I0(acc_i0__0_carry__4_i_13_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__4_i_14_n_0),
        .O(acc_i0__0_carry__4_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__5
       (.CI(acc_i0__0_carry__4_n_0),
        .CO({acc_i0__0_carry__5_n_0,acc_i0__0_carry__5_n_1,acc_i0__0_carry__5_n_2,acc_i0__0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__5_i_1_n_0,acc_i0__0_carry__5_i_2_n_0,acc_i0__0_carry__5_i_3_n_0,acc_i0__0_carry__5_i_4_n_0}),
        .O({acc_i0__0_carry__5_n_4,acc_i0__0_carry__5_n_5,acc_i0__0_carry__5_n_6,acc_i0__0_carry__5_n_7}),
        .S({acc_i0__0_carry__5_i_5_n_0,acc_i0__0_carry__5_i_6_n_0,acc_i0__0_carry__5_i_7_n_0,acc_i0__0_carry__5_i_8_n_0}));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__5_i_1
       (.I0(acc_i0__0_carry__5_i_9_n_0),
        .I1(acc_i[26]),
        .I2(acc_i0__0_carry__5_i_10_n_0),
        .I3(acc_i[25]),
        .O(acc_i0__0_carry__5_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__5_i_10
       (.I0(acc_i0__0_carry__5_i_14_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__5_i_15_n_0),
        .O(acc_i0__0_carry__5_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__5_i_11
       (.I0(acc_i0__0_carry__5_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__4_i_16_n_0),
        .O(acc_i0__0_carry__5_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__5_i_12
       (.I0(acc_i0__0_carry__5_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__5_i_13_n_0),
        .O(acc_i0__0_carry__5_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__5_i_13
       (.I0(acc_i0__0_carry__5_i_17_n_0),
        .I1(acc_i0__0_carry__4_i_17_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__5_i_18_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__4_i_18_n_0),
        .O(acc_i0__0_carry__5_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__5_i_14
       (.I0(acc_i0__0_carry__5_i_19_n_0),
        .I1(acc_i0__0_carry__4_i_19_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__4_i_20_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__3_i_20_n_0),
        .O(acc_i0__0_carry__5_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__5_i_15
       (.I0(acc_i0__0_carry__5_i_18_n_0),
        .I1(acc_i0__0_carry__4_i_18_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__4_i_17_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__3_i_17_n_0),
        .O(acc_i0__0_carry__5_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__5_i_16
       (.I0(acc_i0__0_carry__5_i_20_n_0),
        .I1(acc_i0__0_carry__4_i_20_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__5_i_19_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__4_i_19_n_0),
        .O(acc_i0__0_carry__5_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_i0__0_carry__5_i_17
       (.I0(acc_i[33]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_i[39]),
        .O(acc_i0__0_carry__5_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_i0__0_carry__5_i_18
       (.I0(acc_i[31]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_i[39]),
        .O(acc_i0__0_carry__5_i_18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_i0__0_carry__5_i_19
       (.I0(acc_i[32]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_i[39]),
        .O(acc_i0__0_carry__5_i_19_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__5_i_2
       (.I0(acc_i0__0_carry__5_i_10_n_0),
        .I1(acc_i[25]),
        .I2(acc_i0__0_carry__5_i_11_n_0),
        .I3(acc_i[24]),
        .O(acc_i0__0_carry__5_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_i0__0_carry__5_i_20
       (.I0(acc_i[34]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_i[39]),
        .O(acc_i0__0_carry__5_i_20_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__5_i_3
       (.I0(acc_i0__0_carry__5_i_11_n_0),
        .I1(acc_i[24]),
        .I2(acc_i0__0_carry__4_i_12_n_0),
        .I3(acc_i[23]),
        .O(acc_i0__0_carry__5_i_3_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__5_i_4
       (.I0(acc_i0__0_carry__4_i_12_n_0),
        .I1(acc_i[23]),
        .I2(acc_i0__0_carry__4_i_9_n_0),
        .I3(acc_i[22]),
        .O(acc_i0__0_carry__5_i_4_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__5_i_5
       (.I0(acc_i0__0_carry__5_i_12_n_0),
        .I1(acc_i[27]),
        .I2(acc_i0__0_carry__5_i_9_n_0),
        .I3(acc_i[26]),
        .I4(acc_i0__0_carry__5_i_1_n_0),
        .O(acc_i0__0_carry__5_i_5_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__5_i_6
       (.I0(acc_i0__0_carry__5_i_9_n_0),
        .I1(acc_i[26]),
        .I2(acc_i0__0_carry__5_i_10_n_0),
        .I3(acc_i[25]),
        .I4(acc_i0__0_carry__5_i_2_n_0),
        .O(acc_i0__0_carry__5_i_6_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__5_i_7
       (.I0(acc_i0__0_carry__5_i_10_n_0),
        .I1(acc_i[25]),
        .I2(acc_i0__0_carry__5_i_11_n_0),
        .I3(acc_i[24]),
        .I4(acc_i0__0_carry__5_i_3_n_0),
        .O(acc_i0__0_carry__5_i_7_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__5_i_8
       (.I0(acc_i0__0_carry__5_i_11_n_0),
        .I1(acc_i[24]),
        .I2(acc_i0__0_carry__4_i_12_n_0),
        .I3(acc_i[23]),
        .I4(acc_i0__0_carry__5_i_4_n_0),
        .O(acc_i0__0_carry__5_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__5_i_9
       (.I0(acc_i0__0_carry__5_i_13_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__5_i_14_n_0),
        .O(acc_i0__0_carry__5_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__6
       (.CI(acc_i0__0_carry__5_n_0),
        .CO({acc_i0__0_carry__6_n_0,acc_i0__0_carry__6_n_1,acc_i0__0_carry__6_n_2,acc_i0__0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__6_i_1_n_0,acc_i0__0_carry__6_i_2_n_0,acc_i0__0_carry__6_i_3_n_0,acc_i0__0_carry__6_i_4_n_0}),
        .O({acc_i0__0_carry__6_n_4,acc_i0__0_carry__6_n_5,acc_i0__0_carry__6_n_6,acc_i0__0_carry__6_n_7}),
        .S({acc_i0__0_carry__6_i_5_n_0,acc_i0__0_carry__6_i_6_n_0,acc_i0__0_carry__6_i_7_n_0,acc_i0__0_carry__6_i_8_n_0}));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__6_i_1
       (.I0(acc_i0__0_carry__6_i_9_n_0),
        .I1(acc_i[30]),
        .I2(acc_i0__0_carry__6_i_10_n_0),
        .I3(acc_i[29]),
        .O(acc_i0__0_carry__6_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__6_i_10
       (.I0(acc_i0__0_carry__6_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__6_i_16_n_0),
        .O(acc_i0__0_carry__6_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__6_i_11
       (.I0(acc_i0__0_carry__6_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__5_i_16_n_0),
        .O(acc_i0__0_carry__6_i_11_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__6_i_12
       (.I0(acc_i0__0_carry__6_i_17_n_0),
        .I1(acc_i0__0_carry__6_i_18_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry__6_i_13_n_0),
        .I4(dc_shift[1]),
        .I5(acc_i0__0_carry__6_i_14_n_0),
        .O(acc_i0__0_carry__6_i_12_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_i0__0_carry__6_i_13
       (.I0(acc_i[37]),
        .I1(dc_shift[2]),
        .I2(acc_i[33]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_i[39]),
        .O(acc_i0__0_carry__6_i_13_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_i0__0_carry__6_i_14
       (.I0(acc_i[35]),
        .I1(dc_shift[2]),
        .I2(acc_i[31]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_i[39]),
        .O(acc_i0__0_carry__6_i_14_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc_i0__0_carry__6_i_15
       (.I0(acc_i0__0_carry__6_i_18_n_0),
        .I1(dc_shift[1]),
        .I2(acc_i0__0_carry__5_i_20_n_0),
        .I3(dc_shift[2]),
        .I4(acc_i0__0_carry__4_i_20_n_0),
        .O(acc_i0__0_carry__6_i_15_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc_i0__0_carry__6_i_16
       (.I0(acc_i0__0_carry__6_i_14_n_0),
        .I1(dc_shift[1]),
        .I2(acc_i0__0_carry__5_i_17_n_0),
        .I3(dc_shift[2]),
        .I4(acc_i0__0_carry__4_i_17_n_0),
        .O(acc_i0__0_carry__6_i_16_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_i0__0_carry__6_i_17
       (.I0(acc_i[38]),
        .I1(dc_shift[2]),
        .I2(acc_i[34]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_i[39]),
        .O(acc_i0__0_carry__6_i_17_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_i0__0_carry__6_i_18
       (.I0(acc_i[36]),
        .I1(dc_shift[2]),
        .I2(acc_i[32]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_i[39]),
        .O(acc_i0__0_carry__6_i_18_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__6_i_2
       (.I0(acc_i0__0_carry__6_i_10_n_0),
        .I1(acc_i[29]),
        .I2(acc_i0__0_carry__6_i_11_n_0),
        .I3(acc_i[28]),
        .O(acc_i0__0_carry__6_i_2_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__6_i_3
       (.I0(acc_i0__0_carry__6_i_11_n_0),
        .I1(acc_i[28]),
        .I2(acc_i0__0_carry__5_i_12_n_0),
        .I3(acc_i[27]),
        .O(acc_i0__0_carry__6_i_3_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__6_i_4
       (.I0(acc_i0__0_carry__5_i_12_n_0),
        .I1(acc_i[27]),
        .I2(acc_i0__0_carry__5_i_9_n_0),
        .I3(acc_i[26]),
        .O(acc_i0__0_carry__6_i_4_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__6_i_5
       (.I0(acc_i0__0_carry__6_i_12_n_0),
        .I1(acc_i[31]),
        .I2(acc_i0__0_carry__6_i_9_n_0),
        .I3(acc_i[30]),
        .I4(acc_i0__0_carry__6_i_1_n_0),
        .O(acc_i0__0_carry__6_i_5_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__6_i_6
       (.I0(acc_i0__0_carry__6_i_9_n_0),
        .I1(acc_i[30]),
        .I2(acc_i0__0_carry__6_i_10_n_0),
        .I3(acc_i[29]),
        .I4(acc_i0__0_carry__6_i_2_n_0),
        .O(acc_i0__0_carry__6_i_6_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__6_i_7
       (.I0(acc_i0__0_carry__6_i_10_n_0),
        .I1(acc_i[29]),
        .I2(acc_i0__0_carry__6_i_11_n_0),
        .I3(acc_i[28]),
        .I4(acc_i0__0_carry__6_i_3_n_0),
        .O(acc_i0__0_carry__6_i_7_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__6_i_8
       (.I0(acc_i0__0_carry__6_i_11_n_0),
        .I1(acc_i[28]),
        .I2(acc_i0__0_carry__5_i_12_n_0),
        .I3(acc_i[27]),
        .I4(acc_i0__0_carry__6_i_4_n_0),
        .O(acc_i0__0_carry__6_i_8_n_0));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    acc_i0__0_carry__6_i_9
       (.I0(acc_i0__0_carry__6_i_13_n_0),
        .I1(dc_shift[1]),
        .I2(acc_i0__0_carry__6_i_14_n_0),
        .I3(dc_shift[0]),
        .I4(acc_i0__0_carry__6_i_15_n_0),
        .O(acc_i0__0_carry__6_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__7
       (.CI(acc_i0__0_carry__6_n_0),
        .CO({acc_i0__0_carry__7_n_0,acc_i0__0_carry__7_n_1,acc_i0__0_carry__7_n_2,acc_i0__0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({acc_i0__0_carry__7_i_1_n_0,acc_i0__0_carry__7_i_2_n_0,acc_i0__0_carry__7_i_3_n_0,acc_i0__0_carry__7_i_4_n_0}),
        .O({acc_i0__0_carry__7_n_4,acc_i0__0_carry__7_n_5,acc_i0__0_carry__7_n_6,acc_i0__0_carry__7_n_7}),
        .S({acc_i0__0_carry__7_i_5_n_0,acc_i0__0_carry__7_i_6_n_0,acc_i0__0_carry__7_i_7_n_0,acc_i0__0_carry__7_i_8_n_0}));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__7_i_1
       (.I0(acc_i0__0_carry__7_i_9_n_0),
        .I1(acc_i[34]),
        .I2(acc_i0__0_carry__7_i_10_n_0),
        .I3(acc_i[33]),
        .O(acc_i0__0_carry__7_i_1_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__7_i_10
       (.I0(acc_i0__0_carry__7_i_15_n_0),
        .I1(acc_i0__0_carry__6_i_17_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry__7_i_14_n_0),
        .I4(dc_shift[1]),
        .I5(acc_i0__0_carry__6_i_13_n_0),
        .O(acc_i0__0_carry__7_i_10_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__7_i_11
       (.I0(acc_i0__0_carry__7_i_14_n_0),
        .I1(acc_i0__0_carry__6_i_13_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry__6_i_17_n_0),
        .I4(dc_shift[1]),
        .I5(acc_i0__0_carry__6_i_18_n_0),
        .O(acc_i0__0_carry__7_i_11_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__7_i_12
       (.I0(acc_i0__0_carry__7_i_16_n_0),
        .I1(acc_i0__0_carry__7_i_15_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry__7_i_13_n_0),
        .I4(dc_shift[1]),
        .I5(acc_i0__0_carry__7_i_14_n_0),
        .O(acc_i0__0_carry__7_i_12_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_i0__0_carry__7_i_13
       (.I0(acc_i[37]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__7_i_13_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_i0__0_carry__7_i_14
       (.I0(acc_i[35]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__7_i_14_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_i0__0_carry__7_i_15
       (.I0(acc_i[36]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__7_i_15_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_i0__0_carry__7_i_16
       (.I0(acc_i[38]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_i[39]),
        .O(acc_i0__0_carry__7_i_16_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__7_i_2
       (.I0(acc_i0__0_carry__7_i_10_n_0),
        .I1(acc_i[33]),
        .I2(acc_i0__0_carry__7_i_11_n_0),
        .I3(acc_i[32]),
        .O(acc_i0__0_carry__7_i_2_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__7_i_3
       (.I0(acc_i0__0_carry__7_i_11_n_0),
        .I1(acc_i[32]),
        .I2(acc_i0__0_carry__6_i_12_n_0),
        .I3(acc_i[31]),
        .O(acc_i0__0_carry__7_i_3_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__7_i_4
       (.I0(acc_i0__0_carry__6_i_12_n_0),
        .I1(acc_i[31]),
        .I2(acc_i0__0_carry__6_i_9_n_0),
        .I3(acc_i[30]),
        .O(acc_i0__0_carry__7_i_4_n_0));
  (* HLUTNM = "lutpair20" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__7_i_5
       (.I0(acc_i0__0_carry__7_i_12_n_0),
        .I1(acc_i[35]),
        .I2(acc_i0__0_carry__7_i_9_n_0),
        .I3(acc_i[34]),
        .I4(acc_i0__0_carry__7_i_1_n_0),
        .O(acc_i0__0_carry__7_i_5_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__7_i_6
       (.I0(acc_i0__0_carry__7_i_9_n_0),
        .I1(acc_i[34]),
        .I2(acc_i0__0_carry__7_i_10_n_0),
        .I3(acc_i[33]),
        .I4(acc_i0__0_carry__7_i_2_n_0),
        .O(acc_i0__0_carry__7_i_6_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__7_i_7
       (.I0(acc_i0__0_carry__7_i_10_n_0),
        .I1(acc_i[33]),
        .I2(acc_i0__0_carry__7_i_11_n_0),
        .I3(acc_i[32]),
        .I4(acc_i0__0_carry__7_i_3_n_0),
        .O(acc_i0__0_carry__7_i_7_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__7_i_8
       (.I0(acc_i0__0_carry__7_i_11_n_0),
        .I1(acc_i[32]),
        .I2(acc_i0__0_carry__6_i_12_n_0),
        .I3(acc_i[31]),
        .I4(acc_i0__0_carry__7_i_4_n_0),
        .O(acc_i0__0_carry__7_i_8_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry__7_i_9
       (.I0(acc_i0__0_carry__7_i_13_n_0),
        .I1(acc_i0__0_carry__7_i_14_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry__7_i_15_n_0),
        .I4(dc_shift[1]),
        .I5(acc_i0__0_carry__6_i_17_n_0),
        .O(acc_i0__0_carry__7_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_i0__0_carry__8
       (.CI(acc_i0__0_carry__7_n_0),
        .CO({NLW_acc_i0__0_carry__8_CO_UNCONNECTED[3],acc_i0__0_carry__8_n_1,acc_i0__0_carry__8_n_2,acc_i0__0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,acc_i0__0_carry__8_i_1_n_0,acc_i0__0_carry__8_i_2_n_0,acc_i0__0_carry__8_i_3_n_0}),
        .O({acc_i0__0_carry__8_n_4,acc_i0__0_carry__8_n_5,acc_i0__0_carry__8_n_6,acc_i0__0_carry__8_n_7}),
        .S({acc_i0__0_carry__8_i_4_n_0,acc_i0__0_carry__8_i_5_n_0,acc_i0__0_carry__8_i_6_n_0,acc_i0__0_carry__8_i_7_n_0}));
  (* HLUTNM = "lutpair22" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__8_i_1
       (.I0(acc_i0__0_carry__8_i_8_n_0),
        .I1(acc_i[37]),
        .I2(acc_i0__0_carry__8_i_9_n_0),
        .I3(acc_i[36]),
        .O(acc_i0__0_carry__8_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__8_i_10
       (.I0(acc_i[39]),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__8_i_11_n_0),
        .O(acc_i0__0_carry__8_i_10_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000004)) 
    acc_i0__0_carry__8_i_11
       (.I0(dc_shift[1]),
        .I1(acc_i[38]),
        .I2(dc_shift[4]),
        .I3(dc_shift[3]),
        .I4(dc_shift[2]),
        .I5(acc_i[39]),
        .O(acc_i0__0_carry__8_i_11_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000004)) 
    acc_i0__0_carry__8_i_12
       (.I0(dc_shift[1]),
        .I1(acc_i[37]),
        .I2(dc_shift[4]),
        .I3(dc_shift[3]),
        .I4(dc_shift[2]),
        .I5(acc_i[39]),
        .O(acc_i0__0_carry__8_i_12_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__8_i_2
       (.I0(acc_i0__0_carry__8_i_9_n_0),
        .I1(acc_i[36]),
        .I2(acc_i0__0_carry__7_i_12_n_0),
        .I3(acc_i[35]),
        .O(acc_i0__0_carry__8_i_2_n_0));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_i0__0_carry__8_i_3
       (.I0(acc_i0__0_carry__7_i_12_n_0),
        .I1(acc_i[35]),
        .I2(acc_i0__0_carry__7_i_9_n_0),
        .I3(acc_i[34]),
        .O(acc_i0__0_carry__8_i_3_n_0));
  LUT4 #(
    .INIT(16'hF4BF)) 
    acc_i0__0_carry__8_i_4
       (.I0(acc_i[37]),
        .I1(acc_i0__0_carry__8_i_8_n_0),
        .I2(acc_i0__0_carry__8_i_10_n_0),
        .I3(acc_i[38]),
        .O(acc_i0__0_carry__8_i_4_n_0));
  LUT5 #(
    .INIT(32'h69966969)) 
    acc_i0__0_carry__8_i_5
       (.I0(acc_i0__0_carry__8_i_1_n_0),
        .I1(acc_i[38]),
        .I2(acc_i0__0_carry__8_i_10_n_0),
        .I3(acc_i[37]),
        .I4(acc_i0__0_carry__8_i_8_n_0),
        .O(acc_i0__0_carry__8_i_5_n_0));
  (* HLUTNM = "lutpair22" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__8_i_6
       (.I0(acc_i0__0_carry__8_i_8_n_0),
        .I1(acc_i[37]),
        .I2(acc_i0__0_carry__8_i_9_n_0),
        .I3(acc_i[36]),
        .I4(acc_i0__0_carry__8_i_2_n_0),
        .O(acc_i0__0_carry__8_i_6_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_i0__0_carry__8_i_7
       (.I0(acc_i0__0_carry__8_i_9_n_0),
        .I1(acc_i[36]),
        .I2(acc_i0__0_carry__7_i_12_n_0),
        .I3(acc_i[35]),
        .I4(acc_i0__0_carry__8_i_3_n_0),
        .O(acc_i0__0_carry__8_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_i0__0_carry__8_i_8
       (.I0(acc_i0__0_carry__8_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__8_i_12_n_0),
        .O(acc_i0__0_carry__8_i_8_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc_i0__0_carry__8_i_9
       (.I0(acc_i0__0_carry__8_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__7_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry__7_i_15_n_0),
        .O(acc_i0__0_carry__8_i_9_n_0));
  LUT5 #(
    .INIT(32'hFFE2E200)) 
    acc_i0__0_carry_i_1
       (.I0(acc_i0__0_carry_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry_i_10_n_0),
        .I3(acc_i[2]),
        .I4(s_axis_tdata[2]),
        .O(acc_i0__0_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h4747474700CC33FF)) 
    acc_i0__0_carry_i_10
       (.I0(acc_i0__0_carry_i_18_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry_i_19_n_0),
        .I3(acc_i0__0_carry_i_20_n_0),
        .I4(acc_i0__0_carry_i_21_n_0),
        .I5(dc_shift[1]),
        .O(acc_i0__0_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h474747470033CCFF)) 
    acc_i0__0_carry_i_11
       (.I0(acc_i0__0_carry_i_20_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry_i_21_n_0),
        .I3(acc_i0__0_carry_i_22_n_0),
        .I4(acc_i0__0_carry_i_19_n_0),
        .I5(dc_shift[1]),
        .O(acc_i0__0_carry_i_11_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_i0__0_carry_i_12
       (.I0(acc_i0__0_carry_i_17_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_i0__0_carry_i_14_n_0),
        .I5(acc_i0__0_carry_i_23_n_0),
        .O(acc_i0__0_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'h474747470033CCFF)) 
    acc_i0__0_carry_i_13
       (.I0(acc_i0__0_carry_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry_i_15_n_0),
        .I3(acc_i0__0_carry_i_24_n_0),
        .I4(acc_i0__0_carry_i_17_n_0),
        .I5(dc_shift[1]),
        .O(acc_i0__0_carry_i_13_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_14
       (.I0(acc_i[6]),
        .I1(acc_i[22]),
        .I2(dc_shift[3]),
        .I3(acc_i[30]),
        .I4(dc_shift[4]),
        .I5(acc_i[14]),
        .O(acc_i0__0_carry_i_14_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_15
       (.I0(acc_i[2]),
        .I1(acc_i[18]),
        .I2(dc_shift[3]),
        .I3(acc_i[26]),
        .I4(dc_shift[4]),
        .I5(acc_i[10]),
        .O(acc_i0__0_carry_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry_i_16
       (.I0(acc_i[32]),
        .I1(acc_i[16]),
        .I2(dc_shift[3]),
        .I3(acc_i[24]),
        .I4(dc_shift[4]),
        .I5(acc_i[8]),
        .O(acc_i0__0_carry_i_16_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_17
       (.I0(acc_i[4]),
        .I1(acc_i[20]),
        .I2(dc_shift[3]),
        .I3(acc_i[28]),
        .I4(dc_shift[4]),
        .I5(acc_i[12]),
        .O(acc_i0__0_carry_i_17_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry_i_18
       (.I0(acc_i[33]),
        .I1(acc_i[17]),
        .I2(dc_shift[3]),
        .I3(acc_i[25]),
        .I4(dc_shift[4]),
        .I5(acc_i[9]),
        .O(acc_i0__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_19
       (.I0(acc_i[5]),
        .I1(acc_i[21]),
        .I2(dc_shift[3]),
        .I3(acc_i[29]),
        .I4(dc_shift[4]),
        .I5(acc_i[13]),
        .O(acc_i0__0_carry_i_19_n_0));
  LUT5 #(
    .INIT(32'hFFE2E200)) 
    acc_i0__0_carry_i_2
       (.I0(acc_i0__0_carry_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry_i_9_n_0),
        .I3(acc_i[1]),
        .I4(s_axis_tdata[1]),
        .O(acc_i0__0_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_20
       (.I0(acc_i[7]),
        .I1(acc_i[23]),
        .I2(dc_shift[3]),
        .I3(acc_i[31]),
        .I4(dc_shift[4]),
        .I5(acc_i[15]),
        .O(acc_i0__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_21
       (.I0(acc_i[3]),
        .I1(acc_i[19]),
        .I2(dc_shift[3]),
        .I3(acc_i[27]),
        .I4(dc_shift[4]),
        .I5(acc_i[11]),
        .O(acc_i0__0_carry_i_21_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_22
       (.I0(acc_i[1]),
        .I1(acc_i[17]),
        .I2(dc_shift[3]),
        .I3(acc_i[25]),
        .I4(dc_shift[4]),
        .I5(acc_i[9]),
        .O(acc_i0__0_carry_i_22_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_i0__0_carry_i_23
       (.I0(acc_i[34]),
        .I1(acc_i[18]),
        .I2(dc_shift[3]),
        .I3(acc_i[26]),
        .I4(dc_shift[4]),
        .I5(acc_i[10]),
        .O(acc_i0__0_carry_i_23_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_i0__0_carry_i_24
       (.I0(acc_i[0]),
        .I1(acc_i[16]),
        .I2(dc_shift[3]),
        .I3(acc_i[24]),
        .I4(dc_shift[4]),
        .I5(acc_i[8]),
        .O(acc_i0__0_carry_i_24_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT2 #(
    .INIT(4'hE)) 
    acc_i0__0_carry_i_3
       (.I0(s_axis_tdata[0]),
        .I1(acc_i[0]),
        .O(acc_i0__0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_i0__0_carry_i_4
       (.I0(s_axis_tdata[0]),
        .I1(acc_i[0]),
        .O(acc_i0__0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h6996696969969696)) 
    acc_i0__0_carry_i_5
       (.I0(acc_i0__0_carry_i_1_n_0),
        .I1(s_axis_tdata[3]),
        .I2(acc_i[3]),
        .I3(acc_i0__0_carry_i_12_n_0),
        .I4(dc_shift[0]),
        .I5(acc_i0__0_carry_i_10_n_0),
        .O(acc_i0__0_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h6996696969969696)) 
    acc_i0__0_carry_i_6
       (.I0(acc_i0__0_carry_i_2_n_0),
        .I1(s_axis_tdata[2]),
        .I2(acc_i[2]),
        .I3(acc_i0__0_carry_i_10_n_0),
        .I4(dc_shift[0]),
        .I5(acc_i0__0_carry_i_9_n_0),
        .O(acc_i0__0_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h6996696969969696)) 
    acc_i0__0_carry_i_7
       (.I0(acc_i0__0_carry_i_3_n_0),
        .I1(s_axis_tdata[1]),
        .I2(acc_i[1]),
        .I3(acc_i0__0_carry_i_9_n_0),
        .I4(dc_shift[0]),
        .I5(acc_i0__0_carry_i_11_n_0),
        .O(acc_i0__0_carry_i_7_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT5 #(
    .INIT(32'h66699969)) 
    acc_i0__0_carry_i_8
       (.I0(s_axis_tdata[0]),
        .I1(acc_i[0]),
        .I2(acc_i0__0_carry_i_13_n_0),
        .I3(dc_shift[0]),
        .I4(acc_i0__0_carry_i_11_n_0),
        .O(acc_i0__0_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'h00CC33FF47474747)) 
    acc_i0__0_carry_i_9
       (.I0(acc_i0__0_carry_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_i0__0_carry_i_15_n_0),
        .I3(acc_i0__0_carry_i_16_n_0),
        .I4(acc_i0__0_carry_i_17_n_0),
        .I5(dc_shift[1]),
        .O(acc_i0__0_carry_i_9_n_0));
  LUT3 #(
    .INIT(8'hA2)) 
    \acc_i[39]_i_1 
       (.I0(s_axis_tvalid),
        .I1(m_axis_tvalid_reg_0),
        .I2(m_axis_tready),
        .O(fire));
  FDRE \acc_i_reg[0] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry_n_7),
        .Q(acc_i[0]),
        .R(clear));
  FDRE \acc_i_reg[10] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__1_n_5),
        .Q(acc_i[10]),
        .R(clear));
  FDRE \acc_i_reg[11] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__1_n_4),
        .Q(acc_i[11]),
        .R(clear));
  FDRE \acc_i_reg[12] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__2_n_7),
        .Q(acc_i[12]),
        .R(clear));
  FDRE \acc_i_reg[13] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__2_n_6),
        .Q(acc_i[13]),
        .R(clear));
  FDRE \acc_i_reg[14] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__2_n_5),
        .Q(acc_i[14]),
        .R(clear));
  FDRE \acc_i_reg[15] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__2_n_4),
        .Q(acc_i[15]),
        .R(clear));
  FDRE \acc_i_reg[16] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__3_n_7),
        .Q(acc_i[16]),
        .R(clear));
  FDRE \acc_i_reg[17] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__3_n_6),
        .Q(acc_i[17]),
        .R(clear));
  FDRE \acc_i_reg[18] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__3_n_5),
        .Q(acc_i[18]),
        .R(clear));
  FDRE \acc_i_reg[19] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__3_n_4),
        .Q(acc_i[19]),
        .R(clear));
  FDRE \acc_i_reg[1] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry_n_6),
        .Q(acc_i[1]),
        .R(clear));
  FDRE \acc_i_reg[20] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__4_n_7),
        .Q(acc_i[20]),
        .R(clear));
  FDRE \acc_i_reg[21] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__4_n_6),
        .Q(acc_i[21]),
        .R(clear));
  FDRE \acc_i_reg[22] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__4_n_5),
        .Q(acc_i[22]),
        .R(clear));
  FDRE \acc_i_reg[23] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__4_n_4),
        .Q(acc_i[23]),
        .R(clear));
  FDRE \acc_i_reg[24] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__5_n_7),
        .Q(acc_i[24]),
        .R(clear));
  FDRE \acc_i_reg[25] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__5_n_6),
        .Q(acc_i[25]),
        .R(clear));
  FDRE \acc_i_reg[26] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__5_n_5),
        .Q(acc_i[26]),
        .R(clear));
  FDRE \acc_i_reg[27] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__5_n_4),
        .Q(acc_i[27]),
        .R(clear));
  FDRE \acc_i_reg[28] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__6_n_7),
        .Q(acc_i[28]),
        .R(clear));
  FDRE \acc_i_reg[29] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__6_n_6),
        .Q(acc_i[29]),
        .R(clear));
  FDRE \acc_i_reg[2] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry_n_5),
        .Q(acc_i[2]),
        .R(clear));
  FDRE \acc_i_reg[30] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__6_n_5),
        .Q(acc_i[30]),
        .R(clear));
  FDRE \acc_i_reg[31] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__6_n_4),
        .Q(acc_i[31]),
        .R(clear));
  FDRE \acc_i_reg[32] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__7_n_7),
        .Q(acc_i[32]),
        .R(clear));
  FDRE \acc_i_reg[33] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__7_n_6),
        .Q(acc_i[33]),
        .R(clear));
  FDRE \acc_i_reg[34] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__7_n_5),
        .Q(acc_i[34]),
        .R(clear));
  FDRE \acc_i_reg[35] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__7_n_4),
        .Q(acc_i[35]),
        .R(clear));
  FDRE \acc_i_reg[36] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__8_n_7),
        .Q(acc_i[36]),
        .R(clear));
  FDRE \acc_i_reg[37] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__8_n_6),
        .Q(acc_i[37]),
        .R(clear));
  FDRE \acc_i_reg[38] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__8_n_5),
        .Q(acc_i[38]),
        .R(clear));
  FDRE \acc_i_reg[39] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__8_n_4),
        .Q(acc_i[39]),
        .R(clear));
  FDRE \acc_i_reg[3] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry_n_4),
        .Q(acc_i[3]),
        .R(clear));
  FDRE \acc_i_reg[4] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__0_n_7),
        .Q(acc_i[4]),
        .R(clear));
  FDRE \acc_i_reg[5] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__0_n_6),
        .Q(acc_i[5]),
        .R(clear));
  FDRE \acc_i_reg[6] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__0_n_5),
        .Q(acc_i[6]),
        .R(clear));
  FDRE \acc_i_reg[7] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__0_n_4),
        .Q(acc_i[7]),
        .R(clear));
  FDRE \acc_i_reg[8] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__1_n_7),
        .Q(acc_i[8]),
        .R(clear));
  FDRE \acc_i_reg[9] 
       (.C(aclk),
        .CE(fire),
        .D(acc_i0__0_carry__1_n_6),
        .Q(acc_i[9]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry
       (.CI(1'b0),
        .CO({acc_q0__0_carry_n_0,acc_q0__0_carry_n_1,acc_q0__0_carry_n_2,acc_q0__0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry_i_1_n_0,acc_q0__0_carry_i_2_n_0,acc_q0__0_carry_i_3_n_0,acc_q0__0_carry_i_4_n_0}),
        .O({acc_q0__0_carry_n_4,acc_q0__0_carry_n_5,acc_q0__0_carry_n_6,acc_q0__0_carry_n_7}),
        .S({acc_q0__0_carry_i_5_n_0,acc_q0__0_carry_i_6_n_0,acc_q0__0_carry_i_7_n_0,acc_q0__0_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__0
       (.CI(acc_q0__0_carry_n_0),
        .CO({acc_q0__0_carry__0_n_0,acc_q0__0_carry__0_n_1,acc_q0__0_carry__0_n_2,acc_q0__0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__0_i_1_n_0,acc_q0__0_carry__0_i_2_n_0,acc_q0__0_carry__0_i_3_n_0,acc_q0__0_carry__0_i_4_n_0}),
        .O({acc_q0__0_carry__0_n_4,acc_q0__0_carry__0_n_5,acc_q0__0_carry__0_n_6,acc_q0__0_carry__0_n_7}),
        .S({acc_q0__0_carry__0_i_5_n_0,acc_q0__0_carry__0_i_6_n_0,acc_q0__0_carry__0_i_7_n_0,acc_q0__0_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__0_i_1
       (.I0(acc_q0__0_carry__0_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_10_n_0),
        .I3(acc_q[6]),
        .I4(s_axis_tdata[22]),
        .O(acc_q0__0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__0_i_10
       (.I0(acc_q0__0_carry_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry_i_23_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry_i_16_n_0),
        .I5(acc_q0__0_carry__0_i_15_n_0),
        .O(acc_q0__0_carry__0_i_10_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__0_i_11
       (.I0(acc_q0__0_carry_i_21_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry_i_20_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry_i_18_n_0),
        .I5(acc_q0__0_carry__0_i_13_n_0),
        .O(acc_q0__0_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__0_i_12
       (.I0(acc_q0__0_carry_i_16_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__0_i_15_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry_i_23_n_0),
        .I5(acc_q0__0_carry__0_i_16_n_0),
        .O(acc_q0__0_carry__0_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__0_i_13
       (.I0(acc_q[35]),
        .I1(acc_q[19]),
        .I2(dc_shift[3]),
        .I3(acc_q[27]),
        .I4(dc_shift[4]),
        .I5(acc_q[11]),
        .O(acc_q0__0_carry__0_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__0_i_14
       (.I0(acc_q[37]),
        .I1(acc_q[21]),
        .I2(dc_shift[3]),
        .I3(acc_q[29]),
        .I4(dc_shift[4]),
        .I5(acc_q[13]),
        .O(acc_q0__0_carry__0_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__0_i_15
       (.I0(acc_q[36]),
        .I1(acc_q[20]),
        .I2(dc_shift[3]),
        .I3(acc_q[28]),
        .I4(dc_shift[4]),
        .I5(acc_q[12]),
        .O(acc_q0__0_carry__0_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__0_i_16
       (.I0(acc_q[38]),
        .I1(acc_q[22]),
        .I2(dc_shift[3]),
        .I3(acc_q[30]),
        .I4(dc_shift[4]),
        .I5(acc_q[14]),
        .O(acc_q0__0_carry__0_i_16_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__0_i_2
       (.I0(acc_q0__0_carry__0_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_11_n_0),
        .I3(acc_q[5]),
        .I4(s_axis_tdata[21]),
        .O(acc_q0__0_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__0_i_3
       (.I0(acc_q0__0_carry__0_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry_i_12_n_0),
        .I3(acc_q[4]),
        .I4(s_axis_tdata[20]),
        .O(acc_q0__0_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE2E200)) 
    acc_q0__0_carry__0_i_4
       (.I0(acc_q0__0_carry_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry_i_12_n_0),
        .I3(acc_q[3]),
        .I4(s_axis_tdata[19]),
        .O(acc_q0__0_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__0_i_5
       (.I0(acc_q0__0_carry__0_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_9_n_0),
        .I3(acc_q0__0_carry__0_i_1_n_0),
        .I4(s_axis_tdata[23]),
        .I5(acc_q[7]),
        .O(acc_q0__0_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__0_i_6
       (.I0(acc_q0__0_carry__0_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_10_n_0),
        .I3(acc_q0__0_carry__0_i_2_n_0),
        .I4(s_axis_tdata[22]),
        .I5(acc_q[6]),
        .O(acc_q0__0_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__0_i_7
       (.I0(acc_q0__0_carry__0_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_11_n_0),
        .I3(acc_q0__0_carry__0_i_3_n_0),
        .I4(s_axis_tdata[21]),
        .I5(acc_q[5]),
        .O(acc_q0__0_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__0_i_8
       (.I0(acc_q0__0_carry__0_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry_i_12_n_0),
        .I3(acc_q0__0_carry__0_i_4_n_0),
        .I4(s_axis_tdata[20]),
        .I5(acc_q[4]),
        .O(acc_q0__0_carry__0_i_8_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__0_i_9
       (.I0(acc_q0__0_carry_i_18_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__0_i_13_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry_i_20_n_0),
        .I5(acc_q0__0_carry__0_i_14_n_0),
        .O(acc_q0__0_carry__0_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__1
       (.CI(acc_q0__0_carry__0_n_0),
        .CO({acc_q0__0_carry__1_n_0,acc_q0__0_carry__1_n_1,acc_q0__0_carry__1_n_2,acc_q0__0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__1_i_1_n_0,acc_q0__0_carry__1_i_2_n_0,acc_q0__0_carry__1_i_3_n_0,acc_q0__0_carry__1_i_4_n_0}),
        .O({acc_q0__0_carry__1_n_4,acc_q0__0_carry__1_n_5,acc_q0__0_carry__1_n_6,acc_q0__0_carry__1_n_7}),
        .S({acc_q0__0_carry__1_i_5_n_0,acc_q0__0_carry__1_i_6_n_0,acc_q0__0_carry__1_i_7_n_0,acc_q0__0_carry__1_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__1_i_1
       (.I0(acc_q0__0_carry__1_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_10_n_0),
        .I3(acc_q[10]),
        .I4(s_axis_tdata[26]),
        .O(acc_q0__0_carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__1_i_10
       (.I0(acc_q0__0_carry_i_23_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__0_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry__0_i_15_n_0),
        .I5(acc_q0__0_carry__1_i_15_n_0),
        .O(acc_q0__0_carry__1_i_10_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__1_i_11
       (.I0(acc_q0__0_carry_i_20_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__0_i_14_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry__0_i_13_n_0),
        .I5(acc_q0__0_carry__1_i_13_n_0),
        .O(acc_q0__0_carry__1_i_11_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__1_i_12
       (.I0(acc_q0__0_carry__0_i_15_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__1_i_15_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry__0_i_16_n_0),
        .I5(acc_q0__0_carry__1_i_16_n_0),
        .O(acc_q0__0_carry__1_i_12_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_q0__0_carry__1_i_13
       (.I0(acc_q[23]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[31]),
        .I4(dc_shift[4]),
        .I5(acc_q[15]),
        .O(acc_q0__0_carry__1_i_13_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_q0__0_carry__1_i_14
       (.I0(acc_q[25]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[33]),
        .I4(dc_shift[4]),
        .I5(acc_q[17]),
        .O(acc_q0__0_carry__1_i_14_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_q0__0_carry__1_i_15
       (.I0(acc_q[24]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[32]),
        .I4(dc_shift[4]),
        .I5(acc_q[16]),
        .O(acc_q0__0_carry__1_i_15_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_q0__0_carry__1_i_16
       (.I0(acc_q[26]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[34]),
        .I4(dc_shift[4]),
        .I5(acc_q[18]),
        .O(acc_q0__0_carry__1_i_16_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__1_i_2
       (.I0(acc_q0__0_carry__1_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_11_n_0),
        .I3(acc_q[9]),
        .I4(s_axis_tdata[25]),
        .O(acc_q0__0_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__1_i_3
       (.I0(acc_q0__0_carry__1_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_12_n_0),
        .I3(acc_q[8]),
        .I4(s_axis_tdata[24]),
        .O(acc_q0__0_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__1_i_4
       (.I0(acc_q0__0_carry__0_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_9_n_0),
        .I3(acc_q[7]),
        .I4(s_axis_tdata[23]),
        .O(acc_q0__0_carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__1_i_5
       (.I0(acc_q0__0_carry__1_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_9_n_0),
        .I3(acc_q0__0_carry__1_i_1_n_0),
        .I4(s_axis_tdata[27]),
        .I5(acc_q[11]),
        .O(acc_q0__0_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__1_i_6
       (.I0(acc_q0__0_carry__1_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_10_n_0),
        .I3(acc_q0__0_carry__1_i_2_n_0),
        .I4(s_axis_tdata[26]),
        .I5(acc_q[10]),
        .O(acc_q0__0_carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__1_i_7
       (.I0(acc_q0__0_carry__1_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_11_n_0),
        .I3(acc_q0__0_carry__1_i_3_n_0),
        .I4(s_axis_tdata[25]),
        .I5(acc_q[9]),
        .O(acc_q0__0_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__1_i_8
       (.I0(acc_q0__0_carry__1_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_12_n_0),
        .I3(acc_q0__0_carry__1_i_4_n_0),
        .I4(s_axis_tdata[24]),
        .I5(acc_q[8]),
        .O(acc_q0__0_carry__1_i_8_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__1_i_9
       (.I0(acc_q0__0_carry__0_i_13_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__1_i_13_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry__0_i_14_n_0),
        .I5(acc_q0__0_carry__1_i_14_n_0),
        .O(acc_q0__0_carry__1_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__2
       (.CI(acc_q0__0_carry__1_n_0),
        .CO({acc_q0__0_carry__2_n_0,acc_q0__0_carry__2_n_1,acc_q0__0_carry__2_n_2,acc_q0__0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__2_i_1_n_0,acc_q0__0_carry__2_i_2_n_0,acc_q0__0_carry__2_i_3_n_0,acc_q0__0_carry__2_i_4_n_0}),
        .O({acc_q0__0_carry__2_n_4,acc_q0__0_carry__2_n_5,acc_q0__0_carry__2_n_6,acc_q0__0_carry__2_n_7}),
        .S({acc_q0__0_carry__2_i_5_n_0,acc_q0__0_carry__2_i_6_n_0,acc_q0__0_carry__2_i_7_n_0,acc_q0__0_carry__2_i_8_n_0}));
  LUT3 #(
    .INIT(8'h69)) 
    acc_q0__0_carry__2_i_1
       (.I0(acc_q[15]),
        .I1(s_axis_tdata[31]),
        .I2(acc_q0__0_carry__2_i_9_n_0),
        .O(acc_q0__0_carry__2_i_1_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__2_i_10
       (.I0(acc_q0__0_carry__0_i_16_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__1_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry__1_i_15_n_0),
        .I5(acc_q0__0_carry__2_i_13_n_0),
        .O(acc_q0__0_carry__2_i_10_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry__2_i_11
       (.I0(acc_q0__0_carry__0_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry__1_i_14_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry__1_i_13_n_0),
        .I5(acc_q0__0_carry__2_i_14_n_0),
        .O(acc_q0__0_carry__2_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h74)) 
    acc_q0__0_carry__2_i_12
       (.I0(d_q0_carry__2_i_7_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__2_i_10_n_0),
        .O(acc_q0__0_carry__2_i_12_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_q0__0_carry__2_i_13
       (.I0(acc_q[28]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[36]),
        .I4(dc_shift[4]),
        .I5(acc_q[20]),
        .O(acc_q0__0_carry__2_i_13_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    acc_q0__0_carry__2_i_14
       (.I0(acc_q[27]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[35]),
        .I4(dc_shift[4]),
        .I5(acc_q[19]),
        .O(acc_q0__0_carry__2_i_14_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__2_i_2
       (.I0(acc_q0__0_carry__2_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__2_i_11_n_0),
        .I3(acc_q[13]),
        .I4(s_axis_tdata[29]),
        .O(acc_q0__0_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__2_i_3
       (.I0(acc_q0__0_carry__2_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_12_n_0),
        .I3(acc_q[12]),
        .I4(s_axis_tdata[28]),
        .O(acc_q0__0_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFB8B800)) 
    acc_q0__0_carry__2_i_4
       (.I0(acc_q0__0_carry__1_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_9_n_0),
        .I3(acc_q[11]),
        .I4(s_axis_tdata[27]),
        .O(acc_q0__0_carry__2_i_4_n_0));
  LUT6 #(
    .INIT(64'h9696966996696969)) 
    acc_q0__0_carry__2_i_5
       (.I0(acc_q0__0_carry__2_i_9_n_0),
        .I1(s_axis_tdata[31]),
        .I2(acc_q[15]),
        .I3(s_axis_tdata[30]),
        .I4(acc_q[14]),
        .I5(acc_q0__0_carry__2_i_12_n_0),
        .O(acc_q0__0_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    acc_q0__0_carry__2_i_6
       (.I0(acc_q0__0_carry__2_i_2_n_0),
        .I1(s_axis_tdata[30]),
        .I2(acc_q[14]),
        .I3(acc_q0__0_carry__2_i_12_n_0),
        .O(acc_q0__0_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__2_i_7
       (.I0(acc_q0__0_carry__2_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__2_i_11_n_0),
        .I3(acc_q0__0_carry__2_i_3_n_0),
        .I4(s_axis_tdata[29]),
        .I5(acc_q[13]),
        .O(acc_q0__0_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'h47B8B847B84747B8)) 
    acc_q0__0_carry__2_i_8
       (.I0(acc_q0__0_carry__2_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_12_n_0),
        .I3(acc_q0__0_carry__2_i_4_n_0),
        .I4(s_axis_tdata[28]),
        .I5(acc_q[12]),
        .O(acc_q0__0_carry__2_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__2_i_9
       (.I0(d_q0_carry__2_i_6_n_0),
        .I1(dc_shift[0]),
        .I2(d_q0_carry__2_i_7_n_0),
        .O(acc_q0__0_carry__2_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__3
       (.CI(acc_q0__0_carry__2_n_0),
        .CO({acc_q0__0_carry__3_n_0,acc_q0__0_carry__3_n_1,acc_q0__0_carry__3_n_2,acc_q0__0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__3_i_1_n_0,acc_q0__0_carry__3_i_2_n_0,acc_q0__0_carry__3_i_3_n_0,acc_q0__0_carry__3_i_4_n_0}),
        .O({acc_q0__0_carry__3_n_4,acc_q0__0_carry__3_n_5,acc_q0__0_carry__3_n_6,acc_q0__0_carry__3_n_7}),
        .S({acc_q0__0_carry__3_i_5_n_0,acc_q0__0_carry__3_i_6_n_0,acc_q0__0_carry__3_i_7_n_0,acc_q0__0_carry__3_i_8_n_0}));
  (* HLUTNM = "lutpair26" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__3_i_1
       (.I0(acc_q0__0_carry__3_i_9_n_0),
        .I1(acc_q[18]),
        .I2(acc_q0__0_carry__3_i_10_n_0),
        .I3(acc_q[17]),
        .O(acc_q0__0_carry__3_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__3_i_10
       (.I0(acc_q0__0_carry__3_i_14_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__3_i_15_n_0),
        .O(acc_q0__0_carry__3_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__3_i_11
       (.I0(acc_q0__0_carry__3_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(d_q0_carry__2_i_6_n_0),
        .O(acc_q0__0_carry__3_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__3_i_12
       (.I0(acc_q0__0_carry__3_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__3_i_13_n_0),
        .O(acc_q0__0_carry__3_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__3_i_13
       (.I0(acc_q0__0_carry__3_i_17_n_0),
        .I1(d_q0_carry__2_i_9_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__3_i_18_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__2_i_14_n_0),
        .O(acc_q0__0_carry__3_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__3_i_14
       (.I0(acc_q0__0_carry__3_i_19_n_0),
        .I1(acc_q0__0_carry__2_i_13_n_0),
        .I2(dc_shift[1]),
        .I3(d_q0_carry__2_i_8_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__1_i_16_n_0),
        .O(acc_q0__0_carry__3_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__3_i_15
       (.I0(acc_q0__0_carry__3_i_18_n_0),
        .I1(acc_q0__0_carry__2_i_14_n_0),
        .I2(dc_shift[1]),
        .I3(d_q0_carry__2_i_9_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__1_i_14_n_0),
        .O(acc_q0__0_carry__3_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__3_i_16
       (.I0(acc_q0__0_carry__3_i_20_n_0),
        .I1(d_q0_carry__2_i_8_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__3_i_19_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__2_i_13_n_0),
        .O(acc_q0__0_carry__3_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__3_i_17
       (.I0(acc_q[33]),
        .I1(dc_shift[3]),
        .I2(acc_q[25]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__3_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__3_i_18
       (.I0(acc_q[31]),
        .I1(dc_shift[3]),
        .I2(acc_q[23]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__3_i_18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__3_i_19
       (.I0(acc_q[32]),
        .I1(dc_shift[3]),
        .I2(acc_q[24]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__3_i_19_n_0));
  (* HLUTNM = "lutpair25" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__3_i_2
       (.I0(acc_q0__0_carry__3_i_10_n_0),
        .I1(acc_q[17]),
        .I2(acc_q0__0_carry__3_i_11_n_0),
        .I3(acc_q[16]),
        .O(acc_q0__0_carry__3_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__3_i_20
       (.I0(acc_q[34]),
        .I1(dc_shift[3]),
        .I2(acc_q[26]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__3_i_20_n_0));
  (* HLUTNM = "lutpair24" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__3_i_3
       (.I0(acc_q0__0_carry__3_i_11_n_0),
        .I1(acc_q[16]),
        .I2(s_axis_tdata[31]),
        .I3(acc_q[15]),
        .O(acc_q0__0_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h06)) 
    acc_q0__0_carry__3_i_4
       (.I0(acc_q[15]),
        .I1(s_axis_tdata[31]),
        .I2(acc_q0__0_carry__2_i_9_n_0),
        .O(acc_q0__0_carry__3_i_4_n_0));
  (* HLUTNM = "lutpair27" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__3_i_5
       (.I0(acc_q0__0_carry__3_i_12_n_0),
        .I1(acc_q[19]),
        .I2(acc_q0__0_carry__3_i_9_n_0),
        .I3(acc_q[18]),
        .I4(acc_q0__0_carry__3_i_1_n_0),
        .O(acc_q0__0_carry__3_i_5_n_0));
  (* HLUTNM = "lutpair26" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__3_i_6
       (.I0(acc_q0__0_carry__3_i_9_n_0),
        .I1(acc_q[18]),
        .I2(acc_q0__0_carry__3_i_10_n_0),
        .I3(acc_q[17]),
        .I4(acc_q0__0_carry__3_i_2_n_0),
        .O(acc_q0__0_carry__3_i_6_n_0));
  (* HLUTNM = "lutpair25" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__3_i_7
       (.I0(acc_q0__0_carry__3_i_10_n_0),
        .I1(acc_q[17]),
        .I2(acc_q0__0_carry__3_i_11_n_0),
        .I3(acc_q[16]),
        .I4(acc_q0__0_carry__3_i_3_n_0),
        .O(acc_q0__0_carry__3_i_7_n_0));
  (* HLUTNM = "lutpair24" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__3_i_8
       (.I0(acc_q0__0_carry__3_i_11_n_0),
        .I1(acc_q[16]),
        .I2(s_axis_tdata[31]),
        .I3(acc_q[15]),
        .I4(acc_q0__0_carry__3_i_4_n_0),
        .O(acc_q0__0_carry__3_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__3_i_9
       (.I0(acc_q0__0_carry__3_i_13_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__3_i_14_n_0),
        .O(acc_q0__0_carry__3_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__4
       (.CI(acc_q0__0_carry__3_n_0),
        .CO({acc_q0__0_carry__4_n_0,acc_q0__0_carry__4_n_1,acc_q0__0_carry__4_n_2,acc_q0__0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__4_i_1_n_0,acc_q0__0_carry__4_i_2_n_0,acc_q0__0_carry__4_i_3_n_0,acc_q0__0_carry__4_i_4_n_0}),
        .O({acc_q0__0_carry__4_n_4,acc_q0__0_carry__4_n_5,acc_q0__0_carry__4_n_6,acc_q0__0_carry__4_n_7}),
        .S({acc_q0__0_carry__4_i_5_n_0,acc_q0__0_carry__4_i_6_n_0,acc_q0__0_carry__4_i_7_n_0,acc_q0__0_carry__4_i_8_n_0}));
  (* HLUTNM = "lutpair30" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__4_i_1
       (.I0(acc_q0__0_carry__4_i_9_n_0),
        .I1(acc_q[22]),
        .I2(acc_q0__0_carry__4_i_10_n_0),
        .I3(acc_q[21]),
        .O(acc_q0__0_carry__4_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__4_i_10
       (.I0(acc_q0__0_carry__4_i_14_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__4_i_15_n_0),
        .O(acc_q0__0_carry__4_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__4_i_11
       (.I0(acc_q0__0_carry__4_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__3_i_16_n_0),
        .O(acc_q0__0_carry__4_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__4_i_12
       (.I0(acc_q0__0_carry__4_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__4_i_13_n_0),
        .O(acc_q0__0_carry__4_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__4_i_13
       (.I0(acc_q0__0_carry__4_i_17_n_0),
        .I1(acc_q0__0_carry__3_i_17_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__4_i_18_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__3_i_18_n_0),
        .O(acc_q0__0_carry__4_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__4_i_14
       (.I0(acc_q0__0_carry__4_i_19_n_0),
        .I1(acc_q0__0_carry__3_i_19_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__3_i_20_n_0),
        .I4(dc_shift[2]),
        .I5(d_q0_carry__2_i_8_n_0),
        .O(acc_q0__0_carry__4_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__4_i_15
       (.I0(acc_q0__0_carry__4_i_18_n_0),
        .I1(acc_q0__0_carry__3_i_18_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__3_i_17_n_0),
        .I4(dc_shift[2]),
        .I5(d_q0_carry__2_i_9_n_0),
        .O(acc_q0__0_carry__4_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__4_i_16
       (.I0(acc_q0__0_carry__4_i_20_n_0),
        .I1(acc_q0__0_carry__3_i_20_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__4_i_19_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__3_i_19_n_0),
        .O(acc_q0__0_carry__4_i_16_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__4_i_17
       (.I0(acc_q[37]),
        .I1(dc_shift[3]),
        .I2(acc_q[29]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__4_i_17_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__4_i_18
       (.I0(acc_q[35]),
        .I1(dc_shift[3]),
        .I2(acc_q[27]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__4_i_18_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__4_i_19
       (.I0(acc_q[36]),
        .I1(dc_shift[3]),
        .I2(acc_q[28]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__4_i_19_n_0));
  (* HLUTNM = "lutpair29" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__4_i_2
       (.I0(acc_q0__0_carry__4_i_10_n_0),
        .I1(acc_q[21]),
        .I2(acc_q0__0_carry__4_i_11_n_0),
        .I3(acc_q[20]),
        .O(acc_q0__0_carry__4_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFB800B8)) 
    acc_q0__0_carry__4_i_20
       (.I0(acc_q[38]),
        .I1(dc_shift[3]),
        .I2(acc_q[30]),
        .I3(dc_shift[4]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__4_i_20_n_0));
  (* HLUTNM = "lutpair28" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__4_i_3
       (.I0(acc_q0__0_carry__4_i_11_n_0),
        .I1(acc_q[20]),
        .I2(acc_q0__0_carry__3_i_12_n_0),
        .I3(acc_q[19]),
        .O(acc_q0__0_carry__4_i_3_n_0));
  (* HLUTNM = "lutpair27" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__4_i_4
       (.I0(acc_q0__0_carry__3_i_12_n_0),
        .I1(acc_q[19]),
        .I2(acc_q0__0_carry__3_i_9_n_0),
        .I3(acc_q[18]),
        .O(acc_q0__0_carry__4_i_4_n_0));
  (* HLUTNM = "lutpair31" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__4_i_5
       (.I0(acc_q0__0_carry__4_i_12_n_0),
        .I1(acc_q[23]),
        .I2(acc_q0__0_carry__4_i_9_n_0),
        .I3(acc_q[22]),
        .I4(acc_q0__0_carry__4_i_1_n_0),
        .O(acc_q0__0_carry__4_i_5_n_0));
  (* HLUTNM = "lutpair30" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__4_i_6
       (.I0(acc_q0__0_carry__4_i_9_n_0),
        .I1(acc_q[22]),
        .I2(acc_q0__0_carry__4_i_10_n_0),
        .I3(acc_q[21]),
        .I4(acc_q0__0_carry__4_i_2_n_0),
        .O(acc_q0__0_carry__4_i_6_n_0));
  (* HLUTNM = "lutpair29" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__4_i_7
       (.I0(acc_q0__0_carry__4_i_10_n_0),
        .I1(acc_q[21]),
        .I2(acc_q0__0_carry__4_i_11_n_0),
        .I3(acc_q[20]),
        .I4(acc_q0__0_carry__4_i_3_n_0),
        .O(acc_q0__0_carry__4_i_7_n_0));
  (* HLUTNM = "lutpair28" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__4_i_8
       (.I0(acc_q0__0_carry__4_i_11_n_0),
        .I1(acc_q[20]),
        .I2(acc_q0__0_carry__3_i_12_n_0),
        .I3(acc_q[19]),
        .I4(acc_q0__0_carry__4_i_4_n_0),
        .O(acc_q0__0_carry__4_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__4_i_9
       (.I0(acc_q0__0_carry__4_i_13_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__4_i_14_n_0),
        .O(acc_q0__0_carry__4_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__5
       (.CI(acc_q0__0_carry__4_n_0),
        .CO({acc_q0__0_carry__5_n_0,acc_q0__0_carry__5_n_1,acc_q0__0_carry__5_n_2,acc_q0__0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__5_i_1_n_0,acc_q0__0_carry__5_i_2_n_0,acc_q0__0_carry__5_i_3_n_0,acc_q0__0_carry__5_i_4_n_0}),
        .O({acc_q0__0_carry__5_n_4,acc_q0__0_carry__5_n_5,acc_q0__0_carry__5_n_6,acc_q0__0_carry__5_n_7}),
        .S({acc_q0__0_carry__5_i_5_n_0,acc_q0__0_carry__5_i_6_n_0,acc_q0__0_carry__5_i_7_n_0,acc_q0__0_carry__5_i_8_n_0}));
  (* HLUTNM = "lutpair34" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__5_i_1
       (.I0(acc_q0__0_carry__5_i_9_n_0),
        .I1(acc_q[26]),
        .I2(acc_q0__0_carry__5_i_10_n_0),
        .I3(acc_q[25]),
        .O(acc_q0__0_carry__5_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__5_i_10
       (.I0(acc_q0__0_carry__5_i_14_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__5_i_15_n_0),
        .O(acc_q0__0_carry__5_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__5_i_11
       (.I0(acc_q0__0_carry__5_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__4_i_16_n_0),
        .O(acc_q0__0_carry__5_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__5_i_12
       (.I0(acc_q0__0_carry__5_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__5_i_13_n_0),
        .O(acc_q0__0_carry__5_i_12_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__5_i_13
       (.I0(acc_q0__0_carry__5_i_17_n_0),
        .I1(acc_q0__0_carry__4_i_17_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__5_i_18_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__4_i_18_n_0),
        .O(acc_q0__0_carry__5_i_13_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__5_i_14
       (.I0(acc_q0__0_carry__5_i_19_n_0),
        .I1(acc_q0__0_carry__4_i_19_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__4_i_20_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__3_i_20_n_0),
        .O(acc_q0__0_carry__5_i_14_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__5_i_15
       (.I0(acc_q0__0_carry__5_i_18_n_0),
        .I1(acc_q0__0_carry__4_i_18_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__4_i_17_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__3_i_17_n_0),
        .O(acc_q0__0_carry__5_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__5_i_16
       (.I0(acc_q0__0_carry__5_i_20_n_0),
        .I1(acc_q0__0_carry__4_i_20_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__5_i_19_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__4_i_19_n_0),
        .O(acc_q0__0_carry__5_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_q0__0_carry__5_i_17
       (.I0(acc_q[33]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_q[39]),
        .O(acc_q0__0_carry__5_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_q0__0_carry__5_i_18
       (.I0(acc_q[31]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_q[39]),
        .O(acc_q0__0_carry__5_i_18_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_q0__0_carry__5_i_19
       (.I0(acc_q[32]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_q[39]),
        .O(acc_q0__0_carry__5_i_19_n_0));
  (* HLUTNM = "lutpair33" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__5_i_2
       (.I0(acc_q0__0_carry__5_i_10_n_0),
        .I1(acc_q[25]),
        .I2(acc_q0__0_carry__5_i_11_n_0),
        .I3(acc_q[24]),
        .O(acc_q0__0_carry__5_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFE02)) 
    acc_q0__0_carry__5_i_20
       (.I0(acc_q[34]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(acc_q[39]),
        .O(acc_q0__0_carry__5_i_20_n_0));
  (* HLUTNM = "lutpair32" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__5_i_3
       (.I0(acc_q0__0_carry__5_i_11_n_0),
        .I1(acc_q[24]),
        .I2(acc_q0__0_carry__4_i_12_n_0),
        .I3(acc_q[23]),
        .O(acc_q0__0_carry__5_i_3_n_0));
  (* HLUTNM = "lutpair31" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__5_i_4
       (.I0(acc_q0__0_carry__4_i_12_n_0),
        .I1(acc_q[23]),
        .I2(acc_q0__0_carry__4_i_9_n_0),
        .I3(acc_q[22]),
        .O(acc_q0__0_carry__5_i_4_n_0));
  (* HLUTNM = "lutpair35" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__5_i_5
       (.I0(acc_q0__0_carry__5_i_12_n_0),
        .I1(acc_q[27]),
        .I2(acc_q0__0_carry__5_i_9_n_0),
        .I3(acc_q[26]),
        .I4(acc_q0__0_carry__5_i_1_n_0),
        .O(acc_q0__0_carry__5_i_5_n_0));
  (* HLUTNM = "lutpair34" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__5_i_6
       (.I0(acc_q0__0_carry__5_i_9_n_0),
        .I1(acc_q[26]),
        .I2(acc_q0__0_carry__5_i_10_n_0),
        .I3(acc_q[25]),
        .I4(acc_q0__0_carry__5_i_2_n_0),
        .O(acc_q0__0_carry__5_i_6_n_0));
  (* HLUTNM = "lutpair33" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__5_i_7
       (.I0(acc_q0__0_carry__5_i_10_n_0),
        .I1(acc_q[25]),
        .I2(acc_q0__0_carry__5_i_11_n_0),
        .I3(acc_q[24]),
        .I4(acc_q0__0_carry__5_i_3_n_0),
        .O(acc_q0__0_carry__5_i_7_n_0));
  (* HLUTNM = "lutpair32" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__5_i_8
       (.I0(acc_q0__0_carry__5_i_11_n_0),
        .I1(acc_q[24]),
        .I2(acc_q0__0_carry__4_i_12_n_0),
        .I3(acc_q[23]),
        .I4(acc_q0__0_carry__5_i_4_n_0),
        .O(acc_q0__0_carry__5_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__5_i_9
       (.I0(acc_q0__0_carry__5_i_13_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__5_i_14_n_0),
        .O(acc_q0__0_carry__5_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__6
       (.CI(acc_q0__0_carry__5_n_0),
        .CO({acc_q0__0_carry__6_n_0,acc_q0__0_carry__6_n_1,acc_q0__0_carry__6_n_2,acc_q0__0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__6_i_1_n_0,acc_q0__0_carry__6_i_2_n_0,acc_q0__0_carry__6_i_3_n_0,acc_q0__0_carry__6_i_4_n_0}),
        .O({acc_q0__0_carry__6_n_4,acc_q0__0_carry__6_n_5,acc_q0__0_carry__6_n_6,acc_q0__0_carry__6_n_7}),
        .S({acc_q0__0_carry__6_i_5_n_0,acc_q0__0_carry__6_i_6_n_0,acc_q0__0_carry__6_i_7_n_0,acc_q0__0_carry__6_i_8_n_0}));
  (* HLUTNM = "lutpair38" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__6_i_1
       (.I0(acc_q0__0_carry__6_i_9_n_0),
        .I1(acc_q[30]),
        .I2(acc_q0__0_carry__6_i_10_n_0),
        .I3(acc_q[29]),
        .O(acc_q0__0_carry__6_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__6_i_10
       (.I0(acc_q0__0_carry__6_i_15_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__6_i_16_n_0),
        .O(acc_q0__0_carry__6_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__6_i_11
       (.I0(acc_q0__0_carry__6_i_16_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__5_i_16_n_0),
        .O(acc_q0__0_carry__6_i_11_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__6_i_12
       (.I0(acc_q0__0_carry__6_i_17_n_0),
        .I1(acc_q0__0_carry__6_i_18_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry__6_i_13_n_0),
        .I4(dc_shift[1]),
        .I5(acc_q0__0_carry__6_i_14_n_0),
        .O(acc_q0__0_carry__6_i_12_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_q0__0_carry__6_i_13
       (.I0(acc_q[37]),
        .I1(dc_shift[2]),
        .I2(acc_q[33]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_q[39]),
        .O(acc_q0__0_carry__6_i_13_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_q0__0_carry__6_i_14
       (.I0(acc_q[35]),
        .I1(dc_shift[2]),
        .I2(acc_q[31]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_q[39]),
        .O(acc_q0__0_carry__6_i_14_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc_q0__0_carry__6_i_15
       (.I0(acc_q0__0_carry__6_i_18_n_0),
        .I1(dc_shift[1]),
        .I2(acc_q0__0_carry__5_i_20_n_0),
        .I3(dc_shift[2]),
        .I4(acc_q0__0_carry__4_i_20_n_0),
        .O(acc_q0__0_carry__6_i_15_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc_q0__0_carry__6_i_16
       (.I0(acc_q0__0_carry__6_i_14_n_0),
        .I1(dc_shift[1]),
        .I2(acc_q0__0_carry__5_i_17_n_0),
        .I3(dc_shift[2]),
        .I4(acc_q0__0_carry__4_i_17_n_0),
        .O(acc_q0__0_carry__6_i_16_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_q0__0_carry__6_i_17
       (.I0(acc_q[38]),
        .I1(dc_shift[2]),
        .I2(acc_q[34]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_q[39]),
        .O(acc_q0__0_carry__6_i_17_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFB8000000B8)) 
    acc_q0__0_carry__6_i_18
       (.I0(acc_q[36]),
        .I1(dc_shift[2]),
        .I2(acc_q[32]),
        .I3(dc_shift[4]),
        .I4(dc_shift[3]),
        .I5(acc_q[39]),
        .O(acc_q0__0_carry__6_i_18_n_0));
  (* HLUTNM = "lutpair37" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__6_i_2
       (.I0(acc_q0__0_carry__6_i_10_n_0),
        .I1(acc_q[29]),
        .I2(acc_q0__0_carry__6_i_11_n_0),
        .I3(acc_q[28]),
        .O(acc_q0__0_carry__6_i_2_n_0));
  (* HLUTNM = "lutpair36" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__6_i_3
       (.I0(acc_q0__0_carry__6_i_11_n_0),
        .I1(acc_q[28]),
        .I2(acc_q0__0_carry__5_i_12_n_0),
        .I3(acc_q[27]),
        .O(acc_q0__0_carry__6_i_3_n_0));
  (* HLUTNM = "lutpair35" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__6_i_4
       (.I0(acc_q0__0_carry__5_i_12_n_0),
        .I1(acc_q[27]),
        .I2(acc_q0__0_carry__5_i_9_n_0),
        .I3(acc_q[26]),
        .O(acc_q0__0_carry__6_i_4_n_0));
  (* HLUTNM = "lutpair39" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__6_i_5
       (.I0(acc_q0__0_carry__6_i_12_n_0),
        .I1(acc_q[31]),
        .I2(acc_q0__0_carry__6_i_9_n_0),
        .I3(acc_q[30]),
        .I4(acc_q0__0_carry__6_i_1_n_0),
        .O(acc_q0__0_carry__6_i_5_n_0));
  (* HLUTNM = "lutpair38" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__6_i_6
       (.I0(acc_q0__0_carry__6_i_9_n_0),
        .I1(acc_q[30]),
        .I2(acc_q0__0_carry__6_i_10_n_0),
        .I3(acc_q[29]),
        .I4(acc_q0__0_carry__6_i_2_n_0),
        .O(acc_q0__0_carry__6_i_6_n_0));
  (* HLUTNM = "lutpair37" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__6_i_7
       (.I0(acc_q0__0_carry__6_i_10_n_0),
        .I1(acc_q[29]),
        .I2(acc_q0__0_carry__6_i_11_n_0),
        .I3(acc_q[28]),
        .I4(acc_q0__0_carry__6_i_3_n_0),
        .O(acc_q0__0_carry__6_i_7_n_0));
  (* HLUTNM = "lutpair36" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__6_i_8
       (.I0(acc_q0__0_carry__6_i_11_n_0),
        .I1(acc_q[28]),
        .I2(acc_q0__0_carry__5_i_12_n_0),
        .I3(acc_q[27]),
        .I4(acc_q0__0_carry__6_i_4_n_0),
        .O(acc_q0__0_carry__6_i_8_n_0));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    acc_q0__0_carry__6_i_9
       (.I0(acc_q0__0_carry__6_i_13_n_0),
        .I1(dc_shift[1]),
        .I2(acc_q0__0_carry__6_i_14_n_0),
        .I3(dc_shift[0]),
        .I4(acc_q0__0_carry__6_i_15_n_0),
        .O(acc_q0__0_carry__6_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__7
       (.CI(acc_q0__0_carry__6_n_0),
        .CO({acc_q0__0_carry__7_n_0,acc_q0__0_carry__7_n_1,acc_q0__0_carry__7_n_2,acc_q0__0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({acc_q0__0_carry__7_i_1_n_0,acc_q0__0_carry__7_i_2_n_0,acc_q0__0_carry__7_i_3_n_0,acc_q0__0_carry__7_i_4_n_0}),
        .O({acc_q0__0_carry__7_n_4,acc_q0__0_carry__7_n_5,acc_q0__0_carry__7_n_6,acc_q0__0_carry__7_n_7}),
        .S({acc_q0__0_carry__7_i_5_n_0,acc_q0__0_carry__7_i_6_n_0,acc_q0__0_carry__7_i_7_n_0,acc_q0__0_carry__7_i_8_n_0}));
  (* HLUTNM = "lutpair42" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__7_i_1
       (.I0(acc_q0__0_carry__7_i_9_n_0),
        .I1(acc_q[34]),
        .I2(acc_q0__0_carry__7_i_10_n_0),
        .I3(acc_q[33]),
        .O(acc_q0__0_carry__7_i_1_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__7_i_10
       (.I0(acc_q0__0_carry__7_i_15_n_0),
        .I1(acc_q0__0_carry__6_i_17_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry__7_i_14_n_0),
        .I4(dc_shift[1]),
        .I5(acc_q0__0_carry__6_i_13_n_0),
        .O(acc_q0__0_carry__7_i_10_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__7_i_11
       (.I0(acc_q0__0_carry__7_i_14_n_0),
        .I1(acc_q0__0_carry__6_i_13_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry__6_i_17_n_0),
        .I4(dc_shift[1]),
        .I5(acc_q0__0_carry__6_i_18_n_0),
        .O(acc_q0__0_carry__7_i_11_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__7_i_12
       (.I0(acc_q0__0_carry__7_i_16_n_0),
        .I1(acc_q0__0_carry__7_i_15_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry__7_i_13_n_0),
        .I4(dc_shift[1]),
        .I5(acc_q0__0_carry__7_i_14_n_0),
        .O(acc_q0__0_carry__7_i_12_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_q0__0_carry__7_i_13
       (.I0(acc_q[37]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__7_i_13_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_q0__0_carry__7_i_14
       (.I0(acc_q[35]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__7_i_14_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_q0__0_carry__7_i_15
       (.I0(acc_q[36]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__7_i_15_n_0));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    acc_q0__0_carry__7_i_16
       (.I0(acc_q[38]),
        .I1(dc_shift[4]),
        .I2(dc_shift[3]),
        .I3(dc_shift[2]),
        .I4(acc_q[39]),
        .O(acc_q0__0_carry__7_i_16_n_0));
  (* HLUTNM = "lutpair41" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__7_i_2
       (.I0(acc_q0__0_carry__7_i_10_n_0),
        .I1(acc_q[33]),
        .I2(acc_q0__0_carry__7_i_11_n_0),
        .I3(acc_q[32]),
        .O(acc_q0__0_carry__7_i_2_n_0));
  (* HLUTNM = "lutpair40" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__7_i_3
       (.I0(acc_q0__0_carry__7_i_11_n_0),
        .I1(acc_q[32]),
        .I2(acc_q0__0_carry__6_i_12_n_0),
        .I3(acc_q[31]),
        .O(acc_q0__0_carry__7_i_3_n_0));
  (* HLUTNM = "lutpair39" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__7_i_4
       (.I0(acc_q0__0_carry__6_i_12_n_0),
        .I1(acc_q[31]),
        .I2(acc_q0__0_carry__6_i_9_n_0),
        .I3(acc_q[30]),
        .O(acc_q0__0_carry__7_i_4_n_0));
  (* HLUTNM = "lutpair43" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__7_i_5
       (.I0(acc_q0__0_carry__7_i_12_n_0),
        .I1(acc_q[35]),
        .I2(acc_q0__0_carry__7_i_9_n_0),
        .I3(acc_q[34]),
        .I4(acc_q0__0_carry__7_i_1_n_0),
        .O(acc_q0__0_carry__7_i_5_n_0));
  (* HLUTNM = "lutpair42" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__7_i_6
       (.I0(acc_q0__0_carry__7_i_9_n_0),
        .I1(acc_q[34]),
        .I2(acc_q0__0_carry__7_i_10_n_0),
        .I3(acc_q[33]),
        .I4(acc_q0__0_carry__7_i_2_n_0),
        .O(acc_q0__0_carry__7_i_6_n_0));
  (* HLUTNM = "lutpair41" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__7_i_7
       (.I0(acc_q0__0_carry__7_i_10_n_0),
        .I1(acc_q[33]),
        .I2(acc_q0__0_carry__7_i_11_n_0),
        .I3(acc_q[32]),
        .I4(acc_q0__0_carry__7_i_3_n_0),
        .O(acc_q0__0_carry__7_i_7_n_0));
  (* HLUTNM = "lutpair40" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__7_i_8
       (.I0(acc_q0__0_carry__7_i_11_n_0),
        .I1(acc_q[32]),
        .I2(acc_q0__0_carry__6_i_12_n_0),
        .I3(acc_q[31]),
        .I4(acc_q0__0_carry__7_i_4_n_0),
        .O(acc_q0__0_carry__7_i_8_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry__7_i_9
       (.I0(acc_q0__0_carry__7_i_13_n_0),
        .I1(acc_q0__0_carry__7_i_14_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry__7_i_15_n_0),
        .I4(dc_shift[1]),
        .I5(acc_q0__0_carry__6_i_17_n_0),
        .O(acc_q0__0_carry__7_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc_q0__0_carry__8
       (.CI(acc_q0__0_carry__7_n_0),
        .CO({NLW_acc_q0__0_carry__8_CO_UNCONNECTED[3],acc_q0__0_carry__8_n_1,acc_q0__0_carry__8_n_2,acc_q0__0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,acc_q0__0_carry__8_i_1_n_0,acc_q0__0_carry__8_i_2_n_0,acc_q0__0_carry__8_i_3_n_0}),
        .O({acc_q0__0_carry__8_n_4,acc_q0__0_carry__8_n_5,acc_q0__0_carry__8_n_6,acc_q0__0_carry__8_n_7}),
        .S({acc_q0__0_carry__8_i_4_n_0,acc_q0__0_carry__8_i_5_n_0,acc_q0__0_carry__8_i_6_n_0,acc_q0__0_carry__8_i_7_n_0}));
  (* HLUTNM = "lutpair45" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__8_i_1
       (.I0(acc_q0__0_carry__8_i_8_n_0),
        .I1(acc_q[37]),
        .I2(acc_q0__0_carry__8_i_9_n_0),
        .I3(acc_q[36]),
        .O(acc_q0__0_carry__8_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__8_i_10
       (.I0(acc_q[39]),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__8_i_11_n_0),
        .O(acc_q0__0_carry__8_i_10_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000004)) 
    acc_q0__0_carry__8_i_11
       (.I0(dc_shift[1]),
        .I1(acc_q[38]),
        .I2(dc_shift[4]),
        .I3(dc_shift[3]),
        .I4(dc_shift[2]),
        .I5(acc_q[39]),
        .O(acc_q0__0_carry__8_i_11_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFE00000004)) 
    acc_q0__0_carry__8_i_12
       (.I0(dc_shift[1]),
        .I1(acc_q[37]),
        .I2(dc_shift[4]),
        .I3(dc_shift[3]),
        .I4(dc_shift[2]),
        .I5(acc_q[39]),
        .O(acc_q0__0_carry__8_i_12_n_0));
  (* HLUTNM = "lutpair44" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__8_i_2
       (.I0(acc_q0__0_carry__8_i_9_n_0),
        .I1(acc_q[36]),
        .I2(acc_q0__0_carry__7_i_12_n_0),
        .I3(acc_q[35]),
        .O(acc_q0__0_carry__8_i_2_n_0));
  (* HLUTNM = "lutpair43" *) 
  LUT4 #(
    .INIT(16'h6606)) 
    acc_q0__0_carry__8_i_3
       (.I0(acc_q0__0_carry__7_i_12_n_0),
        .I1(acc_q[35]),
        .I2(acc_q0__0_carry__7_i_9_n_0),
        .I3(acc_q[34]),
        .O(acc_q0__0_carry__8_i_3_n_0));
  LUT4 #(
    .INIT(16'hF4BF)) 
    acc_q0__0_carry__8_i_4
       (.I0(acc_q[37]),
        .I1(acc_q0__0_carry__8_i_8_n_0),
        .I2(acc_q0__0_carry__8_i_10_n_0),
        .I3(acc_q[38]),
        .O(acc_q0__0_carry__8_i_4_n_0));
  LUT5 #(
    .INIT(32'h69966969)) 
    acc_q0__0_carry__8_i_5
       (.I0(acc_q0__0_carry__8_i_1_n_0),
        .I1(acc_q[38]),
        .I2(acc_q0__0_carry__8_i_10_n_0),
        .I3(acc_q[37]),
        .I4(acc_q0__0_carry__8_i_8_n_0),
        .O(acc_q0__0_carry__8_i_5_n_0));
  (* HLUTNM = "lutpair45" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__8_i_6
       (.I0(acc_q0__0_carry__8_i_8_n_0),
        .I1(acc_q[37]),
        .I2(acc_q0__0_carry__8_i_9_n_0),
        .I3(acc_q[36]),
        .I4(acc_q0__0_carry__8_i_2_n_0),
        .O(acc_q0__0_carry__8_i_6_n_0));
  (* HLUTNM = "lutpair44" *) 
  LUT5 #(
    .INIT(32'h66969969)) 
    acc_q0__0_carry__8_i_7
       (.I0(acc_q0__0_carry__8_i_9_n_0),
        .I1(acc_q[36]),
        .I2(acc_q0__0_carry__7_i_12_n_0),
        .I3(acc_q[35]),
        .I4(acc_q0__0_carry__8_i_3_n_0),
        .O(acc_q0__0_carry__8_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    acc_q0__0_carry__8_i_8
       (.I0(acc_q0__0_carry__8_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__8_i_12_n_0),
        .O(acc_q0__0_carry__8_i_8_n_0));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    acc_q0__0_carry__8_i_9
       (.I0(acc_q0__0_carry__8_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__7_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry__7_i_15_n_0),
        .O(acc_q0__0_carry__8_i_9_n_0));
  LUT5 #(
    .INIT(32'hFFE2E200)) 
    acc_q0__0_carry_i_1
       (.I0(acc_q0__0_carry_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry_i_10_n_0),
        .I3(acc_q[2]),
        .I4(s_axis_tdata[18]),
        .O(acc_q0__0_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h00CC33FF47474747)) 
    acc_q0__0_carry_i_10
       (.I0(acc_q0__0_carry_i_18_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry_i_19_n_0),
        .I3(acc_q0__0_carry_i_20_n_0),
        .I4(acc_q0__0_carry_i_21_n_0),
        .I5(dc_shift[1]),
        .O(acc_q0__0_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h474747470033CCFF)) 
    acc_q0__0_carry_i_11
       (.I0(acc_q0__0_carry_i_18_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry_i_19_n_0),
        .I3(acc_q0__0_carry_i_22_n_0),
        .I4(acc_q0__0_carry_i_21_n_0),
        .I5(dc_shift[1]),
        .O(acc_q0__0_carry_i_11_n_0));
  LUT6 #(
    .INIT(64'h001D331DCC1DFF1D)) 
    acc_q0__0_carry_i_12
       (.I0(acc_q0__0_carry_i_17_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry_i_16_n_0),
        .I3(dc_shift[1]),
        .I4(acc_q0__0_carry_i_14_n_0),
        .I5(acc_q0__0_carry_i_23_n_0),
        .O(acc_q0__0_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'h474747470033CCFF)) 
    acc_q0__0_carry_i_13
       (.I0(acc_q0__0_carry_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry_i_15_n_0),
        .I3(acc_q0__0_carry_i_24_n_0),
        .I4(acc_q0__0_carry_i_17_n_0),
        .I5(dc_shift[1]),
        .O(acc_q0__0_carry_i_13_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_14
       (.I0(acc_q[6]),
        .I1(acc_q[22]),
        .I2(dc_shift[3]),
        .I3(acc_q[30]),
        .I4(dc_shift[4]),
        .I5(acc_q[14]),
        .O(acc_q0__0_carry_i_14_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_15
       (.I0(acc_q[2]),
        .I1(acc_q[18]),
        .I2(dc_shift[3]),
        .I3(acc_q[26]),
        .I4(dc_shift[4]),
        .I5(acc_q[10]),
        .O(acc_q0__0_carry_i_15_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry_i_16
       (.I0(acc_q[32]),
        .I1(acc_q[16]),
        .I2(dc_shift[3]),
        .I3(acc_q[24]),
        .I4(dc_shift[4]),
        .I5(acc_q[8]),
        .O(acc_q0__0_carry_i_16_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_17
       (.I0(acc_q[4]),
        .I1(acc_q[20]),
        .I2(dc_shift[3]),
        .I3(acc_q[28]),
        .I4(dc_shift[4]),
        .I5(acc_q[12]),
        .O(acc_q0__0_carry_i_17_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_18
       (.I0(acc_q[7]),
        .I1(acc_q[23]),
        .I2(dc_shift[3]),
        .I3(acc_q[31]),
        .I4(dc_shift[4]),
        .I5(acc_q[15]),
        .O(acc_q0__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_19
       (.I0(acc_q[3]),
        .I1(acc_q[19]),
        .I2(dc_shift[3]),
        .I3(acc_q[27]),
        .I4(dc_shift[4]),
        .I5(acc_q[11]),
        .O(acc_q0__0_carry_i_19_n_0));
  LUT5 #(
    .INIT(32'hFFE2E200)) 
    acc_q0__0_carry_i_2
       (.I0(acc_q0__0_carry_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry_i_9_n_0),
        .I3(acc_q[1]),
        .I4(s_axis_tdata[17]),
        .O(acc_q0__0_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry_i_20
       (.I0(acc_q[33]),
        .I1(acc_q[17]),
        .I2(dc_shift[3]),
        .I3(acc_q[25]),
        .I4(dc_shift[4]),
        .I5(acc_q[9]),
        .O(acc_q0__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_21
       (.I0(acc_q[5]),
        .I1(acc_q[21]),
        .I2(dc_shift[3]),
        .I3(acc_q[29]),
        .I4(dc_shift[4]),
        .I5(acc_q[13]),
        .O(acc_q0__0_carry_i_21_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_22
       (.I0(acc_q[1]),
        .I1(acc_q[17]),
        .I2(dc_shift[3]),
        .I3(acc_q[25]),
        .I4(dc_shift[4]),
        .I5(acc_q[9]),
        .O(acc_q0__0_carry_i_22_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    acc_q0__0_carry_i_23
       (.I0(acc_q[34]),
        .I1(acc_q[18]),
        .I2(dc_shift[3]),
        .I3(acc_q[26]),
        .I4(dc_shift[4]),
        .I5(acc_q[10]),
        .O(acc_q0__0_carry_i_23_n_0));
  LUT6 #(
    .INIT(64'hFC0CFAFAFC0C0A0A)) 
    acc_q0__0_carry_i_24
       (.I0(acc_q[0]),
        .I1(acc_q[16]),
        .I2(dc_shift[3]),
        .I3(acc_q[24]),
        .I4(dc_shift[4]),
        .I5(acc_q[8]),
        .O(acc_q0__0_carry_i_24_n_0));
  (* HLUTNM = "lutpair23" *) 
  LUT2 #(
    .INIT(4'hE)) 
    acc_q0__0_carry_i_3
       (.I0(s_axis_tdata[16]),
        .I1(acc_q[0]),
        .O(acc_q0__0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    acc_q0__0_carry_i_4
       (.I0(s_axis_tdata[16]),
        .I1(acc_q[0]),
        .O(acc_q0__0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h6996696969969696)) 
    acc_q0__0_carry_i_5
       (.I0(acc_q0__0_carry_i_1_n_0),
        .I1(s_axis_tdata[19]),
        .I2(acc_q[3]),
        .I3(acc_q0__0_carry_i_12_n_0),
        .I4(dc_shift[0]),
        .I5(acc_q0__0_carry_i_10_n_0),
        .O(acc_q0__0_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h6996696969969696)) 
    acc_q0__0_carry_i_6
       (.I0(acc_q0__0_carry_i_2_n_0),
        .I1(s_axis_tdata[18]),
        .I2(acc_q[2]),
        .I3(acc_q0__0_carry_i_10_n_0),
        .I4(dc_shift[0]),
        .I5(acc_q0__0_carry_i_9_n_0),
        .O(acc_q0__0_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h6996696969969696)) 
    acc_q0__0_carry_i_7
       (.I0(acc_q0__0_carry_i_3_n_0),
        .I1(s_axis_tdata[17]),
        .I2(acc_q[1]),
        .I3(acc_q0__0_carry_i_9_n_0),
        .I4(dc_shift[0]),
        .I5(acc_q0__0_carry_i_11_n_0),
        .O(acc_q0__0_carry_i_7_n_0));
  (* HLUTNM = "lutpair23" *) 
  LUT5 #(
    .INIT(32'h66699969)) 
    acc_q0__0_carry_i_8
       (.I0(s_axis_tdata[16]),
        .I1(acc_q[0]),
        .I2(acc_q0__0_carry_i_13_n_0),
        .I3(dc_shift[0]),
        .I4(acc_q0__0_carry_i_11_n_0),
        .O(acc_q0__0_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'h00CC33FF47474747)) 
    acc_q0__0_carry_i_9
       (.I0(acc_q0__0_carry_i_14_n_0),
        .I1(dc_shift[2]),
        .I2(acc_q0__0_carry_i_15_n_0),
        .I3(acc_q0__0_carry_i_16_n_0),
        .I4(acc_q0__0_carry_i_17_n_0),
        .I5(dc_shift[1]),
        .O(acc_q0__0_carry_i_9_n_0));
  FDRE \acc_q_reg[0] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry_n_7),
        .Q(acc_q[0]),
        .R(clear));
  FDRE \acc_q_reg[10] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__1_n_5),
        .Q(acc_q[10]),
        .R(clear));
  FDRE \acc_q_reg[11] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__1_n_4),
        .Q(acc_q[11]),
        .R(clear));
  FDRE \acc_q_reg[12] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__2_n_7),
        .Q(acc_q[12]),
        .R(clear));
  FDRE \acc_q_reg[13] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__2_n_6),
        .Q(acc_q[13]),
        .R(clear));
  FDRE \acc_q_reg[14] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__2_n_5),
        .Q(acc_q[14]),
        .R(clear));
  FDRE \acc_q_reg[15] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__2_n_4),
        .Q(acc_q[15]),
        .R(clear));
  FDRE \acc_q_reg[16] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__3_n_7),
        .Q(acc_q[16]),
        .R(clear));
  FDRE \acc_q_reg[17] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__3_n_6),
        .Q(acc_q[17]),
        .R(clear));
  FDRE \acc_q_reg[18] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__3_n_5),
        .Q(acc_q[18]),
        .R(clear));
  FDRE \acc_q_reg[19] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__3_n_4),
        .Q(acc_q[19]),
        .R(clear));
  FDRE \acc_q_reg[1] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry_n_6),
        .Q(acc_q[1]),
        .R(clear));
  FDRE \acc_q_reg[20] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__4_n_7),
        .Q(acc_q[20]),
        .R(clear));
  FDRE \acc_q_reg[21] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__4_n_6),
        .Q(acc_q[21]),
        .R(clear));
  FDRE \acc_q_reg[22] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__4_n_5),
        .Q(acc_q[22]),
        .R(clear));
  FDRE \acc_q_reg[23] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__4_n_4),
        .Q(acc_q[23]),
        .R(clear));
  FDRE \acc_q_reg[24] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__5_n_7),
        .Q(acc_q[24]),
        .R(clear));
  FDRE \acc_q_reg[25] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__5_n_6),
        .Q(acc_q[25]),
        .R(clear));
  FDRE \acc_q_reg[26] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__5_n_5),
        .Q(acc_q[26]),
        .R(clear));
  FDRE \acc_q_reg[27] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__5_n_4),
        .Q(acc_q[27]),
        .R(clear));
  FDRE \acc_q_reg[28] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__6_n_7),
        .Q(acc_q[28]),
        .R(clear));
  FDRE \acc_q_reg[29] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__6_n_6),
        .Q(acc_q[29]),
        .R(clear));
  FDRE \acc_q_reg[2] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry_n_5),
        .Q(acc_q[2]),
        .R(clear));
  FDRE \acc_q_reg[30] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__6_n_5),
        .Q(acc_q[30]),
        .R(clear));
  FDRE \acc_q_reg[31] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__6_n_4),
        .Q(acc_q[31]),
        .R(clear));
  FDRE \acc_q_reg[32] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__7_n_7),
        .Q(acc_q[32]),
        .R(clear));
  FDRE \acc_q_reg[33] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__7_n_6),
        .Q(acc_q[33]),
        .R(clear));
  FDRE \acc_q_reg[34] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__7_n_5),
        .Q(acc_q[34]),
        .R(clear));
  FDRE \acc_q_reg[35] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__7_n_4),
        .Q(acc_q[35]),
        .R(clear));
  FDRE \acc_q_reg[36] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__8_n_7),
        .Q(acc_q[36]),
        .R(clear));
  FDRE \acc_q_reg[37] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__8_n_6),
        .Q(acc_q[37]),
        .R(clear));
  FDRE \acc_q_reg[38] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__8_n_5),
        .Q(acc_q[38]),
        .R(clear));
  FDRE \acc_q_reg[39] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__8_n_4),
        .Q(acc_q[39]),
        .R(clear));
  FDRE \acc_q_reg[3] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry_n_4),
        .Q(acc_q[3]),
        .R(clear));
  FDRE \acc_q_reg[4] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__0_n_7),
        .Q(acc_q[4]),
        .R(clear));
  FDRE \acc_q_reg[5] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__0_n_6),
        .Q(acc_q[5]),
        .R(clear));
  FDRE \acc_q_reg[6] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__0_n_5),
        .Q(acc_q[6]),
        .R(clear));
  FDRE \acc_q_reg[7] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__0_n_4),
        .Q(acc_q[7]),
        .R(clear));
  FDRE \acc_q_reg[8] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__1_n_7),
        .Q(acc_q[8]),
        .R(clear));
  FDRE \acc_q_reg[9] 
       (.C(aclk),
        .CE(fire),
        .D(acc_q0__0_carry__1_n_6),
        .Q(acc_q[9]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry
       (.CI(1'b0),
        .CO({d_i0_carry_n_0,d_i0_carry_n_1,d_i0_carry_n_2,d_i0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(s_axis_tdata[3:0]),
        .O(d_i0[3:0]),
        .S({d_i0_carry_i_1_n_0,d_i0_carry_i_2_n_0,d_i0_carry_i_3_n_0,d_i0_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__0
       (.CI(d_i0_carry_n_0),
        .CO({d_i0_carry__0_n_0,d_i0_carry__0_n_1,d_i0_carry__0_n_2,d_i0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[7:4]),
        .O(d_i0[7:4]),
        .S({d_i0_carry__0_i_1_n_0,d_i0_carry__0_i_2_n_0,d_i0_carry__0_i_3_n_0,d_i0_carry__0_i_4_n_0}));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__0_i_1
       (.I0(acc_i0__0_carry__0_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_9_n_0),
        .I3(s_axis_tdata[7]),
        .O(d_i0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__0_i_2
       (.I0(acc_i0__0_carry__0_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_10_n_0),
        .I3(s_axis_tdata[6]),
        .O(d_i0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__0_i_3
       (.I0(acc_i0__0_carry__0_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_11_n_0),
        .I3(s_axis_tdata[5]),
        .O(d_i0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__0_i_4
       (.I0(acc_i0__0_carry__0_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry_i_12_n_0),
        .I3(s_axis_tdata[4]),
        .O(d_i0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__1
       (.CI(d_i0_carry__0_n_0),
        .CO({d_i0_carry__1_n_0,d_i0_carry__1_n_1,d_i0_carry__1_n_2,d_i0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[11:8]),
        .O(d_i0[11:8]),
        .S({d_i0_carry__1_i_1_n_0,d_i0_carry__1_i_2_n_0,d_i0_carry__1_i_3_n_0,d_i0_carry__1_i_4_n_0}));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__1_i_1
       (.I0(acc_i0__0_carry__1_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_9_n_0),
        .I3(s_axis_tdata[11]),
        .O(d_i0_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__1_i_2
       (.I0(acc_i0__0_carry__1_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_10_n_0),
        .I3(s_axis_tdata[10]),
        .O(d_i0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__1_i_3
       (.I0(acc_i0__0_carry__1_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_11_n_0),
        .I3(s_axis_tdata[9]),
        .O(d_i0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__1_i_4
       (.I0(acc_i0__0_carry__1_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__0_i_12_n_0),
        .I3(s_axis_tdata[8]),
        .O(d_i0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__2
       (.CI(d_i0_carry__1_n_0),
        .CO({d_i0_carry__2_n_0,d_i0_carry__2_n_1,d_i0_carry__2_n_2,d_i0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({d_i0_carry__2_i_1_n_0,s_axis_tdata[14:12]}),
        .O(d_i0[15:12]),
        .S({d_i0_carry__2_i_2_n_0,d_i0_carry__2_i_3_n_0,d_i0_carry__2_i_4_n_0,d_i0_carry__2_i_5_n_0}));
  LUT3 #(
    .INIT(8'hB8)) 
    d_i0_carry__2_i_1
       (.I0(d_i0_carry__2_i_6_n_0),
        .I1(dc_shift[0]),
        .I2(d_i0_carry__2_i_7_n_0),
        .O(d_i0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__2_i_2
       (.I0(acc_i0__0_carry__2_i_9_n_0),
        .I1(s_axis_tdata[15]),
        .O(d_i0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    d_i0_carry__2_i_3
       (.I0(s_axis_tdata[14]),
        .I1(acc_i0__0_carry__2_i_12_n_0),
        .O(d_i0_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__2_i_4
       (.I0(acc_i0__0_carry__2_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__2_i_11_n_0),
        .I3(s_axis_tdata[13]),
        .O(d_i0_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_i0_carry__2_i_5
       (.I0(acc_i0__0_carry__2_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_i0__0_carry__1_i_12_n_0),
        .I3(s_axis_tdata[12]),
        .O(d_i0_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    d_i0_carry__2_i_6
       (.I0(d_i0_carry__2_i_8_n_0),
        .I1(acc_i0__0_carry__1_i_16_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__2_i_13_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__1_i_15_n_0),
        .O(d_i0_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    d_i0_carry__2_i_7
       (.I0(d_i0_carry__2_i_9_n_0),
        .I1(acc_i0__0_carry__1_i_14_n_0),
        .I2(dc_shift[1]),
        .I3(acc_i0__0_carry__2_i_14_n_0),
        .I4(dc_shift[2]),
        .I5(acc_i0__0_carry__1_i_13_n_0),
        .O(d_i0_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    d_i0_carry__2_i_8
       (.I0(acc_i[30]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[38]),
        .I4(dc_shift[4]),
        .I5(acc_i[22]),
        .O(d_i0_carry__2_i_8_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    d_i0_carry__2_i_9
       (.I0(acc_i[29]),
        .I1(acc_i[39]),
        .I2(dc_shift[3]),
        .I3(acc_i[37]),
        .I4(dc_shift[4]),
        .I5(acc_i[21]),
        .O(d_i0_carry__2_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__3
       (.CI(d_i0_carry__2_n_0),
        .CO({d_i0_carry__3_n_0,d_i0_carry__3_n_1,d_i0_carry__3_n_2,d_i0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({d_i0_carry__3_i_1_n_0,d_i0_carry__3_i_2_n_0,d_i0_carry__3_i_3_n_0,d_i0_carry__3_i_4_n_0}),
        .O(d_i0[19:16]),
        .S({d_i0_carry__3_i_5_n_0,d_i0_carry__3_i_6_n_0,d_i0_carry__3_i_7_n_0,d_i0_carry__3_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__3_i_1
       (.I0(acc_i0__0_carry__3_i_9_n_0),
        .O(d_i0_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__3_i_2
       (.I0(acc_i0__0_carry__3_i_10_n_0),
        .O(d_i0_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__3_i_3
       (.I0(acc_i0__0_carry__3_i_11_n_0),
        .O(d_i0_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__3_i_4
       (.I0(acc_i0__0_carry__2_i_9_n_0),
        .O(d_i0_carry__3_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__3_i_5
       (.I0(acc_i0__0_carry__3_i_9_n_0),
        .I1(acc_i0__0_carry__3_i_12_n_0),
        .O(d_i0_carry__3_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__3_i_6
       (.I0(acc_i0__0_carry__3_i_10_n_0),
        .I1(acc_i0__0_carry__3_i_9_n_0),
        .O(d_i0_carry__3_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__3_i_7
       (.I0(acc_i0__0_carry__3_i_11_n_0),
        .I1(acc_i0__0_carry__3_i_10_n_0),
        .O(d_i0_carry__3_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__3_i_8
       (.I0(acc_i0__0_carry__2_i_9_n_0),
        .I1(acc_i0__0_carry__3_i_11_n_0),
        .O(d_i0_carry__3_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__4
       (.CI(d_i0_carry__3_n_0),
        .CO({d_i0_carry__4_n_0,d_i0_carry__4_n_1,d_i0_carry__4_n_2,d_i0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({d_i0_carry__4_i_1_n_0,d_i0_carry__4_i_2_n_0,d_i0_carry__4_i_3_n_0,d_i0_carry__4_i_4_n_0}),
        .O(d_i0[23:20]),
        .S({d_i0_carry__4_i_5_n_0,d_i0_carry__4_i_6_n_0,d_i0_carry__4_i_7_n_0,d_i0_carry__4_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__4_i_1
       (.I0(acc_i0__0_carry__4_i_9_n_0),
        .O(d_i0_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__4_i_2
       (.I0(acc_i0__0_carry__4_i_10_n_0),
        .O(d_i0_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__4_i_3
       (.I0(acc_i0__0_carry__4_i_11_n_0),
        .O(d_i0_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__4_i_4
       (.I0(acc_i0__0_carry__3_i_12_n_0),
        .O(d_i0_carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__4_i_5
       (.I0(acc_i0__0_carry__4_i_9_n_0),
        .I1(acc_i0__0_carry__4_i_12_n_0),
        .O(d_i0_carry__4_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__4_i_6
       (.I0(acc_i0__0_carry__4_i_10_n_0),
        .I1(acc_i0__0_carry__4_i_9_n_0),
        .O(d_i0_carry__4_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__4_i_7
       (.I0(acc_i0__0_carry__4_i_11_n_0),
        .I1(acc_i0__0_carry__4_i_10_n_0),
        .O(d_i0_carry__4_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__4_i_8
       (.I0(acc_i0__0_carry__3_i_12_n_0),
        .I1(acc_i0__0_carry__4_i_11_n_0),
        .O(d_i0_carry__4_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__5
       (.CI(d_i0_carry__4_n_0),
        .CO({d_i0_carry__5_n_0,d_i0_carry__5_n_1,d_i0_carry__5_n_2,d_i0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({d_i0_carry__5_i_1_n_0,d_i0_carry__5_i_2_n_0,d_i0_carry__5_i_3_n_0,d_i0_carry__5_i_4_n_0}),
        .O(d_i0[27:24]),
        .S({d_i0_carry__5_i_5_n_0,d_i0_carry__5_i_6_n_0,d_i0_carry__5_i_7_n_0,d_i0_carry__5_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__5_i_1
       (.I0(acc_i0__0_carry__5_i_9_n_0),
        .O(d_i0_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__5_i_2
       (.I0(acc_i0__0_carry__5_i_10_n_0),
        .O(d_i0_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__5_i_3
       (.I0(acc_i0__0_carry__5_i_11_n_0),
        .O(d_i0_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__5_i_4
       (.I0(acc_i0__0_carry__4_i_12_n_0),
        .O(d_i0_carry__5_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__5_i_5
       (.I0(acc_i0__0_carry__5_i_9_n_0),
        .I1(acc_i0__0_carry__5_i_12_n_0),
        .O(d_i0_carry__5_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__5_i_6
       (.I0(acc_i0__0_carry__5_i_10_n_0),
        .I1(acc_i0__0_carry__5_i_9_n_0),
        .O(d_i0_carry__5_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__5_i_7
       (.I0(acc_i0__0_carry__5_i_11_n_0),
        .I1(acc_i0__0_carry__5_i_10_n_0),
        .O(d_i0_carry__5_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__5_i_8
       (.I0(acc_i0__0_carry__4_i_12_n_0),
        .I1(acc_i0__0_carry__5_i_11_n_0),
        .O(d_i0_carry__5_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__6
       (.CI(d_i0_carry__5_n_0),
        .CO({d_i0_carry__6_n_0,d_i0_carry__6_n_1,d_i0_carry__6_n_2,d_i0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({d_i0_carry__6_i_1_n_0,d_i0_carry__6_i_2_n_0,d_i0_carry__6_i_3_n_0,d_i0_carry__6_i_4_n_0}),
        .O(d_i0[31:28]),
        .S({d_i0_carry__6_i_5_n_0,d_i0_carry__6_i_6_n_0,d_i0_carry__6_i_7_n_0,d_i0_carry__6_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__6_i_1
       (.I0(acc_i0__0_carry__6_i_9_n_0),
        .O(d_i0_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__6_i_2
       (.I0(acc_i0__0_carry__6_i_10_n_0),
        .O(d_i0_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__6_i_3
       (.I0(acc_i0__0_carry__6_i_11_n_0),
        .O(d_i0_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__6_i_4
       (.I0(acc_i0__0_carry__5_i_12_n_0),
        .O(d_i0_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__6_i_5
       (.I0(acc_i0__0_carry__6_i_9_n_0),
        .I1(acc_i0__0_carry__6_i_12_n_0),
        .O(d_i0_carry__6_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__6_i_6
       (.I0(acc_i0__0_carry__6_i_10_n_0),
        .I1(acc_i0__0_carry__6_i_9_n_0),
        .O(d_i0_carry__6_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__6_i_7
       (.I0(acc_i0__0_carry__6_i_11_n_0),
        .I1(acc_i0__0_carry__6_i_10_n_0),
        .O(d_i0_carry__6_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__6_i_8
       (.I0(acc_i0__0_carry__5_i_12_n_0),
        .I1(acc_i0__0_carry__6_i_11_n_0),
        .O(d_i0_carry__6_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__7
       (.CI(d_i0_carry__6_n_0),
        .CO({d_i0_carry__7_n_0,d_i0_carry__7_n_1,d_i0_carry__7_n_2,d_i0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({d_i0_carry__7_i_1_n_0,d_i0_carry__7_i_2_n_0,d_i0_carry__7_i_3_n_0,d_i0_carry__7_i_4_n_0}),
        .O(d_i0[35:32]),
        .S({d_i0_carry__7_i_5_n_0,d_i0_carry__7_i_6_n_0,d_i0_carry__7_i_7_n_0,d_i0_carry__7_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__7_i_1
       (.I0(acc_i0__0_carry__7_i_9_n_0),
        .O(d_i0_carry__7_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__7_i_2
       (.I0(acc_i0__0_carry__7_i_10_n_0),
        .O(d_i0_carry__7_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__7_i_3
       (.I0(acc_i0__0_carry__7_i_11_n_0),
        .O(d_i0_carry__7_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__7_i_4
       (.I0(acc_i0__0_carry__6_i_12_n_0),
        .O(d_i0_carry__7_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__7_i_5
       (.I0(acc_i0__0_carry__7_i_9_n_0),
        .I1(acc_i0__0_carry__7_i_12_n_0),
        .O(d_i0_carry__7_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__7_i_6
       (.I0(acc_i0__0_carry__7_i_10_n_0),
        .I1(acc_i0__0_carry__7_i_9_n_0),
        .O(d_i0_carry__7_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__7_i_7
       (.I0(acc_i0__0_carry__7_i_11_n_0),
        .I1(acc_i0__0_carry__7_i_10_n_0),
        .O(d_i0_carry__7_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__7_i_8
       (.I0(acc_i0__0_carry__6_i_12_n_0),
        .I1(acc_i0__0_carry__7_i_11_n_0),
        .O(d_i0_carry__7_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_i0_carry__8
       (.CI(d_i0_carry__7_n_0),
        .CO({NLW_d_i0_carry__8_CO_UNCONNECTED[3],d_i0_carry__8_n_1,d_i0_carry__8_n_2,d_i0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,d_i0_carry__8_i_1_n_0,d_i0_carry__8_i_2_n_0,d_i0_carry__8_i_3_n_0}),
        .O(d_i0[39:36]),
        .S({d_i0_carry__8_i_4_n_0,d_i0_carry__8_i_5_n_0,d_i0_carry__8_i_6_n_0,d_i0_carry__8_i_7_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__8_i_1
       (.I0(acc_i0__0_carry__8_i_8_n_0),
        .O(d_i0_carry__8_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__8_i_2
       (.I0(acc_i0__0_carry__8_i_9_n_0),
        .O(d_i0_carry__8_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_i0_carry__8_i_3
       (.I0(acc_i0__0_carry__7_i_12_n_0),
        .O(d_i0_carry__8_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__8_i_4
       (.I0(acc_i[39]),
        .I1(acc_i0__0_carry__8_i_10_n_0),
        .O(d_i0_carry__8_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__8_i_5
       (.I0(acc_i0__0_carry__8_i_8_n_0),
        .I1(acc_i0__0_carry__8_i_10_n_0),
        .O(d_i0_carry__8_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__8_i_6
       (.I0(acc_i0__0_carry__8_i_9_n_0),
        .I1(acc_i0__0_carry__8_i_8_n_0),
        .O(d_i0_carry__8_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_i0_carry__8_i_7
       (.I0(acc_i0__0_carry__7_i_12_n_0),
        .I1(acc_i0__0_carry__8_i_9_n_0),
        .O(d_i0_carry__8_i_7_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_i0_carry_i_1
       (.I0(s_axis_tdata[3]),
        .I1(acc_i0__0_carry_i_10_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry_i_12_n_0),
        .O(d_i0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_i0_carry_i_2
       (.I0(s_axis_tdata[2]),
        .I1(acc_i0__0_carry_i_9_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry_i_10_n_0),
        .O(d_i0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_i0_carry_i_3
       (.I0(s_axis_tdata[1]),
        .I1(acc_i0__0_carry_i_11_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry_i_9_n_0),
        .O(d_i0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_i0_carry_i_4
       (.I0(s_axis_tdata[0]),
        .I1(acc_i0__0_carry_i_13_n_0),
        .I2(dc_shift[0]),
        .I3(acc_i0__0_carry_i_11_n_0),
        .O(d_i0_carry_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry
       (.CI(1'b0),
        .CO({d_q0_carry_n_0,d_q0_carry_n_1,d_q0_carry_n_2,d_q0_carry_n_3}),
        .CYINIT(1'b1),
        .DI(s_axis_tdata[19:16]),
        .O(d_q0[3:0]),
        .S({d_q0_carry_i_1_n_0,d_q0_carry_i_2_n_0,d_q0_carry_i_3_n_0,d_q0_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__0
       (.CI(d_q0_carry_n_0),
        .CO({d_q0_carry__0_n_0,d_q0_carry__0_n_1,d_q0_carry__0_n_2,d_q0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[23:20]),
        .O(d_q0[7:4]),
        .S({d_q0_carry__0_i_1_n_0,d_q0_carry__0_i_2_n_0,d_q0_carry__0_i_3_n_0,d_q0_carry__0_i_4_n_0}));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__0_i_1
       (.I0(acc_q0__0_carry__0_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_9_n_0),
        .I3(s_axis_tdata[23]),
        .O(d_q0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__0_i_2
       (.I0(acc_q0__0_carry__0_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_10_n_0),
        .I3(s_axis_tdata[22]),
        .O(d_q0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__0_i_3
       (.I0(acc_q0__0_carry__0_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_11_n_0),
        .I3(s_axis_tdata[21]),
        .O(d_q0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__0_i_4
       (.I0(acc_q0__0_carry__0_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry_i_12_n_0),
        .I3(s_axis_tdata[20]),
        .O(d_q0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__1
       (.CI(d_q0_carry__0_n_0),
        .CO({d_q0_carry__1_n_0,d_q0_carry__1_n_1,d_q0_carry__1_n_2,d_q0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(s_axis_tdata[27:24]),
        .O(d_q0[11:8]),
        .S({d_q0_carry__1_i_1_n_0,d_q0_carry__1_i_2_n_0,d_q0_carry__1_i_3_n_0,d_q0_carry__1_i_4_n_0}));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__1_i_1
       (.I0(acc_q0__0_carry__1_i_12_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_9_n_0),
        .I3(s_axis_tdata[27]),
        .O(d_q0_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__1_i_2
       (.I0(acc_q0__0_carry__1_i_9_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_10_n_0),
        .I3(s_axis_tdata[26]),
        .O(d_q0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__1_i_3
       (.I0(acc_q0__0_carry__1_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_11_n_0),
        .I3(s_axis_tdata[25]),
        .O(d_q0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__1_i_4
       (.I0(acc_q0__0_carry__1_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__0_i_12_n_0),
        .I3(s_axis_tdata[24]),
        .O(d_q0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__2
       (.CI(d_q0_carry__1_n_0),
        .CO({d_q0_carry__2_n_0,d_q0_carry__2_n_1,d_q0_carry__2_n_2,d_q0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({d_q0_carry__2_i_1_n_0,s_axis_tdata[30:28]}),
        .O(d_q0[15:12]),
        .S({d_q0_carry__2_i_2_n_0,d_q0_carry__2_i_3_n_0,d_q0_carry__2_i_4_n_0,d_q0_carry__2_i_5_n_0}));
  LUT3 #(
    .INIT(8'hB8)) 
    d_q0_carry__2_i_1
       (.I0(d_q0_carry__2_i_6_n_0),
        .I1(dc_shift[0]),
        .I2(d_q0_carry__2_i_7_n_0),
        .O(d_q0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__2_i_2
       (.I0(acc_q0__0_carry__2_i_9_n_0),
        .I1(s_axis_tdata[31]),
        .O(d_q0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    d_q0_carry__2_i_3
       (.I0(s_axis_tdata[30]),
        .I1(acc_q0__0_carry__2_i_12_n_0),
        .O(d_q0_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__2_i_4
       (.I0(acc_q0__0_carry__2_i_10_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__2_i_11_n_0),
        .I3(s_axis_tdata[29]),
        .O(d_q0_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    d_q0_carry__2_i_5
       (.I0(acc_q0__0_carry__2_i_11_n_0),
        .I1(dc_shift[0]),
        .I2(acc_q0__0_carry__1_i_12_n_0),
        .I3(s_axis_tdata[28]),
        .O(d_q0_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    d_q0_carry__2_i_6
       (.I0(d_q0_carry__2_i_8_n_0),
        .I1(acc_q0__0_carry__1_i_16_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__2_i_13_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__1_i_15_n_0),
        .O(d_q0_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    d_q0_carry__2_i_7
       (.I0(d_q0_carry__2_i_9_n_0),
        .I1(acc_q0__0_carry__1_i_14_n_0),
        .I2(dc_shift[1]),
        .I3(acc_q0__0_carry__2_i_14_n_0),
        .I4(dc_shift[2]),
        .I5(acc_q0__0_carry__1_i_13_n_0),
        .O(d_q0_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    d_q0_carry__2_i_8
       (.I0(acc_q[30]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[38]),
        .I4(dc_shift[4]),
        .I5(acc_q[22]),
        .O(d_q0_carry__2_i_8_n_0));
  LUT6 #(
    .INIT(64'hCFC0AFAFCFC0A0A0)) 
    d_q0_carry__2_i_9
       (.I0(acc_q[29]),
        .I1(acc_q[39]),
        .I2(dc_shift[3]),
        .I3(acc_q[37]),
        .I4(dc_shift[4]),
        .I5(acc_q[21]),
        .O(d_q0_carry__2_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__3
       (.CI(d_q0_carry__2_n_0),
        .CO({d_q0_carry__3_n_0,d_q0_carry__3_n_1,d_q0_carry__3_n_2,d_q0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({d_q0_carry__3_i_1_n_0,d_q0_carry__3_i_2_n_0,d_q0_carry__3_i_3_n_0,d_q0_carry__3_i_4_n_0}),
        .O(d_q0[19:16]),
        .S({d_q0_carry__3_i_5_n_0,d_q0_carry__3_i_6_n_0,d_q0_carry__3_i_7_n_0,d_q0_carry__3_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__3_i_1
       (.I0(acc_q0__0_carry__3_i_9_n_0),
        .O(d_q0_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__3_i_2
       (.I0(acc_q0__0_carry__3_i_10_n_0),
        .O(d_q0_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__3_i_3
       (.I0(acc_q0__0_carry__3_i_11_n_0),
        .O(d_q0_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__3_i_4
       (.I0(acc_q0__0_carry__2_i_9_n_0),
        .O(d_q0_carry__3_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__3_i_5
       (.I0(acc_q0__0_carry__3_i_9_n_0),
        .I1(acc_q0__0_carry__3_i_12_n_0),
        .O(d_q0_carry__3_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__3_i_6
       (.I0(acc_q0__0_carry__3_i_10_n_0),
        .I1(acc_q0__0_carry__3_i_9_n_0),
        .O(d_q0_carry__3_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__3_i_7
       (.I0(acc_q0__0_carry__3_i_11_n_0),
        .I1(acc_q0__0_carry__3_i_10_n_0),
        .O(d_q0_carry__3_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__3_i_8
       (.I0(acc_q0__0_carry__2_i_9_n_0),
        .I1(acc_q0__0_carry__3_i_11_n_0),
        .O(d_q0_carry__3_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__4
       (.CI(d_q0_carry__3_n_0),
        .CO({d_q0_carry__4_n_0,d_q0_carry__4_n_1,d_q0_carry__4_n_2,d_q0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({d_q0_carry__4_i_1_n_0,d_q0_carry__4_i_2_n_0,d_q0_carry__4_i_3_n_0,d_q0_carry__4_i_4_n_0}),
        .O(d_q0[23:20]),
        .S({d_q0_carry__4_i_5_n_0,d_q0_carry__4_i_6_n_0,d_q0_carry__4_i_7_n_0,d_q0_carry__4_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__4_i_1
       (.I0(acc_q0__0_carry__4_i_9_n_0),
        .O(d_q0_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__4_i_2
       (.I0(acc_q0__0_carry__4_i_10_n_0),
        .O(d_q0_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__4_i_3
       (.I0(acc_q0__0_carry__4_i_11_n_0),
        .O(d_q0_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__4_i_4
       (.I0(acc_q0__0_carry__3_i_12_n_0),
        .O(d_q0_carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__4_i_5
       (.I0(acc_q0__0_carry__4_i_9_n_0),
        .I1(acc_q0__0_carry__4_i_12_n_0),
        .O(d_q0_carry__4_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__4_i_6
       (.I0(acc_q0__0_carry__4_i_10_n_0),
        .I1(acc_q0__0_carry__4_i_9_n_0),
        .O(d_q0_carry__4_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__4_i_7
       (.I0(acc_q0__0_carry__4_i_11_n_0),
        .I1(acc_q0__0_carry__4_i_10_n_0),
        .O(d_q0_carry__4_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__4_i_8
       (.I0(acc_q0__0_carry__3_i_12_n_0),
        .I1(acc_q0__0_carry__4_i_11_n_0),
        .O(d_q0_carry__4_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__5
       (.CI(d_q0_carry__4_n_0),
        .CO({d_q0_carry__5_n_0,d_q0_carry__5_n_1,d_q0_carry__5_n_2,d_q0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({d_q0_carry__5_i_1_n_0,d_q0_carry__5_i_2_n_0,d_q0_carry__5_i_3_n_0,d_q0_carry__5_i_4_n_0}),
        .O(d_q0[27:24]),
        .S({d_q0_carry__5_i_5_n_0,d_q0_carry__5_i_6_n_0,d_q0_carry__5_i_7_n_0,d_q0_carry__5_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__5_i_1
       (.I0(acc_q0__0_carry__5_i_9_n_0),
        .O(d_q0_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__5_i_2
       (.I0(acc_q0__0_carry__5_i_10_n_0),
        .O(d_q0_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__5_i_3
       (.I0(acc_q0__0_carry__5_i_11_n_0),
        .O(d_q0_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__5_i_4
       (.I0(acc_q0__0_carry__4_i_12_n_0),
        .O(d_q0_carry__5_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__5_i_5
       (.I0(acc_q0__0_carry__5_i_9_n_0),
        .I1(acc_q0__0_carry__5_i_12_n_0),
        .O(d_q0_carry__5_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__5_i_6
       (.I0(acc_q0__0_carry__5_i_10_n_0),
        .I1(acc_q0__0_carry__5_i_9_n_0),
        .O(d_q0_carry__5_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__5_i_7
       (.I0(acc_q0__0_carry__5_i_11_n_0),
        .I1(acc_q0__0_carry__5_i_10_n_0),
        .O(d_q0_carry__5_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__5_i_8
       (.I0(acc_q0__0_carry__4_i_12_n_0),
        .I1(acc_q0__0_carry__5_i_11_n_0),
        .O(d_q0_carry__5_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__6
       (.CI(d_q0_carry__5_n_0),
        .CO({d_q0_carry__6_n_0,d_q0_carry__6_n_1,d_q0_carry__6_n_2,d_q0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({d_q0_carry__6_i_1_n_0,d_q0_carry__6_i_2_n_0,d_q0_carry__6_i_3_n_0,d_q0_carry__6_i_4_n_0}),
        .O(d_q0[31:28]),
        .S({d_q0_carry__6_i_5_n_0,d_q0_carry__6_i_6_n_0,d_q0_carry__6_i_7_n_0,d_q0_carry__6_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__6_i_1
       (.I0(acc_q0__0_carry__6_i_9_n_0),
        .O(d_q0_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__6_i_2
       (.I0(acc_q0__0_carry__6_i_10_n_0),
        .O(d_q0_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__6_i_3
       (.I0(acc_q0__0_carry__6_i_11_n_0),
        .O(d_q0_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__6_i_4
       (.I0(acc_q0__0_carry__5_i_12_n_0),
        .O(d_q0_carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__6_i_5
       (.I0(acc_q0__0_carry__6_i_9_n_0),
        .I1(acc_q0__0_carry__6_i_12_n_0),
        .O(d_q0_carry__6_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__6_i_6
       (.I0(acc_q0__0_carry__6_i_10_n_0),
        .I1(acc_q0__0_carry__6_i_9_n_0),
        .O(d_q0_carry__6_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__6_i_7
       (.I0(acc_q0__0_carry__6_i_11_n_0),
        .I1(acc_q0__0_carry__6_i_10_n_0),
        .O(d_q0_carry__6_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__6_i_8
       (.I0(acc_q0__0_carry__5_i_12_n_0),
        .I1(acc_q0__0_carry__6_i_11_n_0),
        .O(d_q0_carry__6_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__7
       (.CI(d_q0_carry__6_n_0),
        .CO({d_q0_carry__7_n_0,d_q0_carry__7_n_1,d_q0_carry__7_n_2,d_q0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({d_q0_carry__7_i_1_n_0,d_q0_carry__7_i_2_n_0,d_q0_carry__7_i_3_n_0,d_q0_carry__7_i_4_n_0}),
        .O(d_q0[35:32]),
        .S({d_q0_carry__7_i_5_n_0,d_q0_carry__7_i_6_n_0,d_q0_carry__7_i_7_n_0,d_q0_carry__7_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__7_i_1
       (.I0(acc_q0__0_carry__7_i_9_n_0),
        .O(d_q0_carry__7_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__7_i_2
       (.I0(acc_q0__0_carry__7_i_10_n_0),
        .O(d_q0_carry__7_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__7_i_3
       (.I0(acc_q0__0_carry__7_i_11_n_0),
        .O(d_q0_carry__7_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__7_i_4
       (.I0(acc_q0__0_carry__6_i_12_n_0),
        .O(d_q0_carry__7_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__7_i_5
       (.I0(acc_q0__0_carry__7_i_9_n_0),
        .I1(acc_q0__0_carry__7_i_12_n_0),
        .O(d_q0_carry__7_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__7_i_6
       (.I0(acc_q0__0_carry__7_i_10_n_0),
        .I1(acc_q0__0_carry__7_i_9_n_0),
        .O(d_q0_carry__7_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__7_i_7
       (.I0(acc_q0__0_carry__7_i_11_n_0),
        .I1(acc_q0__0_carry__7_i_10_n_0),
        .O(d_q0_carry__7_i_7_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__7_i_8
       (.I0(acc_q0__0_carry__6_i_12_n_0),
        .I1(acc_q0__0_carry__7_i_11_n_0),
        .O(d_q0_carry__7_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 d_q0_carry__8
       (.CI(d_q0_carry__7_n_0),
        .CO({NLW_d_q0_carry__8_CO_UNCONNECTED[3],d_q0_carry__8_n_1,d_q0_carry__8_n_2,d_q0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,d_q0_carry__8_i_1_n_0,d_q0_carry__8_i_2_n_0,d_q0_carry__8_i_3_n_0}),
        .O(d_q0[39:36]),
        .S({d_q0_carry__8_i_4_n_0,d_q0_carry__8_i_5_n_0,d_q0_carry__8_i_6_n_0,d_q0_carry__8_i_7_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__8_i_1
       (.I0(acc_q0__0_carry__8_i_8_n_0),
        .O(d_q0_carry__8_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__8_i_2
       (.I0(acc_q0__0_carry__8_i_9_n_0),
        .O(d_q0_carry__8_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    d_q0_carry__8_i_3
       (.I0(acc_q0__0_carry__7_i_12_n_0),
        .O(d_q0_carry__8_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__8_i_4
       (.I0(acc_q[39]),
        .I1(acc_q0__0_carry__8_i_10_n_0),
        .O(d_q0_carry__8_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__8_i_5
       (.I0(acc_q0__0_carry__8_i_8_n_0),
        .I1(acc_q0__0_carry__8_i_10_n_0),
        .O(d_q0_carry__8_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__8_i_6
       (.I0(acc_q0__0_carry__8_i_9_n_0),
        .I1(acc_q0__0_carry__8_i_8_n_0),
        .O(d_q0_carry__8_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    d_q0_carry__8_i_7
       (.I0(acc_q0__0_carry__7_i_12_n_0),
        .I1(acc_q0__0_carry__8_i_9_n_0),
        .O(d_q0_carry__8_i_7_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_q0_carry_i_1
       (.I0(s_axis_tdata[19]),
        .I1(acc_q0__0_carry_i_10_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry_i_12_n_0),
        .O(d_q0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_q0_carry_i_2
       (.I0(s_axis_tdata[18]),
        .I1(acc_q0__0_carry_i_9_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry_i_10_n_0),
        .O(d_q0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_q0_carry_i_3
       (.I0(s_axis_tdata[17]),
        .I1(acc_q0__0_carry_i_11_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry_i_9_n_0),
        .O(d_q0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    d_q0_carry_i_4
       (.I0(s_axis_tdata[16]),
        .I1(acc_q0__0_carry_i_13_n_0),
        .I2(dc_shift[0]),
        .I3(acc_q0__0_carry_i_11_n_0),
        .O(d_q0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__0_i_1
       (.I0(d_i0[28]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[29]),
        .O(i__carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__0_i_2
       (.I0(d_i0[26]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[27]),
        .O(i__carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__0_i_3
       (.I0(d_i0[24]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[25]),
        .O(i__carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__0_i_4
       (.I0(d_i0[22]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[23]),
        .O(i__carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__0_i_5
       (.I0(d_i0[29]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[28]),
        .O(i__carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__0_i_6
       (.I0(d_i0[27]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[26]),
        .O(i__carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__0_i_7
       (.I0(d_i0[25]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[24]),
        .O(i__carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__0_i_8
       (.I0(d_i0[23]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[22]),
        .O(i__carry__0_i_8_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__1_i_1
       (.I0(d_i0[36]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[37]),
        .O(i__carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__1_i_2
       (.I0(d_i0[34]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[35]),
        .O(i__carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__1_i_3
       (.I0(d_i0[32]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[33]),
        .O(i__carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry__1_i_4
       (.I0(d_i0[30]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[31]),
        .O(i__carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__1_i_5
       (.I0(d_i0[37]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[36]),
        .O(i__carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__1_i_6
       (.I0(d_i0[35]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[34]),
        .O(i__carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__1_i_7
       (.I0(d_i0[33]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[32]),
        .O(i__carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__1_i_8
       (.I0(d_i0[31]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[30]),
        .O(i__carry__1_i_8_n_0));
  LUT3 #(
    .INIT(8'h02)) 
    i__carry__2_i_1
       (.I0(d_i0[38]),
        .I1(dc_bypass),
        .I2(d_i0[39]),
        .O(i__carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry__2_i_2
       (.I0(d_i0[38]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[39]),
        .O(i__carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry_i_1
       (.I0(d_i0[20]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[21]),
        .O(i__carry_i_1_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry_i_2
       (.I0(d_i0[18]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[19]),
        .O(i__carry_i_2_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    i__carry_i_3
       (.I0(d_i0[16]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[17]),
        .O(i__carry_i_3_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    i__carry_i_4
       (.I0(d_i0[15]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .O(i__carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry_i_5
       (.I0(d_i0[21]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[20]),
        .O(i__carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry_i_6
       (.I0(d_i0[19]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[18]),
        .O(i__carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    i__carry_i_7
       (.I0(d_i0[17]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[16]),
        .O(i__carry_i_7_n_0));
  LUT5 #(
    .INIT(32'h0C000CAA)) 
    i__carry_i_8
       (.I0(d_i0[14]),
        .I1(s_axis_tdata[14]),
        .I2(s_axis_tdata[15]),
        .I3(dc_bypass),
        .I4(d_i0[15]),
        .O(i__carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[0]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[0]),
        .I2(s_axis_tdata[0]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[10]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[10]),
        .I2(s_axis_tdata[10]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[11]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[11]),
        .I2(s_axis_tdata[11]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[12]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[12]),
        .I2(s_axis_tdata[12]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[13]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[13]),
        .I2(s_axis_tdata[13]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF00B800000000)) 
    \m_axis_tdata[14]_i_1 
       (.I0(s_axis_tdata[14]),
        .I1(dc_bypass),
        .I2(d_i0[14]),
        .I3(sat161),
        .I4(sat1612_in),
        .I5(aresetn),
        .O(p_1_in[14]));
  LUT6 #(
    .INIT(64'h4444444444400040)) 
    \m_axis_tdata[15]_i_1 
       (.I0(sat1612_in),
        .I1(aresetn),
        .I2(d_i0[15]),
        .I3(dc_bypass),
        .I4(s_axis_tdata[15]),
        .I5(sat161),
        .O(p_1_in[15]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[16]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[0]),
        .I2(s_axis_tdata[16]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[0]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[17]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[1]),
        .I2(s_axis_tdata[17]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[1]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[18]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[2]),
        .I2(s_axis_tdata[18]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[2]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[19]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[3]),
        .I2(s_axis_tdata[19]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[3]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[1]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[1]),
        .I2(s_axis_tdata[1]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[20]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[4]),
        .I2(s_axis_tdata[20]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[4]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[21]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[5]),
        .I2(s_axis_tdata[21]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[5]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[22]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[6]),
        .I2(s_axis_tdata[22]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[6]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[23]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[7]),
        .I2(s_axis_tdata[23]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[7]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[24]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[8]),
        .I2(s_axis_tdata[24]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[8]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[25]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[9]),
        .I2(s_axis_tdata[25]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[9]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[26]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[10]),
        .I2(s_axis_tdata[26]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[10]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[27]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[11]),
        .I2(s_axis_tdata[27]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[11]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[28]_i_1 
       (.I0(sat1610_in),
        .I1(d_q0[12]),
        .I2(s_axis_tdata[28]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[12]));
  LUT1 #(
    .INIT(2'h1)) 
    \m_axis_tdata[29]_i_1 
       (.I0(aresetn),
        .O(clear));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[29]_i_2 
       (.I0(sat1610_in),
        .I1(d_q0[13]),
        .I2(s_axis_tdata[29]),
        .I3(dc_bypass),
        .I4(sat1611_in),
        .O(sat16_return[13]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[2]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[2]),
        .I2(s_axis_tdata[2]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF00B800000000)) 
    \m_axis_tdata[30]_i_1 
       (.I0(s_axis_tdata[30]),
        .I1(dc_bypass),
        .I2(d_q0[14]),
        .I3(sat1611_in),
        .I4(sat1610_in),
        .I5(aresetn),
        .O(p_1_in[30]));
  LUT3 #(
    .INIT(8'h8F)) 
    \m_axis_tdata[31]_i_1 
       (.I0(m_axis_tvalid0),
        .I1(\pos[0]_i_2_n_0 ),
        .I2(aresetn),
        .O(\m_axis_tdata[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4444444444400040)) 
    \m_axis_tdata[31]_i_2 
       (.I0(sat1610_in),
        .I1(aresetn),
        .I2(d_q0[15]),
        .I3(dc_bypass),
        .I4(s_axis_tdata[31]),
        .I5(sat1611_in),
        .O(p_1_in[31]));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[3]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[3]),
        .I2(s_axis_tdata[3]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[4]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[4]),
        .I2(s_axis_tdata[4]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[5]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[5]),
        .I2(s_axis_tdata[5]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[6]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[6]),
        .I2(s_axis_tdata[6]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[7]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[7]),
        .I2(s_axis_tdata[7]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[8]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[8]),
        .I2(s_axis_tdata[8]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAFAEE)) 
    \m_axis_tdata[9]_i_1 
       (.I0(sat1612_in),
        .I1(d_i0[9]),
        .I2(s_axis_tdata[9]),
        .I3(dc_bypass),
        .I4(sat161),
        .O(\m_axis_tdata[9]_i_1_n_0 ));
  FDRE \m_axis_tdata_reg[0] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[0]_i_1_n_0 ),
        .Q(m_axis_tdata[0]),
        .R(clear));
  FDRE \m_axis_tdata_reg[10] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[10]_i_1_n_0 ),
        .Q(m_axis_tdata[10]),
        .R(clear));
  FDRE \m_axis_tdata_reg[11] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[11]_i_1_n_0 ),
        .Q(m_axis_tdata[11]),
        .R(clear));
  FDRE \m_axis_tdata_reg[12] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[12]_i_1_n_0 ),
        .Q(m_axis_tdata[12]),
        .R(clear));
  FDRE \m_axis_tdata_reg[13] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[13]_i_1_n_0 ),
        .Q(m_axis_tdata[13]),
        .R(clear));
  FDRE \m_axis_tdata_reg[14] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(p_1_in[14]),
        .Q(m_axis_tdata[14]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[15] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(p_1_in[15]),
        .Q(m_axis_tdata[15]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[16] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[0]),
        .Q(m_axis_tdata[16]),
        .R(clear));
  FDRE \m_axis_tdata_reg[17] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[1]),
        .Q(m_axis_tdata[17]),
        .R(clear));
  FDRE \m_axis_tdata_reg[18] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[2]),
        .Q(m_axis_tdata[18]),
        .R(clear));
  FDRE \m_axis_tdata_reg[19] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[3]),
        .Q(m_axis_tdata[19]),
        .R(clear));
  FDRE \m_axis_tdata_reg[1] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[1]_i_1_n_0 ),
        .Q(m_axis_tdata[1]),
        .R(clear));
  FDRE \m_axis_tdata_reg[20] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[4]),
        .Q(m_axis_tdata[20]),
        .R(clear));
  FDRE \m_axis_tdata_reg[21] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[5]),
        .Q(m_axis_tdata[21]),
        .R(clear));
  FDRE \m_axis_tdata_reg[22] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[6]),
        .Q(m_axis_tdata[22]),
        .R(clear));
  FDRE \m_axis_tdata_reg[23] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[7]),
        .Q(m_axis_tdata[23]),
        .R(clear));
  FDRE \m_axis_tdata_reg[24] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[8]),
        .Q(m_axis_tdata[24]),
        .R(clear));
  FDRE \m_axis_tdata_reg[25] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[9]),
        .Q(m_axis_tdata[25]),
        .R(clear));
  FDRE \m_axis_tdata_reg[26] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[10]),
        .Q(m_axis_tdata[26]),
        .R(clear));
  FDRE \m_axis_tdata_reg[27] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[11]),
        .Q(m_axis_tdata[27]),
        .R(clear));
  FDRE \m_axis_tdata_reg[28] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[12]),
        .Q(m_axis_tdata[28]),
        .R(clear));
  FDRE \m_axis_tdata_reg[29] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(sat16_return[13]),
        .Q(m_axis_tdata[29]),
        .R(clear));
  FDRE \m_axis_tdata_reg[2] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[2]_i_1_n_0 ),
        .Q(m_axis_tdata[2]),
        .R(clear));
  FDRE \m_axis_tdata_reg[30] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(p_1_in[30]),
        .Q(m_axis_tdata[30]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[31] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(p_1_in[31]),
        .Q(m_axis_tdata[31]),
        .R(1'b0));
  FDRE \m_axis_tdata_reg[3] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[3]_i_1_n_0 ),
        .Q(m_axis_tdata[3]),
        .R(clear));
  FDRE \m_axis_tdata_reg[4] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[4]_i_1_n_0 ),
        .Q(m_axis_tdata[4]),
        .R(clear));
  FDRE \m_axis_tdata_reg[5] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[5]_i_1_n_0 ),
        .Q(m_axis_tdata[5]),
        .R(clear));
  FDRE \m_axis_tdata_reg[6] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[6]_i_1_n_0 ),
        .Q(m_axis_tdata[6]),
        .R(clear));
  FDRE \m_axis_tdata_reg[7] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[7]_i_1_n_0 ),
        .Q(m_axis_tdata[7]),
        .R(clear));
  FDRE \m_axis_tdata_reg[8] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[8]_i_1_n_0 ),
        .Q(m_axis_tdata[8]),
        .R(clear));
  FDRE \m_axis_tdata_reg[9] 
       (.C(aclk),
        .CE(\m_axis_tdata[31]_i_1_n_0 ),
        .D(\m_axis_tdata[9]_i_1_n_0 ),
        .Q(m_axis_tdata[9]),
        .R(clear));
  LUT5 #(
    .INIT(32'hEA2A0000)) 
    m_axis_tlast_i_1
       (.I0(m_axis_tlast),
        .I1(m_axis_tvalid0),
        .I2(\pos[0]_i_2_n_0 ),
        .I3(pos0_carry__0_n_3),
        .I4(aresetn),
        .O(m_axis_tlast_i_1_n_0));
  FDRE m_axis_tlast_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_tlast_i_1_n_0),
        .Q(m_axis_tlast),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 m_axis_tvalid0_carry
       (.CI(1'b0),
        .CO({m_axis_tvalid0_carry_n_0,m_axis_tvalid0_carry_n_1,m_axis_tvalid0_carry_n_2,m_axis_tvalid0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({m_axis_tvalid0_carry_i_1_n_0,m_axis_tvalid0_carry_i_2_n_0,m_axis_tvalid0_carry_i_3_n_0,m_axis_tvalid0_carry_i_4_n_0}),
        .O(NLW_m_axis_tvalid0_carry_O_UNCONNECTED[3:0]),
        .S({m_axis_tvalid0_carry_i_5_n_0,m_axis_tvalid0_carry_i_6_n_0,m_axis_tvalid0_carry_i_7_n_0,m_axis_tvalid0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 m_axis_tvalid0_carry__0
       (.CI(m_axis_tvalid0_carry_n_0),
        .CO({NLW_m_axis_tvalid0_carry__0_CO_UNCONNECTED[3],m_axis_tvalid0,m_axis_tvalid0_carry__0_n_2,m_axis_tvalid0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,pos_reg[12],m_axis_tvalid0_carry__0_i_1_n_0,m_axis_tvalid0_carry__0_i_2_n_0}),
        .O(NLW_m_axis_tvalid0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,m_axis_tvalid0_carry__0_i_3_n_0,m_axis_tvalid0_carry__0_i_4_n_0,m_axis_tvalid0_carry__0_i_5_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    m_axis_tvalid0_carry__0_i_1
       (.I0(pos_reg[10]),
        .I1(cp_len[10]),
        .I2(cp_len[11]),
        .I3(pos_reg[11]),
        .O(m_axis_tvalid0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    m_axis_tvalid0_carry__0_i_2
       (.I0(pos_reg[8]),
        .I1(cp_len[8]),
        .I2(cp_len[9]),
        .I3(pos_reg[9]),
        .O(m_axis_tvalid0_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    m_axis_tvalid0_carry__0_i_3
       (.I0(pos_reg[12]),
        .O(m_axis_tvalid0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    m_axis_tvalid0_carry__0_i_4
       (.I0(cp_len[11]),
        .I1(pos_reg[11]),
        .I2(cp_len[10]),
        .I3(pos_reg[10]),
        .O(m_axis_tvalid0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    m_axis_tvalid0_carry__0_i_5
       (.I0(cp_len[9]),
        .I1(pos_reg[9]),
        .I2(cp_len[8]),
        .I3(pos_reg[8]),
        .O(m_axis_tvalid0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    m_axis_tvalid0_carry_i_1
       (.I0(pos_reg[6]),
        .I1(cp_len[6]),
        .I2(cp_len[7]),
        .I3(pos_reg[7]),
        .O(m_axis_tvalid0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    m_axis_tvalid0_carry_i_2
       (.I0(pos_reg[4]),
        .I1(cp_len[4]),
        .I2(cp_len[5]),
        .I3(pos_reg[5]),
        .O(m_axis_tvalid0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    m_axis_tvalid0_carry_i_3
       (.I0(pos_reg[2]),
        .I1(cp_len[2]),
        .I2(cp_len[3]),
        .I3(pos_reg[3]),
        .O(m_axis_tvalid0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    m_axis_tvalid0_carry_i_4
       (.I0(pos_reg[0]),
        .I1(cp_len[0]),
        .I2(cp_len[1]),
        .I3(pos_reg[1]),
        .O(m_axis_tvalid0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    m_axis_tvalid0_carry_i_5
       (.I0(cp_len[7]),
        .I1(pos_reg[7]),
        .I2(cp_len[6]),
        .I3(pos_reg[6]),
        .O(m_axis_tvalid0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    m_axis_tvalid0_carry_i_6
       (.I0(cp_len[5]),
        .I1(pos_reg[5]),
        .I2(cp_len[4]),
        .I3(pos_reg[4]),
        .O(m_axis_tvalid0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    m_axis_tvalid0_carry_i_7
       (.I0(cp_len[3]),
        .I1(pos_reg[3]),
        .I2(cp_len[2]),
        .I3(pos_reg[2]),
        .O(m_axis_tvalid0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    m_axis_tvalid0_carry_i_8
       (.I0(pos_reg[0]),
        .I1(cp_len[0]),
        .I2(pos_reg[1]),
        .I3(cp_len[1]),
        .O(m_axis_tvalid0_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hAA080808)) 
    m_axis_tvalid_i_1
       (.I0(aresetn),
        .I1(m_axis_tvalid_reg_0),
        .I2(m_axis_tready),
        .I3(m_axis_tvalid0),
        .I4(\pos[0]_i_2_n_0 ),
        .O(m_axis_tvalid_i_1_n_0));
  FDRE m_axis_tvalid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_axis_tvalid_i_1_n_0),
        .Q(m_axis_tvalid_reg_0),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf0_carry
       (.CI(1'b0),
        .CO({ovf0_carry_n_0,ovf0_carry_n_1,ovf0_carry_n_2,ovf0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({ovf0_carry_i_1_n_0,ovf0_carry_i_2_n_0,ovf0_carry_i_3_n_0,ovf0_carry_i_4_n_0}),
        .O(NLW_ovf0_carry_O_UNCONNECTED[3:0]),
        .S({ovf0_carry_i_5_n_0,ovf0_carry_i_6_n_0,ovf0_carry_i_7_n_0,ovf0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf0_carry__0
       (.CI(ovf0_carry_n_0),
        .CO({ovf0_carry__0_n_0,ovf0_carry__0_n_1,ovf0_carry__0_n_2,ovf0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({ovf0_carry__0_i_1_n_0,ovf0_carry__0_i_2_n_0,ovf0_carry__0_i_3_n_0,ovf0_carry__0_i_4_n_0}),
        .O(NLW_ovf0_carry__0_O_UNCONNECTED[3:0]),
        .S({ovf0_carry__0_i_5_n_0,ovf0_carry__0_i_6_n_0,ovf0_carry__0_i_7_n_0,ovf0_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__0_i_1
       (.I0(d_q0[29]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[28]),
        .O(ovf0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__0_i_2
       (.I0(d_q0[27]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[26]),
        .O(ovf0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__0_i_3
       (.I0(d_q0[25]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[24]),
        .O(ovf0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__0_i_4
       (.I0(d_q0[23]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[22]),
        .O(ovf0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__0_i_5
       (.I0(d_q0[28]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[29]),
        .O(ovf0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__0_i_6
       (.I0(d_q0[26]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[27]),
        .O(ovf0_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__0_i_7
       (.I0(d_q0[24]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[25]),
        .O(ovf0_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__0_i_8
       (.I0(d_q0[22]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[23]),
        .O(ovf0_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf0_carry__1
       (.CI(ovf0_carry__0_n_0),
        .CO({ovf0_carry__1_n_0,ovf0_carry__1_n_1,ovf0_carry__1_n_2,ovf0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({ovf0_carry__1_i_1_n_0,ovf0_carry__1_i_2_n_0,ovf0_carry__1_i_3_n_0,ovf0_carry__1_i_4_n_0}),
        .O(NLW_ovf0_carry__1_O_UNCONNECTED[3:0]),
        .S({ovf0_carry__1_i_5_n_0,ovf0_carry__1_i_6_n_0,ovf0_carry__1_i_7_n_0,ovf0_carry__1_i_8_n_0}));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__1_i_1
       (.I0(d_q0[37]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[36]),
        .O(ovf0_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__1_i_2
       (.I0(d_q0[35]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[34]),
        .O(ovf0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__1_i_3
       (.I0(d_q0[33]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[32]),
        .O(ovf0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry__1_i_4
       (.I0(d_q0[31]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[30]),
        .O(ovf0_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__1_i_5
       (.I0(d_q0[36]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[37]),
        .O(ovf0_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__1_i_6
       (.I0(d_q0[34]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[35]),
        .O(ovf0_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__1_i_7
       (.I0(d_q0[32]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[33]),
        .O(ovf0_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__1_i_8
       (.I0(d_q0[30]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[31]),
        .O(ovf0_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf0_carry__2
       (.CI(ovf0_carry__1_n_0),
        .CO({NLW_ovf0_carry__2_CO_UNCONNECTED[3:1],sat1611_in}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,ovf0_carry__2_i_1_n_0}),
        .O(NLW_ovf0_carry__2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,ovf0_carry__2_i_2_n_0}));
  LUT3 #(
    .INIT(8'h02)) 
    ovf0_carry__2_i_1
       (.I0(d_q0[39]),
        .I1(dc_bypass),
        .I2(d_q0[38]),
        .O(ovf0_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry__2_i_2
       (.I0(d_q0[38]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[39]),
        .O(ovf0_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry_i_1
       (.I0(d_q0[21]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[20]),
        .O(ovf0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry_i_2
       (.I0(d_q0[19]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[18]),
        .O(ovf0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf0_carry_i_3
       (.I0(d_q0[17]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[16]),
        .O(ovf0_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    ovf0_carry_i_4
       (.I0(s_axis_tdata[31]),
        .I1(dc_bypass),
        .I2(d_q0[15]),
        .O(ovf0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry_i_5
       (.I0(d_q0[20]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[21]),
        .O(ovf0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry_i_6
       (.I0(d_q0[18]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[19]),
        .O(ovf0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf0_carry_i_7
       (.I0(d_q0[16]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[17]),
        .O(ovf0_carry_i_7_n_0));
  LUT5 #(
    .INIT(32'h000CAA0C)) 
    ovf0_carry_i_8
       (.I0(s_axis_tdata[31]),
        .I1(d_q0[15]),
        .I2(d_q0[14]),
        .I3(dc_bypass),
        .I4(s_axis_tdata[30]),
        .O(ovf0_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf1_carry
       (.CI(1'b0),
        .CO({ovf1_carry_n_0,ovf1_carry_n_1,ovf1_carry_n_2,ovf1_carry_n_3}),
        .CYINIT(1'b0),
        .DI({ovf1_carry_i_1__1_n_0,ovf1_carry_i_2__2_n_0,ovf1_carry_i_3__1_n_0,ovf1_carry_i_4__1_n_0}),
        .O(NLW_ovf1_carry_O_UNCONNECTED[3:0]),
        .S({ovf1_carry_i_5__1_n_0,ovf1_carry_i_6__1_n_0,ovf1_carry_i_7__1_n_0,ovf1_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf1_carry__0
       (.CI(ovf1_carry_n_0),
        .CO({ovf1_carry__0_n_0,ovf1_carry__0_n_1,ovf1_carry__0_n_2,ovf1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({ovf1_carry_i_1__0_n_0,ovf1_carry_i_2__1_n_0,ovf1_carry_i_3__0_n_0,ovf1_carry_i_4__0_n_0}),
        .O(NLW_ovf1_carry__0_O_UNCONNECTED[3:0]),
        .S({ovf1_carry_i_5__0_n_0,ovf1_carry_i_6__0_n_0,ovf1_carry_i_7__0_n_0,ovf1_carry_i_8__1_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf1_carry__1
       (.CI(ovf1_carry__0_n_0),
        .CO({ovf1_carry__1_n_0,ovf1_carry__1_n_1,ovf1_carry__1_n_2,ovf1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({ovf1_carry_i_1_n_0,ovf1_carry_i_2__0_n_0,ovf1_carry_i_3_n_0,ovf1_carry_i_4_n_0}),
        .O(NLW_ovf1_carry__1_O_UNCONNECTED[3:0]),
        .S({ovf1_carry_i_5_n_0,ovf1_carry_i_6_n_0,ovf1_carry_i_7_n_0,ovf1_carry_i_8__0_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf1_carry__2
       (.CI(ovf1_carry__1_n_0),
        .CO({NLW_ovf1_carry__2_CO_UNCONNECTED[3:1],sat1610_in}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,ovf1_carry_i_1__2_n_0}),
        .O(NLW_ovf1_carry__2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,ovf1_carry_i_2_n_0}));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_1
       (.I0(d_q0[36]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[37]),
        .O(ovf1_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_1__0
       (.I0(d_q0[28]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[29]),
        .O(ovf1_carry_i_1__0_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_1__1
       (.I0(d_q0[20]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[21]),
        .O(ovf1_carry_i_1__1_n_0));
  LUT3 #(
    .INIT(8'h02)) 
    ovf1_carry_i_1__2
       (.I0(d_q0[38]),
        .I1(dc_bypass),
        .I2(d_q0[39]),
        .O(ovf1_carry_i_1__2_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_2
       (.I0(d_q0[38]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[39]),
        .O(ovf1_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_2__0
       (.I0(d_q0[34]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[35]),
        .O(ovf1_carry_i_2__0_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_2__1
       (.I0(d_q0[26]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[27]),
        .O(ovf1_carry_i_2__1_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_2__2
       (.I0(d_q0[18]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[19]),
        .O(ovf1_carry_i_2__2_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_3
       (.I0(d_q0[32]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[33]),
        .O(ovf1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_3__0
       (.I0(d_q0[24]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[25]),
        .O(ovf1_carry_i_3__0_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_3__1
       (.I0(d_q0[16]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[17]),
        .O(ovf1_carry_i_3__1_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_4
       (.I0(d_q0[30]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[31]),
        .O(ovf1_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hF3E2)) 
    ovf1_carry_i_4__0
       (.I0(d_q0[22]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .I3(d_q0[23]),
        .O(ovf1_carry_i_4__0_n_0));
  LUT3 #(
    .INIT(8'hE2)) 
    ovf1_carry_i_4__1
       (.I0(d_q0[15]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[31]),
        .O(ovf1_carry_i_4__1_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_5
       (.I0(d_q0[37]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[36]),
        .O(ovf1_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_5__0
       (.I0(d_q0[29]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[28]),
        .O(ovf1_carry_i_5__0_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_5__1
       (.I0(d_q0[21]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[20]),
        .O(ovf1_carry_i_5__1_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_6
       (.I0(d_q0[35]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[34]),
        .O(ovf1_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_6__0
       (.I0(d_q0[27]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[26]),
        .O(ovf1_carry_i_6__0_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_6__1
       (.I0(d_q0[19]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[18]),
        .O(ovf1_carry_i_6__1_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_7
       (.I0(d_q0[33]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[32]),
        .O(ovf1_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_7__0
       (.I0(d_q0[25]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[24]),
        .O(ovf1_carry_i_7__0_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_7__1
       (.I0(d_q0[17]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[16]),
        .O(ovf1_carry_i_7__1_n_0));
  LUT5 #(
    .INIT(32'h0C000CAA)) 
    ovf1_carry_i_8
       (.I0(d_q0[14]),
        .I1(s_axis_tdata[30]),
        .I2(s_axis_tdata[31]),
        .I3(dc_bypass),
        .I4(d_q0[15]),
        .O(ovf1_carry_i_8_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_8__0
       (.I0(d_q0[31]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[30]),
        .O(ovf1_carry_i_8__0_n_0));
  LUT4 #(
    .INIT(16'h3035)) 
    ovf1_carry_i_8__1
       (.I0(d_q0[23]),
        .I1(s_axis_tdata[31]),
        .I2(dc_bypass),
        .I3(d_q0[22]),
        .O(ovf1_carry_i_8__1_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf2_carry
       (.CI(1'b0),
        .CO({ovf2_carry_n_0,ovf2_carry_n_1,ovf2_carry_n_2,ovf2_carry_n_3}),
        .CYINIT(1'b0),
        .DI({ovf2_carry_i_1_n_0,ovf2_carry_i_2_n_0,ovf2_carry_i_3_n_0,ovf2_carry_i_4_n_0}),
        .O(NLW_ovf2_carry_O_UNCONNECTED[3:0]),
        .S({ovf2_carry_i_5_n_0,ovf2_carry_i_6_n_0,ovf2_carry_i_7_n_0,ovf2_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf2_carry__0
       (.CI(ovf2_carry_n_0),
        .CO({ovf2_carry__0_n_0,ovf2_carry__0_n_1,ovf2_carry__0_n_2,ovf2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({ovf2_carry__0_i_1_n_0,ovf2_carry__0_i_2_n_0,ovf2_carry__0_i_3_n_0,ovf2_carry__0_i_4_n_0}),
        .O(NLW_ovf2_carry__0_O_UNCONNECTED[3:0]),
        .S({ovf2_carry__0_i_5_n_0,ovf2_carry__0_i_6_n_0,ovf2_carry__0_i_7_n_0,ovf2_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__0_i_1
       (.I0(d_i0[29]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[28]),
        .O(ovf2_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__0_i_2
       (.I0(d_i0[27]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[26]),
        .O(ovf2_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__0_i_3
       (.I0(d_i0[25]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[24]),
        .O(ovf2_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__0_i_4
       (.I0(d_i0[23]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[22]),
        .O(ovf2_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__0_i_5
       (.I0(d_i0[28]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[29]),
        .O(ovf2_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__0_i_6
       (.I0(d_i0[26]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[27]),
        .O(ovf2_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__0_i_7
       (.I0(d_i0[24]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[25]),
        .O(ovf2_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__0_i_8
       (.I0(d_i0[22]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[23]),
        .O(ovf2_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf2_carry__1
       (.CI(ovf2_carry__0_n_0),
        .CO({ovf2_carry__1_n_0,ovf2_carry__1_n_1,ovf2_carry__1_n_2,ovf2_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({ovf2_carry__1_i_1_n_0,ovf2_carry__1_i_2_n_0,ovf2_carry__1_i_3_n_0,ovf2_carry__1_i_4_n_0}),
        .O(NLW_ovf2_carry__1_O_UNCONNECTED[3:0]),
        .S({ovf2_carry__1_i_5_n_0,ovf2_carry__1_i_6_n_0,ovf2_carry__1_i_7_n_0,ovf2_carry__1_i_8_n_0}));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__1_i_1
       (.I0(d_i0[37]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[36]),
        .O(ovf2_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__1_i_2
       (.I0(d_i0[35]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[34]),
        .O(ovf2_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__1_i_3
       (.I0(d_i0[33]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[32]),
        .O(ovf2_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry__1_i_4
       (.I0(d_i0[31]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[30]),
        .O(ovf2_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__1_i_5
       (.I0(d_i0[36]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[37]),
        .O(ovf2_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__1_i_6
       (.I0(d_i0[34]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[35]),
        .O(ovf2_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__1_i_7
       (.I0(d_i0[32]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[33]),
        .O(ovf2_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__1_i_8
       (.I0(d_i0[30]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[31]),
        .O(ovf2_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 ovf2_carry__2
       (.CI(ovf2_carry__1_n_0),
        .CO({NLW_ovf2_carry__2_CO_UNCONNECTED[3:1],sat161}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,ovf2_carry__2_i_1_n_0}),
        .O(NLW_ovf2_carry__2_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,ovf2_carry__2_i_2_n_0}));
  LUT3 #(
    .INIT(8'h02)) 
    ovf2_carry__2_i_1
       (.I0(d_i0[39]),
        .I1(dc_bypass),
        .I2(d_i0[38]),
        .O(ovf2_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry__2_i_2
       (.I0(d_i0[38]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[39]),
        .O(ovf2_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry_i_1
       (.I0(d_i0[21]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[20]),
        .O(ovf2_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry_i_2
       (.I0(d_i0[19]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[18]),
        .O(ovf2_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h1D3F)) 
    ovf2_carry_i_3
       (.I0(d_i0[17]),
        .I1(dc_bypass),
        .I2(s_axis_tdata[15]),
        .I3(d_i0[16]),
        .O(ovf2_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'h47)) 
    ovf2_carry_i_4
       (.I0(s_axis_tdata[15]),
        .I1(dc_bypass),
        .I2(d_i0[15]),
        .O(ovf2_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry_i_5
       (.I0(d_i0[20]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[21]),
        .O(ovf2_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry_i_6
       (.I0(d_i0[18]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[19]),
        .O(ovf2_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'hCAC0)) 
    ovf2_carry_i_7
       (.I0(d_i0[16]),
        .I1(s_axis_tdata[15]),
        .I2(dc_bypass),
        .I3(d_i0[17]),
        .O(ovf2_carry_i_7_n_0));
  LUT5 #(
    .INIT(32'h000CAA0C)) 
    ovf2_carry_i_8
       (.I0(s_axis_tdata[15]),
        .I1(d_i0[15]),
        .I2(d_i0[14]),
        .I3(dc_bypass),
        .I4(s_axis_tdata[14]),
        .O(ovf2_carry_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \ovf2_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\ovf2_inferred__0/i__carry_n_0 ,\ovf2_inferred__0/i__carry_n_1 ,\ovf2_inferred__0/i__carry_n_2 ,\ovf2_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_ovf2_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \ovf2_inferred__0/i__carry__0 
       (.CI(\ovf2_inferred__0/i__carry_n_0 ),
        .CO({\ovf2_inferred__0/i__carry__0_n_0 ,\ovf2_inferred__0/i__carry__0_n_1 ,\ovf2_inferred__0/i__carry__0_n_2 ,\ovf2_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}),
        .O(\NLW_ovf2_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({i__carry__0_i_5_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \ovf2_inferred__0/i__carry__1 
       (.CI(\ovf2_inferred__0/i__carry__0_n_0 ),
        .CO({\ovf2_inferred__0/i__carry__1_n_0 ,\ovf2_inferred__0/i__carry__1_n_1 ,\ovf2_inferred__0/i__carry__1_n_2 ,\ovf2_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}),
        .O(\NLW_ovf2_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S({i__carry__1_i_5_n_0,i__carry__1_i_6_n_0,i__carry__1_i_7_n_0,i__carry__1_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \ovf2_inferred__0/i__carry__2 
       (.CI(\ovf2_inferred__0/i__carry__1_n_0 ),
        .CO({\NLW_ovf2_inferred__0/i__carry__2_CO_UNCONNECTED [3:1],sat1612_in}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,i__carry__2_i_1_n_0}),
        .O(\NLW_ovf2_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,i__carry__2_i_2_n_0}));
  CARRY4 pos0_carry
       (.CI(1'b0),
        .CO({pos0_carry_n_0,pos0_carry_n_1,pos0_carry_n_2,pos0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_pos0_carry_O_UNCONNECTED[3:0]),
        .S({pos0_carry_i_1_n_0,pos0_carry_i_2_n_0,pos0_carry_i_3_n_0,pos0_carry_i_4_n_0}));
  CARRY4 pos0_carry__0
       (.CI(pos0_carry_n_0),
        .CO({NLW_pos0_carry__0_CO_UNCONNECTED[3:1],pos0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_pos0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,pos0_carry__0_i_1_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    pos0_carry__0_i_1
       (.I0(pos1[12]),
        .I1(pos_reg[12]),
        .O(pos0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    pos0_carry_i_1
       (.I0(pos_reg[10]),
        .I1(pos1[10]),
        .I2(pos_reg[9]),
        .I3(pos1[9]),
        .I4(pos1[11]),
        .I5(pos_reg[11]),
        .O(pos0_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_10
       (.I0(cp_len[9]),
        .O(pos0_carry_i_10_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_11
       (.I0(cp_len[8]),
        .O(pos0_carry_i_11_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_12
       (.I0(cp_len[7]),
        .O(pos0_carry_i_12_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_13
       (.I0(cp_len[6]),
        .O(pos0_carry_i_13_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_14
       (.I0(cp_len[5]),
        .O(pos0_carry_i_14_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_15
       (.I0(cp_len[4]),
        .O(pos0_carry_i_15_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_16
       (.I0(cp_len[3]),
        .O(pos0_carry_i_16_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_17
       (.I0(cp_len[2]),
        .O(pos0_carry_i_17_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_18
       (.I0(cp_len[1]),
        .O(pos0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    pos0_carry_i_2
       (.I0(pos_reg[7]),
        .I1(pos1[7]),
        .I2(pos_reg[6]),
        .I3(pos1[6]),
        .I4(pos1[8]),
        .I5(pos_reg[8]),
        .O(pos0_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    pos0_carry_i_3
       (.I0(pos_reg[4]),
        .I1(pos1[4]),
        .I2(pos_reg[3]),
        .I3(pos1[3]),
        .I4(pos1[5]),
        .I5(pos_reg[5]),
        .O(pos0_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h6006000000006006)) 
    pos0_carry_i_4
       (.I0(cp_len[0]),
        .I1(pos_reg[0]),
        .I2(pos_reg[1]),
        .I3(pos1[1]),
        .I4(pos1[2]),
        .I5(pos_reg[2]),
        .O(pos0_carry_i_4_n_0));
  CARRY4 pos0_carry_i_5
       (.CI(pos0_carry_i_6_n_0),
        .CO({pos1[12],NLW_pos0_carry_i_5_CO_UNCONNECTED[2],pos0_carry_i_5_n_2,pos0_carry_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,cp_len[11:9]}),
        .O({NLW_pos0_carry_i_5_O_UNCONNECTED[3],pos1[11:9]}),
        .S({1'b1,pos0_carry_i_8_n_0,pos0_carry_i_9_n_0,pos0_carry_i_10_n_0}));
  CARRY4 pos0_carry_i_6
       (.CI(pos0_carry_i_7_n_0),
        .CO({pos0_carry_i_6_n_0,pos0_carry_i_6_n_1,pos0_carry_i_6_n_2,pos0_carry_i_6_n_3}),
        .CYINIT(1'b0),
        .DI(cp_len[8:5]),
        .O(pos1[8:5]),
        .S({pos0_carry_i_11_n_0,pos0_carry_i_12_n_0,pos0_carry_i_13_n_0,pos0_carry_i_14_n_0}));
  CARRY4 pos0_carry_i_7
       (.CI(1'b0),
        .CO({pos0_carry_i_7_n_0,pos0_carry_i_7_n_1,pos0_carry_i_7_n_2,pos0_carry_i_7_n_3}),
        .CYINIT(cp_len[0]),
        .DI(cp_len[4:1]),
        .O(pos1[4:1]),
        .S({pos0_carry_i_15_n_0,pos0_carry_i_16_n_0,pos0_carry_i_17_n_0,pos0_carry_i_18_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_8
       (.I0(cp_len[11]),
        .O(pos0_carry_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pos0_carry_i_9
       (.I0(cp_len[10]),
        .O(pos0_carry_i_9_n_0));
  LUT3 #(
    .INIT(8'h8F)) 
    \pos[0]_i_1 
       (.I0(pos0_carry__0_n_3),
        .I1(\pos[0]_i_2_n_0 ),
        .I2(aresetn),
        .O(\pos[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h000000B0)) 
    \pos[0]_i_2 
       (.I0(m_axis_tready),
        .I1(m_axis_tvalid_reg_0),
        .I2(s_axis_tvalid),
        .I3(\pos[0]_i_4_n_0 ),
        .I4(\pos[0]_i_5_n_0 ),
        .O(\pos[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \pos[0]_i_4 
       (.I0(skip_cnt_reg[0]),
        .I1(skip_cnt_reg[1]),
        .I2(skip_cnt_reg[2]),
        .I3(skip_cnt_reg[3]),
        .I4(\pos[0]_i_7_n_0 ),
        .O(\pos[0]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \pos[0]_i_5 
       (.I0(skip_cnt_reg[8]),
        .I1(skip_cnt_reg[9]),
        .I2(skip_cnt_reg[10]),
        .I3(skip_cnt_reg[11]),
        .I4(\skip_cnt[0]_i_8_n_0 ),
        .O(\pos[0]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \pos[0]_i_6 
       (.I0(pos_reg[0]),
        .O(\pos[0]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \pos[0]_i_7 
       (.I0(skip_cnt_reg[5]),
        .I1(skip_cnt_reg[4]),
        .I2(skip_cnt_reg[7]),
        .I3(skip_cnt_reg[6]),
        .O(\pos[0]_i_7_n_0 ));
  FDRE \pos_reg[0] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[0]_i_3_n_7 ),
        .Q(pos_reg[0]),
        .R(\pos[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pos_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\pos_reg[0]_i_3_n_0 ,\pos_reg[0]_i_3_n_1 ,\pos_reg[0]_i_3_n_2 ,\pos_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\pos_reg[0]_i_3_n_4 ,\pos_reg[0]_i_3_n_5 ,\pos_reg[0]_i_3_n_6 ,\pos_reg[0]_i_3_n_7 }),
        .S({pos_reg[3:1],\pos[0]_i_6_n_0 }));
  FDRE \pos_reg[10] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[8]_i_1_n_5 ),
        .Q(pos_reg[10]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[11] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[8]_i_1_n_4 ),
        .Q(pos_reg[11]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[12] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[12]_i_1_n_7 ),
        .Q(pos_reg[12]),
        .R(\pos[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pos_reg[12]_i_1 
       (.CI(\pos_reg[8]_i_1_n_0 ),
        .CO(\NLW_pos_reg[12]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_pos_reg[12]_i_1_O_UNCONNECTED [3:1],\pos_reg[12]_i_1_n_7 }),
        .S({1'b0,1'b0,1'b0,pos_reg[12]}));
  FDRE \pos_reg[1] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[0]_i_3_n_6 ),
        .Q(pos_reg[1]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[2] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[0]_i_3_n_5 ),
        .Q(pos_reg[2]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[3] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[0]_i_3_n_4 ),
        .Q(pos_reg[3]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[4] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[4]_i_1_n_7 ),
        .Q(pos_reg[4]),
        .R(\pos[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pos_reg[4]_i_1 
       (.CI(\pos_reg[0]_i_3_n_0 ),
        .CO({\pos_reg[4]_i_1_n_0 ,\pos_reg[4]_i_1_n_1 ,\pos_reg[4]_i_1_n_2 ,\pos_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pos_reg[4]_i_1_n_4 ,\pos_reg[4]_i_1_n_5 ,\pos_reg[4]_i_1_n_6 ,\pos_reg[4]_i_1_n_7 }),
        .S(pos_reg[7:4]));
  FDRE \pos_reg[5] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[4]_i_1_n_6 ),
        .Q(pos_reg[5]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[6] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[4]_i_1_n_5 ),
        .Q(pos_reg[6]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[7] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[4]_i_1_n_4 ),
        .Q(pos_reg[7]),
        .R(\pos[0]_i_1_n_0 ));
  FDRE \pos_reg[8] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[8]_i_1_n_7 ),
        .Q(pos_reg[8]),
        .R(\pos[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \pos_reg[8]_i_1 
       (.CI(\pos_reg[4]_i_1_n_0 ),
        .CO({\pos_reg[8]_i_1_n_0 ,\pos_reg[8]_i_1_n_1 ,\pos_reg[8]_i_1_n_2 ,\pos_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pos_reg[8]_i_1_n_4 ,\pos_reg[8]_i_1_n_5 ,\pos_reg[8]_i_1_n_6 ,\pos_reg[8]_i_1_n_7 }),
        .S(pos_reg[11:8]));
  FDRE \pos_reg[9] 
       (.C(aclk),
        .CE(\pos[0]_i_2_n_0 ),
        .D(\pos_reg[8]_i_1_n_6 ),
        .Q(pos_reg[9]),
        .R(\pos[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'hB)) 
    s_axis_tready_INST_0
       (.I0(m_axis_tready),
        .I1(m_axis_tvalid_reg_0),
        .O(s_axis_tready));
  LUT2 #(
    .INIT(4'h8)) 
    sat_i_1
       (.I0(sat_i_2_n_0),
        .I1(\pos[0]_i_2_n_0 ),
        .O(sat_i_1_n_0));
  LUT6 #(
    .INIT(64'h8888888888888880)) 
    sat_i_2
       (.I0(aresetn),
        .I1(m_axis_tvalid0),
        .I2(sat1612_in),
        .I3(sat1611_in),
        .I4(sat1610_in),
        .I5(sat161),
        .O(sat_i_2_n_0));
  FDRE sat_reg
       (.C(aclk),
        .CE(1'b1),
        .D(sat_i_1_n_0),
        .Q(sat),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h8808FFFF)) 
    \skip_cnt[0]_i_1 
       (.I0(\skip_cnt[0]_i_3_n_0 ),
        .I1(s_axis_tvalid),
        .I2(m_axis_tvalid_reg_0),
        .I3(m_axis_tready),
        .I4(aresetn),
        .O(\skip_cnt[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \skip_cnt[0]_i_3 
       (.I0(\skip_cnt[0]_i_8_n_0 ),
        .I1(skip_cnt_reg[11]),
        .I2(skip_cnt_reg[10]),
        .I3(skip_cnt_reg[9]),
        .I4(skip_cnt_reg[8]),
        .I5(\pos[0]_i_4_n_0 ),
        .O(\skip_cnt[0]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[0]_i_4 
       (.I0(start_skip[3]),
        .I1(skip_cnt_reg[3]),
        .I2(aresetn),
        .O(\skip_cnt[0]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[0]_i_5 
       (.I0(start_skip[2]),
        .I1(skip_cnt_reg[2]),
        .I2(aresetn),
        .O(\skip_cnt[0]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[0]_i_6 
       (.I0(start_skip[1]),
        .I1(skip_cnt_reg[1]),
        .I2(aresetn),
        .O(\skip_cnt[0]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[0]_i_7 
       (.I0(start_skip[0]),
        .I1(skip_cnt_reg[0]),
        .I2(aresetn),
        .O(\skip_cnt[0]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \skip_cnt[0]_i_8 
       (.I0(skip_cnt_reg[13]),
        .I1(skip_cnt_reg[12]),
        .I2(skip_cnt_reg[14]),
        .I3(skip_cnt_reg[15]),
        .O(\skip_cnt[0]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[12]_i_2 
       (.I0(start_skip[15]),
        .I1(skip_cnt_reg[15]),
        .I2(aresetn),
        .O(\skip_cnt[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[12]_i_3 
       (.I0(start_skip[14]),
        .I1(skip_cnt_reg[14]),
        .I2(aresetn),
        .O(\skip_cnt[12]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[12]_i_4 
       (.I0(start_skip[13]),
        .I1(skip_cnt_reg[13]),
        .I2(aresetn),
        .O(\skip_cnt[12]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[12]_i_5 
       (.I0(start_skip[12]),
        .I1(skip_cnt_reg[12]),
        .I2(aresetn),
        .O(\skip_cnt[12]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[4]_i_2 
       (.I0(start_skip[7]),
        .I1(skip_cnt_reg[7]),
        .I2(aresetn),
        .O(\skip_cnt[4]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[4]_i_3 
       (.I0(start_skip[6]),
        .I1(skip_cnt_reg[6]),
        .I2(aresetn),
        .O(\skip_cnt[4]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[4]_i_4 
       (.I0(start_skip[5]),
        .I1(skip_cnt_reg[5]),
        .I2(aresetn),
        .O(\skip_cnt[4]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[4]_i_5 
       (.I0(start_skip[4]),
        .I1(skip_cnt_reg[4]),
        .I2(aresetn),
        .O(\skip_cnt[4]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[8]_i_2 
       (.I0(start_skip[11]),
        .I1(skip_cnt_reg[11]),
        .I2(aresetn),
        .O(\skip_cnt[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[8]_i_3 
       (.I0(start_skip[10]),
        .I1(skip_cnt_reg[10]),
        .I2(aresetn),
        .O(\skip_cnt[8]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[8]_i_4 
       (.I0(start_skip[9]),
        .I1(skip_cnt_reg[9]),
        .I2(aresetn),
        .O(\skip_cnt[8]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h3A)) 
    \skip_cnt[8]_i_5 
       (.I0(start_skip[8]),
        .I1(skip_cnt_reg[8]),
        .I2(aresetn),
        .O(\skip_cnt[8]_i_5_n_0 ));
  FDRE \skip_cnt_reg[0] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[0]_i_2_n_7 ),
        .Q(skip_cnt_reg[0]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \skip_cnt_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\skip_cnt_reg[0]_i_2_n_0 ,\skip_cnt_reg[0]_i_2_n_1 ,\skip_cnt_reg[0]_i_2_n_2 ,\skip_cnt_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({aresetn,aresetn,aresetn,aresetn}),
        .O({\skip_cnt_reg[0]_i_2_n_4 ,\skip_cnt_reg[0]_i_2_n_5 ,\skip_cnt_reg[0]_i_2_n_6 ,\skip_cnt_reg[0]_i_2_n_7 }),
        .S({\skip_cnt[0]_i_4_n_0 ,\skip_cnt[0]_i_5_n_0 ,\skip_cnt[0]_i_6_n_0 ,\skip_cnt[0]_i_7_n_0 }));
  FDRE \skip_cnt_reg[10] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[8]_i_1_n_5 ),
        .Q(skip_cnt_reg[10]),
        .R(1'b0));
  FDRE \skip_cnt_reg[11] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[8]_i_1_n_4 ),
        .Q(skip_cnt_reg[11]),
        .R(1'b0));
  FDRE \skip_cnt_reg[12] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[12]_i_1_n_7 ),
        .Q(skip_cnt_reg[12]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \skip_cnt_reg[12]_i_1 
       (.CI(\skip_cnt_reg[8]_i_1_n_0 ),
        .CO({\NLW_skip_cnt_reg[12]_i_1_CO_UNCONNECTED [3],\skip_cnt_reg[12]_i_1_n_1 ,\skip_cnt_reg[12]_i_1_n_2 ,\skip_cnt_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,aresetn,aresetn,aresetn}),
        .O({\skip_cnt_reg[12]_i_1_n_4 ,\skip_cnt_reg[12]_i_1_n_5 ,\skip_cnt_reg[12]_i_1_n_6 ,\skip_cnt_reg[12]_i_1_n_7 }),
        .S({\skip_cnt[12]_i_2_n_0 ,\skip_cnt[12]_i_3_n_0 ,\skip_cnt[12]_i_4_n_0 ,\skip_cnt[12]_i_5_n_0 }));
  FDRE \skip_cnt_reg[13] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[12]_i_1_n_6 ),
        .Q(skip_cnt_reg[13]),
        .R(1'b0));
  FDRE \skip_cnt_reg[14] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[12]_i_1_n_5 ),
        .Q(skip_cnt_reg[14]),
        .R(1'b0));
  FDRE \skip_cnt_reg[15] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[12]_i_1_n_4 ),
        .Q(skip_cnt_reg[15]),
        .R(1'b0));
  FDRE \skip_cnt_reg[1] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[0]_i_2_n_6 ),
        .Q(skip_cnt_reg[1]),
        .R(1'b0));
  FDRE \skip_cnt_reg[2] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[0]_i_2_n_5 ),
        .Q(skip_cnt_reg[2]),
        .R(1'b0));
  FDRE \skip_cnt_reg[3] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[0]_i_2_n_4 ),
        .Q(skip_cnt_reg[3]),
        .R(1'b0));
  FDRE \skip_cnt_reg[4] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[4]_i_1_n_7 ),
        .Q(skip_cnt_reg[4]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \skip_cnt_reg[4]_i_1 
       (.CI(\skip_cnt_reg[0]_i_2_n_0 ),
        .CO({\skip_cnt_reg[4]_i_1_n_0 ,\skip_cnt_reg[4]_i_1_n_1 ,\skip_cnt_reg[4]_i_1_n_2 ,\skip_cnt_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({aresetn,aresetn,aresetn,aresetn}),
        .O({\skip_cnt_reg[4]_i_1_n_4 ,\skip_cnt_reg[4]_i_1_n_5 ,\skip_cnt_reg[4]_i_1_n_6 ,\skip_cnt_reg[4]_i_1_n_7 }),
        .S({\skip_cnt[4]_i_2_n_0 ,\skip_cnt[4]_i_3_n_0 ,\skip_cnt[4]_i_4_n_0 ,\skip_cnt[4]_i_5_n_0 }));
  FDRE \skip_cnt_reg[5] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[4]_i_1_n_6 ),
        .Q(skip_cnt_reg[5]),
        .R(1'b0));
  FDRE \skip_cnt_reg[6] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[4]_i_1_n_5 ),
        .Q(skip_cnt_reg[6]),
        .R(1'b0));
  FDRE \skip_cnt_reg[7] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[4]_i_1_n_4 ),
        .Q(skip_cnt_reg[7]),
        .R(1'b0));
  FDRE \skip_cnt_reg[8] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[8]_i_1_n_7 ),
        .Q(skip_cnt_reg[8]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \skip_cnt_reg[8]_i_1 
       (.CI(\skip_cnt_reg[4]_i_1_n_0 ),
        .CO({\skip_cnt_reg[8]_i_1_n_0 ,\skip_cnt_reg[8]_i_1_n_1 ,\skip_cnt_reg[8]_i_1_n_2 ,\skip_cnt_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({aresetn,aresetn,aresetn,aresetn}),
        .O({\skip_cnt_reg[8]_i_1_n_4 ,\skip_cnt_reg[8]_i_1_n_5 ,\skip_cnt_reg[8]_i_1_n_6 ,\skip_cnt_reg[8]_i_1_n_7 }),
        .S({\skip_cnt[8]_i_2_n_0 ,\skip_cnt[8]_i_3_n_0 ,\skip_cnt[8]_i_4_n_0 ,\skip_cnt[8]_i_5_n_0 }));
  FDRE \skip_cnt_reg[9] 
       (.C(aclk),
        .CE(\skip_cnt[0]_i_1_n_0 ),
        .D(\skip_cnt_reg[8]_i_1_n_6 ),
        .Q(skip_cnt_reg[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \sym_count[31]_i_1 
       (.I0(\pos[0]_i_2_n_0 ),
        .I1(pos0_carry__0_n_3),
        .O(\sym_count[31]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sym_count[3]_i_2 
       (.I0(sym_count[0]),
        .O(\sym_count[3]_i_2_n_0 ));
  FDRE \sym_count_reg[0] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[3]_i_1_n_7 ),
        .Q(sym_count[0]),
        .R(clear));
  FDRE \sym_count_reg[10] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[11]_i_1_n_5 ),
        .Q(sym_count[10]),
        .R(clear));
  FDRE \sym_count_reg[11] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[11]_i_1_n_4 ),
        .Q(sym_count[11]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[11]_i_1 
       (.CI(\sym_count_reg[7]_i_1_n_0 ),
        .CO({\sym_count_reg[11]_i_1_n_0 ,\sym_count_reg[11]_i_1_n_1 ,\sym_count_reg[11]_i_1_n_2 ,\sym_count_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sym_count_reg[11]_i_1_n_4 ,\sym_count_reg[11]_i_1_n_5 ,\sym_count_reg[11]_i_1_n_6 ,\sym_count_reg[11]_i_1_n_7 }),
        .S(sym_count[11:8]));
  FDRE \sym_count_reg[12] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[15]_i_1_n_7 ),
        .Q(sym_count[12]),
        .R(clear));
  FDRE \sym_count_reg[13] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[15]_i_1_n_6 ),
        .Q(sym_count[13]),
        .R(clear));
  FDRE \sym_count_reg[14] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[15]_i_1_n_5 ),
        .Q(sym_count[14]),
        .R(clear));
  FDRE \sym_count_reg[15] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[15]_i_1_n_4 ),
        .Q(sym_count[15]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[15]_i_1 
       (.CI(\sym_count_reg[11]_i_1_n_0 ),
        .CO({\sym_count_reg[15]_i_1_n_0 ,\sym_count_reg[15]_i_1_n_1 ,\sym_count_reg[15]_i_1_n_2 ,\sym_count_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sym_count_reg[15]_i_1_n_4 ,\sym_count_reg[15]_i_1_n_5 ,\sym_count_reg[15]_i_1_n_6 ,\sym_count_reg[15]_i_1_n_7 }),
        .S(sym_count[15:12]));
  FDRE \sym_count_reg[16] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[19]_i_1_n_7 ),
        .Q(sym_count[16]),
        .R(clear));
  FDRE \sym_count_reg[17] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[19]_i_1_n_6 ),
        .Q(sym_count[17]),
        .R(clear));
  FDRE \sym_count_reg[18] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[19]_i_1_n_5 ),
        .Q(sym_count[18]),
        .R(clear));
  FDRE \sym_count_reg[19] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[19]_i_1_n_4 ),
        .Q(sym_count[19]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[19]_i_1 
       (.CI(\sym_count_reg[15]_i_1_n_0 ),
        .CO({\sym_count_reg[19]_i_1_n_0 ,\sym_count_reg[19]_i_1_n_1 ,\sym_count_reg[19]_i_1_n_2 ,\sym_count_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sym_count_reg[19]_i_1_n_4 ,\sym_count_reg[19]_i_1_n_5 ,\sym_count_reg[19]_i_1_n_6 ,\sym_count_reg[19]_i_1_n_7 }),
        .S(sym_count[19:16]));
  FDRE \sym_count_reg[1] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[3]_i_1_n_6 ),
        .Q(sym_count[1]),
        .R(clear));
  FDRE \sym_count_reg[20] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[23]_i_1_n_7 ),
        .Q(sym_count[20]),
        .R(clear));
  FDRE \sym_count_reg[21] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[23]_i_1_n_6 ),
        .Q(sym_count[21]),
        .R(clear));
  FDRE \sym_count_reg[22] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[23]_i_1_n_5 ),
        .Q(sym_count[22]),
        .R(clear));
  FDRE \sym_count_reg[23] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[23]_i_1_n_4 ),
        .Q(sym_count[23]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[23]_i_1 
       (.CI(\sym_count_reg[19]_i_1_n_0 ),
        .CO({\sym_count_reg[23]_i_1_n_0 ,\sym_count_reg[23]_i_1_n_1 ,\sym_count_reg[23]_i_1_n_2 ,\sym_count_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sym_count_reg[23]_i_1_n_4 ,\sym_count_reg[23]_i_1_n_5 ,\sym_count_reg[23]_i_1_n_6 ,\sym_count_reg[23]_i_1_n_7 }),
        .S(sym_count[23:20]));
  FDRE \sym_count_reg[24] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[27]_i_1_n_7 ),
        .Q(sym_count[24]),
        .R(clear));
  FDRE \sym_count_reg[25] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[27]_i_1_n_6 ),
        .Q(sym_count[25]),
        .R(clear));
  FDRE \sym_count_reg[26] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[27]_i_1_n_5 ),
        .Q(sym_count[26]),
        .R(clear));
  FDRE \sym_count_reg[27] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[27]_i_1_n_4 ),
        .Q(sym_count[27]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[27]_i_1 
       (.CI(\sym_count_reg[23]_i_1_n_0 ),
        .CO({\sym_count_reg[27]_i_1_n_0 ,\sym_count_reg[27]_i_1_n_1 ,\sym_count_reg[27]_i_1_n_2 ,\sym_count_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sym_count_reg[27]_i_1_n_4 ,\sym_count_reg[27]_i_1_n_5 ,\sym_count_reg[27]_i_1_n_6 ,\sym_count_reg[27]_i_1_n_7 }),
        .S(sym_count[27:24]));
  FDRE \sym_count_reg[28] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[31]_i_2_n_7 ),
        .Q(sym_count[28]),
        .R(clear));
  FDRE \sym_count_reg[29] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[31]_i_2_n_6 ),
        .Q(sym_count[29]),
        .R(clear));
  FDRE \sym_count_reg[2] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[3]_i_1_n_5 ),
        .Q(sym_count[2]),
        .R(clear));
  FDRE \sym_count_reg[30] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[31]_i_2_n_5 ),
        .Q(sym_count[30]),
        .R(clear));
  FDRE \sym_count_reg[31] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[31]_i_2_n_4 ),
        .Q(sym_count[31]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[31]_i_2 
       (.CI(\sym_count_reg[27]_i_1_n_0 ),
        .CO({\NLW_sym_count_reg[31]_i_2_CO_UNCONNECTED [3],\sym_count_reg[31]_i_2_n_1 ,\sym_count_reg[31]_i_2_n_2 ,\sym_count_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sym_count_reg[31]_i_2_n_4 ,\sym_count_reg[31]_i_2_n_5 ,\sym_count_reg[31]_i_2_n_6 ,\sym_count_reg[31]_i_2_n_7 }),
        .S(sym_count[31:28]));
  FDRE \sym_count_reg[3] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[3]_i_1_n_4 ),
        .Q(sym_count[3]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\sym_count_reg[3]_i_1_n_0 ,\sym_count_reg[3]_i_1_n_1 ,\sym_count_reg[3]_i_1_n_2 ,\sym_count_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\sym_count_reg[3]_i_1_n_4 ,\sym_count_reg[3]_i_1_n_5 ,\sym_count_reg[3]_i_1_n_6 ,\sym_count_reg[3]_i_1_n_7 }),
        .S({sym_count[3:1],\sym_count[3]_i_2_n_0 }));
  FDRE \sym_count_reg[4] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[7]_i_1_n_7 ),
        .Q(sym_count[4]),
        .R(clear));
  FDRE \sym_count_reg[5] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[7]_i_1_n_6 ),
        .Q(sym_count[5]),
        .R(clear));
  FDRE \sym_count_reg[6] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[7]_i_1_n_5 ),
        .Q(sym_count[6]),
        .R(clear));
  FDRE \sym_count_reg[7] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[7]_i_1_n_4 ),
        .Q(sym_count[7]),
        .R(clear));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sym_count_reg[7]_i_1 
       (.CI(\sym_count_reg[3]_i_1_n_0 ),
        .CO({\sym_count_reg[7]_i_1_n_0 ,\sym_count_reg[7]_i_1_n_1 ,\sym_count_reg[7]_i_1_n_2 ,\sym_count_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\sym_count_reg[7]_i_1_n_4 ,\sym_count_reg[7]_i_1_n_5 ,\sym_count_reg[7]_i_1_n_6 ,\sym_count_reg[7]_i_1_n_7 }),
        .S(sym_count[7:4]));
  FDRE \sym_count_reg[8] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[11]_i_1_n_7 ),
        .Q(sym_count[8]),
        .R(clear));
  FDRE \sym_count_reg[9] 
       (.C(aclk),
        .CE(\sym_count[31]_i_1_n_0 ),
        .D(\sym_count_reg[11]_i_1_n_6 ),
        .Q(sym_count[9]),
        .R(clear));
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
