//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
//Date        : Sat Dec  5 15:21:38 2026
//Host        : Manjula running 64-bit major release  (build 9200)
//Command     : generate_target rx_bd.bd
//Design      : rx_bd
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "rx_bd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=rx_bd,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "rx_bd.hwdef" *) 
module rx_bd
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb);
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) inout [14:0]DDR_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR BA" *) inout [2:0]DDR_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CAS_N" *) inout DDR_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_N" *) inout DDR_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_P" *) inout DDR_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CKE" *) inout DDR_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CS_N" *) inout DDR_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DM" *) inout [3:0]DDR_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQ" *) inout [31:0]DDR_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_N" *) inout [3:0]DDR_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_P" *) inout [3:0]DDR_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ODT" *) inout DDR_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RAS_N" *) inout DDR_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RESET_N" *) inout DDR_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR WE_N" *) inout DDR_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRN" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FIXED_IO, CAN_DEBUG false" *) inout FIXED_IO_ddr_vrn;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRP" *) inout FIXED_IO_ddr_vrp;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO MIO" *) inout [53:0]FIXED_IO_mio;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_CLK" *) inout FIXED_IO_ps_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_PORB" *) inout FIXED_IO_ps_porb;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_SRSTB" *) inout FIXED_IO_ps_srstb;

  wire [14:0]DDR_addr;
  wire [2:0]DDR_ba;
  wire DDR_cas_n;
  wire DDR_ck_n;
  wire DDR_ck_p;
  wire DDR_cke;
  wire DDR_cs_n;
  wire [3:0]DDR_dm;
  wire [31:0]DDR_dq;
  wire [3:0]DDR_dqs_n;
  wire [3:0]DDR_dqs_p;
  wire DDR_odt;
  wire DDR_ras_n;
  wire DDR_reset_n;
  wire DDR_we_n;
  wire FIXED_IO_ddr_vrn;
  wire FIXED_IO_ddr_vrp;
  wire [53:0]FIXED_IO_mio;
  wire FIXED_IO_ps_clk;
  wire FIXED_IO_ps_porb;
  wire FIXED_IO_ps_srstb;
  wire [31:0]csi_m_axis_TDATA;
  wire csi_m_axis_TLAST;
  wire csi_m_axis_TREADY;
  wire csi_m_axis_TVALID;
  wire csi_sat;
  wire [63:0]dma_ref_M_AXIS_MM2S_TDATA;
  wire dma_ref_M_AXIS_MM2S_TLAST;
  wire dma_ref_M_AXIS_MM2S_TREADY;
  wire dma_ref_M_AXIS_MM2S_TVALID;
  wire [31:0]dma_ref_M_AXI_MM2S_ARADDR;
  wire [1:0]dma_ref_M_AXI_MM2S_ARBURST;
  wire [3:0]dma_ref_M_AXI_MM2S_ARCACHE;
  wire [7:0]dma_ref_M_AXI_MM2S_ARLEN;
  wire [2:0]dma_ref_M_AXI_MM2S_ARPROT;
  wire dma_ref_M_AXI_MM2S_ARREADY;
  wire [2:0]dma_ref_M_AXI_MM2S_ARSIZE;
  wire dma_ref_M_AXI_MM2S_ARVALID;
  wire [63:0]dma_ref_M_AXI_MM2S_RDATA;
  wire dma_ref_M_AXI_MM2S_RLAST;
  wire dma_ref_M_AXI_MM2S_RREADY;
  wire [1:0]dma_ref_M_AXI_MM2S_RRESP;
  wire dma_ref_M_AXI_MM2S_RVALID;
  wire [31:0]dma_rx_M_AXIS_MM2S_TDATA;
  wire dma_rx_M_AXIS_MM2S_TLAST;
  wire dma_rx_M_AXIS_MM2S_TREADY;
  wire dma_rx_M_AXIS_MM2S_TVALID;
  wire [31:0]dma_rx_M_AXI_MM2S_ARADDR;
  wire [1:0]dma_rx_M_AXI_MM2S_ARBURST;
  wire [3:0]dma_rx_M_AXI_MM2S_ARCACHE;
  wire [7:0]dma_rx_M_AXI_MM2S_ARLEN;
  wire [2:0]dma_rx_M_AXI_MM2S_ARPROT;
  wire dma_rx_M_AXI_MM2S_ARREADY;
  wire [2:0]dma_rx_M_AXI_MM2S_ARSIZE;
  wire dma_rx_M_AXI_MM2S_ARVALID;
  wire [31:0]dma_rx_M_AXI_MM2S_RDATA;
  wire dma_rx_M_AXI_MM2S_RLAST;
  wire dma_rx_M_AXI_MM2S_RREADY;
  wire [1:0]dma_rx_M_AXI_MM2S_RRESP;
  wire dma_rx_M_AXI_MM2S_RVALID;
  wire [31:0]dma_rx_M_AXI_S2MM_AWADDR;
  wire [1:0]dma_rx_M_AXI_S2MM_AWBURST;
  wire [3:0]dma_rx_M_AXI_S2MM_AWCACHE;
  wire [7:0]dma_rx_M_AXI_S2MM_AWLEN;
  wire [2:0]dma_rx_M_AXI_S2MM_AWPROT;
  wire dma_rx_M_AXI_S2MM_AWREADY;
  wire [2:0]dma_rx_M_AXI_S2MM_AWSIZE;
  wire dma_rx_M_AXI_S2MM_AWVALID;
  wire dma_rx_M_AXI_S2MM_BREADY;
  wire [1:0]dma_rx_M_AXI_S2MM_BRESP;
  wire dma_rx_M_AXI_S2MM_BVALID;
  wire [31:0]dma_rx_M_AXI_S2MM_WDATA;
  wire dma_rx_M_AXI_S2MM_WLAST;
  wire dma_rx_M_AXI_S2MM_WREADY;
  wire [3:0]dma_rx_M_AXI_S2MM_WSTRB;
  wire dma_rx_M_AXI_S2MM_WVALID;
  wire [31:0]fe_m_axis_TDATA;
  wire fe_m_axis_TLAST;
  wire fe_m_axis_TREADY;
  wire fe_m_axis_TVALID;
  wire fe_sat;
  wire [31:0]fe_sym_count;
  wire [31:0]fft_ofdm_M_AXIS_DATA_TDATA;
  wire fft_ofdm_M_AXIS_DATA_TLAST;
  wire fft_ofdm_M_AXIS_DATA_TREADY;
  wire fft_ofdm_M_AXIS_DATA_TVALID;
  wire fft_ofdm_event_tlast_missing;
  wire fft_ofdm_event_tlast_unexpected;
  wire [31:0]fft_range_M_AXIS_DATA_TDATA;
  wire fft_range_M_AXIS_DATA_TLAST;
  wire fft_range_M_AXIS_DATA_TREADY;
  wire fft_range_M_AXIS_DATA_TVALID;
  wire fft_range_event_tlast_missing;
  wire fft_range_event_tlast_unexpected;
  wire [9:0]ic_gp_M00_AXI_ARADDR;
  wire ic_gp_M00_AXI_ARREADY;
  wire ic_gp_M00_AXI_ARVALID;
  wire [9:0]ic_gp_M00_AXI_AWADDR;
  wire ic_gp_M00_AXI_AWREADY;
  wire ic_gp_M00_AXI_AWVALID;
  wire ic_gp_M00_AXI_BREADY;
  wire [1:0]ic_gp_M00_AXI_BRESP;
  wire ic_gp_M00_AXI_BVALID;
  wire [31:0]ic_gp_M00_AXI_RDATA;
  wire ic_gp_M00_AXI_RREADY;
  wire [1:0]ic_gp_M00_AXI_RRESP;
  wire ic_gp_M00_AXI_RVALID;
  wire [31:0]ic_gp_M00_AXI_WDATA;
  wire ic_gp_M00_AXI_WREADY;
  wire ic_gp_M00_AXI_WVALID;
  wire [9:0]ic_gp_M01_AXI_ARADDR;
  wire ic_gp_M01_AXI_ARREADY;
  wire ic_gp_M01_AXI_ARVALID;
  wire [9:0]ic_gp_M01_AXI_AWADDR;
  wire ic_gp_M01_AXI_AWREADY;
  wire ic_gp_M01_AXI_AWVALID;
  wire ic_gp_M01_AXI_BREADY;
  wire [1:0]ic_gp_M01_AXI_BRESP;
  wire ic_gp_M01_AXI_BVALID;
  wire [31:0]ic_gp_M01_AXI_RDATA;
  wire ic_gp_M01_AXI_RREADY;
  wire [1:0]ic_gp_M01_AXI_RRESP;
  wire ic_gp_M01_AXI_RVALID;
  wire [31:0]ic_gp_M01_AXI_WDATA;
  wire ic_gp_M01_AXI_WREADY;
  wire ic_gp_M01_AXI_WVALID;
  wire [11:0]ic_gp_M02_AXI_ARADDR;
  wire [2:0]ic_gp_M02_AXI_ARPROT;
  wire ic_gp_M02_AXI_ARREADY;
  wire ic_gp_M02_AXI_ARVALID;
  wire [11:0]ic_gp_M02_AXI_AWADDR;
  wire [2:0]ic_gp_M02_AXI_AWPROT;
  wire ic_gp_M02_AXI_AWREADY;
  wire ic_gp_M02_AXI_AWVALID;
  wire ic_gp_M02_AXI_BREADY;
  wire [1:0]ic_gp_M02_AXI_BRESP;
  wire ic_gp_M02_AXI_BVALID;
  wire [31:0]ic_gp_M02_AXI_RDATA;
  wire ic_gp_M02_AXI_RREADY;
  wire [1:0]ic_gp_M02_AXI_RRESP;
  wire ic_gp_M02_AXI_RVALID;
  wire [31:0]ic_gp_M02_AXI_WDATA;
  wire ic_gp_M02_AXI_WREADY;
  wire [3:0]ic_gp_M02_AXI_WSTRB;
  wire ic_gp_M02_AXI_WVALID;
  wire [31:0]ic_hp_M00_AXI_ARADDR;
  wire [1:0]ic_hp_M00_AXI_ARBURST;
  wire [3:0]ic_hp_M00_AXI_ARCACHE;
  wire [3:0]ic_hp_M00_AXI_ARLEN;
  wire [1:0]ic_hp_M00_AXI_ARLOCK;
  wire [2:0]ic_hp_M00_AXI_ARPROT;
  wire [3:0]ic_hp_M00_AXI_ARQOS;
  wire ic_hp_M00_AXI_ARREADY;
  wire [2:0]ic_hp_M00_AXI_ARSIZE;
  wire ic_hp_M00_AXI_ARVALID;
  wire [31:0]ic_hp_M00_AXI_AWADDR;
  wire [1:0]ic_hp_M00_AXI_AWBURST;
  wire [3:0]ic_hp_M00_AXI_AWCACHE;
  wire [3:0]ic_hp_M00_AXI_AWLEN;
  wire [1:0]ic_hp_M00_AXI_AWLOCK;
  wire [2:0]ic_hp_M00_AXI_AWPROT;
  wire [3:0]ic_hp_M00_AXI_AWQOS;
  wire ic_hp_M00_AXI_AWREADY;
  wire [2:0]ic_hp_M00_AXI_AWSIZE;
  wire ic_hp_M00_AXI_AWVALID;
  wire ic_hp_M00_AXI_BREADY;
  wire [1:0]ic_hp_M00_AXI_BRESP;
  wire ic_hp_M00_AXI_BVALID;
  wire [63:0]ic_hp_M00_AXI_RDATA;
  wire ic_hp_M00_AXI_RLAST;
  wire ic_hp_M00_AXI_RREADY;
  wire [1:0]ic_hp_M00_AXI_RRESP;
  wire ic_hp_M00_AXI_RVALID;
  wire [63:0]ic_hp_M00_AXI_WDATA;
  wire ic_hp_M00_AXI_WLAST;
  wire ic_hp_M00_AXI_WREADY;
  wire [7:0]ic_hp_M00_AXI_WSTRB;
  wire ic_hp_M00_AXI_WVALID;
  wire [31:0]mti_m_axis_TDATA;
  wire [3:0]mti_m_axis_TKEEP;
  wire mti_m_axis_TLAST;
  wire mti_m_axis_TREADY;
  wire mti_m_axis_TVALID;
  wire mti_sat;
  wire [31:0]mti_sym_count;
  wire ps7_FCLK_CLK0;
  wire ps7_FCLK_RESET0_N;
  wire [31:0]ps7_M_AXI_GP0_ARADDR;
  wire [1:0]ps7_M_AXI_GP0_ARBURST;
  wire [3:0]ps7_M_AXI_GP0_ARCACHE;
  wire [11:0]ps7_M_AXI_GP0_ARID;
  wire [3:0]ps7_M_AXI_GP0_ARLEN;
  wire [1:0]ps7_M_AXI_GP0_ARLOCK;
  wire [2:0]ps7_M_AXI_GP0_ARPROT;
  wire [3:0]ps7_M_AXI_GP0_ARQOS;
  wire ps7_M_AXI_GP0_ARREADY;
  wire [2:0]ps7_M_AXI_GP0_ARSIZE;
  wire ps7_M_AXI_GP0_ARVALID;
  wire [31:0]ps7_M_AXI_GP0_AWADDR;
  wire [1:0]ps7_M_AXI_GP0_AWBURST;
  wire [3:0]ps7_M_AXI_GP0_AWCACHE;
  wire [11:0]ps7_M_AXI_GP0_AWID;
  wire [3:0]ps7_M_AXI_GP0_AWLEN;
  wire [1:0]ps7_M_AXI_GP0_AWLOCK;
  wire [2:0]ps7_M_AXI_GP0_AWPROT;
  wire [3:0]ps7_M_AXI_GP0_AWQOS;
  wire ps7_M_AXI_GP0_AWREADY;
  wire [2:0]ps7_M_AXI_GP0_AWSIZE;
  wire ps7_M_AXI_GP0_AWVALID;
  wire [11:0]ps7_M_AXI_GP0_BID;
  wire ps7_M_AXI_GP0_BREADY;
  wire [1:0]ps7_M_AXI_GP0_BRESP;
  wire ps7_M_AXI_GP0_BVALID;
  wire [31:0]ps7_M_AXI_GP0_RDATA;
  wire [11:0]ps7_M_AXI_GP0_RID;
  wire ps7_M_AXI_GP0_RLAST;
  wire ps7_M_AXI_GP0_RREADY;
  wire [1:0]ps7_M_AXI_GP0_RRESP;
  wire ps7_M_AXI_GP0_RVALID;
  wire [31:0]ps7_M_AXI_GP0_WDATA;
  wire [11:0]ps7_M_AXI_GP0_WID;
  wire ps7_M_AXI_GP0_WLAST;
  wire ps7_M_AXI_GP0_WREADY;
  wire [3:0]ps7_M_AXI_GP0_WSTRB;
  wire ps7_M_AXI_GP0_WVALID;
  wire regs_chain_aresetn;
  wire [11:0]regs_cp_len;
  wire [4:0]regs_csi_shift;
  wire regs_dc_bypass;
  wire [4:0]regs_dc_shift;
  wire regs_leak_en;
  wire [4:0]regs_leak_shift;
  wire [15:0]regs_m_axis_fft1cfg_TDATA;
  wire regs_m_axis_fft1cfg_TREADY;
  wire regs_m_axis_fft1cfg_TVALID;
  wire [15:0]regs_m_axis_fft2cfg_TDATA;
  wire regs_m_axis_fft2cfg_TREADY;
  wire regs_m_axis_fft2cfg_TVALID;
  wire regs_mti_bypass;
  wire [4:0]regs_mti_shift;
  wire [23:0]regs_pkt_syms;
  wire [10:0]regs_r_keep;
  wire [15:0]regs_start_skip;
  wire [0:0]rst_ps7_interconnect_aresetn;
  wire [0:0]rst_ps7_peripheral_aresetn;

  rx_bd_csi_0 csi
       (.aclk(ps7_FCLK_CLK0),
        .aresetn(regs_chain_aresetn),
        .csi_shift(regs_csi_shift),
        .leak_en(regs_leak_en),
        .leak_shift(regs_leak_shift),
        .m_axis_tdata(csi_m_axis_TDATA),
        .m_axis_tlast(csi_m_axis_TLAST),
        .m_axis_tready(csi_m_axis_TREADY),
        .m_axis_tvalid(csi_m_axis_TVALID),
        .s_axis_ref_tdata(dma_ref_M_AXIS_MM2S_TDATA),
        .s_axis_ref_tlast(dma_ref_M_AXIS_MM2S_TLAST),
        .s_axis_ref_tready(dma_ref_M_AXIS_MM2S_TREADY),
        .s_axis_ref_tvalid(dma_ref_M_AXIS_MM2S_TVALID),
        .s_axis_rx_tdata(fft_ofdm_M_AXIS_DATA_TDATA),
        .s_axis_rx_tlast(fft_ofdm_M_AXIS_DATA_TLAST),
        .s_axis_rx_tready(fft_ofdm_M_AXIS_DATA_TREADY),
        .s_axis_rx_tvalid(fft_ofdm_M_AXIS_DATA_TVALID),
        .sat(csi_sat));
  rx_bd_dma_ref_0 dma_ref
       (.axi_resetn(rst_ps7_peripheral_aresetn),
        .m_axi_mm2s_aclk(ps7_FCLK_CLK0),
        .m_axi_mm2s_araddr(dma_ref_M_AXI_MM2S_ARADDR),
        .m_axi_mm2s_arburst(dma_ref_M_AXI_MM2S_ARBURST),
        .m_axi_mm2s_arcache(dma_ref_M_AXI_MM2S_ARCACHE),
        .m_axi_mm2s_arlen(dma_ref_M_AXI_MM2S_ARLEN),
        .m_axi_mm2s_arprot(dma_ref_M_AXI_MM2S_ARPROT),
        .m_axi_mm2s_arready(dma_ref_M_AXI_MM2S_ARREADY),
        .m_axi_mm2s_arsize(dma_ref_M_AXI_MM2S_ARSIZE),
        .m_axi_mm2s_arvalid(dma_ref_M_AXI_MM2S_ARVALID),
        .m_axi_mm2s_rdata(dma_ref_M_AXI_MM2S_RDATA),
        .m_axi_mm2s_rlast(dma_ref_M_AXI_MM2S_RLAST),
        .m_axi_mm2s_rready(dma_ref_M_AXI_MM2S_RREADY),
        .m_axi_mm2s_rresp(dma_ref_M_AXI_MM2S_RRESP),
        .m_axi_mm2s_rvalid(dma_ref_M_AXI_MM2S_RVALID),
        .m_axis_mm2s_tdata(dma_ref_M_AXIS_MM2S_TDATA),
        .m_axis_mm2s_tlast(dma_ref_M_AXIS_MM2S_TLAST),
        .m_axis_mm2s_tready(dma_ref_M_AXIS_MM2S_TREADY),
        .m_axis_mm2s_tvalid(dma_ref_M_AXIS_MM2S_TVALID),
        .s_axi_lite_aclk(ps7_FCLK_CLK0),
        .s_axi_lite_araddr(ic_gp_M01_AXI_ARADDR),
        .s_axi_lite_arready(ic_gp_M01_AXI_ARREADY),
        .s_axi_lite_arvalid(ic_gp_M01_AXI_ARVALID),
        .s_axi_lite_awaddr(ic_gp_M01_AXI_AWADDR),
        .s_axi_lite_awready(ic_gp_M01_AXI_AWREADY),
        .s_axi_lite_awvalid(ic_gp_M01_AXI_AWVALID),
        .s_axi_lite_bready(ic_gp_M01_AXI_BREADY),
        .s_axi_lite_bresp(ic_gp_M01_AXI_BRESP),
        .s_axi_lite_bvalid(ic_gp_M01_AXI_BVALID),
        .s_axi_lite_rdata(ic_gp_M01_AXI_RDATA),
        .s_axi_lite_rready(ic_gp_M01_AXI_RREADY),
        .s_axi_lite_rresp(ic_gp_M01_AXI_RRESP),
        .s_axi_lite_rvalid(ic_gp_M01_AXI_RVALID),
        .s_axi_lite_wdata(ic_gp_M01_AXI_WDATA),
        .s_axi_lite_wready(ic_gp_M01_AXI_WREADY),
        .s_axi_lite_wvalid(ic_gp_M01_AXI_WVALID));
  rx_bd_dma_rx_0 dma_rx
       (.axi_resetn(rst_ps7_peripheral_aresetn),
        .m_axi_mm2s_aclk(ps7_FCLK_CLK0),
        .m_axi_mm2s_araddr(dma_rx_M_AXI_MM2S_ARADDR),
        .m_axi_mm2s_arburst(dma_rx_M_AXI_MM2S_ARBURST),
        .m_axi_mm2s_arcache(dma_rx_M_AXI_MM2S_ARCACHE),
        .m_axi_mm2s_arlen(dma_rx_M_AXI_MM2S_ARLEN),
        .m_axi_mm2s_arprot(dma_rx_M_AXI_MM2S_ARPROT),
        .m_axi_mm2s_arready(dma_rx_M_AXI_MM2S_ARREADY),
        .m_axi_mm2s_arsize(dma_rx_M_AXI_MM2S_ARSIZE),
        .m_axi_mm2s_arvalid(dma_rx_M_AXI_MM2S_ARVALID),
        .m_axi_mm2s_rdata(dma_rx_M_AXI_MM2S_RDATA),
        .m_axi_mm2s_rlast(dma_rx_M_AXI_MM2S_RLAST),
        .m_axi_mm2s_rready(dma_rx_M_AXI_MM2S_RREADY),
        .m_axi_mm2s_rresp(dma_rx_M_AXI_MM2S_RRESP),
        .m_axi_mm2s_rvalid(dma_rx_M_AXI_MM2S_RVALID),
        .m_axi_s2mm_aclk(ps7_FCLK_CLK0),
        .m_axi_s2mm_awaddr(dma_rx_M_AXI_S2MM_AWADDR),
        .m_axi_s2mm_awburst(dma_rx_M_AXI_S2MM_AWBURST),
        .m_axi_s2mm_awcache(dma_rx_M_AXI_S2MM_AWCACHE),
        .m_axi_s2mm_awlen(dma_rx_M_AXI_S2MM_AWLEN),
        .m_axi_s2mm_awprot(dma_rx_M_AXI_S2MM_AWPROT),
        .m_axi_s2mm_awready(dma_rx_M_AXI_S2MM_AWREADY),
        .m_axi_s2mm_awsize(dma_rx_M_AXI_S2MM_AWSIZE),
        .m_axi_s2mm_awvalid(dma_rx_M_AXI_S2MM_AWVALID),
        .m_axi_s2mm_bready(dma_rx_M_AXI_S2MM_BREADY),
        .m_axi_s2mm_bresp(dma_rx_M_AXI_S2MM_BRESP),
        .m_axi_s2mm_bvalid(dma_rx_M_AXI_S2MM_BVALID),
        .m_axi_s2mm_wdata(dma_rx_M_AXI_S2MM_WDATA),
        .m_axi_s2mm_wlast(dma_rx_M_AXI_S2MM_WLAST),
        .m_axi_s2mm_wready(dma_rx_M_AXI_S2MM_WREADY),
        .m_axi_s2mm_wstrb(dma_rx_M_AXI_S2MM_WSTRB),
        .m_axi_s2mm_wvalid(dma_rx_M_AXI_S2MM_WVALID),
        .m_axis_mm2s_tdata(dma_rx_M_AXIS_MM2S_TDATA),
        .m_axis_mm2s_tlast(dma_rx_M_AXIS_MM2S_TLAST),
        .m_axis_mm2s_tready(dma_rx_M_AXIS_MM2S_TREADY),
        .m_axis_mm2s_tvalid(dma_rx_M_AXIS_MM2S_TVALID),
        .s_axi_lite_aclk(ps7_FCLK_CLK0),
        .s_axi_lite_araddr(ic_gp_M00_AXI_ARADDR),
        .s_axi_lite_arready(ic_gp_M00_AXI_ARREADY),
        .s_axi_lite_arvalid(ic_gp_M00_AXI_ARVALID),
        .s_axi_lite_awaddr(ic_gp_M00_AXI_AWADDR),
        .s_axi_lite_awready(ic_gp_M00_AXI_AWREADY),
        .s_axi_lite_awvalid(ic_gp_M00_AXI_AWVALID),
        .s_axi_lite_bready(ic_gp_M00_AXI_BREADY),
        .s_axi_lite_bresp(ic_gp_M00_AXI_BRESP),
        .s_axi_lite_bvalid(ic_gp_M00_AXI_BVALID),
        .s_axi_lite_rdata(ic_gp_M00_AXI_RDATA),
        .s_axi_lite_rready(ic_gp_M00_AXI_RREADY),
        .s_axi_lite_rresp(ic_gp_M00_AXI_RRESP),
        .s_axi_lite_rvalid(ic_gp_M00_AXI_RVALID),
        .s_axi_lite_wdata(ic_gp_M00_AXI_WDATA),
        .s_axi_lite_wready(ic_gp_M00_AXI_WREADY),
        .s_axi_lite_wvalid(ic_gp_M00_AXI_WVALID),
        .s_axis_s2mm_tdata(mti_m_axis_TDATA),
        .s_axis_s2mm_tkeep(mti_m_axis_TKEEP),
        .s_axis_s2mm_tlast(mti_m_axis_TLAST),
        .s_axis_s2mm_tready(mti_m_axis_TREADY),
        .s_axis_s2mm_tvalid(mti_m_axis_TVALID));
  rx_bd_fe_0 fe
       (.aclk(ps7_FCLK_CLK0),
        .aresetn(regs_chain_aresetn),
        .cp_len(regs_cp_len),
        .dc_bypass(regs_dc_bypass),
        .dc_shift(regs_dc_shift),
        .m_axis_tdata(fe_m_axis_TDATA),
        .m_axis_tlast(fe_m_axis_TLAST),
        .m_axis_tready(fe_m_axis_TREADY),
        .m_axis_tvalid(fe_m_axis_TVALID),
        .s_axis_tdata(dma_rx_M_AXIS_MM2S_TDATA),
        .s_axis_tlast(dma_rx_M_AXIS_MM2S_TLAST),
        .s_axis_tready(dma_rx_M_AXIS_MM2S_TREADY),
        .s_axis_tvalid(dma_rx_M_AXIS_MM2S_TVALID),
        .sat(fe_sat),
        .start_skip(regs_start_skip),
        .sym_count(fe_sym_count));
  rx_bd_fft_ofdm_0 fft_ofdm
       (.aclk(ps7_FCLK_CLK0),
        .aresetn(regs_chain_aresetn),
        .event_tlast_missing(fft_ofdm_event_tlast_missing),
        .event_tlast_unexpected(fft_ofdm_event_tlast_unexpected),
        .m_axis_data_tdata(fft_ofdm_M_AXIS_DATA_TDATA),
        .m_axis_data_tlast(fft_ofdm_M_AXIS_DATA_TLAST),
        .m_axis_data_tready(fft_ofdm_M_AXIS_DATA_TREADY),
        .m_axis_data_tvalid(fft_ofdm_M_AXIS_DATA_TVALID),
        .s_axis_config_tdata(regs_m_axis_fft1cfg_TDATA),
        .s_axis_config_tready(regs_m_axis_fft1cfg_TREADY),
        .s_axis_config_tvalid(regs_m_axis_fft1cfg_TVALID),
        .s_axis_data_tdata(fe_m_axis_TDATA),
        .s_axis_data_tlast(fe_m_axis_TLAST),
        .s_axis_data_tready(fe_m_axis_TREADY),
        .s_axis_data_tvalid(fe_m_axis_TVALID));
  rx_bd_fft_range_0 fft_range
       (.aclk(ps7_FCLK_CLK0),
        .aresetn(regs_chain_aresetn),
        .event_tlast_missing(fft_range_event_tlast_missing),
        .event_tlast_unexpected(fft_range_event_tlast_unexpected),
        .m_axis_data_tdata(fft_range_M_AXIS_DATA_TDATA),
        .m_axis_data_tlast(fft_range_M_AXIS_DATA_TLAST),
        .m_axis_data_tready(fft_range_M_AXIS_DATA_TREADY),
        .m_axis_data_tvalid(fft_range_M_AXIS_DATA_TVALID),
        .s_axis_config_tdata(regs_m_axis_fft2cfg_TDATA),
        .s_axis_config_tready(regs_m_axis_fft2cfg_TREADY),
        .s_axis_config_tvalid(regs_m_axis_fft2cfg_TVALID),
        .s_axis_data_tdata(csi_m_axis_TDATA),
        .s_axis_data_tlast(csi_m_axis_TLAST),
        .s_axis_data_tready(csi_m_axis_TREADY),
        .s_axis_data_tvalid(csi_m_axis_TVALID));
  rx_bd_ic_gp_0 ic_gp
       (.M00_AXI_araddr(ic_gp_M00_AXI_ARADDR),
        .M00_AXI_arready(ic_gp_M00_AXI_ARREADY),
        .M00_AXI_arvalid(ic_gp_M00_AXI_ARVALID),
        .M00_AXI_awaddr(ic_gp_M00_AXI_AWADDR),
        .M00_AXI_awready(ic_gp_M00_AXI_AWREADY),
        .M00_AXI_awvalid(ic_gp_M00_AXI_AWVALID),
        .M00_AXI_bready(ic_gp_M00_AXI_BREADY),
        .M00_AXI_bresp(ic_gp_M00_AXI_BRESP),
        .M00_AXI_bvalid(ic_gp_M00_AXI_BVALID),
        .M00_AXI_rdata(ic_gp_M00_AXI_RDATA),
        .M00_AXI_rready(ic_gp_M00_AXI_RREADY),
        .M00_AXI_rresp(ic_gp_M00_AXI_RRESP),
        .M00_AXI_rvalid(ic_gp_M00_AXI_RVALID),
        .M00_AXI_wdata(ic_gp_M00_AXI_WDATA),
        .M00_AXI_wready(ic_gp_M00_AXI_WREADY),
        .M00_AXI_wvalid(ic_gp_M00_AXI_WVALID),
        .M01_AXI_araddr(ic_gp_M01_AXI_ARADDR),
        .M01_AXI_arready(ic_gp_M01_AXI_ARREADY),
        .M01_AXI_arvalid(ic_gp_M01_AXI_ARVALID),
        .M01_AXI_awaddr(ic_gp_M01_AXI_AWADDR),
        .M01_AXI_awready(ic_gp_M01_AXI_AWREADY),
        .M01_AXI_awvalid(ic_gp_M01_AXI_AWVALID),
        .M01_AXI_bready(ic_gp_M01_AXI_BREADY),
        .M01_AXI_bresp(ic_gp_M01_AXI_BRESP),
        .M01_AXI_bvalid(ic_gp_M01_AXI_BVALID),
        .M01_AXI_rdata(ic_gp_M01_AXI_RDATA),
        .M01_AXI_rready(ic_gp_M01_AXI_RREADY),
        .M01_AXI_rresp(ic_gp_M01_AXI_RRESP),
        .M01_AXI_rvalid(ic_gp_M01_AXI_RVALID),
        .M01_AXI_wdata(ic_gp_M01_AXI_WDATA),
        .M01_AXI_wready(ic_gp_M01_AXI_WREADY),
        .M01_AXI_wvalid(ic_gp_M01_AXI_WVALID),
        .M02_AXI_araddr(ic_gp_M02_AXI_ARADDR),
        .M02_AXI_arprot(ic_gp_M02_AXI_ARPROT),
        .M02_AXI_arready(ic_gp_M02_AXI_ARREADY),
        .M02_AXI_arvalid(ic_gp_M02_AXI_ARVALID),
        .M02_AXI_awaddr(ic_gp_M02_AXI_AWADDR),
        .M02_AXI_awprot(ic_gp_M02_AXI_AWPROT),
        .M02_AXI_awready(ic_gp_M02_AXI_AWREADY),
        .M02_AXI_awvalid(ic_gp_M02_AXI_AWVALID),
        .M02_AXI_bready(ic_gp_M02_AXI_BREADY),
        .M02_AXI_bresp(ic_gp_M02_AXI_BRESP),
        .M02_AXI_bvalid(ic_gp_M02_AXI_BVALID),
        .M02_AXI_rdata(ic_gp_M02_AXI_RDATA),
        .M02_AXI_rready(ic_gp_M02_AXI_RREADY),
        .M02_AXI_rresp(ic_gp_M02_AXI_RRESP),
        .M02_AXI_rvalid(ic_gp_M02_AXI_RVALID),
        .M02_AXI_wdata(ic_gp_M02_AXI_WDATA),
        .M02_AXI_wready(ic_gp_M02_AXI_WREADY),
        .M02_AXI_wstrb(ic_gp_M02_AXI_WSTRB),
        .M02_AXI_wvalid(ic_gp_M02_AXI_WVALID),
        .S00_AXI_araddr(ps7_M_AXI_GP0_ARADDR),
        .S00_AXI_arburst(ps7_M_AXI_GP0_ARBURST),
        .S00_AXI_arcache(ps7_M_AXI_GP0_ARCACHE),
        .S00_AXI_arid(ps7_M_AXI_GP0_ARID),
        .S00_AXI_arlen(ps7_M_AXI_GP0_ARLEN),
        .S00_AXI_arlock(ps7_M_AXI_GP0_ARLOCK),
        .S00_AXI_arprot(ps7_M_AXI_GP0_ARPROT),
        .S00_AXI_arqos(ps7_M_AXI_GP0_ARQOS),
        .S00_AXI_arready(ps7_M_AXI_GP0_ARREADY),
        .S00_AXI_arsize(ps7_M_AXI_GP0_ARSIZE),
        .S00_AXI_arvalid(ps7_M_AXI_GP0_ARVALID),
        .S00_AXI_awaddr(ps7_M_AXI_GP0_AWADDR),
        .S00_AXI_awburst(ps7_M_AXI_GP0_AWBURST),
        .S00_AXI_awcache(ps7_M_AXI_GP0_AWCACHE),
        .S00_AXI_awid(ps7_M_AXI_GP0_AWID),
        .S00_AXI_awlen(ps7_M_AXI_GP0_AWLEN),
        .S00_AXI_awlock(ps7_M_AXI_GP0_AWLOCK),
        .S00_AXI_awprot(ps7_M_AXI_GP0_AWPROT),
        .S00_AXI_awqos(ps7_M_AXI_GP0_AWQOS),
        .S00_AXI_awready(ps7_M_AXI_GP0_AWREADY),
        .S00_AXI_awsize(ps7_M_AXI_GP0_AWSIZE),
        .S00_AXI_awvalid(ps7_M_AXI_GP0_AWVALID),
        .S00_AXI_bid(ps7_M_AXI_GP0_BID),
        .S00_AXI_bready(ps7_M_AXI_GP0_BREADY),
        .S00_AXI_bresp(ps7_M_AXI_GP0_BRESP),
        .S00_AXI_bvalid(ps7_M_AXI_GP0_BVALID),
        .S00_AXI_rdata(ps7_M_AXI_GP0_RDATA),
        .S00_AXI_rid(ps7_M_AXI_GP0_RID),
        .S00_AXI_rlast(ps7_M_AXI_GP0_RLAST),
        .S00_AXI_rready(ps7_M_AXI_GP0_RREADY),
        .S00_AXI_rresp(ps7_M_AXI_GP0_RRESP),
        .S00_AXI_rvalid(ps7_M_AXI_GP0_RVALID),
        .S00_AXI_wdata(ps7_M_AXI_GP0_WDATA),
        .S00_AXI_wid(ps7_M_AXI_GP0_WID),
        .S00_AXI_wlast(ps7_M_AXI_GP0_WLAST),
        .S00_AXI_wready(ps7_M_AXI_GP0_WREADY),
        .S00_AXI_wstrb(ps7_M_AXI_GP0_WSTRB),
        .S00_AXI_wvalid(ps7_M_AXI_GP0_WVALID),
        .aclk(ps7_FCLK_CLK0),
        .aresetn(rst_ps7_interconnect_aresetn));
  rx_bd_ic_hp_0 ic_hp
       (.M00_AXI_araddr(ic_hp_M00_AXI_ARADDR),
        .M00_AXI_arburst(ic_hp_M00_AXI_ARBURST),
        .M00_AXI_arcache(ic_hp_M00_AXI_ARCACHE),
        .M00_AXI_arlen(ic_hp_M00_AXI_ARLEN),
        .M00_AXI_arlock(ic_hp_M00_AXI_ARLOCK),
        .M00_AXI_arprot(ic_hp_M00_AXI_ARPROT),
        .M00_AXI_arqos(ic_hp_M00_AXI_ARQOS),
        .M00_AXI_arready(ic_hp_M00_AXI_ARREADY),
        .M00_AXI_arsize(ic_hp_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(ic_hp_M00_AXI_ARVALID),
        .M00_AXI_awaddr(ic_hp_M00_AXI_AWADDR),
        .M00_AXI_awburst(ic_hp_M00_AXI_AWBURST),
        .M00_AXI_awcache(ic_hp_M00_AXI_AWCACHE),
        .M00_AXI_awlen(ic_hp_M00_AXI_AWLEN),
        .M00_AXI_awlock(ic_hp_M00_AXI_AWLOCK),
        .M00_AXI_awprot(ic_hp_M00_AXI_AWPROT),
        .M00_AXI_awqos(ic_hp_M00_AXI_AWQOS),
        .M00_AXI_awready(ic_hp_M00_AXI_AWREADY),
        .M00_AXI_awsize(ic_hp_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(ic_hp_M00_AXI_AWVALID),
        .M00_AXI_bready(ic_hp_M00_AXI_BREADY),
        .M00_AXI_bresp(ic_hp_M00_AXI_BRESP),
        .M00_AXI_bvalid(ic_hp_M00_AXI_BVALID),
        .M00_AXI_rdata(ic_hp_M00_AXI_RDATA),
        .M00_AXI_rlast(ic_hp_M00_AXI_RLAST),
        .M00_AXI_rready(ic_hp_M00_AXI_RREADY),
        .M00_AXI_rresp(ic_hp_M00_AXI_RRESP),
        .M00_AXI_rvalid(ic_hp_M00_AXI_RVALID),
        .M00_AXI_wdata(ic_hp_M00_AXI_WDATA),
        .M00_AXI_wlast(ic_hp_M00_AXI_WLAST),
        .M00_AXI_wready(ic_hp_M00_AXI_WREADY),
        .M00_AXI_wstrb(ic_hp_M00_AXI_WSTRB),
        .M00_AXI_wvalid(ic_hp_M00_AXI_WVALID),
        .S00_AXI_araddr(dma_rx_M_AXI_MM2S_ARADDR),
        .S00_AXI_arburst(dma_rx_M_AXI_MM2S_ARBURST),
        .S00_AXI_arcache(dma_rx_M_AXI_MM2S_ARCACHE),
        .S00_AXI_arlen(dma_rx_M_AXI_MM2S_ARLEN),
        .S00_AXI_arlock(1'b0),
        .S00_AXI_arprot(dma_rx_M_AXI_MM2S_ARPROT),
        .S00_AXI_arqos({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_arready(dma_rx_M_AXI_MM2S_ARREADY),
        .S00_AXI_arsize(dma_rx_M_AXI_MM2S_ARSIZE),
        .S00_AXI_arvalid(dma_rx_M_AXI_MM2S_ARVALID),
        .S00_AXI_rdata(dma_rx_M_AXI_MM2S_RDATA),
        .S00_AXI_rlast(dma_rx_M_AXI_MM2S_RLAST),
        .S00_AXI_rready(dma_rx_M_AXI_MM2S_RREADY),
        .S00_AXI_rresp(dma_rx_M_AXI_MM2S_RRESP),
        .S00_AXI_rvalid(dma_rx_M_AXI_MM2S_RVALID),
        .S01_AXI_awaddr(dma_rx_M_AXI_S2MM_AWADDR),
        .S01_AXI_awburst(dma_rx_M_AXI_S2MM_AWBURST),
        .S01_AXI_awcache(dma_rx_M_AXI_S2MM_AWCACHE),
        .S01_AXI_awlen(dma_rx_M_AXI_S2MM_AWLEN),
        .S01_AXI_awlock(1'b0),
        .S01_AXI_awprot(dma_rx_M_AXI_S2MM_AWPROT),
        .S01_AXI_awqos({1'b0,1'b0,1'b0,1'b0}),
        .S01_AXI_awready(dma_rx_M_AXI_S2MM_AWREADY),
        .S01_AXI_awsize(dma_rx_M_AXI_S2MM_AWSIZE),
        .S01_AXI_awvalid(dma_rx_M_AXI_S2MM_AWVALID),
        .S01_AXI_bready(dma_rx_M_AXI_S2MM_BREADY),
        .S01_AXI_bresp(dma_rx_M_AXI_S2MM_BRESP),
        .S01_AXI_bvalid(dma_rx_M_AXI_S2MM_BVALID),
        .S01_AXI_wdata(dma_rx_M_AXI_S2MM_WDATA),
        .S01_AXI_wlast(dma_rx_M_AXI_S2MM_WLAST),
        .S01_AXI_wready(dma_rx_M_AXI_S2MM_WREADY),
        .S01_AXI_wstrb(dma_rx_M_AXI_S2MM_WSTRB),
        .S01_AXI_wvalid(dma_rx_M_AXI_S2MM_WVALID),
        .S02_AXI_araddr(dma_ref_M_AXI_MM2S_ARADDR),
        .S02_AXI_arburst(dma_ref_M_AXI_MM2S_ARBURST),
        .S02_AXI_arcache(dma_ref_M_AXI_MM2S_ARCACHE),
        .S02_AXI_arlen(dma_ref_M_AXI_MM2S_ARLEN),
        .S02_AXI_arlock(1'b0),
        .S02_AXI_arprot(dma_ref_M_AXI_MM2S_ARPROT),
        .S02_AXI_arqos({1'b0,1'b0,1'b0,1'b0}),
        .S02_AXI_arready(dma_ref_M_AXI_MM2S_ARREADY),
        .S02_AXI_arsize(dma_ref_M_AXI_MM2S_ARSIZE),
        .S02_AXI_arvalid(dma_ref_M_AXI_MM2S_ARVALID),
        .S02_AXI_rdata(dma_ref_M_AXI_MM2S_RDATA),
        .S02_AXI_rlast(dma_ref_M_AXI_MM2S_RLAST),
        .S02_AXI_rready(dma_ref_M_AXI_MM2S_RREADY),
        .S02_AXI_rresp(dma_ref_M_AXI_MM2S_RRESP),
        .S02_AXI_rvalid(dma_ref_M_AXI_MM2S_RVALID),
        .aclk(ps7_FCLK_CLK0),
        .aresetn(rst_ps7_interconnect_aresetn));
  rx_bd_mti_0 mti
       (.aclk(ps7_FCLK_CLK0),
        .aresetn(regs_chain_aresetn),
        .m_axis_tdata(mti_m_axis_TDATA),
        .m_axis_tkeep(mti_m_axis_TKEEP),
        .m_axis_tlast(mti_m_axis_TLAST),
        .m_axis_tready(mti_m_axis_TREADY),
        .m_axis_tvalid(mti_m_axis_TVALID),
        .mti_bypass(regs_mti_bypass),
        .mti_shift(regs_mti_shift),
        .pkt_syms(regs_pkt_syms),
        .r_keep(regs_r_keep),
        .s_axis_tdata(fft_range_M_AXIS_DATA_TDATA),
        .s_axis_tlast(fft_range_M_AXIS_DATA_TLAST),
        .s_axis_tready(fft_range_M_AXIS_DATA_TREADY),
        .s_axis_tvalid(fft_range_M_AXIS_DATA_TVALID),
        .sat(mti_sat),
        .sym_count(mti_sym_count));
  rx_bd_ps7_0 ps7
       (.DDR_Addr(DDR_addr),
        .DDR_BankAddr(DDR_ba),
        .DDR_CAS_n(DDR_cas_n),
        .DDR_CKE(DDR_cke),
        .DDR_CS_n(DDR_cs_n),
        .DDR_Clk(DDR_ck_p),
        .DDR_Clk_n(DDR_ck_n),
        .DDR_DM(DDR_dm),
        .DDR_DQ(DDR_dq),
        .DDR_DQS(DDR_dqs_p),
        .DDR_DQS_n(DDR_dqs_n),
        .DDR_DRSTB(DDR_reset_n),
        .DDR_ODT(DDR_odt),
        .DDR_RAS_n(DDR_ras_n),
        .DDR_VRN(FIXED_IO_ddr_vrn),
        .DDR_VRP(FIXED_IO_ddr_vrp),
        .DDR_WEB(DDR_we_n),
        .ENET0_MDIO_I(1'b0),
        .FCLK_CLK0(ps7_FCLK_CLK0),
        .FCLK_RESET0_N(ps7_FCLK_RESET0_N),
        .MIO(FIXED_IO_mio),
        .M_AXI_GP0_ACLK(ps7_FCLK_CLK0),
        .M_AXI_GP0_ARADDR(ps7_M_AXI_GP0_ARADDR),
        .M_AXI_GP0_ARBURST(ps7_M_AXI_GP0_ARBURST),
        .M_AXI_GP0_ARCACHE(ps7_M_AXI_GP0_ARCACHE),
        .M_AXI_GP0_ARID(ps7_M_AXI_GP0_ARID),
        .M_AXI_GP0_ARLEN(ps7_M_AXI_GP0_ARLEN),
        .M_AXI_GP0_ARLOCK(ps7_M_AXI_GP0_ARLOCK),
        .M_AXI_GP0_ARPROT(ps7_M_AXI_GP0_ARPROT),
        .M_AXI_GP0_ARQOS(ps7_M_AXI_GP0_ARQOS),
        .M_AXI_GP0_ARREADY(ps7_M_AXI_GP0_ARREADY),
        .M_AXI_GP0_ARSIZE(ps7_M_AXI_GP0_ARSIZE),
        .M_AXI_GP0_ARVALID(ps7_M_AXI_GP0_ARVALID),
        .M_AXI_GP0_AWADDR(ps7_M_AXI_GP0_AWADDR),
        .M_AXI_GP0_AWBURST(ps7_M_AXI_GP0_AWBURST),
        .M_AXI_GP0_AWCACHE(ps7_M_AXI_GP0_AWCACHE),
        .M_AXI_GP0_AWID(ps7_M_AXI_GP0_AWID),
        .M_AXI_GP0_AWLEN(ps7_M_AXI_GP0_AWLEN),
        .M_AXI_GP0_AWLOCK(ps7_M_AXI_GP0_AWLOCK),
        .M_AXI_GP0_AWPROT(ps7_M_AXI_GP0_AWPROT),
        .M_AXI_GP0_AWQOS(ps7_M_AXI_GP0_AWQOS),
        .M_AXI_GP0_AWREADY(ps7_M_AXI_GP0_AWREADY),
        .M_AXI_GP0_AWSIZE(ps7_M_AXI_GP0_AWSIZE),
        .M_AXI_GP0_AWVALID(ps7_M_AXI_GP0_AWVALID),
        .M_AXI_GP0_BID(ps7_M_AXI_GP0_BID),
        .M_AXI_GP0_BREADY(ps7_M_AXI_GP0_BREADY),
        .M_AXI_GP0_BRESP(ps7_M_AXI_GP0_BRESP),
        .M_AXI_GP0_BVALID(ps7_M_AXI_GP0_BVALID),
        .M_AXI_GP0_RDATA(ps7_M_AXI_GP0_RDATA),
        .M_AXI_GP0_RID(ps7_M_AXI_GP0_RID),
        .M_AXI_GP0_RLAST(ps7_M_AXI_GP0_RLAST),
        .M_AXI_GP0_RREADY(ps7_M_AXI_GP0_RREADY),
        .M_AXI_GP0_RRESP(ps7_M_AXI_GP0_RRESP),
        .M_AXI_GP0_RVALID(ps7_M_AXI_GP0_RVALID),
        .M_AXI_GP0_WDATA(ps7_M_AXI_GP0_WDATA),
        .M_AXI_GP0_WID(ps7_M_AXI_GP0_WID),
        .M_AXI_GP0_WLAST(ps7_M_AXI_GP0_WLAST),
        .M_AXI_GP0_WREADY(ps7_M_AXI_GP0_WREADY),
        .M_AXI_GP0_WSTRB(ps7_M_AXI_GP0_WSTRB),
        .M_AXI_GP0_WVALID(ps7_M_AXI_GP0_WVALID),
        .PS_CLK(FIXED_IO_ps_clk),
        .PS_PORB(FIXED_IO_ps_porb),
        .PS_SRSTB(FIXED_IO_ps_srstb),
        .SDIO0_WP(1'b0),
        .S_AXI_HP0_ACLK(ps7_FCLK_CLK0),
        .S_AXI_HP0_ARADDR(ic_hp_M00_AXI_ARADDR),
        .S_AXI_HP0_ARBURST(ic_hp_M00_AXI_ARBURST),
        .S_AXI_HP0_ARCACHE(ic_hp_M00_AXI_ARCACHE),
        .S_AXI_HP0_ARID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_ARLEN(ic_hp_M00_AXI_ARLEN),
        .S_AXI_HP0_ARLOCK(ic_hp_M00_AXI_ARLOCK),
        .S_AXI_HP0_ARPROT(ic_hp_M00_AXI_ARPROT),
        .S_AXI_HP0_ARQOS(ic_hp_M00_AXI_ARQOS),
        .S_AXI_HP0_ARREADY(ic_hp_M00_AXI_ARREADY),
        .S_AXI_HP0_ARSIZE(ic_hp_M00_AXI_ARSIZE),
        .S_AXI_HP0_ARVALID(ic_hp_M00_AXI_ARVALID),
        .S_AXI_HP0_AWADDR(ic_hp_M00_AXI_AWADDR),
        .S_AXI_HP0_AWBURST(ic_hp_M00_AXI_AWBURST),
        .S_AXI_HP0_AWCACHE(ic_hp_M00_AXI_AWCACHE),
        .S_AXI_HP0_AWID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_AWLEN(ic_hp_M00_AXI_AWLEN),
        .S_AXI_HP0_AWLOCK(ic_hp_M00_AXI_AWLOCK),
        .S_AXI_HP0_AWPROT(ic_hp_M00_AXI_AWPROT),
        .S_AXI_HP0_AWQOS(ic_hp_M00_AXI_AWQOS),
        .S_AXI_HP0_AWREADY(ic_hp_M00_AXI_AWREADY),
        .S_AXI_HP0_AWSIZE(ic_hp_M00_AXI_AWSIZE),
        .S_AXI_HP0_AWVALID(ic_hp_M00_AXI_AWVALID),
        .S_AXI_HP0_BREADY(ic_hp_M00_AXI_BREADY),
        .S_AXI_HP0_BRESP(ic_hp_M00_AXI_BRESP),
        .S_AXI_HP0_BVALID(ic_hp_M00_AXI_BVALID),
        .S_AXI_HP0_RDATA(ic_hp_M00_AXI_RDATA),
        .S_AXI_HP0_RDISSUECAP1_EN(1'b0),
        .S_AXI_HP0_RLAST(ic_hp_M00_AXI_RLAST),
        .S_AXI_HP0_RREADY(ic_hp_M00_AXI_RREADY),
        .S_AXI_HP0_RRESP(ic_hp_M00_AXI_RRESP),
        .S_AXI_HP0_RVALID(ic_hp_M00_AXI_RVALID),
        .S_AXI_HP0_WDATA(ic_hp_M00_AXI_WDATA),
        .S_AXI_HP0_WID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_WLAST(ic_hp_M00_AXI_WLAST),
        .S_AXI_HP0_WREADY(ic_hp_M00_AXI_WREADY),
        .S_AXI_HP0_WRISSUECAP1_EN(1'b0),
        .S_AXI_HP0_WSTRB(ic_hp_M00_AXI_WSTRB),
        .S_AXI_HP0_WVALID(ic_hp_M00_AXI_WVALID),
        .USB0_VBUS_PWRFAULT(1'b0));
  rx_bd_regs_0 regs
       (.chain_aresetn(regs_chain_aresetn),
        .cp_len(regs_cp_len),
        .csi_sat(csi_sat),
        .csi_shift(regs_csi_shift),
        .dc_bypass(regs_dc_bypass),
        .dc_shift(regs_dc_shift),
        .fe_sat(fe_sat),
        .fft1_tlast_missing(fft_ofdm_event_tlast_missing),
        .fft1_tlast_unexpected(fft_ofdm_event_tlast_unexpected),
        .fft2_tlast_missing(fft_range_event_tlast_missing),
        .fft2_tlast_unexpected(fft_range_event_tlast_unexpected),
        .leak_en(regs_leak_en),
        .leak_shift(regs_leak_shift),
        .m_axis_fft1cfg_tdata(regs_m_axis_fft1cfg_TDATA),
        .m_axis_fft1cfg_tready(regs_m_axis_fft1cfg_TREADY),
        .m_axis_fft1cfg_tvalid(regs_m_axis_fft1cfg_TVALID),
        .m_axis_fft2cfg_tdata(regs_m_axis_fft2cfg_TDATA),
        .m_axis_fft2cfg_tready(regs_m_axis_fft2cfg_TREADY),
        .m_axis_fft2cfg_tvalid(regs_m_axis_fft2cfg_TVALID),
        .mti_bypass(regs_mti_bypass),
        .mti_sat(mti_sat),
        .mti_shift(regs_mti_shift),
        .pkt_syms(regs_pkt_syms),
        .r_keep(regs_r_keep),
        .s_axi_aclk(ps7_FCLK_CLK0),
        .s_axi_araddr(ic_gp_M02_AXI_ARADDR),
        .s_axi_aresetn(rst_ps7_peripheral_aresetn),
        .s_axi_arprot(ic_gp_M02_AXI_ARPROT),
        .s_axi_arready(ic_gp_M02_AXI_ARREADY),
        .s_axi_arvalid(ic_gp_M02_AXI_ARVALID),
        .s_axi_awaddr(ic_gp_M02_AXI_AWADDR),
        .s_axi_awprot(ic_gp_M02_AXI_AWPROT),
        .s_axi_awready(ic_gp_M02_AXI_AWREADY),
        .s_axi_awvalid(ic_gp_M02_AXI_AWVALID),
        .s_axi_bready(ic_gp_M02_AXI_BREADY),
        .s_axi_bresp(ic_gp_M02_AXI_BRESP),
        .s_axi_bvalid(ic_gp_M02_AXI_BVALID),
        .s_axi_rdata(ic_gp_M02_AXI_RDATA),
        .s_axi_rready(ic_gp_M02_AXI_RREADY),
        .s_axi_rresp(ic_gp_M02_AXI_RRESP),
        .s_axi_rvalid(ic_gp_M02_AXI_RVALID),
        .s_axi_wdata(ic_gp_M02_AXI_WDATA),
        .s_axi_wready(ic_gp_M02_AXI_WREADY),
        .s_axi_wstrb(ic_gp_M02_AXI_WSTRB),
        .s_axi_wvalid(ic_gp_M02_AXI_WVALID),
        .start_skip(regs_start_skip),
        .sym_in(fe_sym_count),
        .sym_out(mti_sym_count));
  rx_bd_rst_ps7_0 rst_ps7
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(ps7_FCLK_RESET0_N),
        .interconnect_aresetn(rst_ps7_interconnect_aresetn),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(rst_ps7_peripheral_aresetn),
        .slowest_sync_clk(ps7_FCLK_CLK0));
endmodule
