-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Sat Dec  5 15:55:57 2026
-- Host        : Manjula running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/University/fyp2/fpga_rx/vivado/fyp_rx.gen/sources_1/bd/rx_bd/ip/rx_bd_regs_0/rx_bd_regs_0_sim_netlist.vhdl
-- Design      : rx_bd_regs_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity rx_bd_regs_0_rx_regs is
  port (
    s_axi_wready : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 2 downto 0 );
    start_skip : out STD_LOGIC_VECTOR ( 15 downto 0 );
    cp_len : out STD_LOGIC_VECTOR ( 11 downto 0 );
    dc_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    leak_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    csi_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    r_keep : out STD_LOGIC_VECTOR ( 10 downto 0 );
    mti_shift : out STD_LOGIC_VECTOR ( 4 downto 0 );
    pkt_syms : out STD_LOGIC_VECTOR ( 23 downto 0 );
    m_axis_fft1cfg_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    m_axis_fft2cfg_tdata : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    chain_aresetn : out STD_LOGIC;
    s_axi_bvalid : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    sym_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    sym_out : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_aresetn : in STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    fft1_tlast_unexpected : in STD_LOGIC;
    fft1_tlast_missing : in STD_LOGIC;
    fft2_tlast_unexpected : in STD_LOGIC;
    fft2_tlast_missing : in STD_LOGIC;
    fe_sat : in STD_LOGIC;
    csi_sat : in STD_LOGIC;
    mti_sat : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of rx_bd_regs_0_rx_regs : entity is "rx_regs";
end rx_bd_regs_0_rx_regs;

architecture STRUCTURE of rx_bd_regs_0_rx_regs is
  signal \^q\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \^cp_len\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \^csi_shift\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^dc_shift\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^leak_shift\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^m_axis_fft1cfg_tdata\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^m_axis_fft2cfg_tdata\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^mti_shift\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal p_0_in : STD_LOGIC;
  signal p_0_in_0 : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  signal \^pkt_syms\ : STD_LOGIC_VECTOR ( 23 downto 0 );
  signal r_cp : STD_LOGIC_VECTOR ( 31 downto 12 );
  signal r_cp_2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_csis : STD_LOGIC_VECTOR ( 31 downto 5 );
  signal r_csis_5 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_ctrl : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \r_ctrl_reg_n_0_[10]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[11]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[12]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[13]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[14]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[15]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[16]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[17]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[18]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[19]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[20]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[21]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[22]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[23]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[24]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[25]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[26]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[27]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[28]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[29]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[30]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[31]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[4]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[5]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[6]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[7]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[8]\ : STD_LOGIC;
  signal \r_ctrl_reg_n_0_[9]\ : STD_LOGIC;
  signal r_dcs : STD_LOGIC_VECTOR ( 31 downto 5 );
  signal r_dcs_3 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_f1 : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal r_f1_9 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_f2 : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal r_f2_10 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^r_keep\ : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal r_lks : STD_LOGIC_VECTOR ( 31 downto 5 );
  signal r_lks_4 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_mtis : STD_LOGIC_VECTOR ( 31 downto 5 );
  signal r_mtis_7 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_pkt : STD_LOGIC_VECTOR ( 31 downto 24 );
  signal r_pkt_8 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_rkeep : STD_LOGIC_VECTOR ( 31 downto 11 );
  signal r_rkeep_6 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_skip : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal r_skip_1 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal r_status : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \r_status[0]_i_1_n_0\ : STD_LOGIC;
  signal \r_status[1]_i_1_n_0\ : STD_LOGIC;
  signal \r_status[2]_i_1_n_0\ : STD_LOGIC;
  signal \r_status[3]_i_1_n_0\ : STD_LOGIC;
  signal \r_status[4]_i_1_n_0\ : STD_LOGIC;
  signal \r_status[5]_i_1_n_0\ : STD_LOGIC;
  signal \r_status[6]_i_1_n_0\ : STD_LOGIC;
  signal \r_status[6]_i_2_n_0\ : STD_LOGIC;
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \s_axi_arready0__0\ : STD_LOGIC;
  signal s_axi_awready0 : STD_LOGIC;
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal s_axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \s_axi_rdata[0]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[0]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[0]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[0]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[10]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[10]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[10]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[10]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[11]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[11]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[11]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[11]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[12]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[12]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[12]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[12]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[13]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[13]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[13]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[13]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[14]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[14]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[14]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[14]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[15]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[15]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[15]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[15]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[16]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[16]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[16]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[16]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[17]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[17]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[17]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[17]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[18]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[18]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[18]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[18]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[19]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[19]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[19]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[19]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[20]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[20]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[20]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[20]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[21]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[21]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[21]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[21]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[22]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[22]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[22]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[22]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[23]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[23]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[23]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[23]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[24]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[24]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[24]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[24]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[25]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[25]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[25]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[25]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[26]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[26]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[26]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[26]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[27]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[27]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[27]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[27]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[28]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[28]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[28]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[28]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[29]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[29]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[29]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[29]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[30]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[30]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[30]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[30]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[8]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[8]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[8]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[8]_i_7_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[9]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[9]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[9]_i_6_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[9]_i_7_n_0\ : STD_LOGIC;
  signal s_axi_rdata_11 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \s_axi_rdata_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[10]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[10]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[11]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[11]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[12]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[13]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[13]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[14]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[14]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[15]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[16]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[16]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[17]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[17]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[18]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[18]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[19]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[19]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[1]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[1]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[20]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[20]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[21]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[21]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[22]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[22]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[23]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[23]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[24]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[24]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[25]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[25]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[26]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[26]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[27]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[27]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[28]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[28]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[29]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[29]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[2]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[2]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[30]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[30]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[31]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[31]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[3]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[4]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[5]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[5]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[6]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[6]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[8]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[9]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[9]_i_3_n_0\ : STD_LOGIC;
  signal \^s_axi_rvalid\ : STD_LOGIC;
  signal s_axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal \^start_skip\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of chain_aresetn_reg : label is "xilinx.com:signal:reset:1.0 chain_aresetn RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of chain_aresetn_reg : label is "POLARITY ACTIVE_LOW";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of s_axi_awready_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of s_axi_bvalid_i_1 : label is "soft_lutpair0";
begin
  Q(2 downto 0) <= \^q\(2 downto 0);
  cp_len(11 downto 0) <= \^cp_len\(11 downto 0);
  csi_shift(4 downto 0) <= \^csi_shift\(4 downto 0);
  dc_shift(4 downto 0) <= \^dc_shift\(4 downto 0);
  leak_shift(4 downto 0) <= \^leak_shift\(4 downto 0);
  m_axis_fft1cfg_tdata(15 downto 0) <= \^m_axis_fft1cfg_tdata\(15 downto 0);
  m_axis_fft2cfg_tdata(15 downto 0) <= \^m_axis_fft2cfg_tdata\(15 downto 0);
  mti_shift(4 downto 0) <= \^mti_shift\(4 downto 0);
  pkt_syms(23 downto 0) <= \^pkt_syms\(23 downto 0);
  r_keep(10 downto 0) <= \^r_keep\(10 downto 0);
  s_axi_arready <= \^s_axi_arready\;
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_rvalid <= \^s_axi_rvalid\;
  s_axi_wready <= \^s_axi_wready\;
  start_skip(15 downto 0) <= \^start_skip\(15 downto 0);
chain_aresetn_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in_0,
      O => p_1_in
    );
chain_aresetn_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => p_1_in,
      Q => chain_aresetn,
      R => p_0_in
    );
\r_cp[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(1),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(3),
      O => r_cp_2(0)
    );
\r_cp_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(0),
      Q => \^cp_len\(0),
      R => p_0_in
    );
\r_cp_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(10),
      Q => \^cp_len\(10),
      R => p_0_in
    );
\r_cp_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(11),
      Q => \^cp_len\(11),
      R => p_0_in
    );
\r_cp_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(12),
      Q => r_cp(12),
      R => p_0_in
    );
\r_cp_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(13),
      Q => r_cp(13),
      R => p_0_in
    );
\r_cp_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(14),
      Q => r_cp(14),
      R => p_0_in
    );
\r_cp_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(15),
      Q => r_cp(15),
      R => p_0_in
    );
\r_cp_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(16),
      Q => r_cp(16),
      R => p_0_in
    );
\r_cp_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(17),
      Q => r_cp(17),
      R => p_0_in
    );
\r_cp_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(18),
      Q => r_cp(18),
      R => p_0_in
    );
\r_cp_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(19),
      Q => r_cp(19),
      R => p_0_in
    );
\r_cp_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(1),
      Q => \^cp_len\(1),
      R => p_0_in
    );
\r_cp_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(20),
      Q => r_cp(20),
      R => p_0_in
    );
\r_cp_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(21),
      Q => r_cp(21),
      R => p_0_in
    );
\r_cp_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(22),
      Q => r_cp(22),
      R => p_0_in
    );
\r_cp_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(23),
      Q => r_cp(23),
      R => p_0_in
    );
\r_cp_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(24),
      Q => r_cp(24),
      R => p_0_in
    );
\r_cp_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(25),
      Q => r_cp(25),
      R => p_0_in
    );
\r_cp_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(26),
      Q => r_cp(26),
      R => p_0_in
    );
\r_cp_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(27),
      Q => r_cp(27),
      R => p_0_in
    );
\r_cp_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(28),
      Q => r_cp(28),
      R => p_0_in
    );
\r_cp_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(29),
      Q => r_cp(29),
      R => p_0_in
    );
\r_cp_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(2),
      Q => \^cp_len\(2),
      R => p_0_in
    );
\r_cp_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(30),
      Q => r_cp(30),
      R => p_0_in
    );
\r_cp_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(31),
      Q => r_cp(31),
      R => p_0_in
    );
\r_cp_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(3),
      Q => \^cp_len\(3),
      R => p_0_in
    );
\r_cp_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(4),
      Q => \^cp_len\(4),
      R => p_0_in
    );
\r_cp_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(5),
      Q => \^cp_len\(5),
      S => p_0_in
    );
\r_cp_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(6),
      Q => \^cp_len\(6),
      R => p_0_in
    );
\r_cp_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(7),
      Q => \^cp_len\(7),
      R => p_0_in
    );
\r_cp_reg[8]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(8),
      Q => \^cp_len\(8),
      S => p_0_in
    );
\r_cp_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_cp_2(0),
      D => s_axi_wdata(9),
      Q => \^cp_len\(9),
      R => p_0_in
    );
\r_csis[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_awaddr(3),
      O => r_csis_5(0)
    );
\r_csis_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(0),
      Q => \^csi_shift\(0),
      S => p_0_in
    );
\r_csis_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(10),
      Q => r_csis(10),
      R => p_0_in
    );
\r_csis_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(11),
      Q => r_csis(11),
      R => p_0_in
    );
\r_csis_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(12),
      Q => r_csis(12),
      R => p_0_in
    );
\r_csis_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(13),
      Q => r_csis(13),
      R => p_0_in
    );
\r_csis_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(14),
      Q => r_csis(14),
      R => p_0_in
    );
\r_csis_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(15),
      Q => r_csis(15),
      R => p_0_in
    );
\r_csis_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(16),
      Q => r_csis(16),
      R => p_0_in
    );
\r_csis_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(17),
      Q => r_csis(17),
      R => p_0_in
    );
\r_csis_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(18),
      Q => r_csis(18),
      R => p_0_in
    );
\r_csis_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(19),
      Q => r_csis(19),
      R => p_0_in
    );
\r_csis_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(1),
      Q => \^csi_shift\(1),
      S => p_0_in
    );
\r_csis_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(20),
      Q => r_csis(20),
      R => p_0_in
    );
\r_csis_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(21),
      Q => r_csis(21),
      R => p_0_in
    );
\r_csis_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(22),
      Q => r_csis(22),
      R => p_0_in
    );
\r_csis_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(23),
      Q => r_csis(23),
      R => p_0_in
    );
\r_csis_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(24),
      Q => r_csis(24),
      R => p_0_in
    );
\r_csis_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(25),
      Q => r_csis(25),
      R => p_0_in
    );
\r_csis_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(26),
      Q => r_csis(26),
      R => p_0_in
    );
\r_csis_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(27),
      Q => r_csis(27),
      R => p_0_in
    );
