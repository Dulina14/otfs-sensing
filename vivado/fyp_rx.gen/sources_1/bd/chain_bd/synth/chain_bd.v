//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
//Date        : Sat Dec  5 15:25:07 2026
//Host        : Manjula running 64-bit major release  (build 9200)
//Command     : generate_target chain_bd.bd
//Design      : chain_bd
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "chain_bd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=chain_bd,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "chain_bd.hwdef" *) 
module chain_bd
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK, ASSOCIATED_BUSIF s_axis_rx:s_axis_ref:m_axis_out:s_axis_fft1cfg:s_axis_fft2cfg, ASSOCIATED_RESET aresetn, CLK_DOMAIN chain_bd_aclk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input aresetn;
  input [11:0]cp_len;
  input [4:0]csi_shift;
  input dc_bypass;
  input [4:0]dc_shift;
  input leak_en;
  input [4:0]leak_shift;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_out TDATA" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis_out, CLK_DOMAIN chain_bd_aclk, FREQ_HZ 100000000, HAS_TKEEP 1, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) output [31:0]m_axis_out_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_out TKEEP" *) output [3:0]m_axis_out_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_out TLAST" *) output m_axis_out_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_out TREADY" *) input m_axis_out_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_out TVALID" *) output m_axis_out_tvalid;
  input mti_bypass;
  input [4:0]mti_shift;
  input [23:0]pkt_syms;
  input [10:0]r_keep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft1cfg TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_fft1cfg, CLK_DOMAIN chain_bd_aclk, FREQ_HZ 100000000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [15:0]s_axis_fft1cfg_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft1cfg TREADY" *) output s_axis_fft1cfg_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft1cfg TVALID" *) input s_axis_fft1cfg_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft2cfg TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_fft2cfg, CLK_DOMAIN chain_bd_aclk, FREQ_HZ 100000000, HAS_TKEEP 0, HAS_TLAST 0, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [15:0]s_axis_fft2cfg_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft2cfg TREADY" *) output s_axis_fft2cfg_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft2cfg TVALID" *) input s_axis_fft2cfg_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_ref TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_ref, CLK_DOMAIN chain_bd_aclk, FREQ_HZ 100000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [63:0]s_axis_ref_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_ref TLAST" *) input s_axis_ref_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_ref TREADY" *) output s_axis_ref_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_ref TVALID" *) input s_axis_ref_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_rx TDATA" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_rx, CLK_DOMAIN chain_bd_aclk, FREQ_HZ 100000000, HAS_TKEEP 0, HAS_TLAST 1, HAS_TREADY 1, HAS_TSTRB 0, INSERT_VIP 0, LAYERED_METADATA undef, PHASE 0.0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0" *) input [31:0]s_axis_rx_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_rx TLAST" *) input s_axis_rx_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_rx TREADY" *) output s_axis_rx_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_rx TVALID" *) input s_axis_rx_tvalid;
  input [15:0]start_skip;

  wire aclk;
  wire aresetn;
  wire [11:0]cp_len;
  wire [31:0]csi_m_axis_TDATA;
  wire csi_m_axis_TLAST;
  wire csi_m_axis_TREADY;
  wire csi_m_axis_TVALID;
  wire [4:0]csi_shift;
  wire dc_bypass;
  wire [4:0]dc_shift;
  wire [31:0]fe_m_axis_TDATA;
  wire fe_m_axis_TLAST;
  wire fe_m_axis_TREADY;
  wire fe_m_axis_TVALID;
  wire [31:0]fft_ofdm_M_AXIS_DATA_TDATA;
  wire fft_ofdm_M_AXIS_DATA_TLAST;
  wire fft_ofdm_M_AXIS_DATA_TREADY;
  wire fft_ofdm_M_AXIS_DATA_TVALID;
  wire [31:0]fft_range_M_AXIS_DATA_TDATA;
  wire fft_range_M_AXIS_DATA_TLAST;
  wire fft_range_M_AXIS_DATA_TREADY;
  wire fft_range_M_AXIS_DATA_TVALID;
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

  chain_bd_csi_0 csi
       (.aclk(aclk),
        .aresetn(aresetn),
        .csi_shift(csi_shift),
        .leak_en(leak_en),
        .leak_shift(leak_shift),
        .m_axis_tdata(csi_m_axis_TDATA),
        .m_axis_tlast(csi_m_axis_TLAST),
        .m_axis_tready(csi_m_axis_TREADY),
        .m_axis_tvalid(csi_m_axis_TVALID),
        .s_axis_ref_tdata(s_axis_ref_tdata),
        .s_axis_ref_tlast(s_axis_ref_tlast),
        .s_axis_ref_tready(s_axis_ref_tready),
        .s_axis_ref_tvalid(s_axis_ref_tvalid),
        .s_axis_rx_tdata(fft_ofdm_M_AXIS_DATA_TDATA),
        .s_axis_rx_tlast(fft_ofdm_M_AXIS_DATA_TLAST),
        .s_axis_rx_tready(fft_ofdm_M_AXIS_DATA_TREADY),
        .s_axis_rx_tvalid(fft_ofdm_M_AXIS_DATA_TVALID));
  chain_bd_fe_0 fe
       (.aclk(aclk),
        .aresetn(aresetn),
        .cp_len(cp_len),
        .dc_bypass(dc_bypass),
        .dc_shift(dc_shift),
        .m_axis_tdata(fe_m_axis_TDATA),
        .m_axis_tlast(fe_m_axis_TLAST),
        .m_axis_tready(fe_m_axis_TREADY),
        .m_axis_tvalid(fe_m_axis_TVALID),
        .s_axis_tdata(s_axis_rx_tdata),
        .s_axis_tlast(s_axis_rx_tlast),
        .s_axis_tready(s_axis_rx_tready),
        .s_axis_tvalid(s_axis_rx_tvalid),
        .start_skip(start_skip));
  chain_bd_fft_ofdm_0 fft_ofdm
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_data_tdata(fft_ofdm_M_AXIS_DATA_TDATA),
        .m_axis_data_tlast(fft_ofdm_M_AXIS_DATA_TLAST),
        .m_axis_data_tready(fft_ofdm_M_AXIS_DATA_TREADY),
        .m_axis_data_tvalid(fft_ofdm_M_AXIS_DATA_TVALID),
        .s_axis_config_tdata(s_axis_fft1cfg_tdata),
        .s_axis_config_tready(s_axis_fft1cfg_tready),
        .s_axis_config_tvalid(s_axis_fft1cfg_tvalid),
        .s_axis_data_tdata(fe_m_axis_TDATA),
        .s_axis_data_tlast(fe_m_axis_TLAST),
        .s_axis_data_tready(fe_m_axis_TREADY),
        .s_axis_data_tvalid(fe_m_axis_TVALID));
  chain_bd_fft_range_0 fft_range
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_data_tdata(fft_range_M_AXIS_DATA_TDATA),
        .m_axis_data_tlast(fft_range_M_AXIS_DATA_TLAST),
        .m_axis_data_tready(fft_range_M_AXIS_DATA_TREADY),
        .m_axis_data_tvalid(fft_range_M_AXIS_DATA_TVALID),
        .s_axis_config_tdata(s_axis_fft2cfg_tdata),
        .s_axis_config_tready(s_axis_fft2cfg_tready),
        .s_axis_config_tvalid(s_axis_fft2cfg_tvalid),
        .s_axis_data_tdata(csi_m_axis_TDATA),
        .s_axis_data_tlast(csi_m_axis_TLAST),
        .s_axis_data_tready(csi_m_axis_TREADY),
        .s_axis_data_tvalid(csi_m_axis_TVALID));
  chain_bd_mti_0 mti
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_tdata(m_axis_out_tdata),
        .m_axis_tkeep(m_axis_out_tkeep),
        .m_axis_tlast(m_axis_out_tlast),
        .m_axis_tready(m_axis_out_tready),
        .m_axis_tvalid(m_axis_out_tvalid),
        .mti_bypass(mti_bypass),
        .mti_shift(mti_shift),
        .pkt_syms(pkt_syms),
        .r_keep(r_keep),
        .s_axis_tdata(fft_range_M_AXIS_DATA_TDATA),
        .s_axis_tlast(fft_range_M_AXIS_DATA_TLAST),
        .s_axis_tready(fft_range_M_AXIS_DATA_TREADY),
        .s_axis_tvalid(fft_range_M_AXIS_DATA_TVALID));
endmodule
