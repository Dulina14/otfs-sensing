-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Sat Dec  5 16:00:34 2026
-- Host        : Manjula running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/University/fyp2/fpga_rx/vivado/fyp_rx.gen/sources_1/bd/rx_bd/ip/rx_bd_fe_0/rx_bd_fe_0_sim_netlist.vhdl
-- Design      : rx_bd_fe_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity rx_bd_fe_0_rx_frontend is
  port (
    m_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sym_count : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_tvalid_reg_0 : out STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    m_axis_tlast : out STD_LOGIC;
    sat : out STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    dc_shift : in STD_LOGIC_VECTOR ( 4 downto 0 );
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC;
    start_skip : in STD_LOGIC_VECTOR ( 15 downto 0 );
    cp_len : in STD_LOGIC_VECTOR ( 11 downto 0 );
    dc_bypass : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of rx_bd_fe_0_rx_frontend : entity is "rx_frontend";
end rx_bd_fe_0_rx_frontend;

architecture STRUCTURE of rx_bd_fe_0_rx_frontend is
  signal acc_i : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal \acc_i0__0_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__0_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__1_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__2_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_17_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_18_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_19_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_20_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__3_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_17_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_18_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_19_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_20_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__4_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_17_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_18_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_19_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_20_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__5_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_17_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_18_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__6_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__7_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry__8_n_7\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_10_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_11_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_12_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_13_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_14_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_15_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_16_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_17_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_18_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_19_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_1_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_20_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_21_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_22_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_23_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_24_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_2_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_3_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_4_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_5_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_6_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_7_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_8_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_i_9_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_0\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_1\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_2\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_3\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_4\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_5\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_6\ : STD_LOGIC;
  signal \acc_i0__0_carry_n_7\ : STD_LOGIC;
  signal acc_q : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal \acc_q0__0_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__0_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__1_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__2_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_17_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_18_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_19_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_20_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__3_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_17_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_18_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_19_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_20_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__4_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_17_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_18_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_19_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_20_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__5_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_17_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_18_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__6_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__7_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry__8_n_7\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_10_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_11_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_12_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_13_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_14_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_15_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_16_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_17_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_18_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_19_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_1_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_20_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_21_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_22_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_23_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_24_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_2_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_3_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_4_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_5_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_6_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_7_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_8_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_i_9_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_0\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_1\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_2\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_3\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_4\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_5\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_6\ : STD_LOGIC;
  signal \acc_q0__0_carry_n_7\ : STD_LOGIC;
  signal clear : STD_LOGIC;
  signal d_i0 : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal \d_i0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__0_n_0\ : STD_LOGIC;
  signal \d_i0_carry__0_n_1\ : STD_LOGIC;
  signal \d_i0_carry__0_n_2\ : STD_LOGIC;
  signal \d_i0_carry__0_n_3\ : STD_LOGIC;
  signal \d_i0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__1_n_1\ : STD_LOGIC;
  signal \d_i0_carry__1_n_2\ : STD_LOGIC;
  signal \d_i0_carry__1_n_3\ : STD_LOGIC;
  signal \d_i0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__2_n_1\ : STD_LOGIC;
  signal \d_i0_carry__2_n_2\ : STD_LOGIC;
  signal \d_i0_carry__2_n_3\ : STD_LOGIC;
  signal \d_i0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__3_n_1\ : STD_LOGIC;
  signal \d_i0_carry__3_n_2\ : STD_LOGIC;
  signal \d_i0_carry__3_n_3\ : STD_LOGIC;
  signal \d_i0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__4_n_1\ : STD_LOGIC;
  signal \d_i0_carry__4_n_2\ : STD_LOGIC;
  signal \d_i0_carry__4_n_3\ : STD_LOGIC;
  signal \d_i0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__5_n_1\ : STD_LOGIC;
  signal \d_i0_carry__5_n_2\ : STD_LOGIC;
  signal \d_i0_carry__5_n_3\ : STD_LOGIC;
  signal \d_i0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_i_8_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__6_n_1\ : STD_LOGIC;
  signal \d_i0_carry__6_n_2\ : STD_LOGIC;
  signal \d_i0_carry__6_n_3\ : STD_LOGIC;
  signal \d_i0_carry__7_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_i_5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_i_6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_i_7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_i_8_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__7_n_1\ : STD_LOGIC;
  signal \d_i0_carry__7_n_2\ : STD_LOGIC;
  signal \d_i0_carry__7_n_3\ : STD_LOGIC;
  signal \d_i0_carry__8_i_1_n_0\ : STD_LOGIC;
  signal \d_i0_carry__8_i_2_n_0\ : STD_LOGIC;
  signal \d_i0_carry__8_i_3_n_0\ : STD_LOGIC;
  signal \d_i0_carry__8_i_4_n_0\ : STD_LOGIC;
  signal \d_i0_carry__8_i_5_n_0\ : STD_LOGIC;
  signal \d_i0_carry__8_i_6_n_0\ : STD_LOGIC;
  signal \d_i0_carry__8_i_7_n_0\ : STD_LOGIC;
  signal \d_i0_carry__8_n_1\ : STD_LOGIC;
  signal \d_i0_carry__8_n_2\ : STD_LOGIC;
  signal \d_i0_carry__8_n_3\ : STD_LOGIC;
  signal d_i0_carry_i_1_n_0 : STD_LOGIC;
  signal d_i0_carry_i_2_n_0 : STD_LOGIC;
  signal d_i0_carry_i_3_n_0 : STD_LOGIC;
  signal d_i0_carry_i_4_n_0 : STD_LOGIC;
  signal d_i0_carry_n_0 : STD_LOGIC;
  signal d_i0_carry_n_1 : STD_LOGIC;
  signal d_i0_carry_n_2 : STD_LOGIC;
  signal d_i0_carry_n_3 : STD_LOGIC;
  signal d_q0 : STD_LOGIC_VECTOR ( 39 downto 0 );
  signal \d_q0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__0_n_0\ : STD_LOGIC;
  signal \d_q0_carry__0_n_1\ : STD_LOGIC;
  signal \d_q0_carry__0_n_2\ : STD_LOGIC;
  signal \d_q0_carry__0_n_3\ : STD_LOGIC;
  signal \d_q0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__1_n_1\ : STD_LOGIC;
  signal \d_q0_carry__1_n_2\ : STD_LOGIC;
  signal \d_q0_carry__1_n_3\ : STD_LOGIC;
  signal \d_q0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__2_n_1\ : STD_LOGIC;
  signal \d_q0_carry__2_n_2\ : STD_LOGIC;
  signal \d_q0_carry__2_n_3\ : STD_LOGIC;
  signal \d_q0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__3_n_1\ : STD_LOGIC;
  signal \d_q0_carry__3_n_2\ : STD_LOGIC;
  signal \d_q0_carry__3_n_3\ : STD_LOGIC;
  signal \d_q0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_i_8_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__4_n_1\ : STD_LOGIC;
  signal \d_q0_carry__4_n_2\ : STD_LOGIC;
  signal \d_q0_carry__4_n_3\ : STD_LOGIC;
  signal \d_q0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_i_5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_i_6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_i_7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_i_8_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__5_n_1\ : STD_LOGIC;
  signal \d_q0_carry__5_n_2\ : STD_LOGIC;
  signal \d_q0_carry__5_n_3\ : STD_LOGIC;
  signal \d_q0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_i_5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_i_6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_i_7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_i_8_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__6_n_1\ : STD_LOGIC;
  signal \d_q0_carry__6_n_2\ : STD_LOGIC;
  signal \d_q0_carry__6_n_3\ : STD_LOGIC;
  signal \d_q0_carry__7_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_i_5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_i_6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_i_7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_i_8_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__7_n_1\ : STD_LOGIC;
  signal \d_q0_carry__7_n_2\ : STD_LOGIC;
  signal \d_q0_carry__7_n_3\ : STD_LOGIC;
  signal \d_q0_carry__8_i_1_n_0\ : STD_LOGIC;
  signal \d_q0_carry__8_i_2_n_0\ : STD_LOGIC;
  signal \d_q0_carry__8_i_3_n_0\ : STD_LOGIC;
  signal \d_q0_carry__8_i_4_n_0\ : STD_LOGIC;
  signal \d_q0_carry__8_i_5_n_0\ : STD_LOGIC;
  signal \d_q0_carry__8_i_6_n_0\ : STD_LOGIC;
  signal \d_q0_carry__8_i_7_n_0\ : STD_LOGIC;
  signal \d_q0_carry__8_n_1\ : STD_LOGIC;
  signal \d_q0_carry__8_n_2\ : STD_LOGIC;
  signal \d_q0_carry__8_n_3\ : STD_LOGIC;
  signal d_q0_carry_i_1_n_0 : STD_LOGIC;
  signal d_q0_carry_i_2_n_0 : STD_LOGIC;
  signal d_q0_carry_i_3_n_0 : STD_LOGIC;
  signal d_q0_carry_i_4_n_0 : STD_LOGIC;
  signal d_q0_carry_n_0 : STD_LOGIC;
  signal d_q0_carry_n_1 : STD_LOGIC;
  signal d_q0_carry_n_2 : STD_LOGIC;
  signal d_q0_carry_n_3 : STD_LOGIC;
  signal fire : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_5_n_0\ : STD_LOGIC;
  signal \i__carry_i_6_n_0\ : STD_LOGIC;
  signal \i__carry_i_7_n_0\ : STD_LOGIC;
  signal \i__carry_i_8_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[0]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[10]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[11]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[12]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[13]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[1]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[2]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[31]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[3]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[4]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[5]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[6]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[7]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[8]_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tdata[9]_i_1_n_0\ : STD_LOGIC;
  signal \^m_axis_tlast\ : STD_LOGIC;
  signal m_axis_tlast_i_1_n_0 : STD_LOGIC;
  signal m_axis_tvalid0 : STD_LOGIC;
  signal \m_axis_tvalid0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \m_axis_tvalid0_carry__0_n_2\ : STD_LOGIC;
  signal \m_axis_tvalid0_carry__0_n_3\ : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_1_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_2_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_3_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_4_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_5_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_6_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_7_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_i_8_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_n_0 : STD_LOGIC;
  signal m_axis_tvalid0_carry_n_1 : STD_LOGIC;
  signal m_axis_tvalid0_carry_n_2 : STD_LOGIC;
  signal m_axis_tvalid0_carry_n_3 : STD_LOGIC;
  signal m_axis_tvalid_i_1_n_0 : STD_LOGIC;
  signal \^m_axis_tvalid_reg_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_n_0\ : STD_LOGIC;
  signal \ovf0_carry__0_n_1\ : STD_LOGIC;
  signal \ovf0_carry__0_n_2\ : STD_LOGIC;
  signal \ovf0_carry__0_n_3\ : STD_LOGIC;
  signal \ovf0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_n_0\ : STD_LOGIC;
  signal \ovf0_carry__1_n_1\ : STD_LOGIC;
  signal \ovf0_carry__1_n_2\ : STD_LOGIC;
  signal \ovf0_carry__1_n_3\ : STD_LOGIC;
  signal \ovf0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \ovf0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal ovf0_carry_i_1_n_0 : STD_LOGIC;
  signal ovf0_carry_i_2_n_0 : STD_LOGIC;
  signal ovf0_carry_i_3_n_0 : STD_LOGIC;
  signal ovf0_carry_i_4_n_0 : STD_LOGIC;
  signal ovf0_carry_i_5_n_0 : STD_LOGIC;
  signal ovf0_carry_i_6_n_0 : STD_LOGIC;
  signal ovf0_carry_i_7_n_0 : STD_LOGIC;
  signal ovf0_carry_i_8_n_0 : STD_LOGIC;
  signal ovf0_carry_n_0 : STD_LOGIC;
  signal ovf0_carry_n_1 : STD_LOGIC;
  signal ovf0_carry_n_2 : STD_LOGIC;
  signal ovf0_carry_n_3 : STD_LOGIC;
  signal \ovf1_carry__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry__0_n_1\ : STD_LOGIC;
  signal \ovf1_carry__0_n_2\ : STD_LOGIC;
  signal \ovf1_carry__0_n_3\ : STD_LOGIC;
  signal \ovf1_carry__1_n_0\ : STD_LOGIC;
  signal \ovf1_carry__1_n_1\ : STD_LOGIC;
  signal \ovf1_carry__1_n_2\ : STD_LOGIC;
  signal \ovf1_carry__1_n_3\ : STD_LOGIC;
  signal \ovf1_carry_i_1__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_1__1_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_1__2_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_1_n_0 : STD_LOGIC;
  signal \ovf1_carry_i_2__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_2__1_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_2__2_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_2_n_0 : STD_LOGIC;
  signal \ovf1_carry_i_3__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_3__1_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_3_n_0 : STD_LOGIC;
  signal \ovf1_carry_i_4__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_4__1_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_4_n_0 : STD_LOGIC;
  signal \ovf1_carry_i_5__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_5__1_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_5_n_0 : STD_LOGIC;
  signal \ovf1_carry_i_6__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_6__1_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_6_n_0 : STD_LOGIC;
  signal \ovf1_carry_i_7__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_7__1_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_7_n_0 : STD_LOGIC;
  signal \ovf1_carry_i_8__0_n_0\ : STD_LOGIC;
  signal \ovf1_carry_i_8__1_n_0\ : STD_LOGIC;
  signal ovf1_carry_i_8_n_0 : STD_LOGIC;
  signal ovf1_carry_n_0 : STD_LOGIC;
  signal ovf1_carry_n_1 : STD_LOGIC;
  signal ovf1_carry_n_2 : STD_LOGIC;
  signal ovf1_carry_n_3 : STD_LOGIC;
  signal \ovf2_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_n_0\ : STD_LOGIC;
  signal \ovf2_carry__0_n_1\ : STD_LOGIC;
  signal \ovf2_carry__0_n_2\ : STD_LOGIC;
  signal \ovf2_carry__0_n_3\ : STD_LOGIC;
  signal \ovf2_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_n_0\ : STD_LOGIC;
  signal \ovf2_carry__1_n_1\ : STD_LOGIC;
  signal \ovf2_carry__1_n_2\ : STD_LOGIC;
  signal \ovf2_carry__1_n_3\ : STD_LOGIC;
  signal \ovf2_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \ovf2_carry__2_i_2_n_0\ : STD_LOGIC;
  signal ovf2_carry_i_1_n_0 : STD_LOGIC;
  signal ovf2_carry_i_2_n_0 : STD_LOGIC;
  signal ovf2_carry_i_3_n_0 : STD_LOGIC;
  signal ovf2_carry_i_4_n_0 : STD_LOGIC;
  signal ovf2_carry_i_5_n_0 : STD_LOGIC;
  signal ovf2_carry_i_6_n_0 : STD_LOGIC;
  signal ovf2_carry_i_7_n_0 : STD_LOGIC;
  signal ovf2_carry_i_8_n_0 : STD_LOGIC;
  signal ovf2_carry_n_0 : STD_LOGIC;
  signal ovf2_carry_n_1 : STD_LOGIC;
  signal ovf2_carry_n_2 : STD_LOGIC;
  signal ovf2_carry_n_3 : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__0_n_0\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__0_n_1\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__0_n_2\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__0_n_3\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__1_n_0\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__1_n_1\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__1_n_2\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry__1_n_3\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry_n_0\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry_n_1\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry_n_2\ : STD_LOGIC;
  signal \ovf2_inferred__0/i__carry_n_3\ : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 14 );
  signal \pos0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \pos0_carry__0_n_3\ : STD_LOGIC;
  signal pos0_carry_i_10_n_0 : STD_LOGIC;
  signal pos0_carry_i_11_n_0 : STD_LOGIC;
  signal pos0_carry_i_12_n_0 : STD_LOGIC;
  signal pos0_carry_i_13_n_0 : STD_LOGIC;
  signal pos0_carry_i_14_n_0 : STD_LOGIC;
  signal pos0_carry_i_15_n_0 : STD_LOGIC;
  signal pos0_carry_i_16_n_0 : STD_LOGIC;
  signal pos0_carry_i_17_n_0 : STD_LOGIC;
  signal pos0_carry_i_18_n_0 : STD_LOGIC;
  signal pos0_carry_i_1_n_0 : STD_LOGIC;
  signal pos0_carry_i_2_n_0 : STD_LOGIC;
  signal pos0_carry_i_3_n_0 : STD_LOGIC;
  signal pos0_carry_i_4_n_0 : STD_LOGIC;
  signal pos0_carry_i_5_n_2 : STD_LOGIC;
  signal pos0_carry_i_5_n_3 : STD_LOGIC;
  signal pos0_carry_i_6_n_0 : STD_LOGIC;
  signal pos0_carry_i_6_n_1 : STD_LOGIC;
  signal pos0_carry_i_6_n_2 : STD_LOGIC;
  signal pos0_carry_i_6_n_3 : STD_LOGIC;
  signal pos0_carry_i_7_n_0 : STD_LOGIC;
  signal pos0_carry_i_7_n_1 : STD_LOGIC;
  signal pos0_carry_i_7_n_2 : STD_LOGIC;
  signal pos0_carry_i_7_n_3 : STD_LOGIC;
  signal pos0_carry_i_8_n_0 : STD_LOGIC;
  signal pos0_carry_i_9_n_0 : STD_LOGIC;
  signal pos0_carry_n_0 : STD_LOGIC;
  signal pos0_carry_n_1 : STD_LOGIC;
  signal pos0_carry_n_2 : STD_LOGIC;
  signal pos0_carry_n_3 : STD_LOGIC;
  signal pos1 : STD_LOGIC_VECTOR ( 12 downto 1 );
  signal \pos[0]_i_1_n_0\ : STD_LOGIC;
  signal \pos[0]_i_2_n_0\ : STD_LOGIC;
  signal \pos[0]_i_4_n_0\ : STD_LOGIC;
  signal \pos[0]_i_5_n_0\ : STD_LOGIC;
  signal \pos[0]_i_6_n_0\ : STD_LOGIC;
  signal \pos[0]_i_7_n_0\ : STD_LOGIC;
  signal pos_reg : STD_LOGIC_VECTOR ( 12 downto 0 );
  signal \pos_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \pos_reg[0]_i_3_n_1\ : STD_LOGIC;
  signal \pos_reg[0]_i_3_n_2\ : STD_LOGIC;
  signal \pos_reg[0]_i_3_n_3\ : STD_LOGIC;
  signal \pos_reg[0]_i_3_n_4\ : STD_LOGIC;
  signal \pos_reg[0]_i_3_n_5\ : STD_LOGIC;
  signal \pos_reg[0]_i_3_n_6\ : STD_LOGIC;
  signal \pos_reg[0]_i_3_n_7\ : STD_LOGIC;
  signal \pos_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \pos_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \pos_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal sat161 : STD_LOGIC;
  signal sat1610_in : STD_LOGIC;
  signal sat1611_in : STD_LOGIC;
  signal sat1612_in : STD_LOGIC;
  signal sat16_return : STD_LOGIC_VECTOR ( 13 downto 0 );
  signal sat_i_1_n_0 : STD_LOGIC;
  signal sat_i_2_n_0 : STD_LOGIC;
  signal \skip_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \skip_cnt[0]_i_3_n_0\ : STD_LOGIC;
  signal \skip_cnt[0]_i_4_n_0\ : STD_LOGIC;
  signal \skip_cnt[0]_i_5_n_0\ : STD_LOGIC;
  signal \skip_cnt[0]_i_6_n_0\ : STD_LOGIC;
  signal \skip_cnt[0]_i_7_n_0\ : STD_LOGIC;
  signal \skip_cnt[0]_i_8_n_0\ : STD_LOGIC;
  signal \skip_cnt[12]_i_2_n_0\ : STD_LOGIC;
  signal \skip_cnt[12]_i_3_n_0\ : STD_LOGIC;
  signal \skip_cnt[12]_i_4_n_0\ : STD_LOGIC;
  signal \skip_cnt[12]_i_5_n_0\ : STD_LOGIC;
  signal \skip_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \skip_cnt[4]_i_3_n_0\ : STD_LOGIC;
  signal \skip_cnt[4]_i_4_n_0\ : STD_LOGIC;
  signal \skip_cnt[4]_i_5_n_0\ : STD_LOGIC;
  signal \skip_cnt[8]_i_2_n_0\ : STD_LOGIC;
  signal \skip_cnt[8]_i_3_n_0\ : STD_LOGIC;
  signal \skip_cnt[8]_i_4_n_0\ : STD_LOGIC;
  signal \skip_cnt[8]_i_5_n_0\ : STD_LOGIC;
  signal skip_cnt_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \skip_cnt_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \skip_cnt_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \skip_cnt_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \skip_cnt_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \skip_cnt_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \skip_cnt_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \skip_cnt_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \skip_cnt_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \skip_cnt_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \skip_cnt_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \skip_cnt_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \skip_cnt_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \skip_cnt_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \skip_cnt_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \skip_cnt_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \skip_cnt_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \skip_cnt_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \^sym_count\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sym_count[31]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count[3]_i_2_n_0\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_4\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_5\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_6\ : STD_LOGIC;
  signal \sym_count_reg[11]_i_1_n_7\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \sym_count_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_4\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_5\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_6\ : STD_LOGIC;
  signal \sym_count_reg[19]_i_1_n_7\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_4\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_5\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_6\ : STD_LOGIC;
  signal \sym_count_reg[23]_i_1_n_7\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_1\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_2\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_3\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_4\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_5\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_6\ : STD_LOGIC;
  signal \sym_count_reg[27]_i_1_n_7\ : STD_LOGIC;
  signal \sym_count_reg[31]_i_2_n_1\ : STD_LOGIC;
  signal \sym_count_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \sym_count_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \sym_count_reg[31]_i_2_n_4\ : STD_LOGIC;
  signal \sym_count_reg[31]_i_2_n_5\ : STD_LOGIC;
  signal \sym_count_reg[31]_i_2_n_6\ : STD_LOGIC;
  signal \sym_count_reg[31]_i_2_n_7\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_4\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_5\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_6\ : STD_LOGIC;
  signal \sym_count_reg[3]_i_1_n_7\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \sym_count_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \NLW_acc_i0__0_carry__8_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_acc_q0__0_carry__8_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_d_i0_carry__8_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_d_q0_carry__8_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_m_axis_tvalid0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_m_axis_tvalid0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_m_axis_tvalid0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_ovf0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf0_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_ovf0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_ovf1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf1_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf1_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_ovf1_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_ovf2_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf2_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf2_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf2_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_ovf2_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf2_inferred__0/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf2_inferred__0/i__carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf2_inferred__0/i__carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_ovf2_inferred__0/i__carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_ovf2_inferred__0/i__carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_pos0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pos0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_pos0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_pos0_carry_i_5_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 2 to 2 );
  signal NLW_pos0_carry_i_5_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_pos_reg[12]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pos_reg[12]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_skip_cnt_reg[12]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_sym_count_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \acc_i0__0_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__2\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \acc_i0__0_carry__2_i_12\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__2_i_9\ : label is "soft_lutpair9";
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__3\ : label is 35;
  attribute HLUTNM : string;
  attribute HLUTNM of \acc_i0__0_carry__3_i_1\ : label is "lutpair3";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_10\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_11\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_12\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_17\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_18\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_19\ : label is "soft_lutpair1";
  attribute HLUTNM of \acc_i0__0_carry__3_i_2\ : label is "lutpair2";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_20\ : label is "soft_lutpair3";
  attribute HLUTNM of \acc_i0__0_carry__3_i_3\ : label is "lutpair1";
  attribute HLUTNM of \acc_i0__0_carry__3_i_5\ : label is "lutpair4";
  attribute HLUTNM of \acc_i0__0_carry__3_i_6\ : label is "lutpair3";
  attribute HLUTNM of \acc_i0__0_carry__3_i_7\ : label is "lutpair2";
  attribute HLUTNM of \acc_i0__0_carry__3_i_8\ : label is "lutpair1";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__3_i_9\ : label is "soft_lutpair11";
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__4\ : label is 35;
  attribute HLUTNM of \acc_i0__0_carry__4_i_1\ : label is "lutpair7";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__4_i_10\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__4_i_11\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__4_i_12\ : label is "soft_lutpair13";
  attribute HLUTNM of \acc_i0__0_carry__4_i_2\ : label is "lutpair6";
  attribute HLUTNM of \acc_i0__0_carry__4_i_3\ : label is "lutpair5";
  attribute HLUTNM of \acc_i0__0_carry__4_i_4\ : label is "lutpair4";
  attribute HLUTNM of \acc_i0__0_carry__4_i_5\ : label is "lutpair8";
  attribute HLUTNM of \acc_i0__0_carry__4_i_6\ : label is "lutpair7";
  attribute HLUTNM of \acc_i0__0_carry__4_i_7\ : label is "lutpair6";
  attribute HLUTNM of \acc_i0__0_carry__4_i_8\ : label is "lutpair5";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__4_i_9\ : label is "soft_lutpair13";
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__5\ : label is 35;
  attribute HLUTNM of \acc_i0__0_carry__5_i_1\ : label is "lutpair11";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_10\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_11\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_12\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_17\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_18\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_19\ : label is "soft_lutpair1";
  attribute HLUTNM of \acc_i0__0_carry__5_i_2\ : label is "lutpair10";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_20\ : label is "soft_lutpair3";
  attribute HLUTNM of \acc_i0__0_carry__5_i_3\ : label is "lutpair9";
  attribute HLUTNM of \acc_i0__0_carry__5_i_4\ : label is "lutpair8";
  attribute HLUTNM of \acc_i0__0_carry__5_i_5\ : label is "lutpair12";
  attribute HLUTNM of \acc_i0__0_carry__5_i_6\ : label is "lutpair11";
  attribute HLUTNM of \acc_i0__0_carry__5_i_7\ : label is "lutpair10";
  attribute HLUTNM of \acc_i0__0_carry__5_i_8\ : label is "lutpair9";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__5_i_9\ : label is "soft_lutpair15";
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__6\ : label is 35;
  attribute HLUTNM of \acc_i0__0_carry__6_i_1\ : label is "lutpair15";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__6_i_10\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__6_i_11\ : label is "soft_lutpair16";
  attribute HLUTNM of \acc_i0__0_carry__6_i_2\ : label is "lutpair14";
  attribute HLUTNM of \acc_i0__0_carry__6_i_3\ : label is "lutpair13";
  attribute HLUTNM of \acc_i0__0_carry__6_i_4\ : label is "lutpair12";
  attribute HLUTNM of \acc_i0__0_carry__6_i_5\ : label is "lutpair16";
  attribute HLUTNM of \acc_i0__0_carry__6_i_6\ : label is "lutpair15";
  attribute HLUTNM of \acc_i0__0_carry__6_i_7\ : label is "lutpair14";
  attribute HLUTNM of \acc_i0__0_carry__6_i_8\ : label is "lutpair13";
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__7\ : label is 35;
  attribute HLUTNM of \acc_i0__0_carry__7_i_1\ : label is "lutpair19";
  attribute HLUTNM of \acc_i0__0_carry__7_i_2\ : label is "lutpair18";
  attribute HLUTNM of \acc_i0__0_carry__7_i_3\ : label is "lutpair17";
  attribute HLUTNM of \acc_i0__0_carry__7_i_4\ : label is "lutpair16";
  attribute HLUTNM of \acc_i0__0_carry__7_i_5\ : label is "lutpair20";
  attribute HLUTNM of \acc_i0__0_carry__7_i_6\ : label is "lutpair19";
  attribute HLUTNM of \acc_i0__0_carry__7_i_7\ : label is "lutpair18";
  attribute HLUTNM of \acc_i0__0_carry__7_i_8\ : label is "lutpair17";
  attribute ADDER_THRESHOLD of \acc_i0__0_carry__8\ : label is 35;
  attribute HLUTNM of \acc_i0__0_carry__8_i_1\ : label is "lutpair22";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__8_i_10\ : label is "soft_lutpair17";
  attribute HLUTNM of \acc_i0__0_carry__8_i_2\ : label is "lutpair21";
  attribute HLUTNM of \acc_i0__0_carry__8_i_3\ : label is "lutpair20";
  attribute HLUTNM of \acc_i0__0_carry__8_i_6\ : label is "lutpair22";
  attribute HLUTNM of \acc_i0__0_carry__8_i_7\ : label is "lutpair21";
  attribute SOFT_HLUTNM of \acc_i0__0_carry__8_i_8\ : label is "soft_lutpair17";
  attribute HLUTNM of \acc_i0__0_carry_i_3\ : label is "lutpair0";
  attribute HLUTNM of \acc_i0__0_carry_i_8\ : label is "lutpair0";
  attribute ADDER_THRESHOLD of \acc_q0__0_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__2\ : label is 35;
  attribute SOFT_HLUTNM of \acc_q0__0_carry__2_i_12\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__2_i_9\ : label is "soft_lutpair18";
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__3\ : label is 35;
  attribute HLUTNM of \acc_q0__0_carry__3_i_1\ : label is "lutpair26";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_10\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_11\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_12\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_17\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_18\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_19\ : label is "soft_lutpair5";
  attribute HLUTNM of \acc_q0__0_carry__3_i_2\ : label is "lutpair25";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_20\ : label is "soft_lutpair7";
  attribute HLUTNM of \acc_q0__0_carry__3_i_3\ : label is "lutpair24";
  attribute HLUTNM of \acc_q0__0_carry__3_i_5\ : label is "lutpair27";
  attribute HLUTNM of \acc_q0__0_carry__3_i_6\ : label is "lutpair26";
  attribute HLUTNM of \acc_q0__0_carry__3_i_7\ : label is "lutpair25";
  attribute HLUTNM of \acc_q0__0_carry__3_i_8\ : label is "lutpair24";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__3_i_9\ : label is "soft_lutpair20";
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__4\ : label is 35;
  attribute HLUTNM of \acc_q0__0_carry__4_i_1\ : label is "lutpair30";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__4_i_10\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__4_i_11\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__4_i_12\ : label is "soft_lutpair22";
  attribute HLUTNM of \acc_q0__0_carry__4_i_2\ : label is "lutpair29";
  attribute HLUTNM of \acc_q0__0_carry__4_i_3\ : label is "lutpair28";
  attribute HLUTNM of \acc_q0__0_carry__4_i_4\ : label is "lutpair27";
  attribute HLUTNM of \acc_q0__0_carry__4_i_5\ : label is "lutpair31";
  attribute HLUTNM of \acc_q0__0_carry__4_i_6\ : label is "lutpair30";
  attribute HLUTNM of \acc_q0__0_carry__4_i_7\ : label is "lutpair29";
  attribute HLUTNM of \acc_q0__0_carry__4_i_8\ : label is "lutpair28";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__4_i_9\ : label is "soft_lutpair22";
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__5\ : label is 35;
  attribute HLUTNM of \acc_q0__0_carry__5_i_1\ : label is "lutpair34";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_10\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_11\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_12\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_17\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_18\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_19\ : label is "soft_lutpair5";
  attribute HLUTNM of \acc_q0__0_carry__5_i_2\ : label is "lutpair33";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_20\ : label is "soft_lutpair7";
  attribute HLUTNM of \acc_q0__0_carry__5_i_3\ : label is "lutpair32";
  attribute HLUTNM of \acc_q0__0_carry__5_i_4\ : label is "lutpair31";
  attribute HLUTNM of \acc_q0__0_carry__5_i_5\ : label is "lutpair35";
  attribute HLUTNM of \acc_q0__0_carry__5_i_6\ : label is "lutpair34";
  attribute HLUTNM of \acc_q0__0_carry__5_i_7\ : label is "lutpair33";
  attribute HLUTNM of \acc_q0__0_carry__5_i_8\ : label is "lutpair32";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__5_i_9\ : label is "soft_lutpair24";
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__6\ : label is 35;
  attribute HLUTNM of \acc_q0__0_carry__6_i_1\ : label is "lutpair38";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__6_i_10\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__6_i_11\ : label is "soft_lutpair25";
  attribute HLUTNM of \acc_q0__0_carry__6_i_2\ : label is "lutpair37";
  attribute HLUTNM of \acc_q0__0_carry__6_i_3\ : label is "lutpair36";
  attribute HLUTNM of \acc_q0__0_carry__6_i_4\ : label is "lutpair35";
  attribute HLUTNM of \acc_q0__0_carry__6_i_5\ : label is "lutpair39";
  attribute HLUTNM of \acc_q0__0_carry__6_i_6\ : label is "lutpair38";
  attribute HLUTNM of \acc_q0__0_carry__6_i_7\ : label is "lutpair37";
  attribute HLUTNM of \acc_q0__0_carry__6_i_8\ : label is "lutpair36";
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__7\ : label is 35;
  attribute HLUTNM of \acc_q0__0_carry__7_i_1\ : label is "lutpair42";
  attribute HLUTNM of \acc_q0__0_carry__7_i_2\ : label is "lutpair41";
  attribute HLUTNM of \acc_q0__0_carry__7_i_3\ : label is "lutpair40";
  attribute HLUTNM of \acc_q0__0_carry__7_i_4\ : label is "lutpair39";
  attribute HLUTNM of \acc_q0__0_carry__7_i_5\ : label is "lutpair43";
  attribute HLUTNM of \acc_q0__0_carry__7_i_6\ : label is "lutpair42";
  attribute HLUTNM of \acc_q0__0_carry__7_i_7\ : label is "lutpair41";
  attribute HLUTNM of \acc_q0__0_carry__7_i_8\ : label is "lutpair40";
  attribute ADDER_THRESHOLD of \acc_q0__0_carry__8\ : label is 35;
  attribute HLUTNM of \acc_q0__0_carry__8_i_1\ : label is "lutpair45";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__8_i_10\ : label is "soft_lutpair26";
  attribute HLUTNM of \acc_q0__0_carry__8_i_2\ : label is "lutpair44";
  attribute HLUTNM of \acc_q0__0_carry__8_i_3\ : label is "lutpair43";
  attribute HLUTNM of \acc_q0__0_carry__8_i_6\ : label is "lutpair45";
  attribute HLUTNM of \acc_q0__0_carry__8_i_7\ : label is "lutpair44";
  attribute SOFT_HLUTNM of \acc_q0__0_carry__8_i_8\ : label is "soft_lutpair26";
  attribute HLUTNM of \acc_q0__0_carry_i_3\ : label is "lutpair23";
  attribute HLUTNM of \acc_q0__0_carry_i_8\ : label is "lutpair23";
  attribute ADDER_THRESHOLD of d_i0_carry : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__7\ : label is 35;
  attribute ADDER_THRESHOLD of \d_i0_carry__8\ : label is 35;
  attribute ADDER_THRESHOLD of d_q0_carry : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__7\ : label is 35;
  attribute ADDER_THRESHOLD of \d_q0_carry__8\ : label is 35;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of m_axis_tvalid0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \m_axis_tvalid0_carry__0\ : label is 11;
  attribute SOFT_HLUTNM of m_axis_tvalid_i_1 : label is "soft_lutpair8";
  attribute COMPARATOR_THRESHOLD of ovf0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf0_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf0_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf0_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of ovf1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf1_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf1_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf1_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of ovf2_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf2_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf2_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf2_carry__2\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf2_inferred__0/i__carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf2_inferred__0/i__carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf2_inferred__0/i__carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \ovf2_inferred__0/i__carry__2\ : label is 11;
  attribute ADDER_THRESHOLD of \pos_reg[0]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \pos_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pos_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \pos_reg[8]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of s_axis_tready_INST_0 : label is "soft_lutpair8";
  attribute ADDER_THRESHOLD of \skip_cnt_reg[0]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \skip_cnt_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \skip_cnt_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \skip_cnt_reg[8]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[19]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[23]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[27]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[31]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[3]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sym_count_reg[7]_i_1\ : label is 35;