\r_csis_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(28),
      Q => r_csis(28),
      R => p_0_in
    );
\r_csis_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(29),
      Q => r_csis(29),
      R => p_0_in
    );
\r_csis_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(2),
      Q => \^csi_shift\(2),
      R => p_0_in
    );
\r_csis_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(30),
      Q => r_csis(30),
      R => p_0_in
    );
\r_csis_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(31),
      Q => r_csis(31),
      R => p_0_in
    );
\r_csis_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(3),
      Q => \^csi_shift\(3),
      R => p_0_in
    );
\r_csis_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(4),
      Q => \^csi_shift\(4),
      R => p_0_in
    );
\r_csis_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(5),
      Q => r_csis(5),
      R => p_0_in
    );
\r_csis_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(6),
      Q => r_csis(6),
      R => p_0_in
    );
\r_csis_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(7),
      Q => r_csis(7),
      R => p_0_in
    );
\r_csis_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(8),
      Q => r_csis(8),
      R => p_0_in
    );
\r_csis_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_csis_5(0),
      D => s_axi_wdata(9),
      Q => r_csis(9),
      R => p_0_in
    );
\r_ctrl[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000002"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(3),
      O => r_ctrl(0)
    );
\r_ctrl_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(0),
      Q => p_0_in_0,
      S => p_0_in
    );
\r_ctrl_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(10),
      Q => \r_ctrl_reg_n_0_[10]\,
      R => p_0_in
    );
\r_ctrl_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(11),
      Q => \r_ctrl_reg_n_0_[11]\,
      R => p_0_in
    );
\r_ctrl_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(12),
      Q => \r_ctrl_reg_n_0_[12]\,
      R => p_0_in
    );
\r_ctrl_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(13),
      Q => \r_ctrl_reg_n_0_[13]\,
      R => p_0_in
    );
\r_ctrl_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(14),
      Q => \r_ctrl_reg_n_0_[14]\,
      R => p_0_in
    );
\r_ctrl_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(15),
      Q => \r_ctrl_reg_n_0_[15]\,
      R => p_0_in
    );
\r_ctrl_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(16),
      Q => \r_ctrl_reg_n_0_[16]\,
      R => p_0_in
    );
\r_ctrl_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(17),
      Q => \r_ctrl_reg_n_0_[17]\,
      R => p_0_in
    );
\r_ctrl_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(18),
      Q => \r_ctrl_reg_n_0_[18]\,
      R => p_0_in
    );
\r_ctrl_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(19),
      Q => \r_ctrl_reg_n_0_[19]\,
      R => p_0_in
    );
\r_ctrl_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(1),
      Q => \^q\(0),
      R => p_0_in
    );
\r_ctrl_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(20),
      Q => \r_ctrl_reg_n_0_[20]\,
      R => p_0_in
    );
\r_ctrl_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(21),
      Q => \r_ctrl_reg_n_0_[21]\,
      R => p_0_in
    );
\r_ctrl_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(22),
      Q => \r_ctrl_reg_n_0_[22]\,
      R => p_0_in
    );
\r_ctrl_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(23),
      Q => \r_ctrl_reg_n_0_[23]\,
      R => p_0_in
    );
\r_ctrl_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(24),
      Q => \r_ctrl_reg_n_0_[24]\,
      R => p_0_in
    );
\r_ctrl_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(25),
      Q => \r_ctrl_reg_n_0_[25]\,
      R => p_0_in
    );
\r_ctrl_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(26),
      Q => \r_ctrl_reg_n_0_[26]\,
      R => p_0_in
    );
\r_ctrl_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(27),
      Q => \r_ctrl_reg_n_0_[27]\,
      R => p_0_in
    );
\r_ctrl_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(28),
      Q => \r_ctrl_reg_n_0_[28]\,
      R => p_0_in
    );
\r_ctrl_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(29),
      Q => \r_ctrl_reg_n_0_[29]\,
      R => p_0_in
    );
\r_ctrl_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(2),
      Q => \^q\(1),
      S => p_0_in
    );
\r_ctrl_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(30),
      Q => \r_ctrl_reg_n_0_[30]\,
      R => p_0_in
    );
\r_ctrl_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(31),
      Q => \r_ctrl_reg_n_0_[31]\,
      R => p_0_in
    );
\r_ctrl_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(3),
      Q => \^q\(2),
      R => p_0_in
    );
\r_ctrl_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(4),
      Q => \r_ctrl_reg_n_0_[4]\,
      R => p_0_in
    );
\r_ctrl_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(5),
      Q => \r_ctrl_reg_n_0_[5]\,
      R => p_0_in
    );
\r_ctrl_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(6),
      Q => \r_ctrl_reg_n_0_[6]\,
      R => p_0_in
    );
\r_ctrl_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(7),
      Q => \r_ctrl_reg_n_0_[7]\,
      R => p_0_in
    );
\r_ctrl_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(8),
      Q => \r_ctrl_reg_n_0_[8]\,
      R => p_0_in
    );
\r_ctrl_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_ctrl(0),
      D => s_axi_wdata(9),
      Q => \r_ctrl_reg_n_0_[9]\,
      R => p_0_in
    );
\r_dcs[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(3),
      O => r_dcs_3(0)
    );
\r_dcs_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(0),
      Q => \^dc_shift\(0),
      R => p_0_in
    );
\r_dcs_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(10),
      Q => r_dcs(10),
      R => p_0_in
    );
\r_dcs_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(11),
      Q => r_dcs(11),
      R => p_0_in
    );
\r_dcs_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(12),
      Q => r_dcs(12),
      R => p_0_in
    );
\r_dcs_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(13),
      Q => r_dcs(13),
      R => p_0_in
    );
\r_dcs_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(14),
      Q => r_dcs(14),
      R => p_0_in
    );
\r_dcs_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(15),
      Q => r_dcs(15),
      R => p_0_in
    );
\r_dcs_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(16),
      Q => r_dcs(16),
      R => p_0_in
    );
\r_dcs_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(17),
      Q => r_dcs(17),
      R => p_0_in
    );
\r_dcs_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(18),
      Q => r_dcs(18),
      R => p_0_in
    );
\r_dcs_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(19),
      Q => r_dcs(19),
      R => p_0_in
    );
\r_dcs_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(1),
      Q => \^dc_shift\(1),
      S => p_0_in
    );
\r_dcs_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(20),
      Q => r_dcs(20),
      R => p_0_in
    );
\r_dcs_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(21),
      Q => r_dcs(21),
      R => p_0_in
    );
\r_dcs_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(22),
      Q => r_dcs(22),
      R => p_0_in
    );
\r_dcs_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(23),
      Q => r_dcs(23),
      R => p_0_in
    );
\r_dcs_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(24),
      Q => r_dcs(24),
      R => p_0_in
    );
\r_dcs_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(25),
      Q => r_dcs(25),
      R => p_0_in
    );
\r_dcs_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(26),
      Q => r_dcs(26),
      R => p_0_in
    );
\r_dcs_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(27),
      Q => r_dcs(27),
      R => p_0_in
    );
\r_dcs_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(28),
      Q => r_dcs(28),
      R => p_0_in
    );
\r_dcs_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(29),
      Q => r_dcs(29),
      R => p_0_in
    );
\r_dcs_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(2),
      Q => \^dc_shift\(2),
      S => p_0_in
    );
\r_dcs_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(30),
      Q => r_dcs(30),
      R => p_0_in
    );
\r_dcs_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(31),
      Q => r_dcs(31),
      R => p_0_in
    );
\r_dcs_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(3),
      Q => \^dc_shift\(3),
      S => p_0_in
    );
\r_dcs_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(4),
      Q => \^dc_shift\(4),
      R => p_0_in
    );
\r_dcs_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(5),
      Q => r_dcs(5),
      R => p_0_in
    );
\r_dcs_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(6),
      Q => r_dcs(6),
      R => p_0_in
    );
\r_dcs_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(7),
      Q => r_dcs(7),
      R => p_0_in
    );
\r_dcs_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(8),
      Q => r_dcs(8),
      R => p_0_in
    );
\r_dcs_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_dcs_3(0),
      D => s_axi_wdata(9),
      Q => r_dcs(9),
      R => p_0_in
    );
\r_f1[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(3),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(1),
      O => r_f1_9(0)
    );
\r_f1_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(0),
      Q => \^m_axis_fft1cfg_tdata\(0),
      S => p_0_in
    );
\r_f1_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(10),
      Q => \^m_axis_fft1cfg_tdata\(10),
      R => p_0_in
    );
\r_f1_reg[11]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(11),
      Q => \^m_axis_fft1cfg_tdata\(11),
      S => p_0_in
    );
\r_f1_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(12),
      Q => \^m_axis_fft1cfg_tdata\(12),
      R => p_0_in
    );
\r_f1_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(13),
      Q => \^m_axis_fft1cfg_tdata\(13),
      R => p_0_in
    );
\r_f1_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(14),
      Q => \^m_axis_fft1cfg_tdata\(14),
      R => p_0_in
    );
\r_f1_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(15),
      Q => \^m_axis_fft1cfg_tdata\(15),
      R => p_0_in
    );
\r_f1_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(16),
      Q => r_f1(16),
      R => p_0_in
    );
\r_f1_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(17),
      Q => r_f1(17),
      R => p_0_in
    );
\r_f1_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(18),
      Q => r_f1(18),
      R => p_0_in
    );
\r_f1_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(19),
      Q => r_f1(19),
      R => p_0_in
    );
\r_f1_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(1),
      Q => \^m_axis_fft1cfg_tdata\(1),
      R => p_0_in
    );
\r_f1_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(20),
      Q => r_f1(20),
      R => p_0_in
    );
\r_f1_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(21),
      Q => r_f1(21),
      R => p_0_in
    );
\r_f1_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(22),
      Q => r_f1(22),
      R => p_0_in
    );
\r_f1_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(23),
      Q => r_f1(23),
      R => p_0_in
    );
\r_f1_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(24),
      Q => r_f1(24),
      R => p_0_in
    );
\r_f1_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(25),
      Q => r_f1(25),
      R => p_0_in
    );
\r_f1_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(26),
      Q => r_f1(26),
      R => p_0_in
    );
\r_f1_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(27),
      Q => r_f1(27),
      R => p_0_in
    );
\r_f1_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(28),
      Q => r_f1(28),
      R => p_0_in
    );
\r_f1_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(29),
      Q => r_f1(29),
      R => p_0_in
    );
\r_f1_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(2),
      Q => \^m_axis_fft1cfg_tdata\(2),
      S => p_0_in
    );
\r_f1_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(30),
      Q => r_f1(30),
      R => p_0_in
    );
\r_f1_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(31),
      Q => r_f1(31),
      R => p_0_in
    );
\r_f1_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(3),
      Q => \^m_axis_fft1cfg_tdata\(3),
      R => p_0_in
    );
\r_f1_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(4),
      Q => \^m_axis_fft1cfg_tdata\(4),
      S => p_0_in
    );
\r_f1_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(5),
      Q => \^m_axis_fft1cfg_tdata\(5),
      R => p_0_in
    );
\r_f1_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(6),
      Q => \^m_axis_fft1cfg_tdata\(6),
      S => p_0_in
    );
\r_f1_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(7),
      Q => \^m_axis_fft1cfg_tdata\(7),
      R => p_0_in
    );
\r_f1_reg[8]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(8),
      Q => \^m_axis_fft1cfg_tdata\(8),
      S => p_0_in
    );
\r_f1_reg[9]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f1_9(0),
      D => s_axi_wdata(9),
      Q => \^m_axis_fft1cfg_tdata\(9),
      S => p_0_in
    );
\r_f2[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(3),
      I2 => s_axi_awaddr(1),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(0),
      O => r_f2_10(0)
    );
\r_f2_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(0),
      Q => \^m_axis_fft2cfg_tdata\(0),
      R => p_0_in
    );
\r_f2_reg[10]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(10),
      Q => \^m_axis_fft2cfg_tdata\(10),
      S => p_0_in
    );
\r_f2_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(11),
      Q => \^m_axis_fft2cfg_tdata\(11),
      R => p_0_in
    );
\r_f2_reg[12]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(12),
      Q => \^m_axis_fft2cfg_tdata\(12),
      S => p_0_in
    );
