// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.

// MODULE VLNV: amd.com:blockdesign:chain_bd:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module chain_bd_sv (
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_rx" *)
  (* X_INTERFACE_MODE = "slave s_axis_rx" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_rx, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN chain_bd_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
  vivado_axis_v1_0.slave s_axis_rx,
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_ref" *)
  (* X_INTERFACE_MODE = "slave s_axis_ref" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_ref, TDATA_NUM_BYTES 8, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN chain_bd_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
  vivado_axis_v1_0.slave s_axis_ref,
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft1cfg" *)
  (* X_INTERFACE_MODE = "slave s_axis_fft1cfg" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_fft1cfg, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN chain_bd_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
  vivado_axis_v1_0.slave s_axis_fft1cfg,
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis_fft2cfg" *)
  (* X_INTERFACE_MODE = "slave s_axis_fft2cfg" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis_fft2cfg, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN chain_bd_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
  vivado_axis_v1_0.slave s_axis_fft2cfg,
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_out" *)
  (* X_INTERFACE_MODE = "master m_axis_out" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis_out, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN chain_bd_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
  vivado_axis_v1_0.master m_axis_out,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire aclk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire aresetn,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire dc_bypass,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [4:0] dc_shift,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [15:0] start_skip,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [11:0] cp_len,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire leak_en,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [4:0] leak_shift,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [4:0] csi_shift,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [10:0] r_keep,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire mti_bypass,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [4:0] mti_shift,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [23:0] pkt_syms
);

  // interface wire assignments
  assign m_axis_out.TDEST = 0;
  assign m_axis_out.TID = 0;
  assign m_axis_out.TSTRB = 0;
  assign m_axis_out.TUSER = 0;

  chain_bd inst (
    .aclk(aclk),
    .aresetn(aresetn),
    .s_axis_rx_tdata(s_axis_rx.TDATA),
    .s_axis_rx_tlast(s_axis_rx.TLAST),
    .s_axis_rx_tvalid(s_axis_rx.TVALID),
    .s_axis_rx_tready(s_axis_rx.TREADY),
    .s_axis_ref_tdata(s_axis_ref.TDATA),
    .s_axis_ref_tlast(s_axis_ref.TLAST),
    .s_axis_ref_tvalid(s_axis_ref.TVALID),
    .s_axis_ref_tready(s_axis_ref.TREADY),
    .s_axis_fft1cfg_tdata(s_axis_fft1cfg.TDATA),
    .s_axis_fft1cfg_tready(s_axis_fft1cfg.TREADY),
    .s_axis_fft1cfg_tvalid(s_axis_fft1cfg.TVALID),
    .s_axis_fft2cfg_tdata(s_axis_fft2cfg.TDATA),
    .s_axis_fft2cfg_tready(s_axis_fft2cfg.TREADY),
    .s_axis_fft2cfg_tvalid(s_axis_fft2cfg.TVALID),
    .m_axis_out_tdata(m_axis_out.TDATA),
    .m_axis_out_tkeep(m_axis_out.TKEEP),
    .m_axis_out_tlast(m_axis_out.TLAST),
    .m_axis_out_tvalid(m_axis_out.TVALID),
    .m_axis_out_tready(m_axis_out.TREADY),
    .dc_bypass(dc_bypass),
    .dc_shift(dc_shift),
    .start_skip(start_skip),
    .cp_len(cp_len),
    .leak_en(leak_en),
    .leak_shift(leak_shift),
    .csi_shift(csi_shift),
    .r_keep(r_keep),
    .mti_bypass(mti_bypass),
    .mti_shift(mti_shift),
    .pkt_syms(pkt_syms)
  );

endmodule