begin
  m_axis_tlast <= \^m_axis_tlast\;
  m_axis_tvalid_reg_0 <= \^m_axis_tvalid_reg_0\;
  sym_count(31 downto 0) <= \^sym_count\(31 downto 0);
\acc_i0__0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \acc_i0__0_carry_n_0\,
      CO(2) => \acc_i0__0_carry_n_1\,
      CO(1) => \acc_i0__0_carry_n_2\,
      CO(0) => \acc_i0__0_carry_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry_i_1_n_0\,
      DI(2) => \acc_i0__0_carry_i_2_n_0\,
      DI(1) => \acc_i0__0_carry_i_3_n_0\,
      DI(0) => \acc_i0__0_carry_i_4_n_0\,
      O(3) => \acc_i0__0_carry_n_4\,
      O(2) => \acc_i0__0_carry_n_5\,
      O(1) => \acc_i0__0_carry_n_6\,
      O(0) => \acc_i0__0_carry_n_7\,
      S(3) => \acc_i0__0_carry_i_5_n_0\,
      S(2) => \acc_i0__0_carry_i_6_n_0\,
      S(1) => \acc_i0__0_carry_i_7_n_0\,
      S(0) => \acc_i0__0_carry_i_8_n_0\
    );
\acc_i0__0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry_n_0\,
      CO(3) => \acc_i0__0_carry__0_n_0\,
      CO(2) => \acc_i0__0_carry__0_n_1\,
      CO(1) => \acc_i0__0_carry__0_n_2\,
      CO(0) => \acc_i0__0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__0_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__0_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__0_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__0_i_4_n_0\,
      O(3) => \acc_i0__0_carry__0_n_4\,
      O(2) => \acc_i0__0_carry__0_n_5\,
      O(1) => \acc_i0__0_carry__0_n_6\,
      O(0) => \acc_i0__0_carry__0_n_7\,
      S(3) => \acc_i0__0_carry__0_i_5_n_0\,
      S(2) => \acc_i0__0_carry__0_i_6_n_0\,
      S(1) => \acc_i0__0_carry__0_i_7_n_0\,
      S(0) => \acc_i0__0_carry__0_i_8_n_0\
    );
\acc_i0__0_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_10_n_0\,
      I3 => acc_i(6),
      I4 => s_axis_tdata(6),
      O => \acc_i0__0_carry__0_i_1_n_0\
    );
\acc_i0__0_carry__0_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry_i_23_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry_i_16_n_0\,
      I5 => \acc_i0__0_carry__0_i_15_n_0\,
      O => \acc_i0__0_carry__0_i_10_n_0\
    );
\acc_i0__0_carry__0_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry_i_19_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry_i_18_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry_i_20_n_0\,
      I5 => \acc_i0__0_carry__0_i_13_n_0\,
      O => \acc_i0__0_carry__0_i_11_n_0\
    );
\acc_i0__0_carry__0_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry_i_16_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__0_i_15_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry_i_23_n_0\,
      I5 => \acc_i0__0_carry__0_i_16_n_0\,
      O => \acc_i0__0_carry__0_i_12_n_0\
    );
\acc_i0__0_carry__0_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_i(35),
      I1 => acc_i(19),
      I2 => dc_shift(3),
      I3 => acc_i(27),
      I4 => dc_shift(4),
      I5 => acc_i(11),
      O => \acc_i0__0_carry__0_i_13_n_0\
    );
\acc_i0__0_carry__0_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_i(37),
      I1 => acc_i(21),
      I2 => dc_shift(3),
      I3 => acc_i(29),
      I4 => dc_shift(4),
      I5 => acc_i(13),
      O => \acc_i0__0_carry__0_i_14_n_0\
    );
\acc_i0__0_carry__0_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_i(36),
      I1 => acc_i(20),
      I2 => dc_shift(3),
      I3 => acc_i(28),
      I4 => dc_shift(4),
      I5 => acc_i(12),
      O => \acc_i0__0_carry__0_i_15_n_0\
    );
\acc_i0__0_carry__0_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_i(38),
      I1 => acc_i(22),
      I2 => dc_shift(3),
      I3 => acc_i(30),
      I4 => dc_shift(4),
      I5 => acc_i(14),
      O => \acc_i0__0_carry__0_i_16_n_0\
    );
\acc_i0__0_carry__0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_11_n_0\,
      I3 => acc_i(5),
      I4 => s_axis_tdata(5),
      O => \acc_i0__0_carry__0_i_2_n_0\
    );
\acc_i0__0_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry_i_12_n_0\,
      I3 => acc_i(4),
      I4 => s_axis_tdata(4),
      O => \acc_i0__0_carry__0_i_3_n_0\
    );
\acc_i0__0_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE2E200"
    )
        port map (
      I0 => \acc_i0__0_carry_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry_i_12_n_0\,
      I3 => acc_i(3),
      I4 => s_axis_tdata(3),
      O => \acc_i0__0_carry__0_i_4_n_0\
    );
\acc_i0__0_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_9_n_0\,
      I3 => \acc_i0__0_carry__0_i_1_n_0\,
      I4 => s_axis_tdata(7),
      I5 => acc_i(7),
      O => \acc_i0__0_carry__0_i_5_n_0\
    );
\acc_i0__0_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_10_n_0\,
      I3 => \acc_i0__0_carry__0_i_2_n_0\,
      I4 => s_axis_tdata(6),
      I5 => acc_i(6),
      O => \acc_i0__0_carry__0_i_6_n_0\
    );
\acc_i0__0_carry__0_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_11_n_0\,
      I3 => \acc_i0__0_carry__0_i_3_n_0\,
      I4 => s_axis_tdata(5),
      I5 => acc_i(5),
      O => \acc_i0__0_carry__0_i_7_n_0\
    );
\acc_i0__0_carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry_i_12_n_0\,
      I3 => \acc_i0__0_carry__0_i_4_n_0\,
      I4 => s_axis_tdata(4),
      I5 => acc_i(4),
      O => \acc_i0__0_carry__0_i_8_n_0\
    );
\acc_i0__0_carry__0_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry_i_20_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__0_i_13_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry_i_18_n_0\,
      I5 => \acc_i0__0_carry__0_i_14_n_0\,
      O => \acc_i0__0_carry__0_i_9_n_0\
    );
\acc_i0__0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__0_n_0\,
      CO(3) => \acc_i0__0_carry__1_n_0\,
      CO(2) => \acc_i0__0_carry__1_n_1\,
      CO(1) => \acc_i0__0_carry__1_n_2\,
      CO(0) => \acc_i0__0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__1_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__1_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__1_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__1_i_4_n_0\,
      O(3) => \acc_i0__0_carry__1_n_4\,
      O(2) => \acc_i0__0_carry__1_n_5\,
      O(1) => \acc_i0__0_carry__1_n_6\,
      O(0) => \acc_i0__0_carry__1_n_7\,
      S(3) => \acc_i0__0_carry__1_i_5_n_0\,
      S(2) => \acc_i0__0_carry__1_i_6_n_0\,
      S(1) => \acc_i0__0_carry__1_i_7_n_0\,
      S(0) => \acc_i0__0_carry__1_i_8_n_0\
    );
\acc_i0__0_carry__1_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_10_n_0\,
      I3 => acc_i(10),
      I4 => s_axis_tdata(10),
      O => \acc_i0__0_carry__1_i_1_n_0\
    );
\acc_i0__0_carry__1_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry_i_23_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__0_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry__0_i_15_n_0\,
      I5 => \acc_i0__0_carry__1_i_15_n_0\,
      O => \acc_i0__0_carry__1_i_10_n_0\
    );
\acc_i0__0_carry__1_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry_i_18_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__0_i_14_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry__0_i_13_n_0\,
      I5 => \acc_i0__0_carry__1_i_13_n_0\,
      O => \acc_i0__0_carry__1_i_11_n_0\
    );
\acc_i0__0_carry__1_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_15_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__1_i_15_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry__0_i_16_n_0\,
      I5 => \acc_i0__0_carry__1_i_16_n_0\,
      O => \acc_i0__0_carry__1_i_12_n_0\
    );
\acc_i0__0_carry__1_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(23),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(31),
      I4 => dc_shift(4),
      I5 => acc_i(15),
      O => \acc_i0__0_carry__1_i_13_n_0\
    );
\acc_i0__0_carry__1_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(25),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(33),
      I4 => dc_shift(4),
      I5 => acc_i(17),
      O => \acc_i0__0_carry__1_i_14_n_0\
    );
\acc_i0__0_carry__1_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(24),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(32),
      I4 => dc_shift(4),
      I5 => acc_i(16),
      O => \acc_i0__0_carry__1_i_15_n_0\
    );
\acc_i0__0_carry__1_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(26),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(34),
      I4 => dc_shift(4),
      I5 => acc_i(18),
      O => \acc_i0__0_carry__1_i_16_n_0\
    );
\acc_i0__0_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_11_n_0\,
      I3 => acc_i(9),
      I4 => s_axis_tdata(9),
      O => \acc_i0__0_carry__1_i_2_n_0\
    );
\acc_i0__0_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_12_n_0\,
      I3 => acc_i(8),
      I4 => s_axis_tdata(8),
      O => \acc_i0__0_carry__1_i_3_n_0\
    );
\acc_i0__0_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_9_n_0\,
      I3 => acc_i(7),
      I4 => s_axis_tdata(7),
      O => \acc_i0__0_carry__1_i_4_n_0\
    );
\acc_i0__0_carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_9_n_0\,
      I3 => \acc_i0__0_carry__1_i_1_n_0\,
      I4 => s_axis_tdata(11),
      I5 => acc_i(11),
      O => \acc_i0__0_carry__1_i_5_n_0\
    );
\acc_i0__0_carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_10_n_0\,
      I3 => \acc_i0__0_carry__1_i_2_n_0\,
      I4 => s_axis_tdata(10),
      I5 => acc_i(10),
      O => \acc_i0__0_carry__1_i_6_n_0\
    );
\acc_i0__0_carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_11_n_0\,
      I3 => \acc_i0__0_carry__1_i_3_n_0\,
      I4 => s_axis_tdata(9),
      I5 => acc_i(9),
      O => \acc_i0__0_carry__1_i_7_n_0\
    );
\acc_i0__0_carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_12_n_0\,
      I3 => \acc_i0__0_carry__1_i_4_n_0\,
      I4 => s_axis_tdata(8),
      I5 => acc_i(8),
      O => \acc_i0__0_carry__1_i_8_n_0\
    );
\acc_i0__0_carry__1_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_13_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__1_i_13_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry__0_i_14_n_0\,
      I5 => \acc_i0__0_carry__1_i_14_n_0\,
      O => \acc_i0__0_carry__1_i_9_n_0\
    );
\acc_i0__0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__1_n_0\,
      CO(3) => \acc_i0__0_carry__2_n_0\,
      CO(2) => \acc_i0__0_carry__2_n_1\,
      CO(1) => \acc_i0__0_carry__2_n_2\,
      CO(0) => \acc_i0__0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__2_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__2_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__2_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__2_i_4_n_0\,
      O(3) => \acc_i0__0_carry__2_n_4\,
      O(2) => \acc_i0__0_carry__2_n_5\,
      O(1) => \acc_i0__0_carry__2_n_6\,
      O(0) => \acc_i0__0_carry__2_n_7\,
      S(3) => \acc_i0__0_carry__2_i_5_n_0\,
      S(2) => \acc_i0__0_carry__2_i_6_n_0\,
      S(1) => \acc_i0__0_carry__2_i_7_n_0\,
      S(0) => \acc_i0__0_carry__2_i_8_n_0\
    );
\acc_i0__0_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => acc_i(15),
      I1 => s_axis_tdata(15),
      I2 => \acc_i0__0_carry__2_i_9_n_0\,
      O => \acc_i0__0_carry__2_i_1_n_0\
    );
\acc_i0__0_carry__2_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_16_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__1_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry__1_i_15_n_0\,
      I5 => \acc_i0__0_carry__2_i_13_n_0\,
      O => \acc_i0__0_carry__2_i_10_n_0\
    );
\acc_i0__0_carry__2_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry__1_i_14_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry__1_i_13_n_0\,
      I5 => \acc_i0__0_carry__2_i_14_n_0\,
      O => \acc_i0__0_carry__2_i_11_n_0\
    );
\acc_i0__0_carry__2_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"74"
    )
        port map (
      I0 => \d_i0_carry__2_i_7_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__2_i_10_n_0\,
      O => \acc_i0__0_carry__2_i_12_n_0\
    );
\acc_i0__0_carry__2_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(28),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(36),
      I4 => dc_shift(4),
      I5 => acc_i(20),
      O => \acc_i0__0_carry__2_i_13_n_0\
    );
\acc_i0__0_carry__2_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(27),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(35),
      I4 => dc_shift(4),
      I5 => acc_i(19),
      O => \acc_i0__0_carry__2_i_14_n_0\
    );
\acc_i0__0_carry__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__2_i_11_n_0\,
      I3 => acc_i(13),
      I4 => s_axis_tdata(13),
      O => \acc_i0__0_carry__2_i_2_n_0\
    );
\acc_i0__0_carry__2_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_12_n_0\,
      I3 => acc_i(12),
      I4 => s_axis_tdata(12),
      O => \acc_i0__0_carry__2_i_3_n_0\
    );
\acc_i0__0_carry__2_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_9_n_0\,
      I3 => acc_i(11),
      I4 => s_axis_tdata(11),
      O => \acc_i0__0_carry__2_i_4_n_0\
    );
\acc_i0__0_carry__2_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9696966996696969"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_9_n_0\,
      I1 => s_axis_tdata(15),
      I2 => acc_i(15),
      I3 => s_axis_tdata(14),
      I4 => acc_i(14),
      I5 => \acc_i0__0_carry__2_i_12_n_0\,
      O => \acc_i0__0_carry__2_i_5_n_0\
    );
\acc_i0__0_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_2_n_0\,
      I1 => s_axis_tdata(14),
      I2 => acc_i(14),
      I3 => \acc_i0__0_carry__2_i_12_n_0\,
      O => \acc_i0__0_carry__2_i_6_n_0\
    );
\acc_i0__0_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__2_i_11_n_0\,
      I3 => \acc_i0__0_carry__2_i_3_n_0\,
      I4 => s_axis_tdata(13),
      I5 => acc_i(13),
      O => \acc_i0__0_carry__2_i_7_n_0\
    );
\acc_i0__0_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_12_n_0\,
      I3 => \acc_i0__0_carry__2_i_4_n_0\,
      I4 => s_axis_tdata(12),
      I5 => acc_i(12),
      O => \acc_i0__0_carry__2_i_8_n_0\
    );
\acc_i0__0_carry__2_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \d_i0_carry__2_i_6_n_0\,
      I1 => dc_shift(0),
      I2 => \d_i0_carry__2_i_7_n_0\,
      O => \acc_i0__0_carry__2_i_9_n_0\
    );
\acc_i0__0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__2_n_0\,
      CO(3) => \acc_i0__0_carry__3_n_0\,
      CO(2) => \acc_i0__0_carry__3_n_1\,
      CO(1) => \acc_i0__0_carry__3_n_2\,
      CO(0) => \acc_i0__0_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__3_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__3_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__3_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__3_i_4_n_0\,
      O(3) => \acc_i0__0_carry__3_n_4\,
      O(2) => \acc_i0__0_carry__3_n_5\,
      O(1) => \acc_i0__0_carry__3_n_6\,
      O(0) => \acc_i0__0_carry__3_n_7\,
      S(3) => \acc_i0__0_carry__3_i_5_n_0\,
      S(2) => \acc_i0__0_carry__3_i_6_n_0\,
      S(1) => \acc_i0__0_carry__3_i_7_n_0\,
      S(0) => \acc_i0__0_carry__3_i_8_n_0\
    );
\acc_i0__0_carry__3_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_9_n_0\,
      I1 => acc_i(18),
      I2 => \acc_i0__0_carry__3_i_10_n_0\,
      I3 => acc_i(17),
      O => \acc_i0__0_carry__3_i_1_n_0\
    );
\acc_i0__0_carry__3_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_14_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__3_i_15_n_0\,
      O => \acc_i0__0_carry__3_i_10_n_0\
    );
\acc_i0__0_carry__3_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \d_i0_carry__2_i_6_n_0\,
      O => \acc_i0__0_carry__3_i_11_n_0\
    );
\acc_i0__0_carry__3_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__3_i_13_n_0\,
      O => \acc_i0__0_carry__3_i_12_n_0\
    );
\acc_i0__0_carry__3_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_17_n_0\,
      I1 => \d_i0_carry__2_i_9_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__3_i_18_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__2_i_14_n_0\,
      O => \acc_i0__0_carry__3_i_13_n_0\
    );
\acc_i0__0_carry__3_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_19_n_0\,
      I1 => \acc_i0__0_carry__2_i_13_n_0\,
      I2 => dc_shift(1),
      I3 => \d_i0_carry__2_i_8_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__1_i_16_n_0\,
      O => \acc_i0__0_carry__3_i_14_n_0\
    );
\acc_i0__0_carry__3_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_18_n_0\,
      I1 => \acc_i0__0_carry__2_i_14_n_0\,
      I2 => dc_shift(1),
      I3 => \d_i0_carry__2_i_9_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__1_i_14_n_0\,
      O => \acc_i0__0_carry__3_i_15_n_0\
    );
\acc_i0__0_carry__3_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_20_n_0\,
      I1 => \d_i0_carry__2_i_8_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__3_i_19_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__2_i_13_n_0\,
      O => \acc_i0__0_carry__3_i_16_n_0\
    );
\acc_i0__0_carry__3_i_17\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(33),
      I1 => dc_shift(3),
      I2 => acc_i(25),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__3_i_17_n_0\
    );
\acc_i0__0_carry__3_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(31),
      I1 => dc_shift(3),
      I2 => acc_i(23),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__3_i_18_n_0\
    );
\acc_i0__0_carry__3_i_19\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(32),
      I1 => dc_shift(3),
      I2 => acc_i(24),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__3_i_19_n_0\
    );
\acc_i0__0_carry__3_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_10_n_0\,
      I1 => acc_i(17),
      I2 => \acc_i0__0_carry__3_i_11_n_0\,
      I3 => acc_i(16),
      O => \acc_i0__0_carry__3_i_2_n_0\
    );
\acc_i0__0_carry__3_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(34),
      I1 => dc_shift(3),
      I2 => acc_i(26),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__3_i_20_n_0\
    );
\acc_i0__0_carry__3_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_11_n_0\,
      I1 => acc_i(16),
      I2 => s_axis_tdata(15),
      I3 => acc_i(15),
      O => \acc_i0__0_carry__3_i_3_n_0\
    );
\acc_i0__0_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => acc_i(15),
      I1 => s_axis_tdata(15),
      I2 => \acc_i0__0_carry__2_i_9_n_0\,
      O => \acc_i0__0_carry__3_i_4_n_0\
    );
\acc_i0__0_carry__3_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_12_n_0\,
      I1 => acc_i(19),
      I2 => \acc_i0__0_carry__3_i_9_n_0\,
      I3 => acc_i(18),
      I4 => \acc_i0__0_carry__3_i_1_n_0\,
      O => \acc_i0__0_carry__3_i_5_n_0\
    );
\acc_i0__0_carry__3_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_9_n_0\,
      I1 => acc_i(18),
      I2 => \acc_i0__0_carry__3_i_10_n_0\,
      I3 => acc_i(17),
      I4 => \acc_i0__0_carry__3_i_2_n_0\,
      O => \acc_i0__0_carry__3_i_6_n_0\
    );
\acc_i0__0_carry__3_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_10_n_0\,
      I1 => acc_i(17),
      I2 => \acc_i0__0_carry__3_i_11_n_0\,
      I3 => acc_i(16),
      I4 => \acc_i0__0_carry__3_i_3_n_0\,
      O => \acc_i0__0_carry__3_i_7_n_0\
    );
\acc_i0__0_carry__3_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_11_n_0\,
      I1 => acc_i(16),
      I2 => s_axis_tdata(15),
      I3 => acc_i(15),
      I4 => \acc_i0__0_carry__3_i_4_n_0\,
      O => \acc_i0__0_carry__3_i_8_n_0\
    );
\acc_i0__0_carry__3_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_13_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__3_i_14_n_0\,
      O => \acc_i0__0_carry__3_i_9_n_0\
    );
\acc_i0__0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__3_n_0\,
      CO(3) => \acc_i0__0_carry__4_n_0\,
      CO(2) => \acc_i0__0_carry__4_n_1\,
      CO(1) => \acc_i0__0_carry__4_n_2\,
      CO(0) => \acc_i0__0_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__4_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__4_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__4_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__4_i_4_n_0\,
      O(3) => \acc_i0__0_carry__4_n_4\,
      O(2) => \acc_i0__0_carry__4_n_5\,
      O(1) => \acc_i0__0_carry__4_n_6\,
      O(0) => \acc_i0__0_carry__4_n_7\,
      S(3) => \acc_i0__0_carry__4_i_5_n_0\,
      S(2) => \acc_i0__0_carry__4_i_6_n_0\,
      S(1) => \acc_i0__0_carry__4_i_7_n_0\,
      S(0) => \acc_i0__0_carry__4_i_8_n_0\
    );
\acc_i0__0_carry__4_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_9_n_0\,
      I1 => acc_i(22),
      I2 => \acc_i0__0_carry__4_i_10_n_0\,
      I3 => acc_i(21),
      O => \acc_i0__0_carry__4_i_1_n_0\
    );
\acc_i0__0_carry__4_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_14_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__4_i_15_n_0\,
      O => \acc_i0__0_carry__4_i_10_n_0\
    );
\acc_i0__0_carry__4_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__3_i_16_n_0\,
      O => \acc_i0__0_carry__4_i_11_n_0\
    );
\acc_i0__0_carry__4_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__4_i_13_n_0\,
      O => \acc_i0__0_carry__4_i_12_n_0\
    );
\acc_i0__0_carry__4_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_17_n_0\,
      I1 => \acc_i0__0_carry__3_i_17_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__4_i_18_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__3_i_18_n_0\,
      O => \acc_i0__0_carry__4_i_13_n_0\
    );
\acc_i0__0_carry__4_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_19_n_0\,
      I1 => \acc_i0__0_carry__3_i_19_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__3_i_20_n_0\,
      I4 => dc_shift(2),
      I5 => \d_i0_carry__2_i_8_n_0\,
      O => \acc_i0__0_carry__4_i_14_n_0\
    );
\acc_i0__0_carry__4_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_18_n_0\,
      I1 => \acc_i0__0_carry__3_i_18_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__3_i_17_n_0\,
      I4 => dc_shift(2),
      I5 => \d_i0_carry__2_i_9_n_0\,
      O => \acc_i0__0_carry__4_i_15_n_0\
    );
\acc_i0__0_carry__4_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_20_n_0\,
      I1 => \acc_i0__0_carry__3_i_20_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__4_i_19_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__3_i_19_n_0\,
      O => \acc_i0__0_carry__4_i_16_n_0\
    );
\acc_i0__0_carry__4_i_17\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(37),
      I1 => dc_shift(3),
      I2 => acc_i(29),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__4_i_17_n_0\
    );
\acc_i0__0_carry__4_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(35),
      I1 => dc_shift(3),
      I2 => acc_i(27),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__4_i_18_n_0\
    );
\acc_i0__0_carry__4_i_19\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(36),
      I1 => dc_shift(3),
      I2 => acc_i(28),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__4_i_19_n_0\
    );
\acc_i0__0_carry__4_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_10_n_0\,
      I1 => acc_i(21),
      I2 => \acc_i0__0_carry__4_i_11_n_0\,
      I3 => acc_i(20),
      O => \acc_i0__0_carry__4_i_2_n_0\
    );
\acc_i0__0_carry__4_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_i(38),
      I1 => dc_shift(3),
      I2 => acc_i(30),
      I3 => dc_shift(4),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__4_i_20_n_0\
    );
\acc_i0__0_carry__4_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_11_n_0\,
      I1 => acc_i(20),
      I2 => \acc_i0__0_carry__3_i_12_n_0\,
      I3 => acc_i(19),
      O => \acc_i0__0_carry__4_i_3_n_0\
    );
\acc_i0__0_carry__4_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_12_n_0\,
      I1 => acc_i(19),
      I2 => \acc_i0__0_carry__3_i_9_n_0\,
      I3 => acc_i(18),
      O => \acc_i0__0_carry__4_i_4_n_0\
    );
\acc_i0__0_carry__4_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_12_n_0\,
      I1 => acc_i(23),
      I2 => \acc_i0__0_carry__4_i_9_n_0\,
      I3 => acc_i(22),
      I4 => \acc_i0__0_carry__4_i_1_n_0\,
      O => \acc_i0__0_carry__4_i_5_n_0\
    );
\acc_i0__0_carry__4_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_9_n_0\,
      I1 => acc_i(22),
      I2 => \acc_i0__0_carry__4_i_10_n_0\,
      I3 => acc_i(21),
      I4 => \acc_i0__0_carry__4_i_2_n_0\,
      O => \acc_i0__0_carry__4_i_6_n_0\
    );
\acc_i0__0_carry__4_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_10_n_0\,
      I1 => acc_i(21),
      I2 => \acc_i0__0_carry__4_i_11_n_0\,
      I3 => acc_i(20),
      I4 => \acc_i0__0_carry__4_i_3_n_0\,
      O => \acc_i0__0_carry__4_i_7_n_0\
    );
\acc_i0__0_carry__4_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_11_n_0\,
      I1 => acc_i(20),
      I2 => \acc_i0__0_carry__3_i_12_n_0\,
      I3 => acc_i(19),
      I4 => \acc_i0__0_carry__4_i_4_n_0\,
      O => \acc_i0__0_carry__4_i_8_n_0\
    );
\acc_i0__0_carry__4_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_13_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__4_i_14_n_0\,
      O => \acc_i0__0_carry__4_i_9_n_0\
    );
\acc_i0__0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__4_n_0\,
      CO(3) => \acc_i0__0_carry__5_n_0\,
      CO(2) => \acc_i0__0_carry__5_n_1\,
      CO(1) => \acc_i0__0_carry__5_n_2\,
      CO(0) => \acc_i0__0_carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__5_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__5_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__5_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__5_i_4_n_0\,
      O(3) => \acc_i0__0_carry__5_n_4\,
      O(2) => \acc_i0__0_carry__5_n_5\,
      O(1) => \acc_i0__0_carry__5_n_6\,
      O(0) => \acc_i0__0_carry__5_n_7\,
      S(3) => \acc_i0__0_carry__5_i_5_n_0\,
      S(2) => \acc_i0__0_carry__5_i_6_n_0\,
      S(1) => \acc_i0__0_carry__5_i_7_n_0\,
      S(0) => \acc_i0__0_carry__5_i_8_n_0\
    );
\acc_i0__0_carry__5_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_9_n_0\,
      I1 => acc_i(26),
      I2 => \acc_i0__0_carry__5_i_10_n_0\,
      I3 => acc_i(25),
      O => \acc_i0__0_carry__5_i_1_n_0\
    );
\acc_i0__0_carry__5_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_14_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__5_i_15_n_0\,
      O => \acc_i0__0_carry__5_i_10_n_0\
    );
\acc_i0__0_carry__5_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__4_i_16_n_0\,
      O => \acc_i0__0_carry__5_i_11_n_0\
    );
\acc_i0__0_carry__5_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__5_i_13_n_0\,
      O => \acc_i0__0_carry__5_i_12_n_0\
    );
\acc_i0__0_carry__5_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_17_n_0\,
      I1 => \acc_i0__0_carry__4_i_17_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__5_i_18_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__4_i_18_n_0\,
      O => \acc_i0__0_carry__5_i_13_n_0\
    );