\r_f2_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(13),
      Q => \^m_axis_fft2cfg_tdata\(13),
      R => p_0_in
    );
\r_f2_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(14),
      Q => \^m_axis_fft2cfg_tdata\(14),
      R => p_0_in
    );
\r_f2_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(15),
      Q => \^m_axis_fft2cfg_tdata\(15),
      R => p_0_in
    );
\r_f2_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(16),
      Q => r_f2(16),
      R => p_0_in
    );
\r_f2_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(17),
      Q => r_f2(17),
      R => p_0_in
    );
\r_f2_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(18),
      Q => r_f2(18),
      R => p_0_in
    );
\r_f2_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(19),
      Q => r_f2(19),
      R => p_0_in
    );
\r_f2_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(1),
      Q => \^m_axis_fft2cfg_tdata\(1),
      R => p_0_in
    );
\r_f2_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(20),
      Q => r_f2(20),
      R => p_0_in
    );
\r_f2_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(21),
      Q => r_f2(21),
      R => p_0_in
    );
\r_f2_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(22),
      Q => r_f2(22),
      R => p_0_in
    );
\r_f2_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(23),
      Q => r_f2(23),
      R => p_0_in
    );
\r_f2_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(24),
      Q => r_f2(24),
      R => p_0_in
    );
\r_f2_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(25),
      Q => r_f2(25),
      R => p_0_in
    );
\r_f2_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(26),
      Q => r_f2(26),
      R => p_0_in
    );
\r_f2_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(27),
      Q => r_f2(27),
      R => p_0_in
    );
\r_f2_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(28),
      Q => r_f2(28),
      R => p_0_in
    );
\r_f2_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(29),
      Q => r_f2(29),
      R => p_0_in
    );
\r_f2_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(2),
      Q => \^m_axis_fft2cfg_tdata\(2),
      S => p_0_in
    );
\r_f2_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(30),
      Q => r_f2(30),
      R => p_0_in
    );
\r_f2_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(31),
      Q => r_f2(31),
      R => p_0_in
    );
\r_f2_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(3),
      Q => \^m_axis_fft2cfg_tdata\(3),
      R => p_0_in
    );
\r_f2_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(4),
      Q => \^m_axis_fft2cfg_tdata\(4),
      S => p_0_in
    );
\r_f2_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(5),
      Q => \^m_axis_fft2cfg_tdata\(5),
      R => p_0_in
    );
\r_f2_reg[6]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(6),
      Q => \^m_axis_fft2cfg_tdata\(6),
      S => p_0_in
    );
\r_f2_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(7),
      Q => \^m_axis_fft2cfg_tdata\(7),
      R => p_0_in
    );
\r_f2_reg[8]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(8),
      Q => \^m_axis_fft2cfg_tdata\(8),
      S => p_0_in
    );
\r_f2_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_f2_10(0),
      D => s_axi_wdata(9),
      Q => \^m_axis_fft2cfg_tdata\(9),
      R => p_0_in
    );
\r_lks[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(0),
      I4 => s_axi_awaddr(3),
      O => r_lks_4(0)
    );
\r_lks_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(0),
      Q => \^leak_shift\(0),
      R => p_0_in
    );
\r_lks_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(10),
      Q => r_lks(10),
      R => p_0_in
    );
\r_lks_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(11),
      Q => r_lks(11),
      R => p_0_in
    );
\r_lks_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(12),
      Q => r_lks(12),
      R => p_0_in
    );
\r_lks_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(13),
      Q => r_lks(13),
      R => p_0_in
    );
\r_lks_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(14),
      Q => r_lks(14),
      R => p_0_in
    );
\r_lks_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(15),
      Q => r_lks(15),
      R => p_0_in
    );
\r_lks_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(16),
      Q => r_lks(16),
      R => p_0_in
    );
\r_lks_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(17),
      Q => r_lks(17),
      R => p_0_in
    );
\r_lks_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(18),
      Q => r_lks(18),
      R => p_0_in
    );
\r_lks_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(19),
      Q => r_lks(19),
      R => p_0_in
    );
\r_lks_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(1),
      Q => \^leak_shift\(1),
      S => p_0_in
    );
\r_lks_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(20),
      Q => r_lks(20),
      R => p_0_in
    );
\r_lks_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(21),
      Q => r_lks(21),
      R => p_0_in
    );
\r_lks_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(22),
      Q => r_lks(22),
      R => p_0_in
    );
\r_lks_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(23),
      Q => r_lks(23),
      R => p_0_in
    );
\r_lks_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(24),
      Q => r_lks(24),
      R => p_0_in
    );
\r_lks_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(25),
      Q => r_lks(25),
      R => p_0_in
    );
\r_lks_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(26),
      Q => r_lks(26),
      R => p_0_in
    );
\r_lks_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(27),
      Q => r_lks(27),
      R => p_0_in
    );
\r_lks_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(28),
      Q => r_lks(28),
      R => p_0_in
    );
\r_lks_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(29),
      Q => r_lks(29),
      R => p_0_in
    );
\r_lks_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(2),
      Q => \^leak_shift\(2),
      S => p_0_in
    );
\r_lks_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(30),
      Q => r_lks(30),
      R => p_0_in
    );
\r_lks_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(31),
      Q => r_lks(31),
      R => p_0_in
    );
\r_lks_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(3),
      Q => \^leak_shift\(3),
      R => p_0_in
    );
\r_lks_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(4),
      Q => \^leak_shift\(4),
      R => p_0_in
    );
\r_lks_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(5),
      Q => r_lks(5),
      R => p_0_in
    );
\r_lks_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(6),
      Q => r_lks(6),
      R => p_0_in
    );
\r_lks_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(7),
      Q => r_lks(7),
      R => p_0_in
    );
\r_lks_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(8),
      Q => r_lks(8),
      R => p_0_in
    );
\r_lks_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_lks_4(0),
      D => s_axi_wdata(9),
      Q => r_lks(9),
      R => p_0_in
    );
\r_mtis[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(3),
      I4 => s_axi_awaddr(2),
      O => r_mtis_7(0)
    );
\r_mtis_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(0),
      Q => \^mti_shift\(0),
      S => p_0_in
    );
\r_mtis_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(10),
      Q => r_mtis(10),
      R => p_0_in
    );
\r_mtis_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(11),
      Q => r_mtis(11),
      R => p_0_in
    );
\r_mtis_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(12),
      Q => r_mtis(12),
      R => p_0_in
    );
\r_mtis_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(13),
      Q => r_mtis(13),
      R => p_0_in
    );
\r_mtis_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(14),
      Q => r_mtis(14),
      R => p_0_in
    );
\r_mtis_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(15),
      Q => r_mtis(15),
      R => p_0_in
    );
\r_mtis_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(16),
      Q => r_mtis(16),
      R => p_0_in
    );
\r_mtis_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(17),
      Q => r_mtis(17),
      R => p_0_in
    );
\r_mtis_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(18),
      Q => r_mtis(18),
      R => p_0_in
    );
\r_mtis_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(19),
      Q => r_mtis(19),
      R => p_0_in
    );
\r_mtis_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(1),
      Q => \^mti_shift\(1),
      S => p_0_in
    );
\r_mtis_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(20),
      Q => r_mtis(20),
      R => p_0_in
    );
\r_mtis_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(21),
      Q => r_mtis(21),
      R => p_0_in
    );
\r_mtis_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(22),
      Q => r_mtis(22),
      R => p_0_in
    );
\r_mtis_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(23),
      Q => r_mtis(23),
      R => p_0_in
    );
\r_mtis_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(24),
      Q => r_mtis(24),
      R => p_0_in
    );
\r_mtis_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(25),
      Q => r_mtis(25),
      R => p_0_in
    );
\r_mtis_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(26),
      Q => r_mtis(26),
      R => p_0_in
    );
\r_mtis_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(27),
      Q => r_mtis(27),
      R => p_0_in
    );
\r_mtis_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(28),
      Q => r_mtis(28),
      R => p_0_in
    );
\r_mtis_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(29),
      Q => r_mtis(29),
      R => p_0_in
    );
\r_mtis_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(2),
      Q => \^mti_shift\(2),
      S => p_0_in
    );
\r_mtis_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(30),
      Q => r_mtis(30),
      R => p_0_in
    );
\r_mtis_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(31),
      Q => r_mtis(31),
      R => p_0_in
    );
\r_mtis_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(3),
      Q => \^mti_shift\(3),
      R => p_0_in
    );
\r_mtis_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(4),
      Q => \^mti_shift\(4),
      R => p_0_in
    );
\r_mtis_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(5),
      Q => r_mtis(5),
      R => p_0_in
    );
\r_mtis_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(6),
      Q => r_mtis(6),
      R => p_0_in
    );
\r_mtis_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(7),
      Q => r_mtis(7),
      R => p_0_in
    );
\r_mtis_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(8),
      Q => r_mtis(8),
      R => p_0_in
    );
\r_mtis_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_mtis_7(0),
      D => s_axi_wdata(9),
      Q => r_mtis(9),
      R => p_0_in
    );
\r_pkt[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(3),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(0),
      O => r_pkt_8(0)
    );
\r_pkt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(0),
      Q => \^pkt_syms\(0),
      R => p_0_in
    );
\r_pkt_reg[10]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(10),
      Q => \^pkt_syms\(10),
      S => p_0_in
    );
\r_pkt_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(11),
      Q => \^pkt_syms\(11),
      R => p_0_in
    );
\r_pkt_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(12),
      Q => \^pkt_syms\(12),
      R => p_0_in
    );
\r_pkt_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(13),
      Q => \^pkt_syms\(13),
      R => p_0_in
    );
\r_pkt_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(14),
      Q => \^pkt_syms\(14),
      R => p_0_in
    );
\r_pkt_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(15),
      Q => \^pkt_syms\(15),
      R => p_0_in
    );
\r_pkt_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(16),
      Q => \^pkt_syms\(16),
      R => p_0_in
    );
\r_pkt_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(17),
      Q => \^pkt_syms\(17),
      R => p_0_in
    );
\r_pkt_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(18),
      Q => \^pkt_syms\(18),
      R => p_0_in
    );
\r_pkt_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(19),
      Q => \^pkt_syms\(19),
      R => p_0_in
    );
\r_pkt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(1),
      Q => \^pkt_syms\(1),
      R => p_0_in
    );
\r_pkt_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(20),
      Q => \^pkt_syms\(20),
      R => p_0_in
    );
\r_pkt_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(21),
      Q => \^pkt_syms\(21),
      R => p_0_in
    );
\r_pkt_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(22),
      Q => \^pkt_syms\(22),
      R => p_0_in
    );
\r_pkt_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(23),
      Q => \^pkt_syms\(23),
      R => p_0_in
    );
\r_pkt_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(24),
      Q => r_pkt(24),
      R => p_0_in
    );
\r_pkt_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(25),
      Q => r_pkt(25),
      R => p_0_in
    );
\r_pkt_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(26),
      Q => r_pkt(26),
      R => p_0_in
    );
\r_pkt_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(27),
      Q => r_pkt(27),
      R => p_0_in
    );
\r_pkt_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(28),
      Q => r_pkt(28),
      R => p_0_in
    );
\r_pkt_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(29),
      Q => r_pkt(29),
      R => p_0_in
    );
\r_pkt_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(2),
      Q => \^pkt_syms\(2),
      R => p_0_in
    );
\r_pkt_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(30),
      Q => r_pkt(30),
      R => p_0_in
    );
\r_pkt_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(31),
      Q => r_pkt(31),
      R => p_0_in
    );
\r_pkt_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(3),
      Q => \^pkt_syms\(3),
      R => p_0_in
    );
\r_pkt_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(4),
      Q => \^pkt_syms\(4),
      R => p_0_in
    );
\r_pkt_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(5),
      Q => \^pkt_syms\(5),
      R => p_0_in
    );
\r_pkt_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(6),
      Q => \^pkt_syms\(6),
      R => p_0_in
    );
\r_pkt_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(7),
      Q => \^pkt_syms\(7),
      R => p_0_in
    );
\r_pkt_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(8),
      Q => \^pkt_syms\(8),
      R => p_0_in
    );
