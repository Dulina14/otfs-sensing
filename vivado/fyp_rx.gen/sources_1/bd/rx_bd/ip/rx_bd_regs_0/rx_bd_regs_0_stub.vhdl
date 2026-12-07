-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Sat Dec  5 15:55:57 2026
-- Host        : Manjula running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               d:/University/fyp2/fpga_rx/vivado/fyp_rx.gen/sources_1/bd/rx_bd/ip/rx_bd_regs_0/rx_bd_regs_0_stub.vhdl
-- Design      : rx_bd_regs_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rx_bd_regs_0 is
  Port ( 
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    chain_aresetn : out STD_LOGIC;
    dc_bypass : out STD_LOGIC;
    leak_en : out STD_LOGIC;
    mti_bypass : out STD_LOGIC;
    start_skip : out STD_LOGIC_VECTOR ( 15 downto 0 );
    cp_len : out STD_LOGIC_VECTOR ( 11 downto 0 );
    dc_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    leak_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    csi_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    r_keep : out STD_LOGIC_VECTOR ( 10 downto 0 );
    mti_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    pkt_syms : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_fft1cfg_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_fft1cfg_tvalid : out STD_LOGIC;
    m_axis_fft1cfg_tready : in STD_LOGIC;
    m_axis_fft2cfg_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_fft2cfg_tvalid : out STD_LOGIC;
    m_axis_fft2cfg_tready : in STD_LOGIC;
    fft1_tlast_unexpected : in STD_LOGIC;
    fft1_tlast_missing : in STD_LOGIC;
    fft2_tlast_unexpected : in STD_LOGIC;
    fft2_tlast_missing : in STD_LOGIC;
    fe_sat : in STD_LOGIC;
    csi_sat : in STD_LOGIC;
    mti_sat : in STD_LOGIC;
    sym_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sym_out : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of rx_bd_regs_0 : entity is "rx_bd_regs_0,rx_regs,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of rx_bd_regs_0 : entity is "rx_bd_regs_0,rx_regs,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=rx_regs,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of rx_bd_regs_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of rx_bd_regs_0 : entity is "module_ref";
end rx_bd_regs_0;

architecture stub of rx_bd_regs_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "s_axi_aclk,s_axi_aresetn,s_axi_awaddr[11:0],s_axi_awprot[2:0],s_axi_awvalid,s_axi_awready,s_axi_wdata[31:0],s_axi_wstrb[3:0],s_axi_wvalid,s_axi_wready,s_axi_bresp[1:0],s_axi_bvalid,s_axi_bready,s_axi_araddr[11:0],s_axi_arprot[2:0],s_axi_arvalid,s_axi_arready,s_axi_rdata[31:0],s_axi_rresp[1:0],s_axi_rvalid,s_axi_rready,chain_aresetn,dc_bypass,leak_en,mti_bypass,start_skip[15:0],cp_len[11:0],dc_shift[4:0],leak_shift[4:0],csi_shift[4:0],r_keep[10:0],mti_shift[4:0],pkt_syms[23:0],m_axis_fft1cfg_tdata[15:0],m_axis_fft1cfg_tvalid,m_axis_fft1cfg_tready,m_axis_fft2cfg_tdata[15:0],m_axis_fft2cfg_tvalid,m_axis_fft2cfg_tready,fft1_tlast_unexpected,fft1_tlast_missing,fft2_tlast_unexpected,fft2_tlast_missing,fe_sat,csi_sat,mti_sat,sym_in[31:0],sym_out[31:0]";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s_axi_aclk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of s_axi_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s_axi_aclk : signal is "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF s_axi:m_axis_fft1cfg:m_axis_fft2cfg, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s_axi_aresetn RST";
  attribute X_INTERFACE_MODE of s_axi_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi AWADDR";
  attribute X_INTERFACE_MODE of s_axi_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_awaddr : signal is "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 12, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 s_axi AWPROT";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi AWVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi AWREADY";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 s_axi WSTRB";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi WVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi WREADY";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi BRESP";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi BVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi BREADY";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi ARADDR";
  attribute X_INTERFACE_INFO of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 s_axi ARPROT";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi ARVALID";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi ARREADY";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi RRESP";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi RVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi RREADY";
  attribute X_INTERFACE_INFO of chain_aresetn : signal is "xilinx.com:signal:reset:1.0 chain_aresetn RST";
  attribute X_INTERFACE_MODE of chain_aresetn : signal is "master";
  attribute X_INTERFACE_PARAMETER of chain_aresetn : signal is "XIL_INTERFACENAME chain_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_fft1cfg_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_fft1cfg TDATA";
  attribute X_INTERFACE_MODE of m_axis_fft1cfg_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_fft1cfg_tdata : signal is "XIL_INTERFACENAME m_axis_fft1cfg, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_fft1cfg_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_fft1cfg TVALID";
  attribute X_INTERFACE_INFO of m_axis_fft1cfg_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_fft1cfg TREADY";
  attribute X_INTERFACE_INFO of m_axis_fft2cfg_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_fft2cfg TDATA";
  attribute X_INTERFACE_MODE of m_axis_fft2cfg_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_fft2cfg_tdata : signal is "XIL_INTERFACENAME m_axis_fft2cfg, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_fft2cfg_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_fft2cfg TVALID";
  attribute X_INTERFACE_INFO of m_axis_fft2cfg_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_fft2cfg TREADY";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "rx_regs,Vivado 2026.1";
begin
end;