\acc_i0__0_carry__5_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_19_n_0\,
      I1 => \acc_i0__0_carry__4_i_19_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__4_i_20_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__3_i_20_n_0\,
      O => \acc_i0__0_carry__5_i_14_n_0\
    );
\acc_i0__0_carry__5_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_18_n_0\,
      I1 => \acc_i0__0_carry__4_i_18_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__4_i_17_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__3_i_17_n_0\,
      O => \acc_i0__0_carry__5_i_15_n_0\
    );
\acc_i0__0_carry__5_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_20_n_0\,
      I1 => \acc_i0__0_carry__4_i_20_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__5_i_19_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__4_i_19_n_0\,
      O => \acc_i0__0_carry__5_i_16_n_0\
    );
\acc_i0__0_carry__5_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_i(33),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_i(39),
      O => \acc_i0__0_carry__5_i_17_n_0\
    );
\acc_i0__0_carry__5_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_i(31),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_i(39),
      O => \acc_i0__0_carry__5_i_18_n_0\
    );
\acc_i0__0_carry__5_i_19\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_i(32),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_i(39),
      O => \acc_i0__0_carry__5_i_19_n_0\
    );
\acc_i0__0_carry__5_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_10_n_0\,
      I1 => acc_i(25),
      I2 => \acc_i0__0_carry__5_i_11_n_0\,
      I3 => acc_i(24),
      O => \acc_i0__0_carry__5_i_2_n_0\
    );
\acc_i0__0_carry__5_i_20\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_i(34),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_i(39),
      O => \acc_i0__0_carry__5_i_20_n_0\
    );
\acc_i0__0_carry__5_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_11_n_0\,
      I1 => acc_i(24),
      I2 => \acc_i0__0_carry__4_i_12_n_0\,
      I3 => acc_i(23),
      O => \acc_i0__0_carry__5_i_3_n_0\
    );
\acc_i0__0_carry__5_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_12_n_0\,
      I1 => acc_i(23),
      I2 => \acc_i0__0_carry__4_i_9_n_0\,
      I3 => acc_i(22),
      O => \acc_i0__0_carry__5_i_4_n_0\
    );
\acc_i0__0_carry__5_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_12_n_0\,
      I1 => acc_i(27),
      I2 => \acc_i0__0_carry__5_i_9_n_0\,
      I3 => acc_i(26),
      I4 => \acc_i0__0_carry__5_i_1_n_0\,
      O => \acc_i0__0_carry__5_i_5_n_0\
    );
\acc_i0__0_carry__5_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_9_n_0\,
      I1 => acc_i(26),
      I2 => \acc_i0__0_carry__5_i_10_n_0\,
      I3 => acc_i(25),
      I4 => \acc_i0__0_carry__5_i_2_n_0\,
      O => \acc_i0__0_carry__5_i_6_n_0\
    );
\acc_i0__0_carry__5_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_10_n_0\,
      I1 => acc_i(25),
      I2 => \acc_i0__0_carry__5_i_11_n_0\,
      I3 => acc_i(24),
      I4 => \acc_i0__0_carry__5_i_3_n_0\,
      O => \acc_i0__0_carry__5_i_7_n_0\
    );
\acc_i0__0_carry__5_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_11_n_0\,
      I1 => acc_i(24),
      I2 => \acc_i0__0_carry__4_i_12_n_0\,
      I3 => acc_i(23),
      I4 => \acc_i0__0_carry__5_i_4_n_0\,
      O => \acc_i0__0_carry__5_i_8_n_0\
    );
\acc_i0__0_carry__5_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_13_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__5_i_14_n_0\,
      O => \acc_i0__0_carry__5_i_9_n_0\
    );
\acc_i0__0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__5_n_0\,
      CO(3) => \acc_i0__0_carry__6_n_0\,
      CO(2) => \acc_i0__0_carry__6_n_1\,
      CO(1) => \acc_i0__0_carry__6_n_2\,
      CO(0) => \acc_i0__0_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__6_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__6_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__6_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__6_i_4_n_0\,
      O(3) => \acc_i0__0_carry__6_n_4\,
      O(2) => \acc_i0__0_carry__6_n_5\,
      O(1) => \acc_i0__0_carry__6_n_6\,
      O(0) => \acc_i0__0_carry__6_n_7\,
      S(3) => \acc_i0__0_carry__6_i_5_n_0\,
      S(2) => \acc_i0__0_carry__6_i_6_n_0\,
      S(1) => \acc_i0__0_carry__6_i_7_n_0\,
      S(0) => \acc_i0__0_carry__6_i_8_n_0\
    );
\acc_i0__0_carry__6_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_9_n_0\,
      I1 => acc_i(30),
      I2 => \acc_i0__0_carry__6_i_10_n_0\,
      I3 => acc_i(29),
      O => \acc_i0__0_carry__6_i_1_n_0\
    );
\acc_i0__0_carry__6_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__6_i_16_n_0\,
      O => \acc_i0__0_carry__6_i_10_n_0\
    );
\acc_i0__0_carry__6_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__5_i_16_n_0\,
      O => \acc_i0__0_carry__6_i_11_n_0\
    );
\acc_i0__0_carry__6_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_17_n_0\,
      I1 => \acc_i0__0_carry__6_i_18_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry__6_i_13_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_i0__0_carry__6_i_14_n_0\,
      O => \acc_i0__0_carry__6_i_12_n_0\
    );
\acc_i0__0_carry__6_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_i(37),
      I1 => dc_shift(2),
      I2 => acc_i(33),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_i(39),
      O => \acc_i0__0_carry__6_i_13_n_0\
    );
\acc_i0__0_carry__6_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_i(35),
      I1 => dc_shift(2),
      I2 => acc_i(31),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_i(39),
      O => \acc_i0__0_carry__6_i_14_n_0\
    );
\acc_i0__0_carry__6_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_18_n_0\,
      I1 => dc_shift(1),
      I2 => \acc_i0__0_carry__5_i_20_n_0\,
      I3 => dc_shift(2),
      I4 => \acc_i0__0_carry__4_i_20_n_0\,
      O => \acc_i0__0_carry__6_i_15_n_0\
    );
\acc_i0__0_carry__6_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_14_n_0\,
      I1 => dc_shift(1),
      I2 => \acc_i0__0_carry__5_i_17_n_0\,
      I3 => dc_shift(2),
      I4 => \acc_i0__0_carry__4_i_17_n_0\,
      O => \acc_i0__0_carry__6_i_16_n_0\
    );
\acc_i0__0_carry__6_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_i(38),
      I1 => dc_shift(2),
      I2 => acc_i(34),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_i(39),
      O => \acc_i0__0_carry__6_i_17_n_0\
    );
\acc_i0__0_carry__6_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_i(36),
      I1 => dc_shift(2),
      I2 => acc_i(32),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_i(39),
      O => \acc_i0__0_carry__6_i_18_n_0\
    );
\acc_i0__0_carry__6_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_10_n_0\,
      I1 => acc_i(29),
      I2 => \acc_i0__0_carry__6_i_11_n_0\,
      I3 => acc_i(28),
      O => \acc_i0__0_carry__6_i_2_n_0\
    );
\acc_i0__0_carry__6_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_11_n_0\,
      I1 => acc_i(28),
      I2 => \acc_i0__0_carry__5_i_12_n_0\,
      I3 => acc_i(27),
      O => \acc_i0__0_carry__6_i_3_n_0\
    );
\acc_i0__0_carry__6_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_12_n_0\,
      I1 => acc_i(27),
      I2 => \acc_i0__0_carry__5_i_9_n_0\,
      I3 => acc_i(26),
      O => \acc_i0__0_carry__6_i_4_n_0\
    );
\acc_i0__0_carry__6_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_12_n_0\,
      I1 => acc_i(31),
      I2 => \acc_i0__0_carry__6_i_9_n_0\,
      I3 => acc_i(30),
      I4 => \acc_i0__0_carry__6_i_1_n_0\,
      O => \acc_i0__0_carry__6_i_5_n_0\
    );
\acc_i0__0_carry__6_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_9_n_0\,
      I1 => acc_i(30),
      I2 => \acc_i0__0_carry__6_i_10_n_0\,
      I3 => acc_i(29),
      I4 => \acc_i0__0_carry__6_i_2_n_0\,
      O => \acc_i0__0_carry__6_i_6_n_0\
    );
\acc_i0__0_carry__6_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_10_n_0\,
      I1 => acc_i(29),
      I2 => \acc_i0__0_carry__6_i_11_n_0\,
      I3 => acc_i(28),
      I4 => \acc_i0__0_carry__6_i_3_n_0\,
      O => \acc_i0__0_carry__6_i_7_n_0\
    );
\acc_i0__0_carry__6_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_11_n_0\,
      I1 => acc_i(28),
      I2 => \acc_i0__0_carry__5_i_12_n_0\,
      I3 => acc_i(27),
      I4 => \acc_i0__0_carry__6_i_4_n_0\,
      O => \acc_i0__0_carry__6_i_8_n_0\
    );
\acc_i0__0_carry__6_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_13_n_0\,
      I1 => dc_shift(1),
      I2 => \acc_i0__0_carry__6_i_14_n_0\,
      I3 => dc_shift(0),
      I4 => \acc_i0__0_carry__6_i_15_n_0\,
      O => \acc_i0__0_carry__6_i_9_n_0\
    );
\acc_i0__0_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__6_n_0\,
      CO(3) => \acc_i0__0_carry__7_n_0\,
      CO(2) => \acc_i0__0_carry__7_n_1\,
      CO(1) => \acc_i0__0_carry__7_n_2\,
      CO(0) => \acc_i0__0_carry__7_n_3\,
      CYINIT => '0',
      DI(3) => \acc_i0__0_carry__7_i_1_n_0\,
      DI(2) => \acc_i0__0_carry__7_i_2_n_0\,
      DI(1) => \acc_i0__0_carry__7_i_3_n_0\,
      DI(0) => \acc_i0__0_carry__7_i_4_n_0\,
      O(3) => \acc_i0__0_carry__7_n_4\,
      O(2) => \acc_i0__0_carry__7_n_5\,
      O(1) => \acc_i0__0_carry__7_n_6\,
      O(0) => \acc_i0__0_carry__7_n_7\,
      S(3) => \acc_i0__0_carry__7_i_5_n_0\,
      S(2) => \acc_i0__0_carry__7_i_6_n_0\,
      S(1) => \acc_i0__0_carry__7_i_7_n_0\,
      S(0) => \acc_i0__0_carry__7_i_8_n_0\
    );
\acc_i0__0_carry__7_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_9_n_0\,
      I1 => acc_i(34),
      I2 => \acc_i0__0_carry__7_i_10_n_0\,
      I3 => acc_i(33),
      O => \acc_i0__0_carry__7_i_1_n_0\
    );
\acc_i0__0_carry__7_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_15_n_0\,
      I1 => \acc_i0__0_carry__6_i_17_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry__7_i_14_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_i0__0_carry__6_i_13_n_0\,
      O => \acc_i0__0_carry__7_i_10_n_0\
    );
\acc_i0__0_carry__7_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_14_n_0\,
      I1 => \acc_i0__0_carry__6_i_13_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry__6_i_17_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_i0__0_carry__6_i_18_n_0\,
      O => \acc_i0__0_carry__7_i_11_n_0\
    );
\acc_i0__0_carry__7_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_16_n_0\,
      I1 => \acc_i0__0_carry__7_i_15_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry__7_i_13_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_i0__0_carry__7_i_14_n_0\,
      O => \acc_i0__0_carry__7_i_12_n_0\
    );
\acc_i0__0_carry__7_i_13\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_i(37),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__7_i_13_n_0\
    );
\acc_i0__0_carry__7_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_i(35),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__7_i_14_n_0\
    );
\acc_i0__0_carry__7_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_i(36),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__7_i_15_n_0\
    );
\acc_i0__0_carry__7_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_i(38),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_i(39),
      O => \acc_i0__0_carry__7_i_16_n_0\
    );
\acc_i0__0_carry__7_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_10_n_0\,
      I1 => acc_i(33),
      I2 => \acc_i0__0_carry__7_i_11_n_0\,
      I3 => acc_i(32),
      O => \acc_i0__0_carry__7_i_2_n_0\
    );
\acc_i0__0_carry__7_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_11_n_0\,
      I1 => acc_i(32),
      I2 => \acc_i0__0_carry__6_i_12_n_0\,
      I3 => acc_i(31),
      O => \acc_i0__0_carry__7_i_3_n_0\
    );
\acc_i0__0_carry__7_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_12_n_0\,
      I1 => acc_i(31),
      I2 => \acc_i0__0_carry__6_i_9_n_0\,
      I3 => acc_i(30),
      O => \acc_i0__0_carry__7_i_4_n_0\
    );
\acc_i0__0_carry__7_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_12_n_0\,
      I1 => acc_i(35),
      I2 => \acc_i0__0_carry__7_i_9_n_0\,
      I3 => acc_i(34),
      I4 => \acc_i0__0_carry__7_i_1_n_0\,
      O => \acc_i0__0_carry__7_i_5_n_0\
    );
\acc_i0__0_carry__7_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_9_n_0\,
      I1 => acc_i(34),
      I2 => \acc_i0__0_carry__7_i_10_n_0\,
      I3 => acc_i(33),
      I4 => \acc_i0__0_carry__7_i_2_n_0\,
      O => \acc_i0__0_carry__7_i_6_n_0\
    );
\acc_i0__0_carry__7_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_10_n_0\,
      I1 => acc_i(33),
      I2 => \acc_i0__0_carry__7_i_11_n_0\,
      I3 => acc_i(32),
      I4 => \acc_i0__0_carry__7_i_3_n_0\,
      O => \acc_i0__0_carry__7_i_7_n_0\
    );
\acc_i0__0_carry__7_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_11_n_0\,
      I1 => acc_i(32),
      I2 => \acc_i0__0_carry__6_i_12_n_0\,
      I3 => acc_i(31),
      I4 => \acc_i0__0_carry__7_i_4_n_0\,
      O => \acc_i0__0_carry__7_i_8_n_0\
    );
\acc_i0__0_carry__7_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_13_n_0\,
      I1 => \acc_i0__0_carry__7_i_14_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry__7_i_15_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_i0__0_carry__6_i_17_n_0\,
      O => \acc_i0__0_carry__7_i_9_n_0\
    );
\acc_i0__0_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_i0__0_carry__7_n_0\,
      CO(3) => \NLW_acc_i0__0_carry__8_CO_UNCONNECTED\(3),
      CO(2) => \acc_i0__0_carry__8_n_1\,
      CO(1) => \acc_i0__0_carry__8_n_2\,
      CO(0) => \acc_i0__0_carry__8_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \acc_i0__0_carry__8_i_1_n_0\,
      DI(1) => \acc_i0__0_carry__8_i_2_n_0\,
      DI(0) => \acc_i0__0_carry__8_i_3_n_0\,
      O(3) => \acc_i0__0_carry__8_n_4\,
      O(2) => \acc_i0__0_carry__8_n_5\,
      O(1) => \acc_i0__0_carry__8_n_6\,
      O(0) => \acc_i0__0_carry__8_n_7\,
      S(3) => \acc_i0__0_carry__8_i_4_n_0\,
      S(2) => \acc_i0__0_carry__8_i_5_n_0\,
      S(1) => \acc_i0__0_carry__8_i_6_n_0\,
      S(0) => \acc_i0__0_carry__8_i_7_n_0\
    );
\acc_i0__0_carry__8_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_8_n_0\,
      I1 => acc_i(37),
      I2 => \acc_i0__0_carry__8_i_9_n_0\,
      I3 => acc_i(36),
      O => \acc_i0__0_carry__8_i_1_n_0\
    );
\acc_i0__0_carry__8_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc_i(39),
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__8_i_11_n_0\,
      O => \acc_i0__0_carry__8_i_10_n_0\
    );
\acc_i0__0_carry__8_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFE00000004"
    )
        port map (
      I0 => dc_shift(1),
      I1 => acc_i(38),
      I2 => dc_shift(4),
      I3 => dc_shift(3),
      I4 => dc_shift(2),
      I5 => acc_i(39),
      O => \acc_i0__0_carry__8_i_11_n_0\
    );
\acc_i0__0_carry__8_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFE00000004"
    )
        port map (
      I0 => dc_shift(1),
      I1 => acc_i(37),
      I2 => dc_shift(4),
      I3 => dc_shift(3),
      I4 => dc_shift(2),
      I5 => acc_i(39),
      O => \acc_i0__0_carry__8_i_12_n_0\
    );
\acc_i0__0_carry__8_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_9_n_0\,
      I1 => acc_i(36),
      I2 => \acc_i0__0_carry__7_i_12_n_0\,
      I3 => acc_i(35),
      O => \acc_i0__0_carry__8_i_2_n_0\
    );
\acc_i0__0_carry__8_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_12_n_0\,
      I1 => acc_i(35),
      I2 => \acc_i0__0_carry__7_i_9_n_0\,
      I3 => acc_i(34),
      O => \acc_i0__0_carry__8_i_3_n_0\
    );
\acc_i0__0_carry__8_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F4BF"
    )
        port map (
      I0 => acc_i(37),
      I1 => \acc_i0__0_carry__8_i_8_n_0\,
      I2 => \acc_i0__0_carry__8_i_10_n_0\,
      I3 => acc_i(38),
      O => \acc_i0__0_carry__8_i_4_n_0\
    );
\acc_i0__0_carry__8_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69966969"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_1_n_0\,
      I1 => acc_i(38),
      I2 => \acc_i0__0_carry__8_i_10_n_0\,
      I3 => acc_i(37),
      I4 => \acc_i0__0_carry__8_i_8_n_0\,
      O => \acc_i0__0_carry__8_i_5_n_0\
    );
\acc_i0__0_carry__8_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_8_n_0\,
      I1 => acc_i(37),
      I2 => \acc_i0__0_carry__8_i_9_n_0\,
      I3 => acc_i(36),
      I4 => \acc_i0__0_carry__8_i_2_n_0\,
      O => \acc_i0__0_carry__8_i_6_n_0\
    );
\acc_i0__0_carry__8_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_9_n_0\,
      I1 => acc_i(36),
      I2 => \acc_i0__0_carry__7_i_12_n_0\,
      I3 => acc_i(35),
      I4 => \acc_i0__0_carry__8_i_3_n_0\,
      O => \acc_i0__0_carry__8_i_7_n_0\
    );
\acc_i0__0_carry__8_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__8_i_12_n_0\,
      O => \acc_i0__0_carry__8_i_8_n_0\
    );
\acc_i0__0_carry__8_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__7_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry__7_i_15_n_0\,
      O => \acc_i0__0_carry__8_i_9_n_0\
    );
\acc_i0__0_carry_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE2E200"
    )
        port map (
      I0 => \acc_i0__0_carry_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry_i_10_n_0\,
      I3 => acc_i(2),
      I4 => s_axis_tdata(2),
      O => \acc_i0__0_carry_i_1_n_0\
    );
\acc_i0__0_carry_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4747474700CC33FF"
    )
        port map (
      I0 => \acc_i0__0_carry_i_18_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry_i_19_n_0\,
      I3 => \acc_i0__0_carry_i_20_n_0\,
      I4 => \acc_i0__0_carry_i_21_n_0\,
      I5 => dc_shift(1),
      O => \acc_i0__0_carry_i_10_n_0\
    );
\acc_i0__0_carry_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"474747470033CCFF"
    )
        port map (
      I0 => \acc_i0__0_carry_i_20_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry_i_21_n_0\,
      I3 => \acc_i0__0_carry_i_22_n_0\,
      I4 => \acc_i0__0_carry_i_19_n_0\,
      I5 => dc_shift(1),
      O => \acc_i0__0_carry_i_11_n_0\
    );
\acc_i0__0_carry_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_i0__0_carry_i_17_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_i0__0_carry_i_14_n_0\,
      I5 => \acc_i0__0_carry_i_23_n_0\,
      O => \acc_i0__0_carry_i_12_n_0\
    );
\acc_i0__0_carry_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"474747470033CCFF"
    )
        port map (
      I0 => \acc_i0__0_carry_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry_i_15_n_0\,
      I3 => \acc_i0__0_carry_i_24_n_0\,
      I4 => \acc_i0__0_carry_i_17_n_0\,
      I5 => dc_shift(1),
      O => \acc_i0__0_carry_i_13_n_0\
    );
\acc_i0__0_carry_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(6),
      I1 => acc_i(22),
      I2 => dc_shift(3),
      I3 => acc_i(30),
      I4 => dc_shift(4),
      I5 => acc_i(14),
      O => \acc_i0__0_carry_i_14_n_0\
    );
\acc_i0__0_carry_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(2),
      I1 => acc_i(18),
      I2 => dc_shift(3),
      I3 => acc_i(26),
      I4 => dc_shift(4),
      I5 => acc_i(10),
      O => \acc_i0__0_carry_i_15_n_0\
    );
\acc_i0__0_carry_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_i(32),
      I1 => acc_i(16),
      I2 => dc_shift(3),
      I3 => acc_i(24),
      I4 => dc_shift(4),
      I5 => acc_i(8),
      O => \acc_i0__0_carry_i_16_n_0\
    );
\acc_i0__0_carry_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(4),
      I1 => acc_i(20),
      I2 => dc_shift(3),
      I3 => acc_i(28),
      I4 => dc_shift(4),
      I5 => acc_i(12),
      O => \acc_i0__0_carry_i_17_n_0\
    );
\acc_i0__0_carry_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_i(33),
      I1 => acc_i(17),
      I2 => dc_shift(3),
      I3 => acc_i(25),
      I4 => dc_shift(4),
      I5 => acc_i(9),
      O => \acc_i0__0_carry_i_18_n_0\
    );
\acc_i0__0_carry_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(5),
      I1 => acc_i(21),
      I2 => dc_shift(3),
      I3 => acc_i(29),
      I4 => dc_shift(4),
      I5 => acc_i(13),
      O => \acc_i0__0_carry_i_19_n_0\
    );
\acc_i0__0_carry_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE2E200"
    )
        port map (
      I0 => \acc_i0__0_carry_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry_i_9_n_0\,
      I3 => acc_i(1),
      I4 => s_axis_tdata(1),
      O => \acc_i0__0_carry_i_2_n_0\
    );
\acc_i0__0_carry_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(7),
      I1 => acc_i(23),
      I2 => dc_shift(3),
      I3 => acc_i(31),
      I4 => dc_shift(4),
      I5 => acc_i(15),
      O => \acc_i0__0_carry_i_20_n_0\
    );
\acc_i0__0_carry_i_21\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(3),
      I1 => acc_i(19),
      I2 => dc_shift(3),
      I3 => acc_i(27),
      I4 => dc_shift(4),
      I5 => acc_i(11),
      O => \acc_i0__0_carry_i_21_n_0\
    );
\acc_i0__0_carry_i_22\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(1),
      I1 => acc_i(17),
      I2 => dc_shift(3),
      I3 => acc_i(25),
      I4 => dc_shift(4),
      I5 => acc_i(9),
      O => \acc_i0__0_carry_i_22_n_0\
    );
\acc_i0__0_carry_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_i(34),
      I1 => acc_i(18),
      I2 => dc_shift(3),
      I3 => acc_i(26),
      I4 => dc_shift(4),
      I5 => acc_i(10),
      O => \acc_i0__0_carry_i_23_n_0\
    );
\acc_i0__0_carry_i_24\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_i(0),
      I1 => acc_i(16),
      I2 => dc_shift(3),
      I3 => acc_i(24),
      I4 => dc_shift(4),
      I5 => acc_i(8),
      O => \acc_i0__0_carry_i_24_n_0\
    );
\acc_i0__0_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => s_axis_tdata(0),
      I1 => acc_i(0),
      O => \acc_i0__0_carry_i_3_n_0\
    );
\acc_i0__0_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(0),
      I1 => acc_i(0),
      O => \acc_i0__0_carry_i_4_n_0\
    );
\acc_i0__0_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996696969969696"
    )
        port map (
      I0 => \acc_i0__0_carry_i_1_n_0\,
      I1 => s_axis_tdata(3),
      I2 => acc_i(3),
      I3 => \acc_i0__0_carry_i_12_n_0\,
      I4 => dc_shift(0),
      I5 => \acc_i0__0_carry_i_10_n_0\,
      O => \acc_i0__0_carry_i_5_n_0\
    );
\acc_i0__0_carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996696969969696"
    )
        port map (
      I0 => \acc_i0__0_carry_i_2_n_0\,
      I1 => s_axis_tdata(2),
      I2 => acc_i(2),
      I3 => \acc_i0__0_carry_i_10_n_0\,
      I4 => dc_shift(0),
      I5 => \acc_i0__0_carry_i_9_n_0\,
      O => \acc_i0__0_carry_i_6_n_0\
    );
\acc_i0__0_carry_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996696969969696"
    )
        port map (
      I0 => \acc_i0__0_carry_i_3_n_0\,
      I1 => s_axis_tdata(1),
      I2 => acc_i(1),
      I3 => \acc_i0__0_carry_i_9_n_0\,
      I4 => dc_shift(0),
      I5 => \acc_i0__0_carry_i_11_n_0\,
      O => \acc_i0__0_carry_i_7_n_0\
    );
\acc_i0__0_carry_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66699969"
    )
        port map (
      I0 => s_axis_tdata(0),
      I1 => acc_i(0),
      I2 => \acc_i0__0_carry_i_13_n_0\,
      I3 => dc_shift(0),
      I4 => \acc_i0__0_carry_i_11_n_0\,
      O => \acc_i0__0_carry_i_8_n_0\
    );
\acc_i0__0_carry_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00CC33FF47474747"
    )
        port map (
      I0 => \acc_i0__0_carry_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_i0__0_carry_i_15_n_0\,
      I3 => \acc_i0__0_carry_i_16_n_0\,
      I4 => \acc_i0__0_carry_i_17_n_0\,
      I5 => dc_shift(1),
      O => \acc_i0__0_carry_i_9_n_0\
    );
\acc_i[39]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A2"
    )
        port map (
      I0 => s_axis_tvalid,
      I1 => \^m_axis_tvalid_reg_0\,
      I2 => m_axis_tready,
      O => fire
    );
\acc_i_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry_n_7\,
      Q => acc_i(0),
      R => clear
    );
\acc_i_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__1_n_5\,
      Q => acc_i(10),
      R => clear
    );
\acc_i_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__1_n_4\,
      Q => acc_i(11),
      R => clear
    );
\acc_i_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__2_n_7\,
      Q => acc_i(12),
      R => clear
    );
\acc_i_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__2_n_6\,
      Q => acc_i(13),
      R => clear
    );
\acc_i_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__2_n_5\,
      Q => acc_i(14),
      R => clear
    );
\acc_i_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__2_n_4\,
      Q => acc_i(15),
      R => clear
    );
\acc_i_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__3_n_7\,
      Q => acc_i(16),
      R => clear
    );
\acc_i_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__3_n_6\,
      Q => acc_i(17),
      R => clear
    );
\acc_i_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__3_n_5\,
      Q => acc_i(18),
      R => clear
    );
\acc_i_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__3_n_4\,
      Q => acc_i(19),
      R => clear
    );
\acc_i_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry_n_6\,
      Q => acc_i(1),
      R => clear
    );
\acc_i_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__4_n_7\,
      Q => acc_i(20),
      R => clear
    );
\acc_i_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__4_n_6\,
      Q => acc_i(21),
      R => clear
    );
\acc_i_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__4_n_5\,
      Q => acc_i(22),
      R => clear
    );
\acc_i_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__4_n_4\,
      Q => acc_i(23),
      R => clear
    );
\acc_i_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__5_n_7\,
      Q => acc_i(24),
      R => clear
    );
\acc_i_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__5_n_6\,
      Q => acc_i(25),
      R => clear
    );
\acc_i_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__5_n_5\,
      Q => acc_i(26),
      R => clear
    );
\acc_i_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__5_n_4\,
      Q => acc_i(27),
      R => clear
    );
\acc_i_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__6_n_7\,
      Q => acc_i(28),
      R => clear
    );
\acc_i_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__6_n_6\,
      Q => acc_i(29),
      R => clear
    );
\acc_i_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry_n_5\,
      Q => acc_i(2),
      R => clear
    );
\acc_i_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__6_n_5\,
      Q => acc_i(30),
      R => clear
    );
\acc_i_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__6_n_4\,
      Q => acc_i(31),
      R => clear
    );
\acc_i_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__7_n_7\,
      Q => acc_i(32),
      R => clear
    );
\acc_i_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__7_n_6\,
      Q => acc_i(33),
      R => clear
    );
\acc_i_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__7_n_5\,
      Q => acc_i(34),
      R => clear
    );
\acc_i_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__7_n_4\,
      Q => acc_i(35),
      R => clear
    );
\acc_i_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__8_n_7\,
      Q => acc_i(36),
      R => clear
    );
\acc_i_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__8_n_6\,
      Q => acc_i(37),
      R => clear
    );
\acc_i_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__8_n_5\,
      Q => acc_i(38),
      R => clear
    );
\acc_i_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__8_n_4\,
      Q => acc_i(39),
      R => clear
    );
\acc_i_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry_n_4\,
      Q => acc_i(3),
      R => clear
    );
\acc_i_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__0_n_7\,
      Q => acc_i(4),
      R => clear
    );
\acc_i_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__0_n_6\,
      Q => acc_i(5),
      R => clear
    );
\acc_i_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__0_n_5\,
      Q => acc_i(6),
      R => clear
    );
\acc_i_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__0_n_4\,
      Q => acc_i(7),
      R => clear
    );
\acc_i_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__1_n_7\,
      Q => acc_i(8),
      R => clear
    );
\acc_i_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_i0__0_carry__1_n_6\,
      Q => acc_i(9),
      R => clear
    );
\acc_q0__0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \acc_q0__0_carry_n_0\,
      CO(2) => \acc_q0__0_carry_n_1\,
      CO(1) => \acc_q0__0_carry_n_2\,
      CO(0) => \acc_q0__0_carry_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry_i_1_n_0\,
      DI(2) => \acc_q0__0_carry_i_2_n_0\,
      DI(1) => \acc_q0__0_carry_i_3_n_0\,
      DI(0) => \acc_q0__0_carry_i_4_n_0\,
      O(3) => \acc_q0__0_carry_n_4\,
      O(2) => \acc_q0__0_carry_n_5\,
      O(1) => \acc_q0__0_carry_n_6\,
      O(0) => \acc_q0__0_carry_n_7\,
      S(3) => \acc_q0__0_carry_i_5_n_0\,
      S(2) => \acc_q0__0_carry_i_6_n_0\,
      S(1) => \acc_q0__0_carry_i_7_n_0\,
      S(0) => \acc_q0__0_carry_i_8_n_0\
    );
\acc_q0__0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry_n_0\,
      CO(3) => \acc_q0__0_carry__0_n_0\,
      CO(2) => \acc_q0__0_carry__0_n_1\,
      CO(1) => \acc_q0__0_carry__0_n_2\,
      CO(0) => \acc_q0__0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__0_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__0_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__0_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__0_i_4_n_0\,
      O(3) => \acc_q0__0_carry__0_n_4\,
      O(2) => \acc_q0__0_carry__0_n_5\,
      O(1) => \acc_q0__0_carry__0_n_6\,
      O(0) => \acc_q0__0_carry__0_n_7\,
      S(3) => \acc_q0__0_carry__0_i_5_n_0\,
      S(2) => \acc_q0__0_carry__0_i_6_n_0\,
      S(1) => \acc_q0__0_carry__0_i_7_n_0\,
      S(0) => \acc_q0__0_carry__0_i_8_n_0\
    );
\acc_q0__0_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_10_n_0\,
      I3 => acc_q(6),
      I4 => s_axis_tdata(22),
      O => \acc_q0__0_carry__0_i_1_n_0\
    );