\r_pkt_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_pkt_8(0),
      D => s_axi_wdata(9),
      Q => \^pkt_syms\(9),
      R => p_0_in
    );
\r_rkeep[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(1),
      I3 => s_axi_awaddr(0),
      I4 => s_axi_awaddr(3),
      O => r_rkeep_6(0)
    );
\r_rkeep_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(0),
      Q => \^r_keep\(0),
      R => p_0_in
    );
\r_rkeep_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(10),
      Q => \^r_keep\(10),
      R => p_0_in
    );
\r_rkeep_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(11),
      Q => r_rkeep(11),
      R => p_0_in
    );
\r_rkeep_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(12),
      Q => r_rkeep(12),
      R => p_0_in
    );
\r_rkeep_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(13),
      Q => r_rkeep(13),
      R => p_0_in
    );
\r_rkeep_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(14),
      Q => r_rkeep(14),
      R => p_0_in
    );
\r_rkeep_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(15),
      Q => r_rkeep(15),
      R => p_0_in
    );
\r_rkeep_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(16),
      Q => r_rkeep(16),
      R => p_0_in
    );
\r_rkeep_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(17),
      Q => r_rkeep(17),
      R => p_0_in
    );
\r_rkeep_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(18),
      Q => r_rkeep(18),
      R => p_0_in
    );
\r_rkeep_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(19),
      Q => r_rkeep(19),
      R => p_0_in
    );
\r_rkeep_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(1),
      Q => \^r_keep\(1),
      R => p_0_in
    );
\r_rkeep_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(20),
      Q => r_rkeep(20),
      R => p_0_in
    );
\r_rkeep_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(21),
      Q => r_rkeep(21),
      R => p_0_in
    );
\r_rkeep_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(22),
      Q => r_rkeep(22),
      R => p_0_in
    );
\r_rkeep_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(23),
      Q => r_rkeep(23),
      R => p_0_in
    );
\r_rkeep_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(24),
      Q => r_rkeep(24),
      R => p_0_in
    );
\r_rkeep_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(25),
      Q => r_rkeep(25),
      R => p_0_in
    );
\r_rkeep_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(26),
      Q => r_rkeep(26),
      R => p_0_in
    );
\r_rkeep_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(27),
      Q => r_rkeep(27),
      R => p_0_in
    );
\r_rkeep_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(28),
      Q => r_rkeep(28),
      R => p_0_in
    );
\r_rkeep_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(29),
      Q => r_rkeep(29),
      R => p_0_in
    );
\r_rkeep_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(2),
      Q => \^r_keep\(2),
      R => p_0_in
    );
\r_rkeep_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(30),
      Q => r_rkeep(30),
      R => p_0_in
    );
\r_rkeep_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(31),
      Q => r_rkeep(31),
      R => p_0_in
    );
\r_rkeep_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(3),
      Q => \^r_keep\(3),
      R => p_0_in
    );
\r_rkeep_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(4),
      Q => \^r_keep\(4),
      R => p_0_in
    );
\r_rkeep_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(5),
      Q => \^r_keep\(5),
      R => p_0_in
    );
\r_rkeep_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(6),
      Q => \^r_keep\(6),
      R => p_0_in
    );
\r_rkeep_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(7),
      Q => \^r_keep\(7),
      R => p_0_in
    );
\r_rkeep_reg[8]\: unisim.vcomponents.FDSE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(8),
      Q => \^r_keep\(8),
      S => p_0_in
    );
\r_rkeep_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_rkeep_6(0),
      D => s_axi_wdata(9),
      Q => \^r_keep\(9),
      R => p_0_in
    );
\r_skip[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => s_axi_awready0,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_awaddr(3),
      O => r_skip_1(0)
    );
\r_skip_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(0),
      Q => \^start_skip\(0),
      R => p_0_in
    );
\r_skip_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(10),
      Q => \^start_skip\(10),
      R => p_0_in
    );
\r_skip_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(11),
      Q => \^start_skip\(11),
      R => p_0_in
    );
\r_skip_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(12),
      Q => \^start_skip\(12),
      R => p_0_in
    );
\r_skip_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(13),
      Q => \^start_skip\(13),
      R => p_0_in
    );
\r_skip_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(14),
      Q => \^start_skip\(14),
      R => p_0_in
    );
\r_skip_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(15),
      Q => \^start_skip\(15),
      R => p_0_in
    );
\r_skip_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(16),
      Q => r_skip(16),
      R => p_0_in
    );
\r_skip_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(17),
      Q => r_skip(17),
      R => p_0_in
    );
\r_skip_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(18),
      Q => r_skip(18),
      R => p_0_in
    );
\r_skip_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(19),
      Q => r_skip(19),
      R => p_0_in
    );
\r_skip_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(1),
      Q => \^start_skip\(1),
      R => p_0_in
    );
\r_skip_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(20),
      Q => r_skip(20),
      R => p_0_in
    );
\r_skip_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(21),
      Q => r_skip(21),
      R => p_0_in
    );
\r_skip_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(22),
      Q => r_skip(22),
      R => p_0_in
    );
\r_skip_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(23),
      Q => r_skip(23),
      R => p_0_in
    );
\r_skip_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(24),
      Q => r_skip(24),
      R => p_0_in
    );
\r_skip_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(25),
      Q => r_skip(25),
      R => p_0_in
    );
\r_skip_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(26),
      Q => r_skip(26),
      R => p_0_in
    );
\r_skip_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(27),
      Q => r_skip(27),
      R => p_0_in
    );
\r_skip_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(28),
      Q => r_skip(28),
      R => p_0_in
    );
\r_skip_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(29),
      Q => r_skip(29),
      R => p_0_in
    );
\r_skip_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(2),
      Q => \^start_skip\(2),
      R => p_0_in
    );
\r_skip_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(30),
      Q => r_skip(30),
      R => p_0_in
    );
\r_skip_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(31),
      Q => r_skip(31),
      R => p_0_in
    );
\r_skip_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(3),
      Q => \^start_skip\(3),
      R => p_0_in
    );
\r_skip_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(4),
      Q => \^start_skip\(4),
      R => p_0_in
    );
\r_skip_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(5),
      Q => \^start_skip\(5),
      R => p_0_in
    );
\r_skip_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(6),
      Q => \^start_skip\(6),
      R => p_0_in
    );
\r_skip_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(7),
      Q => \^start_skip\(7),
      R => p_0_in
    );
\r_skip_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(8),
      Q => \^start_skip\(8),
      R => p_0_in
    );
\r_skip_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => r_skip_1(0),
      D => s_axi_wdata(9),
      Q => \^start_skip\(9),
      R => p_0_in
    );
\r_status[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => r_status(0),
      I1 => fft1_tlast_unexpected,
      O => \r_status[0]_i_1_n_0\
    );
\r_status[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => r_status(1),
      I1 => fft1_tlast_missing,
      O => \r_status[1]_i_1_n_0\
    );
\r_status[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => r_status(2),
      I1 => fft2_tlast_unexpected,
      O => \r_status[2]_i_1_n_0\
    );
\r_status[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => r_status(3),
      I1 => fft2_tlast_missing,
      O => \r_status[3]_i_1_n_0\
    );
\r_status[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => r_status(4),
      I1 => fe_sat,
      O => \r_status[4]_i_1_n_0\
    );
\r_status[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => r_status(5),
      I1 => csi_sat,
      O => \r_status[5]_i_1_n_0\
    );
\r_status[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_0_in_0,
      I1 => s_axi_aresetn,
      O => \r_status[6]_i_1_n_0\
    );
\r_status[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => r_status(6),
      I1 => mti_sat,
      O => \r_status[6]_i_2_n_0\
    );
\r_status_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \r_status[0]_i_1_n_0\,
      Q => r_status(0),
      R => \r_status[6]_i_1_n_0\
    );
\r_status_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \r_status[1]_i_1_n_0\,
      Q => r_status(1),
      R => \r_status[6]_i_1_n_0\
    );
\r_status_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \r_status[2]_i_1_n_0\,
      Q => r_status(2),
      R => \r_status[6]_i_1_n_0\
    );
\r_status_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \r_status[3]_i_1_n_0\,
      Q => r_status(3),
      R => \r_status[6]_i_1_n_0\
    );
\r_status_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \r_status[4]_i_1_n_0\,
      Q => r_status(4),
      R => \r_status[6]_i_1_n_0\
    );
\r_status_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \r_status[5]_i_1_n_0\,
      Q => r_status(5),
      R => \r_status[6]_i_1_n_0\
    );
\r_status_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \r_status[6]_i_2_n_0\,
      Q => r_status(6),
      R => \r_status[6]_i_1_n_0\
    );
s_axi_arready0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^s_axi_rvalid\,
      I2 => \^s_axi_arready\,
      O => \s_axi_arready0__0\
    );
s_axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \s_axi_arready0__0\,
      Q => \^s_axi_arready\,
      R => p_0_in
    );
s_axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_aresetn,
      O => p_0_in
    );
s_axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0020"
    )
        port map (
      I0 => s_axi_awvalid,
      I1 => \^s_axi_wready\,
      I2 => s_axi_wvalid,
      I3 => \^s_axi_bvalid\,
      O => s_axi_awready0
    );
s_axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => s_axi_awready0,
      Q => \^s_axi_wready\,
      R => p_0_in
    );
s_axi_bvalid_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \^s_axi_wready\,
      I1 => s_axi_bready,
      I2 => \^s_axi_bvalid\,
      O => s_axi_bvalid_i_1_n_0
    );
s_axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => s_axi_bvalid_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => p_0_in
    );
\s_axi_rdata[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^dc_shift\(0),
      I1 => \^cp_len\(0),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(0),
      I4 => s_axi_araddr(0),
      I5 => p_0_in_0,
      O => \s_axi_rdata[0]_i_4_n_0\
    );
\s_axi_rdata[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^mti_shift\(0),
      I1 => \^r_keep\(0),
      I2 => s_axi_araddr(1),
      I3 => \^csi_shift\(0),
      I4 => s_axi_araddr(0),
      I5 => \^leak_shift\(0),
      O => \s_axi_rdata[0]_i_5_n_0\
    );
\s_axi_rdata[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_status(0),
      I1 => \^m_axis_fft2cfg_tdata\(0),
      I2 => s_axi_araddr(1),
      I3 => \^m_axis_fft1cfg_tdata\(0),
      I4 => s_axi_araddr(0),
      I5 => \^pkt_syms\(0),
      O => \s_axi_rdata[0]_i_6_n_0\
    );
\s_axi_rdata[0]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAE"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_in(0),
      I2 => s_axi_araddr(0),
      I3 => sym_out(0),
      O => \s_axi_rdata[0]_i_7_n_0\
    );
\s_axi_rdata[10]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(10),
      I1 => \^cp_len\(10),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(10),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[10]\,
      O => \s_axi_rdata[10]_i_4_n_0\
    );
\s_axi_rdata[10]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(10),
      I1 => \^r_keep\(10),
      I2 => s_axi_araddr(1),
      I3 => r_csis(10),
      I4 => s_axi_araddr(0),
      I5 => r_lks(10),
      O => \s_axi_rdata[10]_i_5_n_0\
    );
\s_axi_rdata[10]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(10),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(10),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(10),
      O => \s_axi_rdata[10]_i_6_n_0\
    );
\s_axi_rdata[10]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(10),
      I2 => s_axi_araddr(0),
      I3 => sym_in(10),
      O => \s_axi_rdata[10]_i_7_n_0\
    );
\s_axi_rdata[11]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(11),
      I1 => \^cp_len\(11),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(11),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[11]\,
      O => \s_axi_rdata[11]_i_4_n_0\
    );
\s_axi_rdata[11]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(11),
      I1 => r_rkeep(11),
      I2 => s_axi_araddr(1),
      I3 => r_csis(11),
      I4 => s_axi_araddr(0),
      I5 => r_lks(11),
      O => \s_axi_rdata[11]_i_5_n_0\
    );
\s_axi_rdata[11]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(11),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(11),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(11),
      O => \s_axi_rdata[11]_i_6_n_0\
    );
\s_axi_rdata[11]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(11),
      I2 => s_axi_araddr(0),
      I3 => sym_in(11),
      O => \s_axi_rdata[11]_i_7_n_0\
    );
