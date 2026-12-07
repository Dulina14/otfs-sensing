//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
//Date        : Sat Dec  5 15:25:07 2026
//Host        : Manjula running 64-bit major release  (build 9200)
//Command     : generate_target chain_bd_wrapper.bd
//Design      : chain_bd_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module chain_bd_wrapper
   (aclk,
    aresetn,
    cp_len,
    csi_shift,
    dc_bypass,
    dc_shift,
    leak_en,
    leak_shift,
    m_axis_out_tdata,
    m_axis_out_tkeep,
    m_axis_out_tlast,
    m_axis_out_tready,
    m_axis_out_tvalid,
    mti_bypass,
    mti_shift,
    pkt_syms,
    r_keep,
    s_axis_fft1cfg_tdata,
    s_axis_fft1cfg_tready,
    s_axis_fft1cfg_tvalid,
    s_axis_fft2cfg_tdata,
    s_axis_fft2cfg_tready,
    s_axis_fft2cfg_tvalid,
    s_axis_ref_tdata,
    s_axis_ref_tlast,
    s_axis_ref_tready,
    s_axis_ref_tvalid,
    s_axis_rx_tdata,
    s_axis_rx_tlast,
    s_axis_rx_tready,
    s_axis_rx_tvalid,
    start_skip);
  input aclk;
  input aresetn;
  input [11:0]cp_len;
  input [4:0]csi_shift;
  input dc_bypass;
  input [4:0]dc_shift;
  input leak_en;
  input [4:0]leak_shift;
  output [31:0]m_axis_out_tdata;
  output [3:0]m_axis_out_tkeep;
  output m_axis_out_tlast;
  input m_axis_out_tready;
  output m_axis_out_tvalid;
  input mti_bypass;
  input [4:0]mti_shift;
  input [23:0]pkt_syms;
  input [10:0]r_keep;
  input [15:0]s_axis_fft1cfg_tdata;
  output s_axis_fft1cfg_tready;
  input s_axis_fft1cfg_tvalid;
  input [15:0]s_axis_fft2cfg_tdata;
  output s_axis_fft2cfg_tready;
  input s_axis_fft2cfg_tvalid;
  input [63:0]s_axis_ref_tdata;
  input s_axis_ref_tlast;
  output s_axis_ref_tready;
  input s_axis_ref_tvalid;
  input [31:0]s_axis_rx_tdata;
  input s_axis_rx_tlast;
  output s_axis_rx_tready;
  input s_axis_rx_tvalid;
  input [15:0]start_skip;

  wire aclk;
  wire aresetn;
  wire [11:0]cp_len;
  wire [4:0]csi_shift;
  wire dc_bypass;
  wire [4:0]dc_shift;
  wire leak_en;
  wire [4:0]leak_shift;
  wire [31:0]m_axis_out_tdata;
  wire [3:0]m_axis_out_tkeep;
  wire m_axis_out_tlast;
  wire m_axis_out_tready;
  wire m_axis_out_tvalid;
  wire mti_bypass;
  wire [4:0]mti_shift;
  wire [23:0]pkt_syms;
  wire [10:0]r_keep;
  wire [15:0]s_axis_fft1cfg_tdata;
  wire s_axis_fft1cfg_tready;
  wire s_axis_fft1cfg_tvalid;
  wire [15:0]s_axis_fft2cfg_tdata;
  wire s_axis_fft2cfg_tready;
  wire s_axis_fft2cfg_tvalid;
  wire [63:0]s_axis_ref_tdata;
  wire s_axis_ref_tlast;
  wire s_axis_ref_tready;
  wire s_axis_ref_tvalid;
  wire [31:0]s_axis_rx_tdata;
  wire s_axis_rx_tlast;
  wire s_axis_rx_tready;
  wire s_axis_rx_tvalid;
  wire [15:0]start_skip;

  chain_bd chain_bd_i
       (.aclk(aclk),
        .aresetn(aresetn),
        .cp_len(cp_len),
        .csi_shift(csi_shift),
        .dc_bypass(dc_bypass),
        .dc_shift(dc_shift),
        .leak_en(leak_en),
        .leak_shift(leak_shift),
        .m_axis_out_tdata(m_axis_out_tdata),
        .m_axis_out_tkeep(m_axis_out_tkeep),
        .m_axis_out_tlast(m_axis_out_tlast),
        .m_axis_out_tready(m_axis_out_tready),
        .m_axis_out_tvalid(m_axis_out_tvalid),
        .mti_bypass(mti_bypass),
        .mti_shift(mti_shift),
        .pkt_syms(pkt_syms),
        .r_keep(r_keep),
        .s_axis_fft1cfg_tdata(s_axis_fft1cfg_tdata),
        .s_axis_fft1cfg_tready(s_axis_fft1cfg_tready),
        .s_axis_fft1cfg_tvalid(s_axis_fft1cfg_tvalid),
        .s_axis_fft2cfg_tdata(s_axis_fft2cfg_tdata),
        .s_axis_fft2cfg_tready(s_axis_fft2cfg_tready),
        .s_axis_fft2cfg_tvalid(s_axis_fft2cfg_tvalid),
        .s_axis_ref_tdata(s_axis_ref_tdata),
        .s_axis_ref_tlast(s_axis_ref_tlast),
        .s_axis_ref_tready(s_axis_ref_tready),
        .s_axis_ref_tvalid(s_axis_ref_tvalid),
        .s_axis_rx_tdata(s_axis_rx_tdata),
        .s_axis_rx_tlast(s_axis_rx_tlast),
        .s_axis_rx_tready(s_axis_rx_tready),
        .s_axis_rx_tvalid(s_axis_rx_tvalid),
        .start_skip(start_skip));
endmodule