\acc_q0__0_carry__0_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry_i_23_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry_i_16_n_0\,
      I5 => \acc_q0__0_carry__0_i_15_n_0\,
      O => \acc_q0__0_carry__0_i_10_n_0\
    );
\acc_q0__0_carry__0_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry_i_21_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry_i_20_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry_i_18_n_0\,
      I5 => \acc_q0__0_carry__0_i_13_n_0\,
      O => \acc_q0__0_carry__0_i_11_n_0\
    );
\acc_q0__0_carry__0_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry_i_16_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__0_i_15_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry_i_23_n_0\,
      I5 => \acc_q0__0_carry__0_i_16_n_0\,
      O => \acc_q0__0_carry__0_i_12_n_0\
    );
\acc_q0__0_carry__0_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_q(35),
      I1 => acc_q(19),
      I2 => dc_shift(3),
      I3 => acc_q(27),
      I4 => dc_shift(4),
      I5 => acc_q(11),
      O => \acc_q0__0_carry__0_i_13_n_0\
    );
\acc_q0__0_carry__0_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_q(37),
      I1 => acc_q(21),
      I2 => dc_shift(3),
      I3 => acc_q(29),
      I4 => dc_shift(4),
      I5 => acc_q(13),
      O => \acc_q0__0_carry__0_i_14_n_0\
    );
\acc_q0__0_carry__0_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_q(36),
      I1 => acc_q(20),
      I2 => dc_shift(3),
      I3 => acc_q(28),
      I4 => dc_shift(4),
      I5 => acc_q(12),
      O => \acc_q0__0_carry__0_i_15_n_0\
    );
\acc_q0__0_carry__0_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_q(38),
      I1 => acc_q(22),
      I2 => dc_shift(3),
      I3 => acc_q(30),
      I4 => dc_shift(4),
      I5 => acc_q(14),
      O => \acc_q0__0_carry__0_i_16_n_0\
    );
\acc_q0__0_carry__0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_11_n_0\,
      I3 => acc_q(5),
      I4 => s_axis_tdata(21),
      O => \acc_q0__0_carry__0_i_2_n_0\
    );
\acc_q0__0_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry_i_12_n_0\,
      I3 => acc_q(4),
      I4 => s_axis_tdata(20),
      O => \acc_q0__0_carry__0_i_3_n_0\
    );
\acc_q0__0_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE2E200"
    )
        port map (
      I0 => \acc_q0__0_carry_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry_i_12_n_0\,
      I3 => acc_q(3),
      I4 => s_axis_tdata(19),
      O => \acc_q0__0_carry__0_i_4_n_0\
    );
\acc_q0__0_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_9_n_0\,
      I3 => \acc_q0__0_carry__0_i_1_n_0\,
      I4 => s_axis_tdata(23),
      I5 => acc_q(7),
      O => \acc_q0__0_carry__0_i_5_n_0\
    );
\acc_q0__0_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_10_n_0\,
      I3 => \acc_q0__0_carry__0_i_2_n_0\,
      I4 => s_axis_tdata(22),
      I5 => acc_q(6),
      O => \acc_q0__0_carry__0_i_6_n_0\
    );
\acc_q0__0_carry__0_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_11_n_0\,
      I3 => \acc_q0__0_carry__0_i_3_n_0\,
      I4 => s_axis_tdata(21),
      I5 => acc_q(5),
      O => \acc_q0__0_carry__0_i_7_n_0\
    );
\acc_q0__0_carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry_i_12_n_0\,
      I3 => \acc_q0__0_carry__0_i_4_n_0\,
      I4 => s_axis_tdata(20),
      I5 => acc_q(4),
      O => \acc_q0__0_carry__0_i_8_n_0\
    );
\acc_q0__0_carry__0_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry_i_18_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__0_i_13_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry_i_20_n_0\,
      I5 => \acc_q0__0_carry__0_i_14_n_0\,
      O => \acc_q0__0_carry__0_i_9_n_0\
    );
\acc_q0__0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__0_n_0\,
      CO(3) => \acc_q0__0_carry__1_n_0\,
      CO(2) => \acc_q0__0_carry__1_n_1\,
      CO(1) => \acc_q0__0_carry__1_n_2\,
      CO(0) => \acc_q0__0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__1_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__1_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__1_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__1_i_4_n_0\,
      O(3) => \acc_q0__0_carry__1_n_4\,
      O(2) => \acc_q0__0_carry__1_n_5\,
      O(1) => \acc_q0__0_carry__1_n_6\,
      O(0) => \acc_q0__0_carry__1_n_7\,
      S(3) => \acc_q0__0_carry__1_i_5_n_0\,
      S(2) => \acc_q0__0_carry__1_i_6_n_0\,
      S(1) => \acc_q0__0_carry__1_i_7_n_0\,
      S(0) => \acc_q0__0_carry__1_i_8_n_0\
    );
\acc_q0__0_carry__1_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_10_n_0\,
      I3 => acc_q(10),
      I4 => s_axis_tdata(26),
      O => \acc_q0__0_carry__1_i_1_n_0\
    );
\acc_q0__0_carry__1_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry_i_23_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__0_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry__0_i_15_n_0\,
      I5 => \acc_q0__0_carry__1_i_15_n_0\,
      O => \acc_q0__0_carry__1_i_10_n_0\
    );
\acc_q0__0_carry__1_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry_i_20_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__0_i_14_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry__0_i_13_n_0\,
      I5 => \acc_q0__0_carry__1_i_13_n_0\,
      O => \acc_q0__0_carry__1_i_11_n_0\
    );
\acc_q0__0_carry__1_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_15_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__1_i_15_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry__0_i_16_n_0\,
      I5 => \acc_q0__0_carry__1_i_16_n_0\,
      O => \acc_q0__0_carry__1_i_12_n_0\
    );
\acc_q0__0_carry__1_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(23),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(31),
      I4 => dc_shift(4),
      I5 => acc_q(15),
      O => \acc_q0__0_carry__1_i_13_n_0\
    );
\acc_q0__0_carry__1_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(25),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(33),
      I4 => dc_shift(4),
      I5 => acc_q(17),
      O => \acc_q0__0_carry__1_i_14_n_0\
    );
\acc_q0__0_carry__1_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(24),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(32),
      I4 => dc_shift(4),
      I5 => acc_q(16),
      O => \acc_q0__0_carry__1_i_15_n_0\
    );
\acc_q0__0_carry__1_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(26),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(34),
      I4 => dc_shift(4),
      I5 => acc_q(18),
      O => \acc_q0__0_carry__1_i_16_n_0\
    );
\acc_q0__0_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_11_n_0\,
      I3 => acc_q(9),
      I4 => s_axis_tdata(25),
      O => \acc_q0__0_carry__1_i_2_n_0\
    );
\acc_q0__0_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_12_n_0\,
      I3 => acc_q(8),
      I4 => s_axis_tdata(24),
      O => \acc_q0__0_carry__1_i_3_n_0\
    );
\acc_q0__0_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_9_n_0\,
      I3 => acc_q(7),
      I4 => s_axis_tdata(23),
      O => \acc_q0__0_carry__1_i_4_n_0\
    );
\acc_q0__0_carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_9_n_0\,
      I3 => \acc_q0__0_carry__1_i_1_n_0\,
      I4 => s_axis_tdata(27),
      I5 => acc_q(11),
      O => \acc_q0__0_carry__1_i_5_n_0\
    );
\acc_q0__0_carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_10_n_0\,
      I3 => \acc_q0__0_carry__1_i_2_n_0\,
      I4 => s_axis_tdata(26),
      I5 => acc_q(10),
      O => \acc_q0__0_carry__1_i_6_n_0\
    );
\acc_q0__0_carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_11_n_0\,
      I3 => \acc_q0__0_carry__1_i_3_n_0\,
      I4 => s_axis_tdata(25),
      I5 => acc_q(9),
      O => \acc_q0__0_carry__1_i_7_n_0\
    );
\acc_q0__0_carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_12_n_0\,
      I3 => \acc_q0__0_carry__1_i_4_n_0\,
      I4 => s_axis_tdata(24),
      I5 => acc_q(8),
      O => \acc_q0__0_carry__1_i_8_n_0\
    );
\acc_q0__0_carry__1_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_13_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__1_i_13_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry__0_i_14_n_0\,
      I5 => \acc_q0__0_carry__1_i_14_n_0\,
      O => \acc_q0__0_carry__1_i_9_n_0\
    );
\acc_q0__0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__1_n_0\,
      CO(3) => \acc_q0__0_carry__2_n_0\,
      CO(2) => \acc_q0__0_carry__2_n_1\,
      CO(1) => \acc_q0__0_carry__2_n_2\,
      CO(0) => \acc_q0__0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__2_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__2_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__2_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__2_i_4_n_0\,
      O(3) => \acc_q0__0_carry__2_n_4\,
      O(2) => \acc_q0__0_carry__2_n_5\,
      O(1) => \acc_q0__0_carry__2_n_6\,
      O(0) => \acc_q0__0_carry__2_n_7\,
      S(3) => \acc_q0__0_carry__2_i_5_n_0\,
      S(2) => \acc_q0__0_carry__2_i_6_n_0\,
      S(1) => \acc_q0__0_carry__2_i_7_n_0\,
      S(0) => \acc_q0__0_carry__2_i_8_n_0\
    );
\acc_q0__0_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => acc_q(15),
      I1 => s_axis_tdata(31),
      I2 => \acc_q0__0_carry__2_i_9_n_0\,
      O => \acc_q0__0_carry__2_i_1_n_0\
    );
\acc_q0__0_carry__2_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_16_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__1_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry__1_i_15_n_0\,
      I5 => \acc_q0__0_carry__2_i_13_n_0\,
      O => \acc_q0__0_carry__2_i_10_n_0\
    );
\acc_q0__0_carry__2_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry__1_i_14_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry__1_i_13_n_0\,
      I5 => \acc_q0__0_carry__2_i_14_n_0\,
      O => \acc_q0__0_carry__2_i_11_n_0\
    );
\acc_q0__0_carry__2_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"74"
    )
        port map (
      I0 => \d_q0_carry__2_i_7_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__2_i_10_n_0\,
      O => \acc_q0__0_carry__2_i_12_n_0\
    );
\acc_q0__0_carry__2_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(28),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(36),
      I4 => dc_shift(4),
      I5 => acc_q(20),
      O => \acc_q0__0_carry__2_i_13_n_0\
    );
\acc_q0__0_carry__2_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(27),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(35),
      I4 => dc_shift(4),
      I5 => acc_q(19),
      O => \acc_q0__0_carry__2_i_14_n_0\
    );
\acc_q0__0_carry__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__2_i_11_n_0\,
      I3 => acc_q(13),
      I4 => s_axis_tdata(29),
      O => \acc_q0__0_carry__2_i_2_n_0\
    );
\acc_q0__0_carry__2_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_12_n_0\,
      I3 => acc_q(12),
      I4 => s_axis_tdata(28),
      O => \acc_q0__0_carry__2_i_3_n_0\
    );
\acc_q0__0_carry__2_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB8B800"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_9_n_0\,
      I3 => acc_q(11),
      I4 => s_axis_tdata(27),
      O => \acc_q0__0_carry__2_i_4_n_0\
    );
\acc_q0__0_carry__2_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9696966996696969"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_9_n_0\,
      I1 => s_axis_tdata(31),
      I2 => acc_q(15),
      I3 => s_axis_tdata(30),
      I4 => acc_q(14),
      I5 => \acc_q0__0_carry__2_i_12_n_0\,
      O => \acc_q0__0_carry__2_i_5_n_0\
    );
\acc_q0__0_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_2_n_0\,
      I1 => s_axis_tdata(30),
      I2 => acc_q(14),
      I3 => \acc_q0__0_carry__2_i_12_n_0\,
      O => \acc_q0__0_carry__2_i_6_n_0\
    );
\acc_q0__0_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__2_i_11_n_0\,
      I3 => \acc_q0__0_carry__2_i_3_n_0\,
      I4 => s_axis_tdata(29),
      I5 => acc_q(13),
      O => \acc_q0__0_carry__2_i_7_n_0\
    );
\acc_q0__0_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"47B8B847B84747B8"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_12_n_0\,
      I3 => \acc_q0__0_carry__2_i_4_n_0\,
      I4 => s_axis_tdata(28),
      I5 => acc_q(12),
      O => \acc_q0__0_carry__2_i_8_n_0\
    );
\acc_q0__0_carry__2_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \d_q0_carry__2_i_6_n_0\,
      I1 => dc_shift(0),
      I2 => \d_q0_carry__2_i_7_n_0\,
      O => \acc_q0__0_carry__2_i_9_n_0\
    );
\acc_q0__0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__2_n_0\,
      CO(3) => \acc_q0__0_carry__3_n_0\,
      CO(2) => \acc_q0__0_carry__3_n_1\,
      CO(1) => \acc_q0__0_carry__3_n_2\,
      CO(0) => \acc_q0__0_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__3_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__3_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__3_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__3_i_4_n_0\,
      O(3) => \acc_q0__0_carry__3_n_4\,
      O(2) => \acc_q0__0_carry__3_n_5\,
      O(1) => \acc_q0__0_carry__3_n_6\,
      O(0) => \acc_q0__0_carry__3_n_7\,
      S(3) => \acc_q0__0_carry__3_i_5_n_0\,
      S(2) => \acc_q0__0_carry__3_i_6_n_0\,
      S(1) => \acc_q0__0_carry__3_i_7_n_0\,
      S(0) => \acc_q0__0_carry__3_i_8_n_0\
    );
\acc_q0__0_carry__3_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_9_n_0\,
      I1 => acc_q(18),
      I2 => \acc_q0__0_carry__3_i_10_n_0\,
      I3 => acc_q(17),
      O => \acc_q0__0_carry__3_i_1_n_0\
    );
\acc_q0__0_carry__3_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_14_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__3_i_15_n_0\,
      O => \acc_q0__0_carry__3_i_10_n_0\
    );
\acc_q0__0_carry__3_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \d_q0_carry__2_i_6_n_0\,
      O => \acc_q0__0_carry__3_i_11_n_0\
    );
\acc_q0__0_carry__3_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__3_i_13_n_0\,
      O => \acc_q0__0_carry__3_i_12_n_0\
    );
\acc_q0__0_carry__3_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_17_n_0\,
      I1 => \d_q0_carry__2_i_9_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__3_i_18_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__2_i_14_n_0\,
      O => \acc_q0__0_carry__3_i_13_n_0\
    );
\acc_q0__0_carry__3_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_19_n_0\,
      I1 => \acc_q0__0_carry__2_i_13_n_0\,
      I2 => dc_shift(1),
      I3 => \d_q0_carry__2_i_8_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__1_i_16_n_0\,
      O => \acc_q0__0_carry__3_i_14_n_0\
    );
\acc_q0__0_carry__3_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_18_n_0\,
      I1 => \acc_q0__0_carry__2_i_14_n_0\,
      I2 => dc_shift(1),
      I3 => \d_q0_carry__2_i_9_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__1_i_14_n_0\,
      O => \acc_q0__0_carry__3_i_15_n_0\
    );
\acc_q0__0_carry__3_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_20_n_0\,
      I1 => \d_q0_carry__2_i_8_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__3_i_19_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__2_i_13_n_0\,
      O => \acc_q0__0_carry__3_i_16_n_0\
    );
\acc_q0__0_carry__3_i_17\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(33),
      I1 => dc_shift(3),
      I2 => acc_q(25),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__3_i_17_n_0\
    );
\acc_q0__0_carry__3_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(31),
      I1 => dc_shift(3),
      I2 => acc_q(23),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__3_i_18_n_0\
    );
\acc_q0__0_carry__3_i_19\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(32),
      I1 => dc_shift(3),
      I2 => acc_q(24),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__3_i_19_n_0\
    );
\acc_q0__0_carry__3_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_10_n_0\,
      I1 => acc_q(17),
      I2 => \acc_q0__0_carry__3_i_11_n_0\,
      I3 => acc_q(16),
      O => \acc_q0__0_carry__3_i_2_n_0\
    );
\acc_q0__0_carry__3_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(34),
      I1 => dc_shift(3),
      I2 => acc_q(26),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__3_i_20_n_0\
    );
\acc_q0__0_carry__3_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_11_n_0\,
      I1 => acc_q(16),
      I2 => s_axis_tdata(31),
      I3 => acc_q(15),
      O => \acc_q0__0_carry__3_i_3_n_0\
    );
\acc_q0__0_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => acc_q(15),
      I1 => s_axis_tdata(31),
      I2 => \acc_q0__0_carry__2_i_9_n_0\,
      O => \acc_q0__0_carry__3_i_4_n_0\
    );
\acc_q0__0_carry__3_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_12_n_0\,
      I1 => acc_q(19),
      I2 => \acc_q0__0_carry__3_i_9_n_0\,
      I3 => acc_q(18),
      I4 => \acc_q0__0_carry__3_i_1_n_0\,
      O => \acc_q0__0_carry__3_i_5_n_0\
    );
\acc_q0__0_carry__3_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_9_n_0\,
      I1 => acc_q(18),
      I2 => \acc_q0__0_carry__3_i_10_n_0\,
      I3 => acc_q(17),
      I4 => \acc_q0__0_carry__3_i_2_n_0\,
      O => \acc_q0__0_carry__3_i_6_n_0\
    );
\acc_q0__0_carry__3_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_10_n_0\,
      I1 => acc_q(17),
      I2 => \acc_q0__0_carry__3_i_11_n_0\,
      I3 => acc_q(16),
      I4 => \acc_q0__0_carry__3_i_3_n_0\,
      O => \acc_q0__0_carry__3_i_7_n_0\
    );
\acc_q0__0_carry__3_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_11_n_0\,
      I1 => acc_q(16),
      I2 => s_axis_tdata(31),
      I3 => acc_q(15),
      I4 => \acc_q0__0_carry__3_i_4_n_0\,
      O => \acc_q0__0_carry__3_i_8_n_0\
    );
\acc_q0__0_carry__3_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_13_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__3_i_14_n_0\,
      O => \acc_q0__0_carry__3_i_9_n_0\
    );
\acc_q0__0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__3_n_0\,
      CO(3) => \acc_q0__0_carry__4_n_0\,
      CO(2) => \acc_q0__0_carry__4_n_1\,
      CO(1) => \acc_q0__0_carry__4_n_2\,
      CO(0) => \acc_q0__0_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__4_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__4_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__4_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__4_i_4_n_0\,
      O(3) => \acc_q0__0_carry__4_n_4\,
      O(2) => \acc_q0__0_carry__4_n_5\,
      O(1) => \acc_q0__0_carry__4_n_6\,
      O(0) => \acc_q0__0_carry__4_n_7\,
      S(3) => \acc_q0__0_carry__4_i_5_n_0\,
      S(2) => \acc_q0__0_carry__4_i_6_n_0\,
      S(1) => \acc_q0__0_carry__4_i_7_n_0\,
      S(0) => \acc_q0__0_carry__4_i_8_n_0\
    );
\acc_q0__0_carry__4_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_9_n_0\,
      I1 => acc_q(22),
      I2 => \acc_q0__0_carry__4_i_10_n_0\,
      I3 => acc_q(21),
      O => \acc_q0__0_carry__4_i_1_n_0\
    );
\acc_q0__0_carry__4_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_14_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__4_i_15_n_0\,
      O => \acc_q0__0_carry__4_i_10_n_0\
    );
\acc_q0__0_carry__4_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__3_i_16_n_0\,
      O => \acc_q0__0_carry__4_i_11_n_0\
    );
\acc_q0__0_carry__4_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__4_i_13_n_0\,
      O => \acc_q0__0_carry__4_i_12_n_0\
    );
\acc_q0__0_carry__4_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_17_n_0\,
      I1 => \acc_q0__0_carry__3_i_17_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__4_i_18_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__3_i_18_n_0\,
      O => \acc_q0__0_carry__4_i_13_n_0\
    );
\acc_q0__0_carry__4_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_19_n_0\,
      I1 => \acc_q0__0_carry__3_i_19_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__3_i_20_n_0\,
      I4 => dc_shift(2),
      I5 => \d_q0_carry__2_i_8_n_0\,
      O => \acc_q0__0_carry__4_i_14_n_0\
    );
\acc_q0__0_carry__4_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_18_n_0\,
      I1 => \acc_q0__0_carry__3_i_18_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__3_i_17_n_0\,
      I4 => dc_shift(2),
      I5 => \d_q0_carry__2_i_9_n_0\,
      O => \acc_q0__0_carry__4_i_15_n_0\
    );
\acc_q0__0_carry__4_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_20_n_0\,
      I1 => \acc_q0__0_carry__3_i_20_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__4_i_19_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__3_i_19_n_0\,
      O => \acc_q0__0_carry__4_i_16_n_0\
    );
\acc_q0__0_carry__4_i_17\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(37),
      I1 => dc_shift(3),
      I2 => acc_q(29),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__4_i_17_n_0\
    );
\acc_q0__0_carry__4_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(35),
      I1 => dc_shift(3),
      I2 => acc_q(27),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__4_i_18_n_0\
    );
\acc_q0__0_carry__4_i_19\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(36),
      I1 => dc_shift(3),
      I2 => acc_q(28),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__4_i_19_n_0\
    );
\acc_q0__0_carry__4_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_10_n_0\,
      I1 => acc_q(21),
      I2 => \acc_q0__0_carry__4_i_11_n_0\,
      I3 => acc_q(20),
      O => \acc_q0__0_carry__4_i_2_n_0\
    );
\acc_q0__0_carry__4_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB800B8"
    )
        port map (
      I0 => acc_q(38),
      I1 => dc_shift(3),
      I2 => acc_q(30),
      I3 => dc_shift(4),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__4_i_20_n_0\
    );
\acc_q0__0_carry__4_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_11_n_0\,
      I1 => acc_q(20),
      I2 => \acc_q0__0_carry__3_i_12_n_0\,
      I3 => acc_q(19),
      O => \acc_q0__0_carry__4_i_3_n_0\
    );
\acc_q0__0_carry__4_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_12_n_0\,
      I1 => acc_q(19),
      I2 => \acc_q0__0_carry__3_i_9_n_0\,
      I3 => acc_q(18),
      O => \acc_q0__0_carry__4_i_4_n_0\
    );
\acc_q0__0_carry__4_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_12_n_0\,
      I1 => acc_q(23),
      I2 => \acc_q0__0_carry__4_i_9_n_0\,
      I3 => acc_q(22),
      I4 => \acc_q0__0_carry__4_i_1_n_0\,
      O => \acc_q0__0_carry__4_i_5_n_0\
    );
\acc_q0__0_carry__4_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_9_n_0\,
      I1 => acc_q(22),
      I2 => \acc_q0__0_carry__4_i_10_n_0\,
      I3 => acc_q(21),
      I4 => \acc_q0__0_carry__4_i_2_n_0\,
      O => \acc_q0__0_carry__4_i_6_n_0\
    );
\acc_q0__0_carry__4_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_10_n_0\,
      I1 => acc_q(21),
      I2 => \acc_q0__0_carry__4_i_11_n_0\,
      I3 => acc_q(20),
      I4 => \acc_q0__0_carry__4_i_3_n_0\,
      O => \acc_q0__0_carry__4_i_7_n_0\
    );
\acc_q0__0_carry__4_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_11_n_0\,
      I1 => acc_q(20),
      I2 => \acc_q0__0_carry__3_i_12_n_0\,
      I3 => acc_q(19),
      I4 => \acc_q0__0_carry__4_i_4_n_0\,
      O => \acc_q0__0_carry__4_i_8_n_0\
    );
\acc_q0__0_carry__4_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_13_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__4_i_14_n_0\,
      O => \acc_q0__0_carry__4_i_9_n_0\
    );
\acc_q0__0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__4_n_0\,
      CO(3) => \acc_q0__0_carry__5_n_0\,
      CO(2) => \acc_q0__0_carry__5_n_1\,
      CO(1) => \acc_q0__0_carry__5_n_2\,
      CO(0) => \acc_q0__0_carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__5_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__5_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__5_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__5_i_4_n_0\,
      O(3) => \acc_q0__0_carry__5_n_4\,
      O(2) => \acc_q0__0_carry__5_n_5\,
      O(1) => \acc_q0__0_carry__5_n_6\,
      O(0) => \acc_q0__0_carry__5_n_7\,
      S(3) => \acc_q0__0_carry__5_i_5_n_0\,
      S(2) => \acc_q0__0_carry__5_i_6_n_0\,
      S(1) => \acc_q0__0_carry__5_i_7_n_0\,
      S(0) => \acc_q0__0_carry__5_i_8_n_0\
    );
\acc_q0__0_carry__5_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_9_n_0\,
      I1 => acc_q(26),
      I2 => \acc_q0__0_carry__5_i_10_n_0\,
      I3 => acc_q(25),
      O => \acc_q0__0_carry__5_i_1_n_0\
    );
\acc_q0__0_carry__5_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_14_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__5_i_15_n_0\,
      O => \acc_q0__0_carry__5_i_10_n_0\
    );
\acc_q0__0_carry__5_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__4_i_16_n_0\,
      O => \acc_q0__0_carry__5_i_11_n_0\
    );
\acc_q0__0_carry__5_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__5_i_13_n_0\,
      O => \acc_q0__0_carry__5_i_12_n_0\
    );
\acc_q0__0_carry__5_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_17_n_0\,
      I1 => \acc_q0__0_carry__4_i_17_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__5_i_18_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__4_i_18_n_0\,
      O => \acc_q0__0_carry__5_i_13_n_0\
    );
\acc_q0__0_carry__5_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_19_n_0\,
      I1 => \acc_q0__0_carry__4_i_19_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__4_i_20_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__3_i_20_n_0\,
      O => \acc_q0__0_carry__5_i_14_n_0\
    );
\acc_q0__0_carry__5_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_18_n_0\,
      I1 => \acc_q0__0_carry__4_i_18_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__4_i_17_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__3_i_17_n_0\,
      O => \acc_q0__0_carry__5_i_15_n_0\
    );
\acc_q0__0_carry__5_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_20_n_0\,
      I1 => \acc_q0__0_carry__4_i_20_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__5_i_19_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__4_i_19_n_0\,
      O => \acc_q0__0_carry__5_i_16_n_0\
    );
\acc_q0__0_carry__5_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_q(33),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_q(39),
      O => \acc_q0__0_carry__5_i_17_n_0\
    );
\acc_q0__0_carry__5_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_q(31),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_q(39),
      O => \acc_q0__0_carry__5_i_18_n_0\
    );
\acc_q0__0_carry__5_i_19\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_q(32),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_q(39),
      O => \acc_q0__0_carry__5_i_19_n_0\
    );
\acc_q0__0_carry__5_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_10_n_0\,
      I1 => acc_q(25),
      I2 => \acc_q0__0_carry__5_i_11_n_0\,
      I3 => acc_q(24),
      O => \acc_q0__0_carry__5_i_2_n_0\
    );
\acc_q0__0_carry__5_i_20\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE02"
    )
        port map (
      I0 => acc_q(34),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => acc_q(39),
      O => \acc_q0__0_carry__5_i_20_n_0\
    );
\acc_q0__0_carry__5_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_11_n_0\,
      I1 => acc_q(24),
      I2 => \acc_q0__0_carry__4_i_12_n_0\,
      I3 => acc_q(23),
      O => \acc_q0__0_carry__5_i_3_n_0\
    );
\acc_q0__0_carry__5_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_12_n_0\,
      I1 => acc_q(23),
      I2 => \acc_q0__0_carry__4_i_9_n_0\,
      I3 => acc_q(22),
      O => \acc_q0__0_carry__5_i_4_n_0\
    );
\acc_q0__0_carry__5_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_12_n_0\,
      I1 => acc_q(27),
      I2 => \acc_q0__0_carry__5_i_9_n_0\,
      I3 => acc_q(26),
      I4 => \acc_q0__0_carry__5_i_1_n_0\,
      O => \acc_q0__0_carry__5_i_5_n_0\
    );
\acc_q0__0_carry__5_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_9_n_0\,
      I1 => acc_q(26),
      I2 => \acc_q0__0_carry__5_i_10_n_0\,
      I3 => acc_q(25),
      I4 => \acc_q0__0_carry__5_i_2_n_0\,
      O => \acc_q0__0_carry__5_i_6_n_0\
    );
\acc_q0__0_carry__5_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_10_n_0\,
      I1 => acc_q(25),
      I2 => \acc_q0__0_carry__5_i_11_n_0\,
      I3 => acc_q(24),
      I4 => \acc_q0__0_carry__5_i_3_n_0\,
      O => \acc_q0__0_carry__5_i_7_n_0\
    );
\acc_q0__0_carry__5_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_11_n_0\,
      I1 => acc_q(24),
      I2 => \acc_q0__0_carry__4_i_12_n_0\,
      I3 => acc_q(23),
      I4 => \acc_q0__0_carry__5_i_4_n_0\,
      O => \acc_q0__0_carry__5_i_8_n_0\
    );
\acc_q0__0_carry__5_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_13_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__5_i_14_n_0\,
      O => \acc_q0__0_carry__5_i_9_n_0\
    );
\acc_q0__0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__5_n_0\,
      CO(3) => \acc_q0__0_carry__6_n_0\,
      CO(2) => \acc_q0__0_carry__6_n_1\,
      CO(1) => \acc_q0__0_carry__6_n_2\,
      CO(0) => \acc_q0__0_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__6_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__6_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__6_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__6_i_4_n_0\,
      O(3) => \acc_q0__0_carry__6_n_4\,
      O(2) => \acc_q0__0_carry__6_n_5\,
      O(1) => \acc_q0__0_carry__6_n_6\,
      O(0) => \acc_q0__0_carry__6_n_7\,
      S(3) => \acc_q0__0_carry__6_i_5_n_0\,
      S(2) => \acc_q0__0_carry__6_i_6_n_0\,
      S(1) => \acc_q0__0_carry__6_i_7_n_0\,
      S(0) => \acc_q0__0_carry__6_i_8_n_0\
    );
\acc_q0__0_carry__6_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_9_n_0\,
      I1 => acc_q(30),
      I2 => \acc_q0__0_carry__6_i_10_n_0\,
      I3 => acc_q(29),
      O => \acc_q0__0_carry__6_i_1_n_0\
    );
\acc_q0__0_carry__6_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_15_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__6_i_16_n_0\,
      O => \acc_q0__0_carry__6_i_10_n_0\
    );
\acc_q0__0_carry__6_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_16_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__5_i_16_n_0\,
      O => \acc_q0__0_carry__6_i_11_n_0\
    );
\acc_q0__0_carry__6_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_17_n_0\,
      I1 => \acc_q0__0_carry__6_i_18_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry__6_i_13_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_q0__0_carry__6_i_14_n_0\,
      O => \acc_q0__0_carry__6_i_12_n_0\
    );
\acc_q0__0_carry__6_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_q(37),
      I1 => dc_shift(2),
      I2 => acc_q(33),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_q(39),
      O => \acc_q0__0_carry__6_i_13_n_0\
    );
\acc_q0__0_carry__6_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_q(35),
      I1 => dc_shift(2),
      I2 => acc_q(31),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_q(39),
      O => \acc_q0__0_carry__6_i_14_n_0\
    );
\acc_q0__0_carry__6_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_18_n_0\,
      I1 => dc_shift(1),
      I2 => \acc_q0__0_carry__5_i_20_n_0\,
      I3 => dc_shift(2),
      I4 => \acc_q0__0_carry__4_i_20_n_0\,
      O => \acc_q0__0_carry__6_i_15_n_0\
    );
\acc_q0__0_carry__6_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_14_n_0\,
      I1 => dc_shift(1),
      I2 => \acc_q0__0_carry__5_i_17_n_0\,
      I3 => dc_shift(2),
      I4 => \acc_q0__0_carry__4_i_17_n_0\,
      O => \acc_q0__0_carry__6_i_16_n_0\
    );