\s_axi_rdata[12]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(12),
      I1 => r_cp(12),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(12),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[12]\,
      O => \s_axi_rdata[12]_i_4_n_0\
    );
\s_axi_rdata[12]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(12),
      I1 => r_rkeep(12),
      I2 => s_axi_araddr(1),
      I3 => r_csis(12),
      I4 => s_axi_araddr(0),
      I5 => r_lks(12),
      O => \s_axi_rdata[12]_i_5_n_0\
    );
\s_axi_rdata[12]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(12),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(12),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(12),
      O => \s_axi_rdata[12]_i_6_n_0\
    );
\s_axi_rdata[12]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(12),
      I2 => s_axi_araddr(0),
      I3 => sym_in(12),
      O => \s_axi_rdata[12]_i_7_n_0\
    );
\s_axi_rdata[13]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(13),
      I1 => r_cp(13),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(13),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[13]\,
      O => \s_axi_rdata[13]_i_4_n_0\
    );
\s_axi_rdata[13]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(13),
      I1 => r_rkeep(13),
      I2 => s_axi_araddr(1),
      I3 => r_csis(13),
      I4 => s_axi_araddr(0),
      I5 => r_lks(13),
      O => \s_axi_rdata[13]_i_5_n_0\
    );
\s_axi_rdata[13]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(13),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(13),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(13),
      O => \s_axi_rdata[13]_i_6_n_0\
    );
\s_axi_rdata[13]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(13),
      I2 => s_axi_araddr(0),
      I3 => sym_in(13),
      O => \s_axi_rdata[13]_i_7_n_0\
    );
\s_axi_rdata[14]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(14),
      I1 => r_cp(14),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(14),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[14]\,
      O => \s_axi_rdata[14]_i_4_n_0\
    );
\s_axi_rdata[14]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(14),
      I1 => r_rkeep(14),
      I2 => s_axi_araddr(1),
      I3 => r_csis(14),
      I4 => s_axi_araddr(0),
      I5 => r_lks(14),
      O => \s_axi_rdata[14]_i_5_n_0\
    );
\s_axi_rdata[14]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(14),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(14),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(14),
      O => \s_axi_rdata[14]_i_6_n_0\
    );
\s_axi_rdata[14]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => sym_in(14),
      I1 => s_axi_araddr(0),
      I2 => sym_out(14),
      I3 => s_axi_araddr(1),
      O => \s_axi_rdata[14]_i_7_n_0\
    );
\s_axi_rdata[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(15),
      I1 => r_cp(15),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(15),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[15]\,
      O => \s_axi_rdata[15]_i_4_n_0\
    );
\s_axi_rdata[15]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(15),
      I1 => r_rkeep(15),
      I2 => s_axi_araddr(1),
      I3 => r_csis(15),
      I4 => s_axi_araddr(0),
      I5 => r_lks(15),
      O => \s_axi_rdata[15]_i_5_n_0\
    );
\s_axi_rdata[15]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(15),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(15),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(15),
      O => \s_axi_rdata[15]_i_6_n_0\
    );
\s_axi_rdata[15]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(15),
      I2 => s_axi_araddr(0),
      I3 => sym_in(15),
      O => \s_axi_rdata[15]_i_7_n_0\
    );
\s_axi_rdata[16]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(16),
      I1 => r_cp(16),
      I2 => s_axi_araddr(1),
      I3 => r_skip(16),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[16]\,
      O => \s_axi_rdata[16]_i_4_n_0\
    );
\s_axi_rdata[16]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(16),
      I1 => r_rkeep(16),
      I2 => s_axi_araddr(1),
      I3 => r_csis(16),
      I4 => s_axi_araddr(0),
      I5 => r_lks(16),
      O => \s_axi_rdata[16]_i_5_n_0\
    );
\s_axi_rdata[16]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(16),
      I1 => s_axi_araddr(1),
      I2 => r_f1(16),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(16),
      O => \s_axi_rdata[16]_i_6_n_0\
    );
\s_axi_rdata[16]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(16),
      I2 => s_axi_araddr(0),
      I3 => sym_in(16),
      O => \s_axi_rdata[16]_i_7_n_0\
    );
\s_axi_rdata[17]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(17),
      I1 => r_cp(17),
      I2 => s_axi_araddr(1),
      I3 => r_skip(17),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[17]\,
      O => \s_axi_rdata[17]_i_4_n_0\
    );
\s_axi_rdata[17]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(17),
      I1 => r_rkeep(17),
      I2 => s_axi_araddr(1),
      I3 => r_csis(17),
      I4 => s_axi_araddr(0),
      I5 => r_lks(17),
      O => \s_axi_rdata[17]_i_5_n_0\
    );
\s_axi_rdata[17]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(17),
      I1 => s_axi_araddr(1),
      I2 => r_f1(17),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(17),
      O => \s_axi_rdata[17]_i_6_n_0\
    );
\s_axi_rdata[17]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => sym_in(17),
      I1 => s_axi_araddr(0),
      I2 => sym_out(17),
      I3 => s_axi_araddr(1),
      O => \s_axi_rdata[17]_i_7_n_0\
    );
\s_axi_rdata[18]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(18),
      I1 => r_cp(18),
      I2 => s_axi_araddr(1),
      I3 => r_skip(18),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[18]\,
      O => \s_axi_rdata[18]_i_4_n_0\
    );
\s_axi_rdata[18]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(18),
      I1 => r_rkeep(18),
      I2 => s_axi_araddr(1),
      I3 => r_csis(18),
      I4 => s_axi_araddr(0),
      I5 => r_lks(18),
      O => \s_axi_rdata[18]_i_5_n_0\
    );
\s_axi_rdata[18]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(18),
      I1 => s_axi_araddr(1),
      I2 => r_f1(18),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(18),
      O => \s_axi_rdata[18]_i_6_n_0\
    );
\s_axi_rdata[18]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(18),
      I2 => s_axi_araddr(0),
      I3 => sym_in(18),
      O => \s_axi_rdata[18]_i_7_n_0\
    );
\s_axi_rdata[19]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(19),
      I1 => r_cp(19),
      I2 => s_axi_araddr(1),
      I3 => r_skip(19),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[19]\,
      O => \s_axi_rdata[19]_i_4_n_0\
    );
\s_axi_rdata[19]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(19),
      I1 => r_rkeep(19),
      I2 => s_axi_araddr(1),
      I3 => r_csis(19),
      I4 => s_axi_araddr(0),
      I5 => r_lks(19),
      O => \s_axi_rdata[19]_i_5_n_0\
    );
\s_axi_rdata[19]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(19),
      I1 => s_axi_araddr(1),
      I2 => r_f1(19),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(19),
      O => \s_axi_rdata[19]_i_6_n_0\
    );
\s_axi_rdata[19]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAE"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_in(19),
      I2 => s_axi_araddr(0),
      I3 => sym_out(19),
      O => \s_axi_rdata[19]_i_7_n_0\
    );
\s_axi_rdata[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^dc_shift\(1),
      I1 => \^cp_len\(1),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(1),
      I4 => s_axi_araddr(0),
      I5 => \^q\(0),
      O => \s_axi_rdata[1]_i_4_n_0\
    );
\s_axi_rdata[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^mti_shift\(1),
      I1 => \^r_keep\(1),
      I2 => s_axi_araddr(1),
      I3 => \^csi_shift\(1),
      I4 => s_axi_araddr(0),
      I5 => \^leak_shift\(1),
      O => \s_axi_rdata[1]_i_5_n_0\
    );
\s_axi_rdata[1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_status(1),
      I1 => \^m_axis_fft2cfg_tdata\(1),
      I2 => s_axi_araddr(1),
      I3 => \^m_axis_fft1cfg_tdata\(1),
      I4 => s_axi_araddr(0),
      I5 => \^pkt_syms\(1),
      O => \s_axi_rdata[1]_i_6_n_0\
    );
\s_axi_rdata[1]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(1),
      I2 => s_axi_araddr(0),
      I3 => sym_in(1),
      O => \s_axi_rdata[1]_i_7_n_0\
    );
\s_axi_rdata[20]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(20),
      I1 => r_cp(20),
      I2 => s_axi_araddr(1),
      I3 => r_skip(20),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[20]\,
      O => \s_axi_rdata[20]_i_4_n_0\
    );
\s_axi_rdata[20]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(20),
      I1 => r_rkeep(20),
      I2 => s_axi_araddr(1),
      I3 => r_csis(20),
      I4 => s_axi_araddr(0),
      I5 => r_lks(20),
      O => \s_axi_rdata[20]_i_5_n_0\
    );
\s_axi_rdata[20]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(20),
      I1 => s_axi_araddr(1),
      I2 => r_f1(20),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(20),
      O => \s_axi_rdata[20]_i_6_n_0\
    );
\s_axi_rdata[20]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4F4A"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(20),
      I2 => s_axi_araddr(0),
      I3 => sym_in(20),
      O => \s_axi_rdata[20]_i_7_n_0\
    );
\s_axi_rdata[21]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(21),
      I1 => r_cp(21),
      I2 => s_axi_araddr(1),
      I3 => r_skip(21),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[21]\,
      O => \s_axi_rdata[21]_i_4_n_0\
    );
\s_axi_rdata[21]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(21),
      I1 => r_rkeep(21),
      I2 => s_axi_araddr(1),
      I3 => r_csis(21),
      I4 => s_axi_araddr(0),
      I5 => r_lks(21),
      O => \s_axi_rdata[21]_i_5_n_0\
    );
\s_axi_rdata[21]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(21),
      I1 => s_axi_araddr(1),
      I2 => r_f1(21),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(21),
      O => \s_axi_rdata[21]_i_6_n_0\
    );
\s_axi_rdata[21]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(21),
      I2 => s_axi_araddr(0),
      I3 => sym_in(21),
      O => \s_axi_rdata[21]_i_7_n_0\
    );
\s_axi_rdata[22]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(22),
      I1 => r_cp(22),
      I2 => s_axi_araddr(1),
      I3 => r_skip(22),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[22]\,
      O => \s_axi_rdata[22]_i_4_n_0\
    );
\s_axi_rdata[22]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(22),
      I1 => r_rkeep(22),
      I2 => s_axi_araddr(1),
      I3 => r_csis(22),
      I4 => s_axi_araddr(0),
      I5 => r_lks(22),
      O => \s_axi_rdata[22]_i_5_n_0\
    );
\s_axi_rdata[22]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(22),
      I1 => s_axi_araddr(1),
      I2 => r_f1(22),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(22),
      O => \s_axi_rdata[22]_i_6_n_0\
    );
\s_axi_rdata[22]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4F4A"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(22),
      I2 => s_axi_araddr(0),
      I3 => sym_in(22),
      O => \s_axi_rdata[22]_i_7_n_0\
    );
\s_axi_rdata[23]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(23),
      I1 => r_cp(23),
      I2 => s_axi_araddr(1),
      I3 => r_skip(23),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[23]\,
      O => \s_axi_rdata[23]_i_4_n_0\
    );
\s_axi_rdata[23]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(23),
      I1 => r_rkeep(23),
      I2 => s_axi_araddr(1),
      I3 => r_csis(23),
      I4 => s_axi_araddr(0),
      I5 => r_lks(23),
      O => \s_axi_rdata[23]_i_5_n_0\
    );
\s_axi_rdata[23]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(23),
      I1 => s_axi_araddr(1),
      I2 => r_f1(23),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(23),
      O => \s_axi_rdata[23]_i_6_n_0\
    );
\s_axi_rdata[23]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(23),
      I2 => s_axi_araddr(0),
      I3 => sym_in(23),
      O => \s_axi_rdata[23]_i_7_n_0\
    );
\s_axi_rdata[24]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(24),
      I1 => r_cp(24),
      I2 => s_axi_araddr(1),
      I3 => r_skip(24),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[24]\,
      O => \s_axi_rdata[24]_i_4_n_0\
    );
\s_axi_rdata[24]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(24),
      I1 => r_rkeep(24),
      I2 => s_axi_araddr(1),
      I3 => r_csis(24),
      I4 => s_axi_araddr(0),
      I5 => r_lks(24),
      O => \s_axi_rdata[24]_i_5_n_0\
    );