\acc_q0__0_carry__6_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_q(38),
      I1 => dc_shift(2),
      I2 => acc_q(34),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_q(39),
      O => \acc_q0__0_carry__6_i_17_n_0\
    );
\acc_q0__0_carry__6_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFB8000000B8"
    )
        port map (
      I0 => acc_q(36),
      I1 => dc_shift(2),
      I2 => acc_q(32),
      I3 => dc_shift(4),
      I4 => dc_shift(3),
      I5 => acc_q(39),
      O => \acc_q0__0_carry__6_i_18_n_0\
    );
\acc_q0__0_carry__6_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_10_n_0\,
      I1 => acc_q(29),
      I2 => \acc_q0__0_carry__6_i_11_n_0\,
      I3 => acc_q(28),
      O => \acc_q0__0_carry__6_i_2_n_0\
    );
\acc_q0__0_carry__6_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_11_n_0\,
      I1 => acc_q(28),
      I2 => \acc_q0__0_carry__5_i_12_n_0\,
      I3 => acc_q(27),
      O => \acc_q0__0_carry__6_i_3_n_0\
    );
\acc_q0__0_carry__6_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_12_n_0\,
      I1 => acc_q(27),
      I2 => \acc_q0__0_carry__5_i_9_n_0\,
      I3 => acc_q(26),
      O => \acc_q0__0_carry__6_i_4_n_0\
    );
\acc_q0__0_carry__6_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_12_n_0\,
      I1 => acc_q(31),
      I2 => \acc_q0__0_carry__6_i_9_n_0\,
      I3 => acc_q(30),
      I4 => \acc_q0__0_carry__6_i_1_n_0\,
      O => \acc_q0__0_carry__6_i_5_n_0\
    );
\acc_q0__0_carry__6_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_9_n_0\,
      I1 => acc_q(30),
      I2 => \acc_q0__0_carry__6_i_10_n_0\,
      I3 => acc_q(29),
      I4 => \acc_q0__0_carry__6_i_2_n_0\,
      O => \acc_q0__0_carry__6_i_6_n_0\
    );
\acc_q0__0_carry__6_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_10_n_0\,
      I1 => acc_q(29),
      I2 => \acc_q0__0_carry__6_i_11_n_0\,
      I3 => acc_q(28),
      I4 => \acc_q0__0_carry__6_i_3_n_0\,
      O => \acc_q0__0_carry__6_i_7_n_0\
    );
\acc_q0__0_carry__6_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_11_n_0\,
      I1 => acc_q(28),
      I2 => \acc_q0__0_carry__5_i_12_n_0\,
      I3 => acc_q(27),
      I4 => \acc_q0__0_carry__6_i_4_n_0\,
      O => \acc_q0__0_carry__6_i_8_n_0\
    );
\acc_q0__0_carry__6_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8FFB800"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_13_n_0\,
      I1 => dc_shift(1),
      I2 => \acc_q0__0_carry__6_i_14_n_0\,
      I3 => dc_shift(0),
      I4 => \acc_q0__0_carry__6_i_15_n_0\,
      O => \acc_q0__0_carry__6_i_9_n_0\
    );
\acc_q0__0_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__6_n_0\,
      CO(3) => \acc_q0__0_carry__7_n_0\,
      CO(2) => \acc_q0__0_carry__7_n_1\,
      CO(1) => \acc_q0__0_carry__7_n_2\,
      CO(0) => \acc_q0__0_carry__7_n_3\,
      CYINIT => '0',
      DI(3) => \acc_q0__0_carry__7_i_1_n_0\,
      DI(2) => \acc_q0__0_carry__7_i_2_n_0\,
      DI(1) => \acc_q0__0_carry__7_i_3_n_0\,
      DI(0) => \acc_q0__0_carry__7_i_4_n_0\,
      O(3) => \acc_q0__0_carry__7_n_4\,
      O(2) => \acc_q0__0_carry__7_n_5\,
      O(1) => \acc_q0__0_carry__7_n_6\,
      O(0) => \acc_q0__0_carry__7_n_7\,
      S(3) => \acc_q0__0_carry__7_i_5_n_0\,
      S(2) => \acc_q0__0_carry__7_i_6_n_0\,
      S(1) => \acc_q0__0_carry__7_i_7_n_0\,
      S(0) => \acc_q0__0_carry__7_i_8_n_0\
    );
\acc_q0__0_carry__7_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_9_n_0\,
      I1 => acc_q(34),
      I2 => \acc_q0__0_carry__7_i_10_n_0\,
      I3 => acc_q(33),
      O => \acc_q0__0_carry__7_i_1_n_0\
    );
\acc_q0__0_carry__7_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_15_n_0\,
      I1 => \acc_q0__0_carry__6_i_17_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry__7_i_14_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_q0__0_carry__6_i_13_n_0\,
      O => \acc_q0__0_carry__7_i_10_n_0\
    );
\acc_q0__0_carry__7_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_14_n_0\,
      I1 => \acc_q0__0_carry__6_i_13_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry__6_i_17_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_q0__0_carry__6_i_18_n_0\,
      O => \acc_q0__0_carry__7_i_11_n_0\
    );
\acc_q0__0_carry__7_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_16_n_0\,
      I1 => \acc_q0__0_carry__7_i_15_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry__7_i_13_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_q0__0_carry__7_i_14_n_0\,
      O => \acc_q0__0_carry__7_i_12_n_0\
    );
\acc_q0__0_carry__7_i_13\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_q(37),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__7_i_13_n_0\
    );
\acc_q0__0_carry__7_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_q(35),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__7_i_14_n_0\
    );
\acc_q0__0_carry__7_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_q(36),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__7_i_15_n_0\
    );
\acc_q0__0_carry__7_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFE0002"
    )
        port map (
      I0 => acc_q(38),
      I1 => dc_shift(4),
      I2 => dc_shift(3),
      I3 => dc_shift(2),
      I4 => acc_q(39),
      O => \acc_q0__0_carry__7_i_16_n_0\
    );
\acc_q0__0_carry__7_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_10_n_0\,
      I1 => acc_q(33),
      I2 => \acc_q0__0_carry__7_i_11_n_0\,
      I3 => acc_q(32),
      O => \acc_q0__0_carry__7_i_2_n_0\
    );
\acc_q0__0_carry__7_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_11_n_0\,
      I1 => acc_q(32),
      I2 => \acc_q0__0_carry__6_i_12_n_0\,
      I3 => acc_q(31),
      O => \acc_q0__0_carry__7_i_3_n_0\
    );
\acc_q0__0_carry__7_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_12_n_0\,
      I1 => acc_q(31),
      I2 => \acc_q0__0_carry__6_i_9_n_0\,
      I3 => acc_q(30),
      O => \acc_q0__0_carry__7_i_4_n_0\
    );
\acc_q0__0_carry__7_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_12_n_0\,
      I1 => acc_q(35),
      I2 => \acc_q0__0_carry__7_i_9_n_0\,
      I3 => acc_q(34),
      I4 => \acc_q0__0_carry__7_i_1_n_0\,
      O => \acc_q0__0_carry__7_i_5_n_0\
    );
\acc_q0__0_carry__7_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_9_n_0\,
      I1 => acc_q(34),
      I2 => \acc_q0__0_carry__7_i_10_n_0\,
      I3 => acc_q(33),
      I4 => \acc_q0__0_carry__7_i_2_n_0\,
      O => \acc_q0__0_carry__7_i_6_n_0\
    );
\acc_q0__0_carry__7_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_10_n_0\,
      I1 => acc_q(33),
      I2 => \acc_q0__0_carry__7_i_11_n_0\,
      I3 => acc_q(32),
      I4 => \acc_q0__0_carry__7_i_3_n_0\,
      O => \acc_q0__0_carry__7_i_7_n_0\
    );
\acc_q0__0_carry__7_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_11_n_0\,
      I1 => acc_q(32),
      I2 => \acc_q0__0_carry__6_i_12_n_0\,
      I3 => acc_q(31),
      I4 => \acc_q0__0_carry__7_i_4_n_0\,
      O => \acc_q0__0_carry__7_i_8_n_0\
    );
\acc_q0__0_carry__7_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_13_n_0\,
      I1 => \acc_q0__0_carry__7_i_14_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry__7_i_15_n_0\,
      I4 => dc_shift(1),
      I5 => \acc_q0__0_carry__6_i_17_n_0\,
      O => \acc_q0__0_carry__7_i_9_n_0\
    );
\acc_q0__0_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc_q0__0_carry__7_n_0\,
      CO(3) => \NLW_acc_q0__0_carry__8_CO_UNCONNECTED\(3),
      CO(2) => \acc_q0__0_carry__8_n_1\,
      CO(1) => \acc_q0__0_carry__8_n_2\,
      CO(0) => \acc_q0__0_carry__8_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \acc_q0__0_carry__8_i_1_n_0\,
      DI(1) => \acc_q0__0_carry__8_i_2_n_0\,
      DI(0) => \acc_q0__0_carry__8_i_3_n_0\,
      O(3) => \acc_q0__0_carry__8_n_4\,
      O(2) => \acc_q0__0_carry__8_n_5\,
      O(1) => \acc_q0__0_carry__8_n_6\,
      O(0) => \acc_q0__0_carry__8_n_7\,
      S(3) => \acc_q0__0_carry__8_i_4_n_0\,
      S(2) => \acc_q0__0_carry__8_i_5_n_0\,
      S(1) => \acc_q0__0_carry__8_i_6_n_0\,
      S(0) => \acc_q0__0_carry__8_i_7_n_0\
    );
\acc_q0__0_carry__8_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_8_n_0\,
      I1 => acc_q(37),
      I2 => \acc_q0__0_carry__8_i_9_n_0\,
      I3 => acc_q(36),
      O => \acc_q0__0_carry__8_i_1_n_0\
    );
\acc_q0__0_carry__8_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => acc_q(39),
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__8_i_11_n_0\,
      O => \acc_q0__0_carry__8_i_10_n_0\
    );
\acc_q0__0_carry__8_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFE00000004"
    )
        port map (
      I0 => dc_shift(1),
      I1 => acc_q(38),
      I2 => dc_shift(4),
      I3 => dc_shift(3),
      I4 => dc_shift(2),
      I5 => acc_q(39),
      O => \acc_q0__0_carry__8_i_11_n_0\
    );
\acc_q0__0_carry__8_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFE00000004"
    )
        port map (
      I0 => dc_shift(1),
      I1 => acc_q(37),
      I2 => dc_shift(4),
      I3 => dc_shift(3),
      I4 => dc_shift(2),
      I5 => acc_q(39),
      O => \acc_q0__0_carry__8_i_12_n_0\
    );
\acc_q0__0_carry__8_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_9_n_0\,
      I1 => acc_q(36),
      I2 => \acc_q0__0_carry__7_i_12_n_0\,
      I3 => acc_q(35),
      O => \acc_q0__0_carry__8_i_2_n_0\
    );
\acc_q0__0_carry__8_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6606"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_12_n_0\,
      I1 => acc_q(35),
      I2 => \acc_q0__0_carry__7_i_9_n_0\,
      I3 => acc_q(34),
      O => \acc_q0__0_carry__8_i_3_n_0\
    );
\acc_q0__0_carry__8_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F4BF"
    )
        port map (
      I0 => acc_q(37),
      I1 => \acc_q0__0_carry__8_i_8_n_0\,
      I2 => \acc_q0__0_carry__8_i_10_n_0\,
      I3 => acc_q(38),
      O => \acc_q0__0_carry__8_i_4_n_0\
    );
\acc_q0__0_carry__8_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69966969"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_1_n_0\,
      I1 => acc_q(38),
      I2 => \acc_q0__0_carry__8_i_10_n_0\,
      I3 => acc_q(37),
      I4 => \acc_q0__0_carry__8_i_8_n_0\,
      O => \acc_q0__0_carry__8_i_5_n_0\
    );
\acc_q0__0_carry__8_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_8_n_0\,
      I1 => acc_q(37),
      I2 => \acc_q0__0_carry__8_i_9_n_0\,
      I3 => acc_q(36),
      I4 => \acc_q0__0_carry__8_i_2_n_0\,
      O => \acc_q0__0_carry__8_i_6_n_0\
    );
\acc_q0__0_carry__8_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969969"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_9_n_0\,
      I1 => acc_q(36),
      I2 => \acc_q0__0_carry__7_i_12_n_0\,
      I3 => acc_q(35),
      I4 => \acc_q0__0_carry__8_i_3_n_0\,
      O => \acc_q0__0_carry__8_i_7_n_0\
    );
\acc_q0__0_carry__8_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__8_i_12_n_0\,
      O => \acc_q0__0_carry__8_i_8_n_0\
    );
\acc_q0__0_carry__8_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8BBB888"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__7_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry__7_i_15_n_0\,
      O => \acc_q0__0_carry__8_i_9_n_0\
    );
\acc_q0__0_carry_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE2E200"
    )
        port map (
      I0 => \acc_q0__0_carry_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry_i_10_n_0\,
      I3 => acc_q(2),
      I4 => s_axis_tdata(18),
      O => \acc_q0__0_carry_i_1_n_0\
    );
\acc_q0__0_carry_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00CC33FF47474747"
    )
        port map (
      I0 => \acc_q0__0_carry_i_18_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry_i_19_n_0\,
      I3 => \acc_q0__0_carry_i_20_n_0\,
      I4 => \acc_q0__0_carry_i_21_n_0\,
      I5 => dc_shift(1),
      O => \acc_q0__0_carry_i_10_n_0\
    );
\acc_q0__0_carry_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"474747470033CCFF"
    )
        port map (
      I0 => \acc_q0__0_carry_i_18_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry_i_19_n_0\,
      I3 => \acc_q0__0_carry_i_22_n_0\,
      I4 => \acc_q0__0_carry_i_21_n_0\,
      I5 => dc_shift(1),
      O => \acc_q0__0_carry_i_11_n_0\
    );
\acc_q0__0_carry_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"001D331DCC1DFF1D"
    )
        port map (
      I0 => \acc_q0__0_carry_i_17_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry_i_16_n_0\,
      I3 => dc_shift(1),
      I4 => \acc_q0__0_carry_i_14_n_0\,
      I5 => \acc_q0__0_carry_i_23_n_0\,
      O => \acc_q0__0_carry_i_12_n_0\
    );
\acc_q0__0_carry_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"474747470033CCFF"
    )
        port map (
      I0 => \acc_q0__0_carry_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry_i_15_n_0\,
      I3 => \acc_q0__0_carry_i_24_n_0\,
      I4 => \acc_q0__0_carry_i_17_n_0\,
      I5 => dc_shift(1),
      O => \acc_q0__0_carry_i_13_n_0\
    );
\acc_q0__0_carry_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(6),
      I1 => acc_q(22),
      I2 => dc_shift(3),
      I3 => acc_q(30),
      I4 => dc_shift(4),
      I5 => acc_q(14),
      O => \acc_q0__0_carry_i_14_n_0\
    );
\acc_q0__0_carry_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(2),
      I1 => acc_q(18),
      I2 => dc_shift(3),
      I3 => acc_q(26),
      I4 => dc_shift(4),
      I5 => acc_q(10),
      O => \acc_q0__0_carry_i_15_n_0\
    );
\acc_q0__0_carry_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_q(32),
      I1 => acc_q(16),
      I2 => dc_shift(3),
      I3 => acc_q(24),
      I4 => dc_shift(4),
      I5 => acc_q(8),
      O => \acc_q0__0_carry_i_16_n_0\
    );
\acc_q0__0_carry_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(4),
      I1 => acc_q(20),
      I2 => dc_shift(3),
      I3 => acc_q(28),
      I4 => dc_shift(4),
      I5 => acc_q(12),
      O => \acc_q0__0_carry_i_17_n_0\
    );
\acc_q0__0_carry_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(7),
      I1 => acc_q(23),
      I2 => dc_shift(3),
      I3 => acc_q(31),
      I4 => dc_shift(4),
      I5 => acc_q(15),
      O => \acc_q0__0_carry_i_18_n_0\
    );
\acc_q0__0_carry_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(3),
      I1 => acc_q(19),
      I2 => dc_shift(3),
      I3 => acc_q(27),
      I4 => dc_shift(4),
      I5 => acc_q(11),
      O => \acc_q0__0_carry_i_19_n_0\
    );
\acc_q0__0_carry_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE2E200"
    )
        port map (
      I0 => \acc_q0__0_carry_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry_i_9_n_0\,
      I3 => acc_q(1),
      I4 => s_axis_tdata(17),
      O => \acc_q0__0_carry_i_2_n_0\
    );
\acc_q0__0_carry_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_q(33),
      I1 => acc_q(17),
      I2 => dc_shift(3),
      I3 => acc_q(25),
      I4 => dc_shift(4),
      I5 => acc_q(9),
      O => \acc_q0__0_carry_i_20_n_0\
    );
\acc_q0__0_carry_i_21\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(5),
      I1 => acc_q(21),
      I2 => dc_shift(3),
      I3 => acc_q(29),
      I4 => dc_shift(4),
      I5 => acc_q(13),
      O => \acc_q0__0_carry_i_21_n_0\
    );
\acc_q0__0_carry_i_22\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(1),
      I1 => acc_q(17),
      I2 => dc_shift(3),
      I3 => acc_q(25),
      I4 => dc_shift(4),
      I5 => acc_q(9),
      O => \acc_q0__0_carry_i_22_n_0\
    );
\acc_q0__0_carry_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => acc_q(34),
      I1 => acc_q(18),
      I2 => dc_shift(3),
      I3 => acc_q(26),
      I4 => dc_shift(4),
      I5 => acc_q(10),
      O => \acc_q0__0_carry_i_23_n_0\
    );
\acc_q0__0_carry_i_24\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC0CFAFAFC0C0A0A"
    )
        port map (
      I0 => acc_q(0),
      I1 => acc_q(16),
      I2 => dc_shift(3),
      I3 => acc_q(24),
      I4 => dc_shift(4),
      I5 => acc_q(8),
      O => \acc_q0__0_carry_i_24_n_0\
    );
\acc_q0__0_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => s_axis_tdata(16),
      I1 => acc_q(0),
      O => \acc_q0__0_carry_i_3_n_0\
    );
\acc_q0__0_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => s_axis_tdata(16),
      I1 => acc_q(0),
      O => \acc_q0__0_carry_i_4_n_0\
    );
\acc_q0__0_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996696969969696"
    )
        port map (
      I0 => \acc_q0__0_carry_i_1_n_0\,
      I1 => s_axis_tdata(19),
      I2 => acc_q(3),
      I3 => \acc_q0__0_carry_i_12_n_0\,
      I4 => dc_shift(0),
      I5 => \acc_q0__0_carry_i_10_n_0\,
      O => \acc_q0__0_carry_i_5_n_0\
    );
\acc_q0__0_carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996696969969696"
    )
        port map (
      I0 => \acc_q0__0_carry_i_2_n_0\,
      I1 => s_axis_tdata(18),
      I2 => acc_q(2),
      I3 => \acc_q0__0_carry_i_10_n_0\,
      I4 => dc_shift(0),
      I5 => \acc_q0__0_carry_i_9_n_0\,
      O => \acc_q0__0_carry_i_6_n_0\
    );
\acc_q0__0_carry_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996696969969696"
    )
        port map (
      I0 => \acc_q0__0_carry_i_3_n_0\,
      I1 => s_axis_tdata(17),
      I2 => acc_q(1),
      I3 => \acc_q0__0_carry_i_9_n_0\,
      I4 => dc_shift(0),
      I5 => \acc_q0__0_carry_i_11_n_0\,
      O => \acc_q0__0_carry_i_7_n_0\
    );
\acc_q0__0_carry_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66699969"
    )
        port map (
      I0 => s_axis_tdata(16),
      I1 => acc_q(0),
      I2 => \acc_q0__0_carry_i_13_n_0\,
      I3 => dc_shift(0),
      I4 => \acc_q0__0_carry_i_11_n_0\,
      O => \acc_q0__0_carry_i_8_n_0\
    );
\acc_q0__0_carry_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00CC33FF47474747"
    )
        port map (
      I0 => \acc_q0__0_carry_i_14_n_0\,
      I1 => dc_shift(2),
      I2 => \acc_q0__0_carry_i_15_n_0\,
      I3 => \acc_q0__0_carry_i_16_n_0\,
      I4 => \acc_q0__0_carry_i_17_n_0\,
      I5 => dc_shift(1),
      O => \acc_q0__0_carry_i_9_n_0\
    );
\acc_q_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry_n_7\,
      Q => acc_q(0),
      R => clear
    );
\acc_q_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__1_n_5\,
      Q => acc_q(10),
      R => clear
    );
\acc_q_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__1_n_4\,
      Q => acc_q(11),
      R => clear
    );
\acc_q_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__2_n_7\,
      Q => acc_q(12),
      R => clear
    );
\acc_q_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__2_n_6\,
      Q => acc_q(13),
      R => clear
    );
\acc_q_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__2_n_5\,
      Q => acc_q(14),
      R => clear
    );
\acc_q_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__2_n_4\,
      Q => acc_q(15),
      R => clear
    );
\acc_q_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__3_n_7\,
      Q => acc_q(16),
      R => clear
    );
\acc_q_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__3_n_6\,
      Q => acc_q(17),
      R => clear
    );
\acc_q_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__3_n_5\,
      Q => acc_q(18),
      R => clear
    );
\acc_q_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__3_n_4\,
      Q => acc_q(19),
      R => clear
    );
\acc_q_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry_n_6\,
      Q => acc_q(1),
      R => clear
    );
\acc_q_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__4_n_7\,
      Q => acc_q(20),
      R => clear
    );
\acc_q_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__4_n_6\,
      Q => acc_q(21),
      R => clear
    );
\acc_q_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__4_n_5\,
      Q => acc_q(22),
      R => clear
    );
\acc_q_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__4_n_4\,
      Q => acc_q(23),
      R => clear
    );
\acc_q_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__5_n_7\,
      Q => acc_q(24),
      R => clear
    );
\acc_q_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__5_n_6\,
      Q => acc_q(25),
      R => clear
    );
\acc_q_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__5_n_5\,
      Q => acc_q(26),
      R => clear
    );
\acc_q_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__5_n_4\,
      Q => acc_q(27),
      R => clear
    );
\acc_q_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__6_n_7\,
      Q => acc_q(28),
      R => clear
    );
\acc_q_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__6_n_6\,
      Q => acc_q(29),
      R => clear
    );
\acc_q_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry_n_5\,
      Q => acc_q(2),
      R => clear
    );
\acc_q_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__6_n_5\,
      Q => acc_q(30),
      R => clear
    );
\acc_q_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__6_n_4\,
      Q => acc_q(31),
      R => clear
    );
\acc_q_reg[32]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__7_n_7\,
      Q => acc_q(32),
      R => clear
    );
\acc_q_reg[33]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__7_n_6\,
      Q => acc_q(33),
      R => clear
    );
\acc_q_reg[34]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__7_n_5\,
      Q => acc_q(34),
      R => clear
    );
\acc_q_reg[35]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__7_n_4\,
      Q => acc_q(35),
      R => clear
    );
\acc_q_reg[36]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__8_n_7\,
      Q => acc_q(36),
      R => clear
    );
\acc_q_reg[37]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__8_n_6\,
      Q => acc_q(37),
      R => clear
    );
\acc_q_reg[38]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__8_n_5\,
      Q => acc_q(38),
      R => clear
    );
\acc_q_reg[39]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__8_n_4\,
      Q => acc_q(39),
      R => clear
    );
\acc_q_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry_n_4\,
      Q => acc_q(3),
      R => clear
    );
\acc_q_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__0_n_7\,
      Q => acc_q(4),
      R => clear
    );
\acc_q_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__0_n_6\,
      Q => acc_q(5),
      R => clear
    );
\acc_q_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__0_n_5\,
      Q => acc_q(6),
      R => clear
    );
\acc_q_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__0_n_4\,
      Q => acc_q(7),
      R => clear
    );
\acc_q_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__1_n_7\,
      Q => acc_q(8),
      R => clear
    );
\acc_q_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => fire,
      D => \acc_q0__0_carry__1_n_6\,
      Q => acc_q(9),
      R => clear
    );
d_i0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => d_i0_carry_n_0,
      CO(2) => d_i0_carry_n_1,
      CO(1) => d_i0_carry_n_2,
      CO(0) => d_i0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => s_axis_tdata(3 downto 0),
      O(3 downto 0) => d_i0(3 downto 0),
      S(3) => d_i0_carry_i_1_n_0,
      S(2) => d_i0_carry_i_2_n_0,
      S(1) => d_i0_carry_i_3_n_0,
      S(0) => d_i0_carry_i_4_n_0
    );
\d_i0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => d_i0_carry_n_0,
      CO(3) => \d_i0_carry__0_n_0\,
      CO(2) => \d_i0_carry__0_n_1\,
      CO(1) => \d_i0_carry__0_n_2\,
      CO(0) => \d_i0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(7 downto 4),
      O(3 downto 0) => d_i0(7 downto 4),
      S(3) => \d_i0_carry__0_i_1_n_0\,
      S(2) => \d_i0_carry__0_i_2_n_0\,
      S(1) => \d_i0_carry__0_i_3_n_0\,
      S(0) => \d_i0_carry__0_i_4_n_0\
    );
\d_i0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_9_n_0\,
      I3 => s_axis_tdata(7),
      O => \d_i0_carry__0_i_1_n_0\
    );
\d_i0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_10_n_0\,
      I3 => s_axis_tdata(6),
      O => \d_i0_carry__0_i_2_n_0\
    );
\d_i0_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_11_n_0\,
      I3 => s_axis_tdata(5),
      O => \d_i0_carry__0_i_3_n_0\
    );
\d_i0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__0_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry_i_12_n_0\,
      I3 => s_axis_tdata(4),
      O => \d_i0_carry__0_i_4_n_0\
    );
\d_i0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__0_n_0\,
      CO(3) => \d_i0_carry__1_n_0\,
      CO(2) => \d_i0_carry__1_n_1\,
      CO(1) => \d_i0_carry__1_n_2\,
      CO(0) => \d_i0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(11 downto 8),
      O(3 downto 0) => d_i0(11 downto 8),
      S(3) => \d_i0_carry__1_i_1_n_0\,
      S(2) => \d_i0_carry__1_i_2_n_0\,
      S(1) => \d_i0_carry__1_i_3_n_0\,
      S(0) => \d_i0_carry__1_i_4_n_0\
    );
\d_i0_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_9_n_0\,
      I3 => s_axis_tdata(11),
      O => \d_i0_carry__1_i_1_n_0\
    );
\d_i0_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_10_n_0\,
      I3 => s_axis_tdata(10),
      O => \d_i0_carry__1_i_2_n_0\
    );
\d_i0_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_11_n_0\,
      I3 => s_axis_tdata(9),
      O => \d_i0_carry__1_i_3_n_0\
    );
\d_i0_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__1_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__0_i_12_n_0\,
      I3 => s_axis_tdata(8),
      O => \d_i0_carry__1_i_4_n_0\
    );
\d_i0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__1_n_0\,
      CO(3) => \d_i0_carry__2_n_0\,
      CO(2) => \d_i0_carry__2_n_1\,
      CO(1) => \d_i0_carry__2_n_2\,
      CO(0) => \d_i0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \d_i0_carry__2_i_1_n_0\,
      DI(2 downto 0) => s_axis_tdata(14 downto 12),
      O(3 downto 0) => d_i0(15 downto 12),
      S(3) => \d_i0_carry__2_i_2_n_0\,
      S(2) => \d_i0_carry__2_i_3_n_0\,
      S(1) => \d_i0_carry__2_i_4_n_0\,
      S(0) => \d_i0_carry__2_i_5_n_0\
    );
\d_i0_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \d_i0_carry__2_i_6_n_0\,
      I1 => dc_shift(0),
      I2 => \d_i0_carry__2_i_7_n_0\,
      O => \d_i0_carry__2_i_1_n_0\
    );
\d_i0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_9_n_0\,
      I1 => s_axis_tdata(15),
      O => \d_i0_carry__2_i_2_n_0\
    );
\d_i0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_tdata(14),
      I1 => \acc_i0__0_carry__2_i_12_n_0\,
      O => \d_i0_carry__2_i_3_n_0\
    );
\d_i0_carry__2_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__2_i_11_n_0\,
      I3 => s_axis_tdata(13),
      O => \d_i0_carry__2_i_4_n_0\
    );
\d_i0_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_i0__0_carry__1_i_12_n_0\,
      I3 => s_axis_tdata(12),
      O => \d_i0_carry__2_i_5_n_0\
    );
\d_i0_carry__2_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \d_i0_carry__2_i_8_n_0\,
      I1 => \acc_i0__0_carry__1_i_16_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__2_i_13_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__1_i_15_n_0\,
      O => \d_i0_carry__2_i_6_n_0\
    );
\d_i0_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \d_i0_carry__2_i_9_n_0\,
      I1 => \acc_i0__0_carry__1_i_14_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_i0__0_carry__2_i_14_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_i0__0_carry__1_i_13_n_0\,
      O => \d_i0_carry__2_i_7_n_0\
    );
\d_i0_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(30),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(38),
      I4 => dc_shift(4),
      I5 => acc_i(22),
      O => \d_i0_carry__2_i_8_n_0\
    );
\d_i0_carry__2_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_i(29),
      I1 => acc_i(39),
      I2 => dc_shift(3),
      I3 => acc_i(37),
      I4 => dc_shift(4),
      I5 => acc_i(21),
      O => \d_i0_carry__2_i_9_n_0\
    );
\d_i0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__2_n_0\,
      CO(3) => \d_i0_carry__3_n_0\,
      CO(2) => \d_i0_carry__3_n_1\,
      CO(1) => \d_i0_carry__3_n_2\,
      CO(0) => \d_i0_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \d_i0_carry__3_i_1_n_0\,
      DI(2) => \d_i0_carry__3_i_2_n_0\,
      DI(1) => \d_i0_carry__3_i_3_n_0\,
      DI(0) => \d_i0_carry__3_i_4_n_0\,
      O(3 downto 0) => d_i0(19 downto 16),
      S(3) => \d_i0_carry__3_i_5_n_0\,
      S(2) => \d_i0_carry__3_i_6_n_0\,
      S(1) => \d_i0_carry__3_i_7_n_0\,
      S(0) => \d_i0_carry__3_i_8_n_0\
    );
\d_i0_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_9_n_0\,
      O => \d_i0_carry__3_i_1_n_0\
    );
\d_i0_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_10_n_0\,
      O => \d_i0_carry__3_i_2_n_0\
    );
\d_i0_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_11_n_0\,
      O => \d_i0_carry__3_i_3_n_0\
    );
\d_i0_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_9_n_0\,
      O => \d_i0_carry__3_i_4_n_0\
    );
\d_i0_carry__3_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_9_n_0\,
      I1 => \acc_i0__0_carry__3_i_12_n_0\,
      O => \d_i0_carry__3_i_5_n_0\
    );
\d_i0_carry__3_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_10_n_0\,
      I1 => \acc_i0__0_carry__3_i_9_n_0\,
      O => \d_i0_carry__3_i_6_n_0\
    );
\d_i0_carry__3_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_11_n_0\,
      I1 => \acc_i0__0_carry__3_i_10_n_0\,
      O => \d_i0_carry__3_i_7_n_0\
    );
\d_i0_carry__3_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__2_i_9_n_0\,
      I1 => \acc_i0__0_carry__3_i_11_n_0\,
      O => \d_i0_carry__3_i_8_n_0\
    );
\d_i0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__3_n_0\,
      CO(3) => \d_i0_carry__4_n_0\,
      CO(2) => \d_i0_carry__4_n_1\,
      CO(1) => \d_i0_carry__4_n_2\,
      CO(0) => \d_i0_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \d_i0_carry__4_i_1_n_0\,
      DI(2) => \d_i0_carry__4_i_2_n_0\,
      DI(1) => \d_i0_carry__4_i_3_n_0\,
      DI(0) => \d_i0_carry__4_i_4_n_0\,
      O(3 downto 0) => d_i0(23 downto 20),
      S(3) => \d_i0_carry__4_i_5_n_0\,
      S(2) => \d_i0_carry__4_i_6_n_0\,
      S(1) => \d_i0_carry__4_i_7_n_0\,
      S(0) => \d_i0_carry__4_i_8_n_0\
    );
\d_i0_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_9_n_0\,
      O => \d_i0_carry__4_i_1_n_0\
    );
\d_i0_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_10_n_0\,
      O => \d_i0_carry__4_i_2_n_0\
    );
\d_i0_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_11_n_0\,
      O => \d_i0_carry__4_i_3_n_0\
    );
\d_i0_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_12_n_0\,
      O => \d_i0_carry__4_i_4_n_0\
    );
\d_i0_carry__4_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_9_n_0\,
      I1 => \acc_i0__0_carry__4_i_12_n_0\,
      O => \d_i0_carry__4_i_5_n_0\
    );
\d_i0_carry__4_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_10_n_0\,
      I1 => \acc_i0__0_carry__4_i_9_n_0\,
      O => \d_i0_carry__4_i_6_n_0\
    );
\d_i0_carry__4_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_11_n_0\,
      I1 => \acc_i0__0_carry__4_i_10_n_0\,
      O => \d_i0_carry__4_i_7_n_0\
    );
\d_i0_carry__4_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__3_i_12_n_0\,
      I1 => \acc_i0__0_carry__4_i_11_n_0\,
      O => \d_i0_carry__4_i_8_n_0\
    );
\d_i0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__4_n_0\,
      CO(3) => \d_i0_carry__5_n_0\,
      CO(2) => \d_i0_carry__5_n_1\,
      CO(1) => \d_i0_carry__5_n_2\,
      CO(0) => \d_i0_carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \d_i0_carry__5_i_1_n_0\,
      DI(2) => \d_i0_carry__5_i_2_n_0\,
      DI(1) => \d_i0_carry__5_i_3_n_0\,
      DI(0) => \d_i0_carry__5_i_4_n_0\,
      O(3 downto 0) => d_i0(27 downto 24),
      S(3) => \d_i0_carry__5_i_5_n_0\,
      S(2) => \d_i0_carry__5_i_6_n_0\,
      S(1) => \d_i0_carry__5_i_7_n_0\,
      S(0) => \d_i0_carry__5_i_8_n_0\
    );
\d_i0_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_9_n_0\,
      O => \d_i0_carry__5_i_1_n_0\
    );
\d_i0_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_10_n_0\,
      O => \d_i0_carry__5_i_2_n_0\
    );
\d_i0_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_11_n_0\,
      O => \d_i0_carry__5_i_3_n_0\
    );
\d_i0_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_12_n_0\,
      O => \d_i0_carry__5_i_4_n_0\
    );
\d_i0_carry__5_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_9_n_0\,
      I1 => \acc_i0__0_carry__5_i_12_n_0\,
      O => \d_i0_carry__5_i_5_n_0\
    );
\d_i0_carry__5_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_10_n_0\,
      I1 => \acc_i0__0_carry__5_i_9_n_0\,
      O => \d_i0_carry__5_i_6_n_0\
    );
\d_i0_carry__5_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_11_n_0\,
      I1 => \acc_i0__0_carry__5_i_10_n_0\,
      O => \d_i0_carry__5_i_7_n_0\
    );
\d_i0_carry__5_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__4_i_12_n_0\,
      I1 => \acc_i0__0_carry__5_i_11_n_0\,
      O => \d_i0_carry__5_i_8_n_0\
    );
\d_i0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__5_n_0\,
      CO(3) => \d_i0_carry__6_n_0\,
      CO(2) => \d_i0_carry__6_n_1\,
      CO(1) => \d_i0_carry__6_n_2\,
      CO(0) => \d_i0_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => \d_i0_carry__6_i_1_n_0\,
      DI(2) => \d_i0_carry__6_i_2_n_0\,
      DI(1) => \d_i0_carry__6_i_3_n_0\,
      DI(0) => \d_i0_carry__6_i_4_n_0\,
      O(3 downto 0) => d_i0(31 downto 28),
      S(3) => \d_i0_carry__6_i_5_n_0\,
      S(2) => \d_i0_carry__6_i_6_n_0\,
      S(1) => \d_i0_carry__6_i_7_n_0\,
      S(0) => \d_i0_carry__6_i_8_n_0\
    );
\d_i0_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_9_n_0\,
      O => \d_i0_carry__6_i_1_n_0\
    );
\d_i0_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_10_n_0\,
      O => \d_i0_carry__6_i_2_n_0\
    );
\d_i0_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_11_n_0\,
      O => \d_i0_carry__6_i_3_n_0\
    );
\d_i0_carry__6_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_12_n_0\,
      O => \d_i0_carry__6_i_4_n_0\
    );
\d_i0_carry__6_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_9_n_0\,
      I1 => \acc_i0__0_carry__6_i_12_n_0\,
      O => \d_i0_carry__6_i_5_n_0\
    );
\d_i0_carry__6_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_10_n_0\,
      I1 => \acc_i0__0_carry__6_i_9_n_0\,
      O => \d_i0_carry__6_i_6_n_0\
    );
\d_i0_carry__6_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_11_n_0\,
      I1 => \acc_i0__0_carry__6_i_10_n_0\,
      O => \d_i0_carry__6_i_7_n_0\
    );
\d_i0_carry__6_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__5_i_12_n_0\,
      I1 => \acc_i0__0_carry__6_i_11_n_0\,
      O => \d_i0_carry__6_i_8_n_0\
    );
\d_i0_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__6_n_0\,
      CO(3) => \d_i0_carry__7_n_0\,
      CO(2) => \d_i0_carry__7_n_1\,
      CO(1) => \d_i0_carry__7_n_2\,
      CO(0) => \d_i0_carry__7_n_3\,
      CYINIT => '0',
      DI(3) => \d_i0_carry__7_i_1_n_0\,
      DI(2) => \d_i0_carry__7_i_2_n_0\,
      DI(1) => \d_i0_carry__7_i_3_n_0\,
      DI(0) => \d_i0_carry__7_i_4_n_0\,
      O(3 downto 0) => d_i0(35 downto 32),
      S(3) => \d_i0_carry__7_i_5_n_0\,
      S(2) => \d_i0_carry__7_i_6_n_0\,
      S(1) => \d_i0_carry__7_i_7_n_0\,
      S(0) => \d_i0_carry__7_i_8_n_0\
    );
\d_i0_carry__7_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_9_n_0\,
      O => \d_i0_carry__7_i_1_n_0\
    );
\d_i0_carry__7_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_10_n_0\,
      O => \d_i0_carry__7_i_2_n_0\
    );
\d_i0_carry__7_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_11_n_0\,
      O => \d_i0_carry__7_i_3_n_0\
    );
\d_i0_carry__7_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_12_n_0\,
      O => \d_i0_carry__7_i_4_n_0\
    );
\d_i0_carry__7_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_9_n_0\,
      I1 => \acc_i0__0_carry__7_i_12_n_0\,
      O => \d_i0_carry__7_i_5_n_0\
    );
\d_i0_carry__7_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_10_n_0\,
      I1 => \acc_i0__0_carry__7_i_9_n_0\,
      O => \d_i0_carry__7_i_6_n_0\
    );
\d_i0_carry__7_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_11_n_0\,
      I1 => \acc_i0__0_carry__7_i_10_n_0\,
      O => \d_i0_carry__7_i_7_n_0\
    );
\d_i0_carry__7_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__6_i_12_n_0\,
      I1 => \acc_i0__0_carry__7_i_11_n_0\,
      O => \d_i0_carry__7_i_8_n_0\
    );
\d_i0_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_i0_carry__7_n_0\,
      CO(3) => \NLW_d_i0_carry__8_CO_UNCONNECTED\(3),
      CO(2) => \d_i0_carry__8_n_1\,
      CO(1) => \d_i0_carry__8_n_2\,
      CO(0) => \d_i0_carry__8_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \d_i0_carry__8_i_1_n_0\,
      DI(1) => \d_i0_carry__8_i_2_n_0\,
      DI(0) => \d_i0_carry__8_i_3_n_0\,
      O(3 downto 0) => d_i0(39 downto 36),
      S(3) => \d_i0_carry__8_i_4_n_0\,
      S(2) => \d_i0_carry__8_i_5_n_0\,
      S(1) => \d_i0_carry__8_i_6_n_0\,
      S(0) => \d_i0_carry__8_i_7_n_0\
    );
\d_i0_carry__8_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_8_n_0\,
      O => \d_i0_carry__8_i_1_n_0\
    );
\d_i0_carry__8_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_9_n_0\,
      O => \d_i0_carry__8_i_2_n_0\
    );
\d_i0_carry__8_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_12_n_0\,
      O => \d_i0_carry__8_i_3_n_0\
    );
\d_i0_carry__8_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc_i(39),
      I1 => \acc_i0__0_carry__8_i_10_n_0\,
      O => \d_i0_carry__8_i_4_n_0\
    );
\d_i0_carry__8_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_8_n_0\,
      I1 => \acc_i0__0_carry__8_i_10_n_0\,
      O => \d_i0_carry__8_i_5_n_0\
    );
\d_i0_carry__8_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__8_i_9_n_0\,
      I1 => \acc_i0__0_carry__8_i_8_n_0\,
      O => \d_i0_carry__8_i_6_n_0\
    );
\d_i0_carry__8_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_i0__0_carry__7_i_12_n_0\,
      I1 => \acc_i0__0_carry__8_i_9_n_0\,
      O => \d_i0_carry__8_i_7_n_0\
    );
d_i0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(3),
      I1 => \acc_i0__0_carry_i_10_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry_i_12_n_0\,
      O => d_i0_carry_i_1_n_0
    );
d_i0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(2),
      I1 => \acc_i0__0_carry_i_9_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry_i_10_n_0\,
      O => d_i0_carry_i_2_n_0
    );
d_i0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(1),
      I1 => \acc_i0__0_carry_i_11_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry_i_9_n_0\,
      O => d_i0_carry_i_3_n_0
    );
d_i0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(0),
      I1 => \acc_i0__0_carry_i_13_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_i0__0_carry_i_11_n_0\,
      O => d_i0_carry_i_4_n_0
    );
d_q0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => d_q0_carry_n_0,
      CO(2) => d_q0_carry_n_1,
      CO(1) => d_q0_carry_n_2,
      CO(0) => d_q0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => s_axis_tdata(19 downto 16),
      O(3 downto 0) => d_q0(3 downto 0),
      S(3) => d_q0_carry_i_1_n_0,
      S(2) => d_q0_carry_i_2_n_0,
      S(1) => d_q0_carry_i_3_n_0,
      S(0) => d_q0_carry_i_4_n_0
    );
\d_q0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => d_q0_carry_n_0,
      CO(3) => \d_q0_carry__0_n_0\,
      CO(2) => \d_q0_carry__0_n_1\,
      CO(1) => \d_q0_carry__0_n_2\,
      CO(0) => \d_q0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(23 downto 20),
      O(3 downto 0) => d_q0(7 downto 4),
      S(3) => \d_q0_carry__0_i_1_n_0\,
      S(2) => \d_q0_carry__0_i_2_n_0\,
      S(1) => \d_q0_carry__0_i_3_n_0\,
      S(0) => \d_q0_carry__0_i_4_n_0\
    );
\d_q0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_9_n_0\,
      I3 => s_axis_tdata(23),
      O => \d_q0_carry__0_i_1_n_0\
    );
\d_q0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_10_n_0\,
      I3 => s_axis_tdata(22),
      O => \d_q0_carry__0_i_2_n_0\
    );
\d_q0_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_11_n_0\,
      I3 => s_axis_tdata(21),
      O => \d_q0_carry__0_i_3_n_0\
    );
\d_q0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__0_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry_i_12_n_0\,
      I3 => s_axis_tdata(20),
      O => \d_q0_carry__0_i_4_n_0\
    );
\d_q0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__0_n_0\,
      CO(3) => \d_q0_carry__1_n_0\,
      CO(2) => \d_q0_carry__1_n_1\,
      CO(1) => \d_q0_carry__1_n_2\,
      CO(0) => \d_q0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => s_axis_tdata(27 downto 24),
      O(3 downto 0) => d_q0(11 downto 8),
      S(3) => \d_q0_carry__1_i_1_n_0\,
      S(2) => \d_q0_carry__1_i_2_n_0\,
      S(1) => \d_q0_carry__1_i_3_n_0\,
      S(0) => \d_q0_carry__1_i_4_n_0\
    );
\d_q0_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_12_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_9_n_0\,
      I3 => s_axis_tdata(27),
      O => \d_q0_carry__1_i_1_n_0\
    );
\d_q0_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_9_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_10_n_0\,
      I3 => s_axis_tdata(26),
      O => \d_q0_carry__1_i_2_n_0\
    );
\d_q0_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_11_n_0\,
      I3 => s_axis_tdata(25),
      O => \d_q0_carry__1_i_3_n_0\
    );
\d_q0_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__1_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__0_i_12_n_0\,
      I3 => s_axis_tdata(24),
      O => \d_q0_carry__1_i_4_n_0\
    );
\d_q0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__1_n_0\,
      CO(3) => \d_q0_carry__2_n_0\,
      CO(2) => \d_q0_carry__2_n_1\,
      CO(1) => \d_q0_carry__2_n_2\,
      CO(0) => \d_q0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \d_q0_carry__2_i_1_n_0\,
      DI(2 downto 0) => s_axis_tdata(30 downto 28),
      O(3 downto 0) => d_q0(15 downto 12),
      S(3) => \d_q0_carry__2_i_2_n_0\,
      S(2) => \d_q0_carry__2_i_3_n_0\,
      S(1) => \d_q0_carry__2_i_4_n_0\,
      S(0) => \d_q0_carry__2_i_5_n_0\
    );
\d_q0_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \d_q0_carry__2_i_6_n_0\,
      I1 => dc_shift(0),
      I2 => \d_q0_carry__2_i_7_n_0\,
      O => \d_q0_carry__2_i_1_n_0\
    );
\d_q0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_9_n_0\,
      I1 => s_axis_tdata(31),
      O => \d_q0_carry__2_i_2_n_0\
    );
\d_q0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => s_axis_tdata(30),
      I1 => \acc_q0__0_carry__2_i_12_n_0\,
      O => \d_q0_carry__2_i_3_n_0\
    );
\d_q0_carry__2_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_10_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__2_i_11_n_0\,
      I3 => s_axis_tdata(29),
      O => \d_q0_carry__2_i_4_n_0\
    );
\d_q0_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"47B8"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_11_n_0\,
      I1 => dc_shift(0),
      I2 => \acc_q0__0_carry__1_i_12_n_0\,
      I3 => s_axis_tdata(28),
      O => \d_q0_carry__2_i_5_n_0\
    );
\d_q0_carry__2_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \d_q0_carry__2_i_8_n_0\,
      I1 => \acc_q0__0_carry__1_i_16_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__2_i_13_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__1_i_15_n_0\,
      O => \d_q0_carry__2_i_6_n_0\
    );
\d_q0_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \d_q0_carry__2_i_9_n_0\,
      I1 => \acc_q0__0_carry__1_i_14_n_0\,
      I2 => dc_shift(1),
      I3 => \acc_q0__0_carry__2_i_14_n_0\,
      I4 => dc_shift(2),
      I5 => \acc_q0__0_carry__1_i_13_n_0\,
      O => \d_q0_carry__2_i_7_n_0\
    );
\d_q0_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(30),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(38),
      I4 => dc_shift(4),
      I5 => acc_q(22),
      O => \d_q0_carry__2_i_8_n_0\
    );
\d_q0_carry__2_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFC0AFAFCFC0A0A0"
    )
        port map (
      I0 => acc_q(29),
      I1 => acc_q(39),
      I2 => dc_shift(3),
      I3 => acc_q(37),
      I4 => dc_shift(4),
      I5 => acc_q(21),
      O => \d_q0_carry__2_i_9_n_0\
    );
\d_q0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__2_n_0\,
      CO(3) => \d_q0_carry__3_n_0\,
      CO(2) => \d_q0_carry__3_n_1\,
      CO(1) => \d_q0_carry__3_n_2\,
      CO(0) => \d_q0_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \d_q0_carry__3_i_1_n_0\,
      DI(2) => \d_q0_carry__3_i_2_n_0\,
      DI(1) => \d_q0_carry__3_i_3_n_0\,
      DI(0) => \d_q0_carry__3_i_4_n_0\,
      O(3 downto 0) => d_q0(19 downto 16),
      S(3) => \d_q0_carry__3_i_5_n_0\,
      S(2) => \d_q0_carry__3_i_6_n_0\,
      S(1) => \d_q0_carry__3_i_7_n_0\,
      S(0) => \d_q0_carry__3_i_8_n_0\
    );
\d_q0_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_9_n_0\,
      O => \d_q0_carry__3_i_1_n_0\
    );
\d_q0_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_10_n_0\,
      O => \d_q0_carry__3_i_2_n_0\
    );
\d_q0_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_11_n_0\,
      O => \d_q0_carry__3_i_3_n_0\
    );
\d_q0_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_9_n_0\,
      O => \d_q0_carry__3_i_4_n_0\
    );
\d_q0_carry__3_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_9_n_0\,
      I1 => \acc_q0__0_carry__3_i_12_n_0\,
      O => \d_q0_carry__3_i_5_n_0\
    );
\d_q0_carry__3_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_10_n_0\,
      I1 => \acc_q0__0_carry__3_i_9_n_0\,
      O => \d_q0_carry__3_i_6_n_0\
    );
\d_q0_carry__3_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_11_n_0\,
      I1 => \acc_q0__0_carry__3_i_10_n_0\,
      O => \d_q0_carry__3_i_7_n_0\
    );
\d_q0_carry__3_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__2_i_9_n_0\,
      I1 => \acc_q0__0_carry__3_i_11_n_0\,
      O => \d_q0_carry__3_i_8_n_0\
    );
\d_q0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__3_n_0\,
      CO(3) => \d_q0_carry__4_n_0\,
      CO(2) => \d_q0_carry__4_n_1\,
      CO(1) => \d_q0_carry__4_n_2\,
      CO(0) => \d_q0_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \d_q0_carry__4_i_1_n_0\,
      DI(2) => \d_q0_carry__4_i_2_n_0\,
      DI(1) => \d_q0_carry__4_i_3_n_0\,
      DI(0) => \d_q0_carry__4_i_4_n_0\,
      O(3 downto 0) => d_q0(23 downto 20),
      S(3) => \d_q0_carry__4_i_5_n_0\,
      S(2) => \d_q0_carry__4_i_6_n_0\,
      S(1) => \d_q0_carry__4_i_7_n_0\,
      S(0) => \d_q0_carry__4_i_8_n_0\
    );
\d_q0_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_9_n_0\,
      O => \d_q0_carry__4_i_1_n_0\
    );
\d_q0_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_10_n_0\,
      O => \d_q0_carry__4_i_2_n_0\
    );
\d_q0_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_11_n_0\,
      O => \d_q0_carry__4_i_3_n_0\
    );
\d_q0_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_12_n_0\,
      O => \d_q0_carry__4_i_4_n_0\
    );
\d_q0_carry__4_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_9_n_0\,
      I1 => \acc_q0__0_carry__4_i_12_n_0\,
      O => \d_q0_carry__4_i_5_n_0\
    );
\d_q0_carry__4_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_10_n_0\,
      I1 => \acc_q0__0_carry__4_i_9_n_0\,
      O => \d_q0_carry__4_i_6_n_0\
    );
\d_q0_carry__4_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_11_n_0\,
      I1 => \acc_q0__0_carry__4_i_10_n_0\,
      O => \d_q0_carry__4_i_7_n_0\
    );
\d_q0_carry__4_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__3_i_12_n_0\,
      I1 => \acc_q0__0_carry__4_i_11_n_0\,
      O => \d_q0_carry__4_i_8_n_0\
    );
\d_q0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__4_n_0\,
      CO(3) => \d_q0_carry__5_n_0\,
      CO(2) => \d_q0_carry__5_n_1\,
      CO(1) => \d_q0_carry__5_n_2\,
      CO(0) => \d_q0_carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \d_q0_carry__5_i_1_n_0\,
      DI(2) => \d_q0_carry__5_i_2_n_0\,
      DI(1) => \d_q0_carry__5_i_3_n_0\,
      DI(0) => \d_q0_carry__5_i_4_n_0\,
      O(3 downto 0) => d_q0(27 downto 24),
      S(3) => \d_q0_carry__5_i_5_n_0\,
      S(2) => \d_q0_carry__5_i_6_n_0\,
      S(1) => \d_q0_carry__5_i_7_n_0\,
      S(0) => \d_q0_carry__5_i_8_n_0\
    );
\d_q0_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_9_n_0\,
      O => \d_q0_carry__5_i_1_n_0\
    );
\d_q0_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_10_n_0\,
      O => \d_q0_carry__5_i_2_n_0\
    );
\d_q0_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_11_n_0\,
      O => \d_q0_carry__5_i_3_n_0\
    );
\d_q0_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_12_n_0\,
      O => \d_q0_carry__5_i_4_n_0\
    );
\d_q0_carry__5_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_9_n_0\,
      I1 => \acc_q0__0_carry__5_i_12_n_0\,
      O => \d_q0_carry__5_i_5_n_0\
    );
\d_q0_carry__5_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_10_n_0\,
      I1 => \acc_q0__0_carry__5_i_9_n_0\,
      O => \d_q0_carry__5_i_6_n_0\
    );
\d_q0_carry__5_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_11_n_0\,
      I1 => \acc_q0__0_carry__5_i_10_n_0\,
      O => \d_q0_carry__5_i_7_n_0\
    );
\d_q0_carry__5_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__4_i_12_n_0\,
      I1 => \acc_q0__0_carry__5_i_11_n_0\,
      O => \d_q0_carry__5_i_8_n_0\
    );
\d_q0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__5_n_0\,
      CO(3) => \d_q0_carry__6_n_0\,
      CO(2) => \d_q0_carry__6_n_1\,
      CO(1) => \d_q0_carry__6_n_2\,
      CO(0) => \d_q0_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => \d_q0_carry__6_i_1_n_0\,
      DI(2) => \d_q0_carry__6_i_2_n_0\,
      DI(1) => \d_q0_carry__6_i_3_n_0\,
      DI(0) => \d_q0_carry__6_i_4_n_0\,
      O(3 downto 0) => d_q0(31 downto 28),
      S(3) => \d_q0_carry__6_i_5_n_0\,
      S(2) => \d_q0_carry__6_i_6_n_0\,
      S(1) => \d_q0_carry__6_i_7_n_0\,
      S(0) => \d_q0_carry__6_i_8_n_0\
    );
\d_q0_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_9_n_0\,
      O => \d_q0_carry__6_i_1_n_0\
    );
\d_q0_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_10_n_0\,
      O => \d_q0_carry__6_i_2_n_0\
    );
\d_q0_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_11_n_0\,
      O => \d_q0_carry__6_i_3_n_0\
    );
\d_q0_carry__6_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_12_n_0\,
      O => \d_q0_carry__6_i_4_n_0\
    );
\d_q0_carry__6_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_9_n_0\,
      I1 => \acc_q0__0_carry__6_i_12_n_0\,
      O => \d_q0_carry__6_i_5_n_0\
    );
\d_q0_carry__6_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_10_n_0\,
      I1 => \acc_q0__0_carry__6_i_9_n_0\,
      O => \d_q0_carry__6_i_6_n_0\
    );
\d_q0_carry__6_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_11_n_0\,
      I1 => \acc_q0__0_carry__6_i_10_n_0\,
      O => \d_q0_carry__6_i_7_n_0\
    );
\d_q0_carry__6_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__5_i_12_n_0\,
      I1 => \acc_q0__0_carry__6_i_11_n_0\,
      O => \d_q0_carry__6_i_8_n_0\
    );
\d_q0_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__6_n_0\,
      CO(3) => \d_q0_carry__7_n_0\,
      CO(2) => \d_q0_carry__7_n_1\,
      CO(1) => \d_q0_carry__7_n_2\,
      CO(0) => \d_q0_carry__7_n_3\,
      CYINIT => '0',
      DI(3) => \d_q0_carry__7_i_1_n_0\,
      DI(2) => \d_q0_carry__7_i_2_n_0\,
      DI(1) => \d_q0_carry__7_i_3_n_0\,
      DI(0) => \d_q0_carry__7_i_4_n_0\,
      O(3 downto 0) => d_q0(35 downto 32),
      S(3) => \d_q0_carry__7_i_5_n_0\,
      S(2) => \d_q0_carry__7_i_6_n_0\,
      S(1) => \d_q0_carry__7_i_7_n_0\,
      S(0) => \d_q0_carry__7_i_8_n_0\
    );
\d_q0_carry__7_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_9_n_0\,
      O => \d_q0_carry__7_i_1_n_0\
    );
\d_q0_carry__7_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_10_n_0\,
      O => \d_q0_carry__7_i_2_n_0\
    );
\d_q0_carry__7_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_11_n_0\,
      O => \d_q0_carry__7_i_3_n_0\
    );
\d_q0_carry__7_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_12_n_0\,
      O => \d_q0_carry__7_i_4_n_0\
    );
\d_q0_carry__7_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_9_n_0\,
      I1 => \acc_q0__0_carry__7_i_12_n_0\,
      O => \d_q0_carry__7_i_5_n_0\
    );
\d_q0_carry__7_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_10_n_0\,
      I1 => \acc_q0__0_carry__7_i_9_n_0\,
      O => \d_q0_carry__7_i_6_n_0\
    );
\d_q0_carry__7_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_11_n_0\,
      I1 => \acc_q0__0_carry__7_i_10_n_0\,
      O => \d_q0_carry__7_i_7_n_0\
    );
\d_q0_carry__7_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__6_i_12_n_0\,
      I1 => \acc_q0__0_carry__7_i_11_n_0\,
      O => \d_q0_carry__7_i_8_n_0\
    );
\d_q0_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \d_q0_carry__7_n_0\,
      CO(3) => \NLW_d_q0_carry__8_CO_UNCONNECTED\(3),
      CO(2) => \d_q0_carry__8_n_1\,
      CO(1) => \d_q0_carry__8_n_2\,
      CO(0) => \d_q0_carry__8_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \d_q0_carry__8_i_1_n_0\,
      DI(1) => \d_q0_carry__8_i_2_n_0\,
      DI(0) => \d_q0_carry__8_i_3_n_0\,
      O(3 downto 0) => d_q0(39 downto 36),
      S(3) => \d_q0_carry__8_i_4_n_0\,
      S(2) => \d_q0_carry__8_i_5_n_0\,
      S(1) => \d_q0_carry__8_i_6_n_0\,
      S(0) => \d_q0_carry__8_i_7_n_0\
    );
\d_q0_carry__8_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_8_n_0\,
      O => \d_q0_carry__8_i_1_n_0\
    );
\d_q0_carry__8_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_9_n_0\,
      O => \d_q0_carry__8_i_2_n_0\
    );
\d_q0_carry__8_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_12_n_0\,
      O => \d_q0_carry__8_i_3_n_0\
    );
\d_q0_carry__8_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => acc_q(39),
      I1 => \acc_q0__0_carry__8_i_10_n_0\,
      O => \d_q0_carry__8_i_4_n_0\
    );
\d_q0_carry__8_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_8_n_0\,
      I1 => \acc_q0__0_carry__8_i_10_n_0\,
      O => \d_q0_carry__8_i_5_n_0\
    );
\d_q0_carry__8_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__8_i_9_n_0\,
      I1 => \acc_q0__0_carry__8_i_8_n_0\,
      O => \d_q0_carry__8_i_6_n_0\
    );
\d_q0_carry__8_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \acc_q0__0_carry__7_i_12_n_0\,
      I1 => \acc_q0__0_carry__8_i_9_n_0\,
      O => \d_q0_carry__8_i_7_n_0\
    );
d_q0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(19),
      I1 => \acc_q0__0_carry_i_10_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry_i_12_n_0\,
      O => d_q0_carry_i_1_n_0
    );
d_q0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(18),
      I1 => \acc_q0__0_carry_i_9_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry_i_10_n_0\,
      O => d_q0_carry_i_2_n_0
    );
d_q0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(17),
      I1 => \acc_q0__0_carry_i_11_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry_i_9_n_0\,
      O => d_q0_carry_i_3_n_0
    );
d_q0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"56A6"
    )
        port map (
      I0 => s_axis_tdata(16),
      I1 => \acc_q0__0_carry_i_13_n_0\,
      I2 => dc_shift(0),
      I3 => \acc_q0__0_carry_i_11_n_0\,
      O => d_q0_carry_i_4_n_0
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(28),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(29),
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(26),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(27),
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(24),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(25),
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(22),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(23),
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(29),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(28),
      O => \i__carry__0_i_5_n_0\
    );
\i__carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(27),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(26),
      O => \i__carry__0_i_6_n_0\
    );
\i__carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(25),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(24),
      O => \i__carry__0_i_7_n_0\
    );
\i__carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(23),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(22),
      O => \i__carry__0_i_8_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(36),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(37),
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(34),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(35),
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(32),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(33),
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(30),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(31),
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(37),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(36),
      O => \i__carry__1_i_5_n_0\
    );
\i__carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(35),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(34),
      O => \i__carry__1_i_6_n_0\
    );
\i__carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(33),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(32),
      O => \i__carry__1_i_7_n_0\
    );
\i__carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(31),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(30),
      O => \i__carry__1_i_8_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => d_i0(38),
      I1 => dc_bypass,
      I2 => d_i0(39),
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(38),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(39),
      O => \i__carry__2_i_2_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(20),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(21),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(18),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(19),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_i0(16),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(17),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => d_i0(15),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(21),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(20),
      O => \i__carry_i_5_n_0\
    );
\i__carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(19),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(18),
      O => \i__carry_i_6_n_0\
    );
\i__carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_i0(17),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(16),
      O => \i__carry_i_7_n_0\
    );
\i__carry_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0C000CAA"
    )
        port map (
      I0 => d_i0(14),
      I1 => s_axis_tdata(14),
      I2 => s_axis_tdata(15),
      I3 => dc_bypass,
      I4 => d_i0(15),
      O => \i__carry_i_8_n_0\
    );
\m_axis_tdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(0),
      I2 => s_axis_tdata(0),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[0]_i_1_n_0\
    );
\m_axis_tdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(10),
      I2 => s_axis_tdata(10),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[10]_i_1_n_0\
    );
\m_axis_tdata[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(11),
      I2 => s_axis_tdata(11),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[11]_i_1_n_0\
    );
\m_axis_tdata[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(12),
      I2 => s_axis_tdata(12),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[12]_i_1_n_0\
    );
\m_axis_tdata[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(13),
      I2 => s_axis_tdata(13),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[13]_i_1_n_0\
    );
\m_axis_tdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF00B800000000"
    )
        port map (
      I0 => s_axis_tdata(14),
      I1 => dc_bypass,
      I2 => d_i0(14),
      I3 => sat161,
      I4 => sat1612_in,
      I5 => aresetn,
      O => p_1_in(14)
    );
\m_axis_tdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444444400040"
    )
        port map (
      I0 => sat1612_in,
      I1 => aresetn,
      I2 => d_i0(15),
      I3 => dc_bypass,
      I4 => s_axis_tdata(15),
      I5 => sat161,
      O => p_1_in(15)
    );