\s_axi_rdata[24]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(24),
      I1 => s_axi_araddr(1),
      I2 => r_f1(24),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(24),
      O => \s_axi_rdata[24]_i_6_n_0\
    );
\s_axi_rdata[24]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => sym_in(24),
      I1 => s_axi_araddr(0),
      I2 => sym_out(24),
      I3 => s_axi_araddr(1),
      O => \s_axi_rdata[24]_i_7_n_0\
    );
\s_axi_rdata[25]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(25),
      I1 => r_cp(25),
      I2 => s_axi_araddr(1),
      I3 => r_skip(25),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[25]\,
      O => \s_axi_rdata[25]_i_4_n_0\
    );
\s_axi_rdata[25]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(25),
      I1 => r_rkeep(25),
      I2 => s_axi_araddr(1),
      I3 => r_csis(25),
      I4 => s_axi_araddr(0),
      I5 => r_lks(25),
      O => \s_axi_rdata[25]_i_5_n_0\
    );
\s_axi_rdata[25]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(25),
      I1 => s_axi_araddr(1),
      I2 => r_f1(25),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(25),
      O => \s_axi_rdata[25]_i_6_n_0\
    );
\s_axi_rdata[25]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAE"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_in(25),
      I2 => s_axi_araddr(0),
      I3 => sym_out(25),
      O => \s_axi_rdata[25]_i_7_n_0\
    );
\s_axi_rdata[26]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(26),
      I1 => r_cp(26),
      I2 => s_axi_araddr(1),
      I3 => r_skip(26),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[26]\,
      O => \s_axi_rdata[26]_i_4_n_0\
    );
\s_axi_rdata[26]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(26),
      I1 => r_rkeep(26),
      I2 => s_axi_araddr(1),
      I3 => r_csis(26),
      I4 => s_axi_araddr(0),
      I5 => r_lks(26),
      O => \s_axi_rdata[26]_i_5_n_0\
    );
\s_axi_rdata[26]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(26),
      I1 => s_axi_araddr(1),
      I2 => r_f1(26),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(26),
      O => \s_axi_rdata[26]_i_6_n_0\
    );
\s_axi_rdata[26]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(26),
      I2 => s_axi_araddr(0),
      I3 => sym_in(26),
      O => \s_axi_rdata[26]_i_7_n_0\
    );
\s_axi_rdata[27]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(27),
      I1 => r_cp(27),
      I2 => s_axi_araddr(1),
      I3 => r_skip(27),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[27]\,
      O => \s_axi_rdata[27]_i_4_n_0\
    );
\s_axi_rdata[27]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(27),
      I1 => r_rkeep(27),
      I2 => s_axi_araddr(1),
      I3 => r_csis(27),
      I4 => s_axi_araddr(0),
      I5 => r_lks(27),
      O => \s_axi_rdata[27]_i_5_n_0\
    );
\s_axi_rdata[27]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(27),
      I1 => s_axi_araddr(1),
      I2 => r_f1(27),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(27),
      O => \s_axi_rdata[27]_i_6_n_0\
    );
\s_axi_rdata[27]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(27),
      I2 => s_axi_araddr(0),
      I3 => sym_in(27),
      O => \s_axi_rdata[27]_i_7_n_0\
    );
\s_axi_rdata[28]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(28),
      I1 => r_cp(28),
      I2 => s_axi_araddr(1),
      I3 => r_skip(28),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[28]\,
      O => \s_axi_rdata[28]_i_4_n_0\
    );
\s_axi_rdata[28]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(28),
      I1 => r_rkeep(28),
      I2 => s_axi_araddr(1),
      I3 => r_csis(28),
      I4 => s_axi_araddr(0),
      I5 => r_lks(28),
      O => \s_axi_rdata[28]_i_5_n_0\
    );
\s_axi_rdata[28]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(28),
      I1 => s_axi_araddr(1),
      I2 => r_f1(28),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(28),
      O => \s_axi_rdata[28]_i_6_n_0\
    );
\s_axi_rdata[28]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAE"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_in(28),
      I2 => s_axi_araddr(0),
      I3 => sym_out(28),
      O => \s_axi_rdata[28]_i_7_n_0\
    );
\s_axi_rdata[29]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(29),
      I1 => r_cp(29),
      I2 => s_axi_araddr(1),
      I3 => r_skip(29),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[29]\,
      O => \s_axi_rdata[29]_i_4_n_0\
    );
\s_axi_rdata[29]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(29),
      I1 => r_rkeep(29),
      I2 => s_axi_araddr(1),
      I3 => r_csis(29),
      I4 => s_axi_araddr(0),
      I5 => r_lks(29),
      O => \s_axi_rdata[29]_i_5_n_0\
    );
\s_axi_rdata[29]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(29),
      I1 => s_axi_araddr(1),
      I2 => r_f1(29),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(29),
      O => \s_axi_rdata[29]_i_6_n_0\
    );
\s_axi_rdata[29]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => sym_in(29),
      I1 => s_axi_araddr(0),
      I2 => sym_out(29),
      I3 => s_axi_araddr(1),
      O => \s_axi_rdata[29]_i_7_n_0\
    );
\s_axi_rdata[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^dc_shift\(2),
      I1 => \^cp_len\(2),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(2),
      I4 => s_axi_araddr(0),
      I5 => \^q\(1),
      O => \s_axi_rdata[2]_i_4_n_0\
    );
\s_axi_rdata[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^mti_shift\(2),
      I1 => \^r_keep\(2),
      I2 => s_axi_araddr(1),
      I3 => \^csi_shift\(2),
      I4 => s_axi_araddr(0),
      I5 => \^leak_shift\(2),
      O => \s_axi_rdata[2]_i_5_n_0\
    );
\s_axi_rdata[2]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_status(2),
      I1 => \^m_axis_fft2cfg_tdata\(2),
      I2 => s_axi_araddr(1),
      I3 => \^m_axis_fft1cfg_tdata\(2),
      I4 => s_axi_araddr(0),
      I5 => \^pkt_syms\(2),
      O => \s_axi_rdata[2]_i_6_n_0\
    );
\s_axi_rdata[2]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(2),
      I2 => s_axi_araddr(0),
      I3 => sym_in(2),
      O => \s_axi_rdata[2]_i_7_n_0\
    );
\s_axi_rdata[30]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(30),
      I1 => r_cp(30),
      I2 => s_axi_araddr(1),
      I3 => r_skip(30),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[30]\,
      O => \s_axi_rdata[30]_i_4_n_0\
    );
\s_axi_rdata[30]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(30),
      I1 => r_rkeep(30),
      I2 => s_axi_araddr(1),
      I3 => r_csis(30),
      I4 => s_axi_araddr(0),
      I5 => r_lks(30),
      O => \s_axi_rdata[30]_i_5_n_0\
    );
\s_axi_rdata[30]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(30),
      I1 => s_axi_araddr(1),
      I2 => r_f1(30),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(30),
      O => \s_axi_rdata[30]_i_6_n_0\
    );
\s_axi_rdata[30]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAE"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_in(30),
      I2 => s_axi_araddr(0),
      I3 => sym_out(30),
      O => \s_axi_rdata[30]_i_7_n_0\
    );
\s_axi_rdata[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(31),
      I1 => r_cp(31),
      I2 => s_axi_araddr(1),
      I3 => r_skip(31),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[31]\,
      O => \s_axi_rdata[31]_i_4_n_0\
    );
\s_axi_rdata[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(31),
      I1 => r_rkeep(31),
      I2 => s_axi_araddr(1),
      I3 => r_csis(31),
      I4 => s_axi_araddr(0),
      I5 => r_lks(31),
      O => \s_axi_rdata[31]_i_5_n_0\
    );
\s_axi_rdata[31]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => r_f2(31),
      I1 => s_axi_araddr(1),
      I2 => r_f1(31),
      I3 => s_axi_araddr(0),
      I4 => r_pkt(31),
      O => \s_axi_rdata[31]_i_6_n_0\
    );
\s_axi_rdata[31]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(31),
      I2 => s_axi_araddr(0),
      I3 => sym_in(31),
      O => \s_axi_rdata[31]_i_7_n_0\
    );
\s_axi_rdata[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^dc_shift\(3),
      I1 => \^cp_len\(3),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(3),
      I4 => s_axi_araddr(0),
      I5 => \^q\(2),
      O => \s_axi_rdata[3]_i_4_n_0\
    );
\s_axi_rdata[3]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^mti_shift\(3),
      I1 => \^r_keep\(3),
      I2 => s_axi_araddr(1),
      I3 => \^csi_shift\(3),
      I4 => s_axi_araddr(0),
      I5 => \^leak_shift\(3),
      O => \s_axi_rdata[3]_i_5_n_0\
    );
\s_axi_rdata[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_status(3),
      I1 => \^m_axis_fft2cfg_tdata\(3),
      I2 => s_axi_araddr(1),
      I3 => \^m_axis_fft1cfg_tdata\(3),
      I4 => s_axi_araddr(0),
      I5 => \^pkt_syms\(3),
      O => \s_axi_rdata[3]_i_6_n_0\
    );
\s_axi_rdata[3]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(3),
      I2 => s_axi_araddr(0),
      I3 => sym_in(3),
      O => \s_axi_rdata[3]_i_7_n_0\
    );
\s_axi_rdata[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^dc_shift\(4),
      I1 => \^cp_len\(4),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(4),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[4]\,
      O => \s_axi_rdata[4]_i_4_n_0\
    );
\s_axi_rdata[4]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^mti_shift\(4),
      I1 => \^r_keep\(4),
      I2 => s_axi_araddr(1),
      I3 => \^csi_shift\(4),
      I4 => s_axi_araddr(0),
      I5 => \^leak_shift\(4),
      O => \s_axi_rdata[4]_i_5_n_0\
    );
\s_axi_rdata[4]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_status(4),
      I1 => \^m_axis_fft2cfg_tdata\(4),
      I2 => s_axi_araddr(1),
      I3 => \^m_axis_fft1cfg_tdata\(4),
      I4 => s_axi_araddr(0),
      I5 => \^pkt_syms\(4),
      O => \s_axi_rdata[4]_i_6_n_0\
    );
\s_axi_rdata[4]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => sym_in(4),
      I1 => s_axi_araddr(0),
      I2 => sym_out(4),
      I3 => s_axi_araddr(1),
      O => \s_axi_rdata[4]_i_7_n_0\
    );
\s_axi_rdata[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(5),
      I1 => \^cp_len\(5),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(5),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[5]\,
      O => \s_axi_rdata[5]_i_4_n_0\
    );
\s_axi_rdata[5]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(5),
      I1 => \^r_keep\(5),
      I2 => s_axi_araddr(1),
      I3 => r_csis(5),
      I4 => s_axi_araddr(0),
      I5 => r_lks(5),
      O => \s_axi_rdata[5]_i_5_n_0\
    );
\s_axi_rdata[5]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_status(5),
      I1 => \^m_axis_fft2cfg_tdata\(5),
      I2 => s_axi_araddr(1),
      I3 => \^m_axis_fft1cfg_tdata\(5),
      I4 => s_axi_araddr(0),
      I5 => \^pkt_syms\(5),
      O => \s_axi_rdata[5]_i_6_n_0\
    );
\s_axi_rdata[5]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(5),
      I2 => s_axi_araddr(0),
      I3 => sym_in(5),
      O => \s_axi_rdata[5]_i_7_n_0\
    );
\s_axi_rdata[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(6),
      I1 => \^cp_len\(6),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(6),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[6]\,
      O => \s_axi_rdata[6]_i_4_n_0\
    );
\s_axi_rdata[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(6),
      I1 => \^r_keep\(6),
      I2 => s_axi_araddr(1),
      I3 => r_csis(6),
      I4 => s_axi_araddr(0),
      I5 => r_lks(6),
      O => \s_axi_rdata[6]_i_5_n_0\
    );
\s_axi_rdata[6]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_status(6),
      I1 => \^m_axis_fft2cfg_tdata\(6),
      I2 => s_axi_araddr(1),
      I3 => \^m_axis_fft1cfg_tdata\(6),
      I4 => s_axi_araddr(0),
      I5 => \^pkt_syms\(6),
      O => \s_axi_rdata[6]_i_6_n_0\
    );