\m_axis_tdata[16]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(0),
      I2 => s_axis_tdata(16),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(0)
    );
\m_axis_tdata[17]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(1),
      I2 => s_axis_tdata(17),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(1)
    );
\m_axis_tdata[18]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(2),
      I2 => s_axis_tdata(18),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(2)
    );
\m_axis_tdata[19]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(3),
      I2 => s_axis_tdata(19),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(3)
    );
\m_axis_tdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(1),
      I2 => s_axis_tdata(1),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[1]_i_1_n_0\
    );
\m_axis_tdata[20]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(4),
      I2 => s_axis_tdata(20),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(4)
    );
\m_axis_tdata[21]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(5),
      I2 => s_axis_tdata(21),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(5)
    );
\m_axis_tdata[22]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(6),
      I2 => s_axis_tdata(22),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(6)
    );
\m_axis_tdata[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(7),
      I2 => s_axis_tdata(23),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(7)
    );
\m_axis_tdata[24]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(8),
      I2 => s_axis_tdata(24),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(8)
    );
\m_axis_tdata[25]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(9),
      I2 => s_axis_tdata(25),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(9)
    );
\m_axis_tdata[26]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(10),
      I2 => s_axis_tdata(26),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(10)
    );
\m_axis_tdata[27]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(11),
      I2 => s_axis_tdata(27),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(11)
    );
\m_axis_tdata[28]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(12),
      I2 => s_axis_tdata(28),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(12)
    );
\m_axis_tdata[29]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => clear
    );
\m_axis_tdata[29]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1610_in,
      I1 => d_q0(13),
      I2 => s_axis_tdata(29),
      I3 => dc_bypass,
      I4 => sat1611_in,
      O => sat16_return(13)
    );
\m_axis_tdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(2),
      I2 => s_axis_tdata(2),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[2]_i_1_n_0\
    );
\m_axis_tdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF00B800000000"
    )
        port map (
      I0 => s_axis_tdata(30),
      I1 => dc_bypass,
      I2 => d_q0(14),
      I3 => sat1611_in,
      I4 => sat1610_in,
      I5 => aresetn,
      O => p_1_in(30)
    );
\m_axis_tdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8F"
    )
        port map (
      I0 => m_axis_tvalid0,
      I1 => \pos[0]_i_2_n_0\,
      I2 => aresetn,
      O => \m_axis_tdata[31]_i_1_n_0\
    );
\m_axis_tdata[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444444400040"
    )
        port map (
      I0 => sat1610_in,
      I1 => aresetn,
      I2 => d_q0(15),
      I3 => dc_bypass,
      I4 => s_axis_tdata(31),
      I5 => sat1611_in,
      O => p_1_in(31)
    );
\m_axis_tdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(3),
      I2 => s_axis_tdata(3),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[3]_i_1_n_0\
    );
\m_axis_tdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(4),
      I2 => s_axis_tdata(4),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[4]_i_1_n_0\
    );
\m_axis_tdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(5),
      I2 => s_axis_tdata(5),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[5]_i_1_n_0\
    );
\m_axis_tdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(6),
      I2 => s_axis_tdata(6),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[6]_i_1_n_0\
    );
\m_axis_tdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(7),
      I2 => s_axis_tdata(7),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[7]_i_1_n_0\
    );
\m_axis_tdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(8),
      I2 => s_axis_tdata(8),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[8]_i_1_n_0\
    );
\m_axis_tdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAFAEE"
    )
        port map (
      I0 => sat1612_in,
      I1 => d_i0(9),
      I2 => s_axis_tdata(9),
      I3 => dc_bypass,
      I4 => sat161,
      O => \m_axis_tdata[9]_i_1_n_0\
    );
\m_axis_tdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[0]_i_1_n_0\,
      Q => m_axis_tdata(0),
      R => clear
    );
\m_axis_tdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[10]_i_1_n_0\,
      Q => m_axis_tdata(10),
      R => clear
    );
\m_axis_tdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[11]_i_1_n_0\,
      Q => m_axis_tdata(11),
      R => clear
    );
\m_axis_tdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[12]_i_1_n_0\,
      Q => m_axis_tdata(12),
      R => clear
    );
\m_axis_tdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[13]_i_1_n_0\,
      Q => m_axis_tdata(13),
      R => clear
    );
\m_axis_tdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => p_1_in(14),
      Q => m_axis_tdata(14),
      R => '0'
    );
\m_axis_tdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => p_1_in(15),
      Q => m_axis_tdata(15),
      R => '0'
    );
\m_axis_tdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(0),
      Q => m_axis_tdata(16),
      R => clear
    );
\m_axis_tdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(1),
      Q => m_axis_tdata(17),
      R => clear
    );
\m_axis_tdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(2),
      Q => m_axis_tdata(18),
      R => clear
    );
\m_axis_tdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(3),
      Q => m_axis_tdata(19),
      R => clear
    );
\m_axis_tdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[1]_i_1_n_0\,
      Q => m_axis_tdata(1),
      R => clear
    );
\m_axis_tdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(4),
      Q => m_axis_tdata(20),
      R => clear
    );
\m_axis_tdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(5),
      Q => m_axis_tdata(21),
      R => clear
    );
\m_axis_tdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(6),
      Q => m_axis_tdata(22),
      R => clear
    );
\m_axis_tdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(7),
      Q => m_axis_tdata(23),
      R => clear
    );
\m_axis_tdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(8),
      Q => m_axis_tdata(24),
      R => clear
    );
\m_axis_tdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(9),
      Q => m_axis_tdata(25),
      R => clear
    );
\m_axis_tdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(10),
      Q => m_axis_tdata(26),
      R => clear
    );
\m_axis_tdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(11),
      Q => m_axis_tdata(27),
      R => clear
    );
\m_axis_tdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(12),
      Q => m_axis_tdata(28),
      R => clear
    );
\m_axis_tdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => sat16_return(13),
      Q => m_axis_tdata(29),
      R => clear
    );
\m_axis_tdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[2]_i_1_n_0\,
      Q => m_axis_tdata(2),
      R => clear
    );
\m_axis_tdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => p_1_in(30),
      Q => m_axis_tdata(30),
      R => '0'
    );
\m_axis_tdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => p_1_in(31),
      Q => m_axis_tdata(31),
      R => '0'
    );
\m_axis_tdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[3]_i_1_n_0\,
      Q => m_axis_tdata(3),
      R => clear
    );
\m_axis_tdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[4]_i_1_n_0\,
      Q => m_axis_tdata(4),
      R => clear
    );
\m_axis_tdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[5]_i_1_n_0\,
      Q => m_axis_tdata(5),
      R => clear
    );
\m_axis_tdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[6]_i_1_n_0\,
      Q => m_axis_tdata(6),
      R => clear
    );
\m_axis_tdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[7]_i_1_n_0\,
      Q => m_axis_tdata(7),
      R => clear
    );
\m_axis_tdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[8]_i_1_n_0\,
      Q => m_axis_tdata(8),
      R => clear
    );
\m_axis_tdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \m_axis_tdata[31]_i_1_n_0\,
      D => \m_axis_tdata[9]_i_1_n_0\,
      Q => m_axis_tdata(9),
      R => clear
    );
m_axis_tlast_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EA2A0000"
    )
        port map (
      I0 => \^m_axis_tlast\,
      I1 => m_axis_tvalid0,
      I2 => \pos[0]_i_2_n_0\,
      I3 => \pos0_carry__0_n_3\,
      I4 => aresetn,
      O => m_axis_tlast_i_1_n_0
    );
m_axis_tlast_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => m_axis_tlast_i_1_n_0,
      Q => \^m_axis_tlast\,
      R => '0'
    );
m_axis_tvalid0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => m_axis_tvalid0_carry_n_0,
      CO(2) => m_axis_tvalid0_carry_n_1,
      CO(1) => m_axis_tvalid0_carry_n_2,
      CO(0) => m_axis_tvalid0_carry_n_3,
      CYINIT => '1',
      DI(3) => m_axis_tvalid0_carry_i_1_n_0,
      DI(2) => m_axis_tvalid0_carry_i_2_n_0,
      DI(1) => m_axis_tvalid0_carry_i_3_n_0,
      DI(0) => m_axis_tvalid0_carry_i_4_n_0,
      O(3 downto 0) => NLW_m_axis_tvalid0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => m_axis_tvalid0_carry_i_5_n_0,
      S(2) => m_axis_tvalid0_carry_i_6_n_0,
      S(1) => m_axis_tvalid0_carry_i_7_n_0,
      S(0) => m_axis_tvalid0_carry_i_8_n_0
    );
\m_axis_tvalid0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => m_axis_tvalid0_carry_n_0,
      CO(3) => \NLW_m_axis_tvalid0_carry__0_CO_UNCONNECTED\(3),
      CO(2) => m_axis_tvalid0,
      CO(1) => \m_axis_tvalid0_carry__0_n_2\,
      CO(0) => \m_axis_tvalid0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => pos_reg(12),
      DI(1) => \m_axis_tvalid0_carry__0_i_1_n_0\,
      DI(0) => \m_axis_tvalid0_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_m_axis_tvalid0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \m_axis_tvalid0_carry__0_i_3_n_0\,
      S(1) => \m_axis_tvalid0_carry__0_i_4_n_0\,
      S(0) => \m_axis_tvalid0_carry__0_i_5_n_0\
    );
\m_axis_tvalid0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pos_reg(10),
      I1 => cp_len(10),
      I2 => cp_len(11),
      I3 => pos_reg(11),
      O => \m_axis_tvalid0_carry__0_i_1_n_0\
    );
\m_axis_tvalid0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pos_reg(8),
      I1 => cp_len(8),
      I2 => cp_len(9),
      I3 => pos_reg(9),
      O => \m_axis_tvalid0_carry__0_i_2_n_0\
    );
\m_axis_tvalid0_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pos_reg(12),
      O => \m_axis_tvalid0_carry__0_i_3_n_0\
    );
\m_axis_tvalid0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => cp_len(11),
      I1 => pos_reg(11),
      I2 => cp_len(10),
      I3 => pos_reg(10),
      O => \m_axis_tvalid0_carry__0_i_4_n_0\
    );
\m_axis_tvalid0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => cp_len(9),
      I1 => pos_reg(9),
      I2 => cp_len(8),
      I3 => pos_reg(8),
      O => \m_axis_tvalid0_carry__0_i_5_n_0\
    );
m_axis_tvalid0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pos_reg(6),
      I1 => cp_len(6),
      I2 => cp_len(7),
      I3 => pos_reg(7),
      O => m_axis_tvalid0_carry_i_1_n_0
    );
m_axis_tvalid0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pos_reg(4),
      I1 => cp_len(4),
      I2 => cp_len(5),
      I3 => pos_reg(5),
      O => m_axis_tvalid0_carry_i_2_n_0
    );
m_axis_tvalid0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pos_reg(2),
      I1 => cp_len(2),
      I2 => cp_len(3),
      I3 => pos_reg(3),
      O => m_axis_tvalid0_carry_i_3_n_0
    );
m_axis_tvalid0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => pos_reg(0),
      I1 => cp_len(0),
      I2 => cp_len(1),
      I3 => pos_reg(1),
      O => m_axis_tvalid0_carry_i_4_n_0
    );
m_axis_tvalid0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => cp_len(7),
      I1 => pos_reg(7),
      I2 => cp_len(6),
      I3 => pos_reg(6),
      O => m_axis_tvalid0_carry_i_5_n_0
    );
m_axis_tvalid0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => cp_len(5),
      I1 => pos_reg(5),
      I2 => cp_len(4),
      I3 => pos_reg(4),
      O => m_axis_tvalid0_carry_i_6_n_0
    );
m_axis_tvalid0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => cp_len(3),
      I1 => pos_reg(3),
      I2 => cp_len(2),
      I3 => pos_reg(2),
      O => m_axis_tvalid0_carry_i_7_n_0
    );
m_axis_tvalid0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pos_reg(0),
      I1 => cp_len(0),
      I2 => pos_reg(1),
      I3 => cp_len(1),
      O => m_axis_tvalid0_carry_i_8_n_0
    );
m_axis_tvalid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA080808"
    )
        port map (
      I0 => aresetn,
      I1 => \^m_axis_tvalid_reg_0\,
      I2 => m_axis_tready,
      I3 => m_axis_tvalid0,
      I4 => \pos[0]_i_2_n_0\,
      O => m_axis_tvalid_i_1_n_0
    );
m_axis_tvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => m_axis_tvalid_i_1_n_0,
      Q => \^m_axis_tvalid_reg_0\,
      R => '0'
    );
ovf0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => ovf0_carry_n_0,
      CO(2) => ovf0_carry_n_1,
      CO(1) => ovf0_carry_n_2,
      CO(0) => ovf0_carry_n_3,
      CYINIT => '0',
      DI(3) => ovf0_carry_i_1_n_0,
      DI(2) => ovf0_carry_i_2_n_0,
      DI(1) => ovf0_carry_i_3_n_0,
      DI(0) => ovf0_carry_i_4_n_0,
      O(3 downto 0) => NLW_ovf0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => ovf0_carry_i_5_n_0,
      S(2) => ovf0_carry_i_6_n_0,
      S(1) => ovf0_carry_i_7_n_0,
      S(0) => ovf0_carry_i_8_n_0
    );
\ovf0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => ovf0_carry_n_0,
      CO(3) => \ovf0_carry__0_n_0\,
      CO(2) => \ovf0_carry__0_n_1\,
      CO(1) => \ovf0_carry__0_n_2\,
      CO(0) => \ovf0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \ovf0_carry__0_i_1_n_0\,
      DI(2) => \ovf0_carry__0_i_2_n_0\,
      DI(1) => \ovf0_carry__0_i_3_n_0\,
      DI(0) => \ovf0_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_ovf0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \ovf0_carry__0_i_5_n_0\,
      S(2) => \ovf0_carry__0_i_6_n_0\,
      S(1) => \ovf0_carry__0_i_7_n_0\,
      S(0) => \ovf0_carry__0_i_8_n_0\
    );
\ovf0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(29),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(28),
      O => \ovf0_carry__0_i_1_n_0\
    );
\ovf0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(27),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(26),
      O => \ovf0_carry__0_i_2_n_0\
    );
\ovf0_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(25),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(24),
      O => \ovf0_carry__0_i_3_n_0\
    );
\ovf0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(23),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(22),
      O => \ovf0_carry__0_i_4_n_0\
    );
\ovf0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(28),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(29),
      O => \ovf0_carry__0_i_5_n_0\
    );
\ovf0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(26),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(27),
      O => \ovf0_carry__0_i_6_n_0\
    );
\ovf0_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(24),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(25),
      O => \ovf0_carry__0_i_7_n_0\
    );
\ovf0_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(22),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(23),
      O => \ovf0_carry__0_i_8_n_0\
    );
\ovf0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf0_carry__0_n_0\,
      CO(3) => \ovf0_carry__1_n_0\,
      CO(2) => \ovf0_carry__1_n_1\,
      CO(1) => \ovf0_carry__1_n_2\,
      CO(0) => \ovf0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \ovf0_carry__1_i_1_n_0\,
      DI(2) => \ovf0_carry__1_i_2_n_0\,
      DI(1) => \ovf0_carry__1_i_3_n_0\,
      DI(0) => \ovf0_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_ovf0_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \ovf0_carry__1_i_5_n_0\,
      S(2) => \ovf0_carry__1_i_6_n_0\,
      S(1) => \ovf0_carry__1_i_7_n_0\,
      S(0) => \ovf0_carry__1_i_8_n_0\
    );
\ovf0_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(37),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(36),
      O => \ovf0_carry__1_i_1_n_0\
    );
\ovf0_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(35),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(34),
      O => \ovf0_carry__1_i_2_n_0\
    );
\ovf0_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(33),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(32),
      O => \ovf0_carry__1_i_3_n_0\
    );
\ovf0_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(31),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(30),
      O => \ovf0_carry__1_i_4_n_0\
    );
\ovf0_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(36),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(37),
      O => \ovf0_carry__1_i_5_n_0\
    );
\ovf0_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(34),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(35),
      O => \ovf0_carry__1_i_6_n_0\
    );
\ovf0_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(32),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(33),
      O => \ovf0_carry__1_i_7_n_0\
    );
\ovf0_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(30),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(31),
      O => \ovf0_carry__1_i_8_n_0\
    );
\ovf0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf0_carry__1_n_0\,
      CO(3 downto 1) => \NLW_ovf0_carry__2_CO_UNCONNECTED\(3 downto 1),
      CO(0) => sat1611_in,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \ovf0_carry__2_i_1_n_0\,
      O(3 downto 0) => \NLW_ovf0_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \ovf0_carry__2_i_2_n_0\
    );
\ovf0_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => d_q0(39),
      I1 => dc_bypass,
      I2 => d_q0(38),
      O => \ovf0_carry__2_i_1_n_0\
    );
\ovf0_carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(38),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(39),
      O => \ovf0_carry__2_i_2_n_0\
    );
ovf0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(21),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(20),
      O => ovf0_carry_i_1_n_0
    );
ovf0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(19),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(18),
      O => ovf0_carry_i_2_n_0
    );
ovf0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_q0(17),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(16),
      O => ovf0_carry_i_3_n_0
    );
ovf0_carry_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"47"
    )
        port map (
      I0 => s_axis_tdata(31),
      I1 => dc_bypass,
      I2 => d_q0(15),
      O => ovf0_carry_i_4_n_0
    );
ovf0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(20),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(21),
      O => ovf0_carry_i_5_n_0
    );
ovf0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(18),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(19),
      O => ovf0_carry_i_6_n_0
    );
ovf0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_q0(16),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(17),
      O => ovf0_carry_i_7_n_0
    );
ovf0_carry_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000CAA0C"
    )
        port map (
      I0 => s_axis_tdata(31),
      I1 => d_q0(15),
      I2 => d_q0(14),
      I3 => dc_bypass,
      I4 => s_axis_tdata(30),
      O => ovf0_carry_i_8_n_0
    );
ovf1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => ovf1_carry_n_0,
      CO(2) => ovf1_carry_n_1,
      CO(1) => ovf1_carry_n_2,
      CO(0) => ovf1_carry_n_3,
      CYINIT => '0',
      DI(3) => \ovf1_carry_i_1__1_n_0\,
      DI(2) => \ovf1_carry_i_2__2_n_0\,
      DI(1) => \ovf1_carry_i_3__1_n_0\,
      DI(0) => \ovf1_carry_i_4__1_n_0\,
      O(3 downto 0) => NLW_ovf1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => \ovf1_carry_i_5__1_n_0\,
      S(2) => \ovf1_carry_i_6__1_n_0\,
      S(1) => \ovf1_carry_i_7__1_n_0\,
      S(0) => ovf1_carry_i_8_n_0
    );
\ovf1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => ovf1_carry_n_0,
      CO(3) => \ovf1_carry__0_n_0\,
      CO(2) => \ovf1_carry__0_n_1\,
      CO(1) => \ovf1_carry__0_n_2\,
      CO(0) => \ovf1_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \ovf1_carry_i_1__0_n_0\,
      DI(2) => \ovf1_carry_i_2__1_n_0\,
      DI(1) => \ovf1_carry_i_3__0_n_0\,
      DI(0) => \ovf1_carry_i_4__0_n_0\,
      O(3 downto 0) => \NLW_ovf1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \ovf1_carry_i_5__0_n_0\,
      S(2) => \ovf1_carry_i_6__0_n_0\,
      S(1) => \ovf1_carry_i_7__0_n_0\,
      S(0) => \ovf1_carry_i_8__1_n_0\
    );
\ovf1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf1_carry__0_n_0\,
      CO(3) => \ovf1_carry__1_n_0\,
      CO(2) => \ovf1_carry__1_n_1\,
      CO(1) => \ovf1_carry__1_n_2\,
      CO(0) => \ovf1_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => ovf1_carry_i_1_n_0,
      DI(2) => \ovf1_carry_i_2__0_n_0\,
      DI(1) => ovf1_carry_i_3_n_0,
      DI(0) => ovf1_carry_i_4_n_0,
      O(3 downto 0) => \NLW_ovf1_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => ovf1_carry_i_5_n_0,
      S(2) => ovf1_carry_i_6_n_0,
      S(1) => ovf1_carry_i_7_n_0,
      S(0) => \ovf1_carry_i_8__0_n_0\
    );
\ovf1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf1_carry__1_n_0\,
      CO(3 downto 1) => \NLW_ovf1_carry__2_CO_UNCONNECTED\(3 downto 1),
      CO(0) => sat1610_in,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \ovf1_carry_i_1__2_n_0\,
      O(3 downto 0) => \NLW_ovf1_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => ovf1_carry_i_2_n_0
    );
ovf1_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(36),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(37),
      O => ovf1_carry_i_1_n_0
    );
\ovf1_carry_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(28),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(29),
      O => \ovf1_carry_i_1__0_n_0\
    );
\ovf1_carry_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(20),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(21),
      O => \ovf1_carry_i_1__1_n_0\
    );
\ovf1_carry_i_1__2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => d_q0(38),
      I1 => dc_bypass,
      I2 => d_q0(39),
      O => \ovf1_carry_i_1__2_n_0\
    );
ovf1_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(38),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(39),
      O => ovf1_carry_i_2_n_0
    );
\ovf1_carry_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(34),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(35),
      O => \ovf1_carry_i_2__0_n_0\
    );
\ovf1_carry_i_2__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(26),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(27),
      O => \ovf1_carry_i_2__1_n_0\
    );
\ovf1_carry_i_2__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(18),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(19),
      O => \ovf1_carry_i_2__2_n_0\
    );
ovf1_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(32),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(33),
      O => ovf1_carry_i_3_n_0
    );
\ovf1_carry_i_3__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(24),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(25),
      O => \ovf1_carry_i_3__0_n_0\
    );
\ovf1_carry_i_3__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(16),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(17),
      O => \ovf1_carry_i_3__1_n_0\
    );
ovf1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(30),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(31),
      O => ovf1_carry_i_4_n_0
    );
\ovf1_carry_i_4__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => d_q0(22),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      I3 => d_q0(23),
      O => \ovf1_carry_i_4__0_n_0\
    );
\ovf1_carry_i_4__1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E2"
    )
        port map (
      I0 => d_q0(15),
      I1 => dc_bypass,
      I2 => s_axis_tdata(31),
      O => \ovf1_carry_i_4__1_n_0\
    );
ovf1_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(37),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(36),
      O => ovf1_carry_i_5_n_0
    );
\ovf1_carry_i_5__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(29),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(28),
      O => \ovf1_carry_i_5__0_n_0\
    );
\ovf1_carry_i_5__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(21),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(20),
      O => \ovf1_carry_i_5__1_n_0\
    );
ovf1_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(35),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(34),
      O => ovf1_carry_i_6_n_0
    );
\ovf1_carry_i_6__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(27),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(26),
      O => \ovf1_carry_i_6__0_n_0\
    );
\ovf1_carry_i_6__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(19),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(18),
      O => \ovf1_carry_i_6__1_n_0\
    );
ovf1_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(33),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(32),
      O => ovf1_carry_i_7_n_0
    );
\ovf1_carry_i_7__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(25),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(24),
      O => \ovf1_carry_i_7__0_n_0\
    );
\ovf1_carry_i_7__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(17),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(16),
      O => \ovf1_carry_i_7__1_n_0\
    );
ovf1_carry_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0C000CAA"
    )
        port map (
      I0 => d_q0(14),
      I1 => s_axis_tdata(30),
      I2 => s_axis_tdata(31),
      I3 => dc_bypass,
      I4 => d_q0(15),
      O => ovf1_carry_i_8_n_0
    );
\ovf1_carry_i_8__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(31),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(30),
      O => \ovf1_carry_i_8__0_n_0\
    );
\ovf1_carry_i_8__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3035"
    )
        port map (
      I0 => d_q0(23),
      I1 => s_axis_tdata(31),
      I2 => dc_bypass,
      I3 => d_q0(22),
      O => \ovf1_carry_i_8__1_n_0\
    );
ovf2_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => ovf2_carry_n_0,
      CO(2) => ovf2_carry_n_1,
      CO(1) => ovf2_carry_n_2,
      CO(0) => ovf2_carry_n_3,
      CYINIT => '0',
      DI(3) => ovf2_carry_i_1_n_0,
      DI(2) => ovf2_carry_i_2_n_0,
      DI(1) => ovf2_carry_i_3_n_0,
      DI(0) => ovf2_carry_i_4_n_0,
      O(3 downto 0) => NLW_ovf2_carry_O_UNCONNECTED(3 downto 0),
      S(3) => ovf2_carry_i_5_n_0,
      S(2) => ovf2_carry_i_6_n_0,
      S(1) => ovf2_carry_i_7_n_0,
      S(0) => ovf2_carry_i_8_n_0
    );
\ovf2_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => ovf2_carry_n_0,
      CO(3) => \ovf2_carry__0_n_0\,
      CO(2) => \ovf2_carry__0_n_1\,
      CO(1) => \ovf2_carry__0_n_2\,
      CO(0) => \ovf2_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \ovf2_carry__0_i_1_n_0\,
      DI(2) => \ovf2_carry__0_i_2_n_0\,
      DI(1) => \ovf2_carry__0_i_3_n_0\,
      DI(0) => \ovf2_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_ovf2_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \ovf2_carry__0_i_5_n_0\,
      S(2) => \ovf2_carry__0_i_6_n_0\,
      S(1) => \ovf2_carry__0_i_7_n_0\,
      S(0) => \ovf2_carry__0_i_8_n_0\
    );
\ovf2_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(29),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(28),
      O => \ovf2_carry__0_i_1_n_0\
    );
\ovf2_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(27),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(26),
      O => \ovf2_carry__0_i_2_n_0\
    );
\ovf2_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(25),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(24),
      O => \ovf2_carry__0_i_3_n_0\
    );
\ovf2_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(23),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(22),
      O => \ovf2_carry__0_i_4_n_0\
    );
\ovf2_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(28),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(29),
      O => \ovf2_carry__0_i_5_n_0\
    );
\ovf2_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(26),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(27),
      O => \ovf2_carry__0_i_6_n_0\
    );
\ovf2_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(24),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(25),
      O => \ovf2_carry__0_i_7_n_0\
    );
\ovf2_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(22),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(23),
      O => \ovf2_carry__0_i_8_n_0\
    );
\ovf2_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf2_carry__0_n_0\,
      CO(3) => \ovf2_carry__1_n_0\,
      CO(2) => \ovf2_carry__1_n_1\,
      CO(1) => \ovf2_carry__1_n_2\,
      CO(0) => \ovf2_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \ovf2_carry__1_i_1_n_0\,
      DI(2) => \ovf2_carry__1_i_2_n_0\,
      DI(1) => \ovf2_carry__1_i_3_n_0\,
      DI(0) => \ovf2_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_ovf2_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \ovf2_carry__1_i_5_n_0\,
      S(2) => \ovf2_carry__1_i_6_n_0\,
      S(1) => \ovf2_carry__1_i_7_n_0\,
      S(0) => \ovf2_carry__1_i_8_n_0\
    );
\ovf2_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(37),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(36),
      O => \ovf2_carry__1_i_1_n_0\
    );
\ovf2_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(35),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(34),
      O => \ovf2_carry__1_i_2_n_0\
    );
\ovf2_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(33),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(32),
      O => \ovf2_carry__1_i_3_n_0\
    );
\ovf2_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(31),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(30),
      O => \ovf2_carry__1_i_4_n_0\
    );
\ovf2_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(36),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(37),
      O => \ovf2_carry__1_i_5_n_0\
    );
\ovf2_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(34),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(35),
      O => \ovf2_carry__1_i_6_n_0\
    );
\ovf2_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(32),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(33),
      O => \ovf2_carry__1_i_7_n_0\
    );
\ovf2_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(30),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(31),
      O => \ovf2_carry__1_i_8_n_0\
    );
\ovf2_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf2_carry__1_n_0\,
      CO(3 downto 1) => \NLW_ovf2_carry__2_CO_UNCONNECTED\(3 downto 1),
      CO(0) => sat161,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \ovf2_carry__2_i_1_n_0\,
      O(3 downto 0) => \NLW_ovf2_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \ovf2_carry__2_i_2_n_0\
    );
\ovf2_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => d_i0(39),
      I1 => dc_bypass,
      I2 => d_i0(38),
      O => \ovf2_carry__2_i_1_n_0\
    );
\ovf2_carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(38),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(39),
      O => \ovf2_carry__2_i_2_n_0\
    );
ovf2_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(21),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(20),
      O => ovf2_carry_i_1_n_0
    );
ovf2_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(19),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(18),
      O => ovf2_carry_i_2_n_0
    );
ovf2_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1D3F"
    )
        port map (
      I0 => d_i0(17),
      I1 => dc_bypass,
      I2 => s_axis_tdata(15),
      I3 => d_i0(16),
      O => ovf2_carry_i_3_n_0
    );
ovf2_carry_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"47"
    )
        port map (
      I0 => s_axis_tdata(15),
      I1 => dc_bypass,
      I2 => d_i0(15),
      O => ovf2_carry_i_4_n_0
    );
ovf2_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(20),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(21),
      O => ovf2_carry_i_5_n_0
    );
ovf2_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(18),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(19),
      O => ovf2_carry_i_6_n_0
    );
ovf2_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"CAC0"
    )
        port map (
      I0 => d_i0(16),
      I1 => s_axis_tdata(15),
      I2 => dc_bypass,
      I3 => d_i0(17),
      O => ovf2_carry_i_7_n_0
    );
ovf2_carry_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000CAA0C"
    )
        port map (
      I0 => s_axis_tdata(15),
      I1 => d_i0(15),
      I2 => d_i0(14),
      I3 => dc_bypass,
      I4 => s_axis_tdata(14),
      O => ovf2_carry_i_8_n_0
    );
\ovf2_inferred__0/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \ovf2_inferred__0/i__carry_n_0\,
      CO(2) => \ovf2_inferred__0/i__carry_n_1\,
      CO(1) => \ovf2_inferred__0/i__carry_n_2\,
      CO(0) => \ovf2_inferred__0/i__carry_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry_i_1_n_0\,
      DI(2) => \i__carry_i_2_n_0\,
      DI(1) => \i__carry_i_3_n_0\,
      DI(0) => \i__carry_i_4_n_0\,
      O(3 downto 0) => \NLW_ovf2_inferred__0/i__carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry_i_5_n_0\,
      S(2) => \i__carry_i_6_n_0\,
      S(1) => \i__carry_i_7_n_0\,
      S(0) => \i__carry_i_8_n_0\
    );
\ovf2_inferred__0/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf2_inferred__0/i__carry_n_0\,
      CO(3) => \ovf2_inferred__0/i__carry__0_n_0\,
      CO(2) => \ovf2_inferred__0/i__carry__0_n_1\,
      CO(1) => \ovf2_inferred__0/i__carry__0_n_2\,
      CO(0) => \ovf2_inferred__0/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__0_i_1_n_0\,
      DI(2) => \i__carry__0_i_2_n_0\,
      DI(1) => \i__carry__0_i_3_n_0\,
      DI(0) => \i__carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_ovf2_inferred__0/i__carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__0_i_5_n_0\,
      S(2) => \i__carry__0_i_6_n_0\,
      S(1) => \i__carry__0_i_7_n_0\,
      S(0) => \i__carry__0_i_8_n_0\
    );
\ovf2_inferred__0/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf2_inferred__0/i__carry__0_n_0\,
      CO(3) => \ovf2_inferred__0/i__carry__1_n_0\,
      CO(2) => \ovf2_inferred__0/i__carry__1_n_1\,
      CO(1) => \ovf2_inferred__0/i__carry__1_n_2\,
      CO(0) => \ovf2_inferred__0/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__1_i_1_n_0\,
      DI(2) => \i__carry__1_i_2_n_0\,
      DI(1) => \i__carry__1_i_3_n_0\,
      DI(0) => \i__carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_ovf2_inferred__0/i__carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \i__carry__1_i_5_n_0\,
      S(2) => \i__carry__1_i_6_n_0\,
      S(1) => \i__carry__1_i_7_n_0\,
      S(0) => \i__carry__1_i_8_n_0\
    );