\s_axi_rdata[6]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(6),
      I2 => s_axi_araddr(0),
      I3 => sym_in(6),
      O => \s_axi_rdata[6]_i_7_n_0\
    );
\s_axi_rdata[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(7),
      I1 => \^cp_len\(7),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(7),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[7]\,
      O => \s_axi_rdata[7]_i_4_n_0\
    );
\s_axi_rdata[7]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(7),
      I1 => \^r_keep\(7),
      I2 => s_axi_araddr(1),
      I3 => r_csis(7),
      I4 => s_axi_araddr(0),
      I5 => r_lks(7),
      O => \s_axi_rdata[7]_i_5_n_0\
    );
\s_axi_rdata[7]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(7),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(7),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(7),
      O => \s_axi_rdata[7]_i_6_n_0\
    );
\s_axi_rdata[7]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(7),
      I2 => s_axi_araddr(0),
      I3 => sym_in(7),
      O => \s_axi_rdata[7]_i_7_n_0\
    );
\s_axi_rdata[8]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(8),
      I1 => \^cp_len\(8),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(8),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[8]\,
      O => \s_axi_rdata[8]_i_4_n_0\
    );
\s_axi_rdata[8]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(8),
      I1 => \^r_keep\(8),
      I2 => s_axi_araddr(1),
      I3 => r_csis(8),
      I4 => s_axi_araddr(0),
      I5 => r_lks(8),
      O => \s_axi_rdata[8]_i_5_n_0\
    );
\s_axi_rdata[8]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(8),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(8),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(8),
      O => \s_axi_rdata[8]_i_6_n_0\
    );
\s_axi_rdata[8]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00E2"
    )
        port map (
      I0 => sym_in(8),
      I1 => s_axi_araddr(0),
      I2 => sym_out(8),
      I3 => s_axi_araddr(1),
      O => \s_axi_rdata[8]_i_7_n_0\
    );
\s_axi_rdata[9]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_dcs(9),
      I1 => \^cp_len\(9),
      I2 => s_axi_araddr(1),
      I3 => \^start_skip\(9),
      I4 => s_axi_araddr(0),
      I5 => \r_ctrl_reg_n_0_[9]\,
      O => \s_axi_rdata[9]_i_4_n_0\
    );
\s_axi_rdata[9]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => r_mtis(9),
      I1 => \^r_keep\(9),
      I2 => s_axi_araddr(1),
      I3 => r_csis(9),
      I4 => s_axi_araddr(0),
      I5 => r_lks(9),
      O => \s_axi_rdata[9]_i_5_n_0\
    );
\s_axi_rdata[9]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^m_axis_fft2cfg_tdata\(9),
      I1 => s_axi_araddr(1),
      I2 => \^m_axis_fft1cfg_tdata\(9),
      I3 => s_axi_araddr(0),
      I4 => \^pkt_syms\(9),
      O => \s_axi_rdata[9]_i_6_n_0\
    );
\s_axi_rdata[9]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E5E0"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => sym_out(9),
      I2 => s_axi_araddr(0),
      I3 => sym_in(9),
      O => \s_axi_rdata[9]_i_7_n_0\
    );
\s_axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(0),
      Q => s_axi_rdata(0),
      R => p_0_in
    );
\s_axi_rdata_reg[0]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[0]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[0]_i_3_n_0\,
      O => s_axi_rdata_11(0),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[0]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[0]_i_4_n_0\,
      I1 => \s_axi_rdata[0]_i_5_n_0\,
      O => \s_axi_rdata_reg[0]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[0]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[0]_i_6_n_0\,
      I1 => \s_axi_rdata[0]_i_7_n_0\,
      O => \s_axi_rdata_reg[0]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(10),
      Q => s_axi_rdata(10),
      R => p_0_in
    );
\s_axi_rdata_reg[10]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[10]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[10]_i_3_n_0\,
      O => s_axi_rdata_11(10),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[10]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[10]_i_4_n_0\,
      I1 => \s_axi_rdata[10]_i_5_n_0\,
      O => \s_axi_rdata_reg[10]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[10]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[10]_i_6_n_0\,
      I1 => \s_axi_rdata[10]_i_7_n_0\,
      O => \s_axi_rdata_reg[10]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(11),
      Q => s_axi_rdata(11),
      R => p_0_in
    );
\s_axi_rdata_reg[11]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[11]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[11]_i_3_n_0\,
      O => s_axi_rdata_11(11),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[11]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[11]_i_4_n_0\,
      I1 => \s_axi_rdata[11]_i_5_n_0\,
      O => \s_axi_rdata_reg[11]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[11]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[11]_i_6_n_0\,
      I1 => \s_axi_rdata[11]_i_7_n_0\,
      O => \s_axi_rdata_reg[11]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(12),
      Q => s_axi_rdata(12),
      R => p_0_in
    );
\s_axi_rdata_reg[12]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[12]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[12]_i_3_n_0\,
      O => s_axi_rdata_11(12),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[12]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[12]_i_4_n_0\,
      I1 => \s_axi_rdata[12]_i_5_n_0\,
      O => \s_axi_rdata_reg[12]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[12]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[12]_i_6_n_0\,
      I1 => \s_axi_rdata[12]_i_7_n_0\,
      O => \s_axi_rdata_reg[12]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(13),
      Q => s_axi_rdata(13),
      R => p_0_in
    );
\s_axi_rdata_reg[13]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[13]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[13]_i_3_n_0\,
      O => s_axi_rdata_11(13),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[13]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[13]_i_4_n_0\,
      I1 => \s_axi_rdata[13]_i_5_n_0\,
      O => \s_axi_rdata_reg[13]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[13]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[13]_i_6_n_0\,
      I1 => \s_axi_rdata[13]_i_7_n_0\,
      O => \s_axi_rdata_reg[13]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(14),
      Q => s_axi_rdata(14),
      R => p_0_in
    );
\s_axi_rdata_reg[14]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[14]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[14]_i_3_n_0\,
      O => s_axi_rdata_11(14),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[14]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[14]_i_4_n_0\,
      I1 => \s_axi_rdata[14]_i_5_n_0\,
      O => \s_axi_rdata_reg[14]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[14]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[14]_i_6_n_0\,
      I1 => \s_axi_rdata[14]_i_7_n_0\,
      O => \s_axi_rdata_reg[14]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(15),
      Q => s_axi_rdata(15),
      R => p_0_in
    );
\s_axi_rdata_reg[15]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[15]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[15]_i_3_n_0\,
      O => s_axi_rdata_11(15),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[15]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[15]_i_4_n_0\,
      I1 => \s_axi_rdata[15]_i_5_n_0\,
      O => \s_axi_rdata_reg[15]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[15]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[15]_i_6_n_0\,
      I1 => \s_axi_rdata[15]_i_7_n_0\,
      O => \s_axi_rdata_reg[15]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(16),
      Q => s_axi_rdata(16),
      R => p_0_in
    );
\s_axi_rdata_reg[16]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[16]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[16]_i_3_n_0\,
      O => s_axi_rdata_11(16),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[16]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[16]_i_4_n_0\,
      I1 => \s_axi_rdata[16]_i_5_n_0\,
      O => \s_axi_rdata_reg[16]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[16]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[16]_i_6_n_0\,
      I1 => \s_axi_rdata[16]_i_7_n_0\,
      O => \s_axi_rdata_reg[16]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(17),
      Q => s_axi_rdata(17),
      R => p_0_in
    );
\s_axi_rdata_reg[17]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[17]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[17]_i_3_n_0\,
      O => s_axi_rdata_11(17),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[17]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[17]_i_4_n_0\,
      I1 => \s_axi_rdata[17]_i_5_n_0\,
      O => \s_axi_rdata_reg[17]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[17]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[17]_i_6_n_0\,
      I1 => \s_axi_rdata[17]_i_7_n_0\,
      O => \s_axi_rdata_reg[17]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(18),
      Q => s_axi_rdata(18),
      R => p_0_in
    );
\s_axi_rdata_reg[18]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[18]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[18]_i_3_n_0\,
      O => s_axi_rdata_11(18),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[18]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[18]_i_4_n_0\,
      I1 => \s_axi_rdata[18]_i_5_n_0\,
      O => \s_axi_rdata_reg[18]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[18]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[18]_i_6_n_0\,
      I1 => \s_axi_rdata[18]_i_7_n_0\,
      O => \s_axi_rdata_reg[18]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(19),
      Q => s_axi_rdata(19),
      R => p_0_in
    );
\s_axi_rdata_reg[19]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[19]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[19]_i_3_n_0\,
      O => s_axi_rdata_11(19),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[19]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[19]_i_4_n_0\,
      I1 => \s_axi_rdata[19]_i_5_n_0\,
      O => \s_axi_rdata_reg[19]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[19]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[19]_i_6_n_0\,
      I1 => \s_axi_rdata[19]_i_7_n_0\,
      O => \s_axi_rdata_reg[19]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(1),
      Q => s_axi_rdata(1),
      R => p_0_in
    );
\s_axi_rdata_reg[1]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[1]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[1]_i_3_n_0\,
      O => s_axi_rdata_11(1),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[1]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[1]_i_4_n_0\,
      I1 => \s_axi_rdata[1]_i_5_n_0\,
      O => \s_axi_rdata_reg[1]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[1]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[1]_i_6_n_0\,
      I1 => \s_axi_rdata[1]_i_7_n_0\,
      O => \s_axi_rdata_reg[1]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(20),
      Q => s_axi_rdata(20),
      R => p_0_in
    );
\s_axi_rdata_reg[20]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[20]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[20]_i_3_n_0\,
      O => s_axi_rdata_11(20),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[20]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[20]_i_4_n_0\,
      I1 => \s_axi_rdata[20]_i_5_n_0\,
      O => \s_axi_rdata_reg[20]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[20]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[20]_i_6_n_0\,
      I1 => \s_axi_rdata[20]_i_7_n_0\,
      O => \s_axi_rdata_reg[20]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(21),
      Q => s_axi_rdata(21),
      R => p_0_in
    );
\s_axi_rdata_reg[21]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[21]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[21]_i_3_n_0\,
      O => s_axi_rdata_11(21),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[21]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[21]_i_4_n_0\,
      I1 => \s_axi_rdata[21]_i_5_n_0\,
      O => \s_axi_rdata_reg[21]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[21]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[21]_i_6_n_0\,
      I1 => \s_axi_rdata[21]_i_7_n_0\,
      O => \s_axi_rdata_reg[21]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(22),
      Q => s_axi_rdata(22),
      R => p_0_in
    );
\s_axi_rdata_reg[22]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[22]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[22]_i_3_n_0\,
      O => s_axi_rdata_11(22),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[22]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[22]_i_4_n_0\,
      I1 => \s_axi_rdata[22]_i_5_n_0\,
      O => \s_axi_rdata_reg[22]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[22]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[22]_i_6_n_0\,
      I1 => \s_axi_rdata[22]_i_7_n_0\,
      O => \s_axi_rdata_reg[22]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(23),
      Q => s_axi_rdata(23),
      R => p_0_in
    );
\s_axi_rdata_reg[23]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[23]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[23]_i_3_n_0\,
      O => s_axi_rdata_11(23),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[23]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[23]_i_4_n_0\,
      I1 => \s_axi_rdata[23]_i_5_n_0\,
      O => \s_axi_rdata_reg[23]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[23]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[23]_i_6_n_0\,
      I1 => \s_axi_rdata[23]_i_7_n_0\,
      O => \s_axi_rdata_reg[23]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(24),
      Q => s_axi_rdata(24),
      R => p_0_in
    );
\s_axi_rdata_reg[24]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[24]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[24]_i_3_n_0\,
      O => s_axi_rdata_11(24),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[24]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[24]_i_4_n_0\,
      I1 => \s_axi_rdata[24]_i_5_n_0\,
      O => \s_axi_rdata_reg[24]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[24]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[24]_i_6_n_0\,
      I1 => \s_axi_rdata[24]_i_7_n_0\,
      O => \s_axi_rdata_reg[24]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(25),
      Q => s_axi_rdata(25),
      R => p_0_in
    );
\s_axi_rdata_reg[25]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[25]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[25]_i_3_n_0\,
      O => s_axi_rdata_11(25),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[25]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[25]_i_4_n_0\,
      I1 => \s_axi_rdata[25]_i_5_n_0\,
      O => \s_axi_rdata_reg[25]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[25]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[25]_i_6_n_0\,
      I1 => \s_axi_rdata[25]_i_7_n_0\,
      O => \s_axi_rdata_reg[25]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(26),
      Q => s_axi_rdata(26),
      R => p_0_in
    );
\s_axi_rdata_reg[26]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[26]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[26]_i_3_n_0\,
      O => s_axi_rdata_11(26),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[26]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[26]_i_4_n_0\,
      I1 => \s_axi_rdata[26]_i_5_n_0\,
      O => \s_axi_rdata_reg[26]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[26]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[26]_i_6_n_0\,
      I1 => \s_axi_rdata[26]_i_7_n_0\,
      O => \s_axi_rdata_reg[26]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(27),
      Q => s_axi_rdata(27),
      R => p_0_in
    );
\s_axi_rdata_reg[27]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[27]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[27]_i_3_n_0\,
      O => s_axi_rdata_11(27),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[27]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[27]_i_4_n_0\,
      I1 => \s_axi_rdata[27]_i_5_n_0\,
      O => \s_axi_rdata_reg[27]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[27]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[27]_i_6_n_0\,
      I1 => \s_axi_rdata[27]_i_7_n_0\,
      O => \s_axi_rdata_reg[27]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(28),
      Q => s_axi_rdata(28),
      R => p_0_in
    );
\s_axi_rdata_reg[28]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[28]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[28]_i_3_n_0\,
      O => s_axi_rdata_11(28),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[28]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[28]_i_4_n_0\,
      I1 => \s_axi_rdata[28]_i_5_n_0\,
      O => \s_axi_rdata_reg[28]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[28]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[28]_i_6_n_0\,
      I1 => \s_axi_rdata[28]_i_7_n_0\,
      O => \s_axi_rdata_reg[28]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(29),
      Q => s_axi_rdata(29),
      R => p_0_in
    );
\s_axi_rdata_reg[29]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[29]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[29]_i_3_n_0\,
      O => s_axi_rdata_11(29),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[29]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[29]_i_4_n_0\,
      I1 => \s_axi_rdata[29]_i_5_n_0\,
      O => \s_axi_rdata_reg[29]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[29]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[29]_i_6_n_0\,
      I1 => \s_axi_rdata[29]_i_7_n_0\,
      O => \s_axi_rdata_reg[29]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(2),
      Q => s_axi_rdata(2),
      R => p_0_in
    );
\s_axi_rdata_reg[2]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[2]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[2]_i_3_n_0\,
      O => s_axi_rdata_11(2),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[2]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[2]_i_4_n_0\,
      I1 => \s_axi_rdata[2]_i_5_n_0\,
      O => \s_axi_rdata_reg[2]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[2]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[2]_i_6_n_0\,
      I1 => \s_axi_rdata[2]_i_7_n_0\,
      O => \s_axi_rdata_reg[2]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(30),
      Q => s_axi_rdata(30),
      R => p_0_in
    );
\s_axi_rdata_reg[30]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[30]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[30]_i_3_n_0\,
      O => s_axi_rdata_11(30),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[30]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[30]_i_4_n_0\,
      I1 => \s_axi_rdata[30]_i_5_n_0\,
      O => \s_axi_rdata_reg[30]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[30]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[30]_i_6_n_0\,
      I1 => \s_axi_rdata[30]_i_7_n_0\,
      O => \s_axi_rdata_reg[30]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(31),
      Q => s_axi_rdata(31),
      R => p_0_in
    );
\s_axi_rdata_reg[31]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[31]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[31]_i_3_n_0\,
      O => s_axi_rdata_11(31),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[31]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[31]_i_4_n_0\,
      I1 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata_reg[31]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[31]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[31]_i_6_n_0\,
      I1 => \s_axi_rdata[31]_i_7_n_0\,
      O => \s_axi_rdata_reg[31]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(3),
      Q => s_axi_rdata(3),
      R => p_0_in
    );
\s_axi_rdata_reg[3]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[3]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[3]_i_3_n_0\,
      O => s_axi_rdata_11(3),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[3]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[3]_i_4_n_0\,
      I1 => \s_axi_rdata[3]_i_5_n_0\,
      O => \s_axi_rdata_reg[3]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[3]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[3]_i_6_n_0\,
      I1 => \s_axi_rdata[3]_i_7_n_0\,
      O => \s_axi_rdata_reg[3]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(4),
      Q => s_axi_rdata(4),
      R => p_0_in
    );
\s_axi_rdata_reg[4]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[4]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[4]_i_3_n_0\,
      O => s_axi_rdata_11(4),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[4]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[4]_i_4_n_0\,
      I1 => \s_axi_rdata[4]_i_5_n_0\,
      O => \s_axi_rdata_reg[4]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[4]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[4]_i_6_n_0\,
      I1 => \s_axi_rdata[4]_i_7_n_0\,
      O => \s_axi_rdata_reg[4]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(5),
      Q => s_axi_rdata(5),
      R => p_0_in
    );
\s_axi_rdata_reg[5]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[5]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[5]_i_3_n_0\,
      O => s_axi_rdata_11(5),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[5]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[5]_i_4_n_0\,
      I1 => \s_axi_rdata[5]_i_5_n_0\,
      O => \s_axi_rdata_reg[5]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[5]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[5]_i_6_n_0\,
      I1 => \s_axi_rdata[5]_i_7_n_0\,
      O => \s_axi_rdata_reg[5]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(6),
      Q => s_axi_rdata(6),
      R => p_0_in
    );
\s_axi_rdata_reg[6]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[6]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[6]_i_3_n_0\,
      O => s_axi_rdata_11(6),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[6]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[6]_i_4_n_0\,
      I1 => \s_axi_rdata[6]_i_5_n_0\,
      O => \s_axi_rdata_reg[6]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[6]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[6]_i_6_n_0\,
      I1 => \s_axi_rdata[6]_i_7_n_0\,
      O => \s_axi_rdata_reg[6]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(7),
      Q => s_axi_rdata(7),
      R => p_0_in
    );
\s_axi_rdata_reg[7]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[7]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[7]_i_3_n_0\,
      O => s_axi_rdata_11(7),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[7]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[7]_i_4_n_0\,
      I1 => \s_axi_rdata[7]_i_5_n_0\,
      O => \s_axi_rdata_reg[7]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[7]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[7]_i_6_n_0\,
      I1 => \s_axi_rdata[7]_i_7_n_0\,
      O => \s_axi_rdata_reg[7]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(8),
      Q => s_axi_rdata(8),
      R => p_0_in
    );
\s_axi_rdata_reg[8]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[8]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[8]_i_3_n_0\,
      O => s_axi_rdata_11(8),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[8]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[8]_i_4_n_0\,
      I1 => \s_axi_rdata[8]_i_5_n_0\,
      O => \s_axi_rdata_reg[8]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[8]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[8]_i_6_n_0\,
      I1 => \s_axi_rdata[8]_i_7_n_0\,
      O => \s_axi_rdata_reg[8]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_arready0__0\,
      D => s_axi_rdata_11(9),
      Q => s_axi_rdata(9),
      R => p_0_in
    );
\s_axi_rdata_reg[9]_i_1\: unisim.vcomponents.MUXF8
     port map (
      I0 => \s_axi_rdata_reg[9]_i_2_n_0\,
      I1 => \s_axi_rdata_reg[9]_i_3_n_0\,
      O => s_axi_rdata_11(9),
      S => s_axi_araddr(3)
    );
\s_axi_rdata_reg[9]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[9]_i_4_n_0\,
      I1 => \s_axi_rdata[9]_i_5_n_0\,
      O => \s_axi_rdata_reg[9]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[9]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[9]_i_6_n_0\,
      I1 => \s_axi_rdata[9]_i_7_n_0\,
      O => \s_axi_rdata_reg[9]_i_3_n_0\,
      S => s_axi_araddr(2)
    );
s_axi_rvalid_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s_axi_rready,
      I2 => \^s_axi_rvalid\,
      O => s_axi_rvalid_i_1_n_0
    );
s_axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => s_axi_rvalid_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity rx_bd_regs_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of rx_bd_regs_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of rx_bd_regs_0 : entity is "rx_bd_regs_0,rx_regs,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of rx_bd_regs_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of rx_bd_regs_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of rx_bd_regs_0 : entity is "rx_regs,Vivado 2026.1";
end rx_bd_regs_0;

architecture STRUCTURE of rx_bd_regs_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of chain_aresetn : signal is "xilinx.com:signal:reset:1.0 chain_aresetn RST";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of chain_aresetn : signal is "master";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of chain_aresetn : signal is "XIL_INTERFACENAME chain_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_fft1cfg_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_fft1cfg TREADY";
  attribute X_INTERFACE_INFO of m_axis_fft1cfg_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_fft1cfg TVALID";
  attribute X_INTERFACE_INFO of m_axis_fft2cfg_tready : signal is "xilinx.com:interface:axis:1.0 m_axis_fft2cfg TREADY";
  attribute X_INTERFACE_INFO of m_axis_fft2cfg_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis_fft2cfg TVALID";
  attribute X_INTERFACE_INFO of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s_axi_aclk CLK";
  attribute X_INTERFACE_MODE of s_axi_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_aclk : signal is "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF s_axi:m_axis_fft1cfg:m_axis_fft2cfg, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s_axi_aresetn RST";
  attribute X_INTERFACE_MODE of s_axi_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi RREADY";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi WVALID";
  attribute X_INTERFACE_INFO of m_axis_fft1cfg_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_fft1cfg TDATA";
  attribute X_INTERFACE_MODE of m_axis_fft1cfg_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_fft1cfg_tdata : signal is "XIL_INTERFACENAME m_axis_fft1cfg, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_fft2cfg_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis_fft2cfg TDATA";
  attribute X_INTERFACE_MODE of m_axis_fft2cfg_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_fft2cfg_tdata : signal is "XIL_INTERFACENAME m_axis_fft2cfg, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi ARADDR";
  attribute X_INTERFACE_INFO of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 s_axi ARPROT";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi AWADDR";
  attribute X_INTERFACE_MODE of s_axi_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_awaddr : signal is "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 12, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 s_axi AWPROT";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 s_axi WSTRB";
begin
  m_axis_fft1cfg_tvalid <= \<const1>\;
  m_axis_fft2cfg_tvalid <= \<const1>\;
  s_axi_awready <= \^s_axi_wready\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_wready <= \^s_axi_wready\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.rx_bd_regs_0_rx_regs
     port map (
      Q(2) => mti_bypass,
      Q(1) => leak_en,
      Q(0) => dc_bypass,
      chain_aresetn => chain_aresetn,
      cp_len(11 downto 0) => cp_len(11 downto 0),
      csi_sat => csi_sat,
      csi_shift(4 downto 0) => csi_shift(4 downto 0),
      dc_shift(4 downto 0) => dc_shift(4 downto 0),
      fe_sat => fe_sat,
      fft1_tlast_missing => fft1_tlast_missing,
      fft1_tlast_unexpected => fft1_tlast_unexpected,
      fft2_tlast_missing => fft2_tlast_missing,
      fft2_tlast_unexpected => fft2_tlast_unexpected,
      leak_shift(4 downto 0) => leak_shift(4 downto 0),
      m_axis_fft1cfg_tdata(15 downto 0) => m_axis_fft1cfg_tdata(15 downto 0),
      m_axis_fft2cfg_tdata(15 downto 0) => m_axis_fft2cfg_tdata(15 downto 0),
      mti_sat => mti_sat,
      mti_shift(4 downto 0) => mti_shift(4 downto 0),
      pkt_syms(23 downto 0) => pkt_syms(23 downto 0),
      r_keep(10 downto 0) => r_keep(10 downto 0),
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(3 downto 0) => s_axi_araddr(5 downto 2),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(3 downto 0) => s_axi_awaddr(5 downto 2),
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wready => \^s_axi_wready\,
      s_axi_wvalid => s_axi_wvalid,
      start_skip(15 downto 0) => start_skip(15 downto 0),
      sym_in(31 downto 0) => sym_in(31 downto 0),
      sym_out(31 downto 0) => sym_out(31 downto 0)
    );
end STRUCTURE;