\ovf2_inferred__0/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \ovf2_inferred__0/i__carry__1_n_0\,
      CO(3 downto 1) => \NLW_ovf2_inferred__0/i__carry__2_CO_UNCONNECTED\(3 downto 1),
      CO(0) => sat1612_in,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \i__carry__2_i_1_n_0\,
      O(3 downto 0) => \NLW_ovf2_inferred__0/i__carry__2_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \i__carry__2_i_2_n_0\
    );
pos0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => pos0_carry_n_0,
      CO(2) => pos0_carry_n_1,
      CO(1) => pos0_carry_n_2,
      CO(0) => pos0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_pos0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => pos0_carry_i_1_n_0,
      S(2) => pos0_carry_i_2_n_0,
      S(1) => pos0_carry_i_3_n_0,
      S(0) => pos0_carry_i_4_n_0
    );
\pos0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => pos0_carry_n_0,
      CO(3 downto 1) => \NLW_pos0_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \pos0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_pos0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \pos0_carry__0_i_1_n_0\
    );
\pos0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => pos1(12),
      I1 => pos_reg(12),
      O => \pos0_carry__0_i_1_n_0\
    );
pos0_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => pos_reg(10),
      I1 => pos1(10),
      I2 => pos_reg(9),
      I3 => pos1(9),
      I4 => pos1(11),
      I5 => pos_reg(11),
      O => pos0_carry_i_1_n_0
    );
pos0_carry_i_10: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(9),
      O => pos0_carry_i_10_n_0
    );
pos0_carry_i_11: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(8),
      O => pos0_carry_i_11_n_0
    );
pos0_carry_i_12: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(7),
      O => pos0_carry_i_12_n_0
    );
pos0_carry_i_13: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(6),
      O => pos0_carry_i_13_n_0
    );
pos0_carry_i_14: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(5),
      O => pos0_carry_i_14_n_0
    );
pos0_carry_i_15: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(4),
      O => pos0_carry_i_15_n_0
    );
pos0_carry_i_16: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(3),
      O => pos0_carry_i_16_n_0
    );
pos0_carry_i_17: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(2),
      O => pos0_carry_i_17_n_0
    );
pos0_carry_i_18: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(1),
      O => pos0_carry_i_18_n_0
    );
pos0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => pos_reg(7),
      I1 => pos1(7),
      I2 => pos_reg(6),
      I3 => pos1(6),
      I4 => pos1(8),
      I5 => pos_reg(8),
      O => pos0_carry_i_2_n_0
    );
pos0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => pos_reg(4),
      I1 => pos1(4),
      I2 => pos_reg(3),
      I3 => pos1(3),
      I4 => pos1(5),
      I5 => pos_reg(5),
      O => pos0_carry_i_3_n_0
    );
pos0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6006000000006006"
    )
        port map (
      I0 => cp_len(0),
      I1 => pos_reg(0),
      I2 => pos_reg(1),
      I3 => pos1(1),
      I4 => pos1(2),
      I5 => pos_reg(2),
      O => pos0_carry_i_4_n_0
    );
pos0_carry_i_5: unisim.vcomponents.CARRY4
     port map (
      CI => pos0_carry_i_6_n_0,
      CO(3) => pos1(12),
      CO(2) => NLW_pos0_carry_i_5_CO_UNCONNECTED(2),
      CO(1) => pos0_carry_i_5_n_2,
      CO(0) => pos0_carry_i_5_n_3,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => cp_len(11 downto 9),
      O(3) => NLW_pos0_carry_i_5_O_UNCONNECTED(3),
      O(2 downto 0) => pos1(11 downto 9),
      S(3) => '1',
      S(2) => pos0_carry_i_8_n_0,
      S(1) => pos0_carry_i_9_n_0,
      S(0) => pos0_carry_i_10_n_0
    );
pos0_carry_i_6: unisim.vcomponents.CARRY4
     port map (
      CI => pos0_carry_i_7_n_0,
      CO(3) => pos0_carry_i_6_n_0,
      CO(2) => pos0_carry_i_6_n_1,
      CO(1) => pos0_carry_i_6_n_2,
      CO(0) => pos0_carry_i_6_n_3,
      CYINIT => '0',
      DI(3 downto 0) => cp_len(8 downto 5),
      O(3 downto 0) => pos1(8 downto 5),
      S(3) => pos0_carry_i_11_n_0,
      S(2) => pos0_carry_i_12_n_0,
      S(1) => pos0_carry_i_13_n_0,
      S(0) => pos0_carry_i_14_n_0
    );
pos0_carry_i_7: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => pos0_carry_i_7_n_0,
      CO(2) => pos0_carry_i_7_n_1,
      CO(1) => pos0_carry_i_7_n_2,
      CO(0) => pos0_carry_i_7_n_3,
      CYINIT => cp_len(0),
      DI(3 downto 0) => cp_len(4 downto 1),
      O(3 downto 0) => pos1(4 downto 1),
      S(3) => pos0_carry_i_15_n_0,
      S(2) => pos0_carry_i_16_n_0,
      S(1) => pos0_carry_i_17_n_0,
      S(0) => pos0_carry_i_18_n_0
    );
pos0_carry_i_8: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(11),
      O => pos0_carry_i_8_n_0
    );
pos0_carry_i_9: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cp_len(10),
      O => pos0_carry_i_9_n_0
    );
\pos[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8F"
    )
        port map (
      I0 => \pos0_carry__0_n_3\,
      I1 => \pos[0]_i_2_n_0\,
      I2 => aresetn,
      O => \pos[0]_i_1_n_0\
    );
\pos[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000B0"
    )
        port map (
      I0 => m_axis_tready,
      I1 => \^m_axis_tvalid_reg_0\,
      I2 => s_axis_tvalid,
      I3 => \pos[0]_i_4_n_0\,
      I4 => \pos[0]_i_5_n_0\,
      O => \pos[0]_i_2_n_0\
    );
\pos[0]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => skip_cnt_reg(0),
      I1 => skip_cnt_reg(1),
      I2 => skip_cnt_reg(2),
      I3 => skip_cnt_reg(3),
      I4 => \pos[0]_i_7_n_0\,
      O => \pos[0]_i_4_n_0\
    );
\pos[0]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => skip_cnt_reg(8),
      I1 => skip_cnt_reg(9),
      I2 => skip_cnt_reg(10),
      I3 => skip_cnt_reg(11),
      I4 => \skip_cnt[0]_i_8_n_0\,
      O => \pos[0]_i_5_n_0\
    );
\pos[0]_i_6\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pos_reg(0),
      O => \pos[0]_i_6_n_0\
    );
\pos[0]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => skip_cnt_reg(5),
      I1 => skip_cnt_reg(4),
      I2 => skip_cnt_reg(7),
      I3 => skip_cnt_reg(6),
      O => \pos[0]_i_7_n_0\
    );
\pos_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[0]_i_3_n_7\,
      Q => pos_reg(0),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[0]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \pos_reg[0]_i_3_n_0\,
      CO(2) => \pos_reg[0]_i_3_n_1\,
      CO(1) => \pos_reg[0]_i_3_n_2\,
      CO(0) => \pos_reg[0]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \pos_reg[0]_i_3_n_4\,
      O(2) => \pos_reg[0]_i_3_n_5\,
      O(1) => \pos_reg[0]_i_3_n_6\,
      O(0) => \pos_reg[0]_i_3_n_7\,
      S(3 downto 1) => pos_reg(3 downto 1),
      S(0) => \pos[0]_i_6_n_0\
    );
\pos_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[8]_i_1_n_5\,
      Q => pos_reg(10),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[8]_i_1_n_4\,
      Q => pos_reg(11),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[12]_i_1_n_7\,
      Q => pos_reg(12),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pos_reg[8]_i_1_n_0\,
      CO(3 downto 0) => \NLW_pos_reg[12]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_pos_reg[12]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => \pos_reg[12]_i_1_n_7\,
      S(3 downto 1) => B"000",
      S(0) => pos_reg(12)
    );
\pos_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[0]_i_3_n_6\,
      Q => pos_reg(1),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[0]_i_3_n_5\,
      Q => pos_reg(2),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[0]_i_3_n_4\,
      Q => pos_reg(3),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[4]_i_1_n_7\,
      Q => pos_reg(4),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pos_reg[0]_i_3_n_0\,
      CO(3) => \pos_reg[4]_i_1_n_0\,
      CO(2) => \pos_reg[4]_i_1_n_1\,
      CO(1) => \pos_reg[4]_i_1_n_2\,
      CO(0) => \pos_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pos_reg[4]_i_1_n_4\,
      O(2) => \pos_reg[4]_i_1_n_5\,
      O(1) => \pos_reg[4]_i_1_n_6\,
      O(0) => \pos_reg[4]_i_1_n_7\,
      S(3 downto 0) => pos_reg(7 downto 4)
    );
\pos_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[4]_i_1_n_6\,
      Q => pos_reg(5),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[4]_i_1_n_5\,
      Q => pos_reg(6),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[4]_i_1_n_4\,
      Q => pos_reg(7),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[8]_i_1_n_7\,
      Q => pos_reg(8),
      R => \pos[0]_i_1_n_0\
    );
\pos_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pos_reg[4]_i_1_n_0\,
      CO(3) => \pos_reg[8]_i_1_n_0\,
      CO(2) => \pos_reg[8]_i_1_n_1\,
      CO(1) => \pos_reg[8]_i_1_n_2\,
      CO(0) => \pos_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pos_reg[8]_i_1_n_4\,
      O(2) => \pos_reg[8]_i_1_n_5\,
      O(1) => \pos_reg[8]_i_1_n_6\,
      O(0) => \pos_reg[8]_i_1_n_7\,
      S(3 downto 0) => pos_reg(11 downto 8)
    );
\pos_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \pos[0]_i_2_n_0\,
      D => \pos_reg[8]_i_1_n_6\,
      Q => pos_reg(9),
      R => \pos[0]_i_1_n_0\
    );
s_axis_tready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => m_axis_tready,
      I1 => \^m_axis_tvalid_reg_0\,
      O => s_axis_tready
    );
sat_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => sat_i_2_n_0,
      I1 => \pos[0]_i_2_n_0\,
      O => sat_i_1_n_0
    );
sat_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888888888888880"
    )
        port map (
      I0 => aresetn,
      I1 => m_axis_tvalid0,
      I2 => sat1612_in,
      I3 => sat1611_in,
      I4 => sat1610_in,
      I5 => sat161,
      O => sat_i_2_n_0
    );
sat_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => sat_i_1_n_0,
      Q => sat,
      R => '0'
    );
\skip_cnt[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8808FFFF"
    )
        port map (
      I0 => \skip_cnt[0]_i_3_n_0\,
      I1 => s_axis_tvalid,
      I2 => \^m_axis_tvalid_reg_0\,
      I3 => m_axis_tready,
      I4 => aresetn,
      O => \skip_cnt[0]_i_1_n_0\
    );
\skip_cnt[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \skip_cnt[0]_i_8_n_0\,
      I1 => skip_cnt_reg(11),
      I2 => skip_cnt_reg(10),
      I3 => skip_cnt_reg(9),
      I4 => skip_cnt_reg(8),
      I5 => \pos[0]_i_4_n_0\,
      O => \skip_cnt[0]_i_3_n_0\
    );
\skip_cnt[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(3),
      I1 => skip_cnt_reg(3),
      I2 => aresetn,
      O => \skip_cnt[0]_i_4_n_0\
    );
\skip_cnt[0]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(2),
      I1 => skip_cnt_reg(2),
      I2 => aresetn,
      O => \skip_cnt[0]_i_5_n_0\
    );
\skip_cnt[0]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(1),
      I1 => skip_cnt_reg(1),
      I2 => aresetn,
      O => \skip_cnt[0]_i_6_n_0\
    );
\skip_cnt[0]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(0),
      I1 => skip_cnt_reg(0),
      I2 => aresetn,
      O => \skip_cnt[0]_i_7_n_0\
    );
\skip_cnt[0]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => skip_cnt_reg(13),
      I1 => skip_cnt_reg(12),
      I2 => skip_cnt_reg(14),
      I3 => skip_cnt_reg(15),
      O => \skip_cnt[0]_i_8_n_0\
    );
\skip_cnt[12]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(15),
      I1 => skip_cnt_reg(15),
      I2 => aresetn,
      O => \skip_cnt[12]_i_2_n_0\
    );
\skip_cnt[12]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(14),
      I1 => skip_cnt_reg(14),
      I2 => aresetn,
      O => \skip_cnt[12]_i_3_n_0\
    );
\skip_cnt[12]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(13),
      I1 => skip_cnt_reg(13),
      I2 => aresetn,
      O => \skip_cnt[12]_i_4_n_0\
    );
\skip_cnt[12]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(12),
      I1 => skip_cnt_reg(12),
      I2 => aresetn,
      O => \skip_cnt[12]_i_5_n_0\
    );
\skip_cnt[4]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(7),
      I1 => skip_cnt_reg(7),
      I2 => aresetn,
      O => \skip_cnt[4]_i_2_n_0\
    );
\skip_cnt[4]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(6),
      I1 => skip_cnt_reg(6),
      I2 => aresetn,
      O => \skip_cnt[4]_i_3_n_0\
    );
\skip_cnt[4]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(5),
      I1 => skip_cnt_reg(5),
      I2 => aresetn,
      O => \skip_cnt[4]_i_4_n_0\
    );
\skip_cnt[4]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(4),
      I1 => skip_cnt_reg(4),
      I2 => aresetn,
      O => \skip_cnt[4]_i_5_n_0\
    );
\skip_cnt[8]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(11),
      I1 => skip_cnt_reg(11),
      I2 => aresetn,
      O => \skip_cnt[8]_i_2_n_0\
    );
\skip_cnt[8]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(10),
      I1 => skip_cnt_reg(10),
      I2 => aresetn,
      O => \skip_cnt[8]_i_3_n_0\
    );
\skip_cnt[8]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(9),
      I1 => skip_cnt_reg(9),
      I2 => aresetn,
      O => \skip_cnt[8]_i_4_n_0\
    );
\skip_cnt[8]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3A"
    )
        port map (
      I0 => start_skip(8),
      I1 => skip_cnt_reg(8),
      I2 => aresetn,
      O => \skip_cnt[8]_i_5_n_0\
    );
\skip_cnt_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[0]_i_2_n_7\,
      Q => skip_cnt_reg(0),
      R => '0'
    );
\skip_cnt_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \skip_cnt_reg[0]_i_2_n_0\,
      CO(2) => \skip_cnt_reg[0]_i_2_n_1\,
      CO(1) => \skip_cnt_reg[0]_i_2_n_2\,
      CO(0) => \skip_cnt_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3) => aresetn,
      DI(2) => aresetn,
      DI(1) => aresetn,
      DI(0) => aresetn,
      O(3) => \skip_cnt_reg[0]_i_2_n_4\,
      O(2) => \skip_cnt_reg[0]_i_2_n_5\,
      O(1) => \skip_cnt_reg[0]_i_2_n_6\,
      O(0) => \skip_cnt_reg[0]_i_2_n_7\,
      S(3) => \skip_cnt[0]_i_4_n_0\,
      S(2) => \skip_cnt[0]_i_5_n_0\,
      S(1) => \skip_cnt[0]_i_6_n_0\,
      S(0) => \skip_cnt[0]_i_7_n_0\
    );
\skip_cnt_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[8]_i_1_n_5\,
      Q => skip_cnt_reg(10),
      R => '0'
    );
\skip_cnt_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[8]_i_1_n_4\,
      Q => skip_cnt_reg(11),
      R => '0'
    );
\skip_cnt_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[12]_i_1_n_7\,
      Q => skip_cnt_reg(12),
      R => '0'
    );
\skip_cnt_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \skip_cnt_reg[8]_i_1_n_0\,
      CO(3) => \NLW_skip_cnt_reg[12]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \skip_cnt_reg[12]_i_1_n_1\,
      CO(1) => \skip_cnt_reg[12]_i_1_n_2\,
      CO(0) => \skip_cnt_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => aresetn,
      DI(1) => aresetn,
      DI(0) => aresetn,
      O(3) => \skip_cnt_reg[12]_i_1_n_4\,
      O(2) => \skip_cnt_reg[12]_i_1_n_5\,
      O(1) => \skip_cnt_reg[12]_i_1_n_6\,
      O(0) => \skip_cnt_reg[12]_i_1_n_7\,
      S(3) => \skip_cnt[12]_i_2_n_0\,
      S(2) => \skip_cnt[12]_i_3_n_0\,
      S(1) => \skip_cnt[12]_i_4_n_0\,
      S(0) => \skip_cnt[12]_i_5_n_0\
    );
\skip_cnt_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[12]_i_1_n_6\,
      Q => skip_cnt_reg(13),
      R => '0'
    );
\skip_cnt_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[12]_i_1_n_5\,
      Q => skip_cnt_reg(14),
      R => '0'
    );
\skip_cnt_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[12]_i_1_n_4\,
      Q => skip_cnt_reg(15),
      R => '0'
    );
\skip_cnt_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[0]_i_2_n_6\,
      Q => skip_cnt_reg(1),
      R => '0'
    );
\skip_cnt_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[0]_i_2_n_5\,
      Q => skip_cnt_reg(2),
      R => '0'
    );
\skip_cnt_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[0]_i_2_n_4\,
      Q => skip_cnt_reg(3),
      R => '0'
    );
\skip_cnt_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[4]_i_1_n_7\,
      Q => skip_cnt_reg(4),
      R => '0'
    );
\skip_cnt_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \skip_cnt_reg[0]_i_2_n_0\,
      CO(3) => \skip_cnt_reg[4]_i_1_n_0\,
      CO(2) => \skip_cnt_reg[4]_i_1_n_1\,
      CO(1) => \skip_cnt_reg[4]_i_1_n_2\,
      CO(0) => \skip_cnt_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => aresetn,
      DI(2) => aresetn,
      DI(1) => aresetn,
      DI(0) => aresetn,
      O(3) => \skip_cnt_reg[4]_i_1_n_4\,
      O(2) => \skip_cnt_reg[4]_i_1_n_5\,
      O(1) => \skip_cnt_reg[4]_i_1_n_6\,
      O(0) => \skip_cnt_reg[4]_i_1_n_7\,
      S(3) => \skip_cnt[4]_i_2_n_0\,
      S(2) => \skip_cnt[4]_i_3_n_0\,
      S(1) => \skip_cnt[4]_i_4_n_0\,
      S(0) => \skip_cnt[4]_i_5_n_0\
    );
\skip_cnt_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[4]_i_1_n_6\,
      Q => skip_cnt_reg(5),
      R => '0'
    );
\skip_cnt_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[4]_i_1_n_5\,
      Q => skip_cnt_reg(6),
      R => '0'
    );
\skip_cnt_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[4]_i_1_n_4\,
      Q => skip_cnt_reg(7),
      R => '0'
    );
\skip_cnt_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[8]_i_1_n_7\,
      Q => skip_cnt_reg(8),
      R => '0'
    );
\skip_cnt_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \skip_cnt_reg[4]_i_1_n_0\,
      CO(3) => \skip_cnt_reg[8]_i_1_n_0\,
      CO(2) => \skip_cnt_reg[8]_i_1_n_1\,
      CO(1) => \skip_cnt_reg[8]_i_1_n_2\,
      CO(0) => \skip_cnt_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => aresetn,
      DI(2) => aresetn,
      DI(1) => aresetn,
      DI(0) => aresetn,
      O(3) => \skip_cnt_reg[8]_i_1_n_4\,
      O(2) => \skip_cnt_reg[8]_i_1_n_5\,
      O(1) => \skip_cnt_reg[8]_i_1_n_6\,
      O(0) => \skip_cnt_reg[8]_i_1_n_7\,
      S(3) => \skip_cnt[8]_i_2_n_0\,
      S(2) => \skip_cnt[8]_i_3_n_0\,
      S(1) => \skip_cnt[8]_i_4_n_0\,
      S(0) => \skip_cnt[8]_i_5_n_0\
    );
\skip_cnt_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \skip_cnt[0]_i_1_n_0\,
      D => \skip_cnt_reg[8]_i_1_n_6\,
      Q => skip_cnt_reg(9),
      R => '0'
    );
\sym_count[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \pos[0]_i_2_n_0\,
      I1 => \pos0_carry__0_n_3\,
      O => \sym_count[31]_i_1_n_0\
    );
\sym_count[3]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^sym_count\(0),
      O => \sym_count[3]_i_2_n_0\
    );
\sym_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[3]_i_1_n_7\,
      Q => \^sym_count\(0),
      R => clear
    );
\sym_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[11]_i_1_n_5\,
      Q => \^sym_count\(10),
      R => clear
    );
\sym_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[11]_i_1_n_4\,
      Q => \^sym_count\(11),
      R => clear
    );
\sym_count_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sym_count_reg[7]_i_1_n_0\,
      CO(3) => \sym_count_reg[11]_i_1_n_0\,
      CO(2) => \sym_count_reg[11]_i_1_n_1\,
      CO(1) => \sym_count_reg[11]_i_1_n_2\,
      CO(0) => \sym_count_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \sym_count_reg[11]_i_1_n_4\,
      O(2) => \sym_count_reg[11]_i_1_n_5\,
      O(1) => \sym_count_reg[11]_i_1_n_6\,
      O(0) => \sym_count_reg[11]_i_1_n_7\,
      S(3 downto 0) => \^sym_count\(11 downto 8)
    );
\sym_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[15]_i_1_n_7\,
      Q => \^sym_count\(12),
      R => clear
    );
\sym_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[15]_i_1_n_6\,
      Q => \^sym_count\(13),
      R => clear
    );
\sym_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[15]_i_1_n_5\,
      Q => \^sym_count\(14),
      R => clear
    );
\sym_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[15]_i_1_n_4\,
      Q => \^sym_count\(15),
      R => clear
    );
\sym_count_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sym_count_reg[11]_i_1_n_0\,
      CO(3) => \sym_count_reg[15]_i_1_n_0\,
      CO(2) => \sym_count_reg[15]_i_1_n_1\,
      CO(1) => \sym_count_reg[15]_i_1_n_2\,
      CO(0) => \sym_count_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \sym_count_reg[15]_i_1_n_4\,
      O(2) => \sym_count_reg[15]_i_1_n_5\,
      O(1) => \sym_count_reg[15]_i_1_n_6\,
      O(0) => \sym_count_reg[15]_i_1_n_7\,
      S(3 downto 0) => \^sym_count\(15 downto 12)
    );
\sym_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[19]_i_1_n_7\,
      Q => \^sym_count\(16),
      R => clear
    );
\sym_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[19]_i_1_n_6\,
      Q => \^sym_count\(17),
      R => clear
    );
\sym_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[19]_i_1_n_5\,
      Q => \^sym_count\(18),
      R => clear
    );
\sym_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[19]_i_1_n_4\,
      Q => \^sym_count\(19),
      R => clear
    );
\sym_count_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sym_count_reg[15]_i_1_n_0\,
      CO(3) => \sym_count_reg[19]_i_1_n_0\,
      CO(2) => \sym_count_reg[19]_i_1_n_1\,
      CO(1) => \sym_count_reg[19]_i_1_n_2\,
      CO(0) => \sym_count_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \sym_count_reg[19]_i_1_n_4\,
      O(2) => \sym_count_reg[19]_i_1_n_5\,
      O(1) => \sym_count_reg[19]_i_1_n_6\,
      O(0) => \sym_count_reg[19]_i_1_n_7\,
      S(3 downto 0) => \^sym_count\(19 downto 16)
    );
\sym_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[3]_i_1_n_6\,
      Q => \^sym_count\(1),
      R => clear
    );
\sym_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[23]_i_1_n_7\,
      Q => \^sym_count\(20),
      R => clear
    );
\sym_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[23]_i_1_n_6\,
      Q => \^sym_count\(21),
      R => clear
    );
\sym_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[23]_i_1_n_5\,
      Q => \^sym_count\(22),
      R => clear
    );
\sym_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[23]_i_1_n_4\,
      Q => \^sym_count\(23),
      R => clear
    );
\sym_count_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sym_count_reg[19]_i_1_n_0\,
      CO(3) => \sym_count_reg[23]_i_1_n_0\,
      CO(2) => \sym_count_reg[23]_i_1_n_1\,
      CO(1) => \sym_count_reg[23]_i_1_n_2\,
      CO(0) => \sym_count_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \sym_count_reg[23]_i_1_n_4\,
      O(2) => \sym_count_reg[23]_i_1_n_5\,
      O(1) => \sym_count_reg[23]_i_1_n_6\,
      O(0) => \sym_count_reg[23]_i_1_n_7\,
      S(3 downto 0) => \^sym_count\(23 downto 20)
    );
\sym_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[27]_i_1_n_7\,
      Q => \^sym_count\(24),
      R => clear
    );
\sym_count_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[27]_i_1_n_6\,
      Q => \^sym_count\(25),
      R => clear
    );
\sym_count_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[27]_i_1_n_5\,
      Q => \^sym_count\(26),
      R => clear
    );
\sym_count_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[27]_i_1_n_4\,
      Q => \^sym_count\(27),
      R => clear
    );
\sym_count_reg[27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sym_count_reg[23]_i_1_n_0\,
      CO(3) => \sym_count_reg[27]_i_1_n_0\,
      CO(2) => \sym_count_reg[27]_i_1_n_1\,
      CO(1) => \sym_count_reg[27]_i_1_n_2\,
      CO(0) => \sym_count_reg[27]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \sym_count_reg[27]_i_1_n_4\,
      O(2) => \sym_count_reg[27]_i_1_n_5\,
      O(1) => \sym_count_reg[27]_i_1_n_6\,
      O(0) => \sym_count_reg[27]_i_1_n_7\,
      S(3 downto 0) => \^sym_count\(27 downto 24)
    );
\sym_count_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[31]_i_2_n_7\,
      Q => \^sym_count\(28),
      R => clear
    );
\sym_count_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[31]_i_2_n_6\,
      Q => \^sym_count\(29),
      R => clear
    );
\sym_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[3]_i_1_n_5\,
      Q => \^sym_count\(2),
      R => clear
    );
\sym_count_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[31]_i_2_n_5\,
      Q => \^sym_count\(30),
      R => clear
    );
\sym_count_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[31]_i_2_n_4\,
      Q => \^sym_count\(31),
      R => clear
    );
\sym_count_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \sym_count_reg[27]_i_1_n_0\,
      CO(3) => \NLW_sym_count_reg[31]_i_2_CO_UNCONNECTED\(3),
      CO(2) => \sym_count_reg[31]_i_2_n_1\,
      CO(1) => \sym_count_reg[31]_i_2_n_2\,
      CO(0) => \sym_count_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \sym_count_reg[31]_i_2_n_4\,
      O(2) => \sym_count_reg[31]_i_2_n_5\,
      O(1) => \sym_count_reg[31]_i_2_n_6\,
      O(0) => \sym_count_reg[31]_i_2_n_7\,
      S(3 downto 0) => \^sym_count\(31 downto 28)
    );
\sym_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[3]_i_1_n_4\,
      Q => \^sym_count\(3),
      R => clear
    );
\sym_count_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \sym_count_reg[3]_i_1_n_0\,
      CO(2) => \sym_count_reg[3]_i_1_n_1\,
      CO(1) => \sym_count_reg[3]_i_1_n_2\,
      CO(0) => \sym_count_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \sym_count_reg[3]_i_1_n_4\,
      O(2) => \sym_count_reg[3]_i_1_n_5\,
      O(1) => \sym_count_reg[3]_i_1_n_6\,
      O(0) => \sym_count_reg[3]_i_1_n_7\,
      S(3 downto 1) => \^sym_count\(3 downto 1),
      S(0) => \sym_count[3]_i_2_n_0\
    );
\sym_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[7]_i_1_n_7\,
      Q => \^sym_count\(4),
      R => clear
    );
\sym_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[7]_i_1_n_6\,
      Q => \^sym_count\(5),
      R => clear
    );
\sym_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[7]_i_1_n_5\,
      Q => \^sym_count\(6),
      R => clear
    );
\sym_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[7]_i_1_n_4\,
      Q => \^sym_count\(7),
      R => clear
    );
\sym_count_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sym_count_reg[3]_i_1_n_0\,
      CO(3) => \sym_count_reg[7]_i_1_n_0\,
      CO(2) => \sym_count_reg[7]_i_1_n_1\,
      CO(1) => \sym_count_reg[7]_i_1_n_2\,
      CO(0) => \sym_count_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \sym_count_reg[7]_i_1_n_4\,
      O(2) => \sym_count_reg[7]_i_1_n_5\,
      O(1) => \sym_count_reg[7]_i_1_n_6\,
      O(0) => \sym_count_reg[7]_i_1_n_7\,
      S(3 downto 0) => \^sym_count\(7 downto 4)
    );
\sym_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[11]_i_1_n_7\,
      Q => \^sym_count\(8),
      R => clear
    );
\sym_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \sym_count[31]_i_1_n_0\,
      D => \sym_count_reg[11]_i_1_n_6\,
      Q => \^sym_count\(9),
      R => clear
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity rx_bd_fe_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    dc_bypass : in STD_LOGIC;
    dc_shift : in STD_LOGIC_VECTOR ( 4 downto 0 );
    start_skip : in STD_LOGIC_VECTOR ( 15 downto 0 );
    cp_len : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axis_tvalid : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    s_axis_tlast : in STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    m_axis_tlast : out STD_LOGIC;
    sat : out STD_LOGIC;
    sym_count : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of rx_bd_fe_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of rx_bd_fe_0 : entity is "rx_bd_fe_0,rx_frontend,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of rx_bd_fe_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of rx_bd_fe_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of rx_bd_fe_0 : entity is "rx_frontend,Vivado 2026.1";
end rx_bd_fe_0;

architecture STRUCTURE of rx_bd_fe_0 is
  signal n_0_637 : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s_axis:m_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_MODE of aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis TLAST";
  attribute X_INTERFACE_INFO of m_axis_tready : signal is "xilinx.com:interface:axis:1.0 m_axis TREADY";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute X_INTERFACE_INFO of s_axis_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis TLAST";
  attribute X_INTERFACE_INFO of s_axis_tready : signal is "xilinx.com:interface:axis:1.0 s_axis TREADY";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute X_INTERFACE_MODE of m_axis_tdata : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_tdata : signal is "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
  attribute X_INTERFACE_MODE of s_axis_tdata : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axis_tdata : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN rx_bd_ps7_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
begin
i_637: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => n_0_637
    );
inst: entity work.rx_bd_fe_0_rx_frontend
     port map (
      aclk => aclk,
      aresetn => aresetn,
      cp_len(11 downto 0) => cp_len(11 downto 0),
      dc_bypass => dc_bypass,
      dc_shift(4 downto 0) => dc_shift(4 downto 0),
      m_axis_tdata(31 downto 0) => m_axis_tdata(31 downto 0),
      m_axis_tlast => m_axis_tlast,
      m_axis_tready => m_axis_tready,
      m_axis_tvalid_reg_0 => m_axis_tvalid,
      s_axis_tdata(31 downto 0) => s_axis_tdata(31 downto 0),
      s_axis_tready => s_axis_tready,
      s_axis_tvalid => s_axis_tvalid,
      sat => sat,
      start_skip(15 downto 0) => start_skip(15 downto 0),
      sym_count(31 downto 0) => sym_count(31 downto 0)
    );
end STRUCTURE;
