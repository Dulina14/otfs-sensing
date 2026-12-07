vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/xbip_utils_v3_0_16
vlib modelsim_lib/msim/axi_utils_v2_0_12
vlib modelsim_lib/msim/c_reg_fd_v12_0_12
vlib modelsim_lib/msim/xbip_dsp48_wrapper_v3_0_7
vlib modelsim_lib/msim/xbip_pipe_v3_0_12
vlib modelsim_lib/msim/c_addsub_v12_0_22
vlib modelsim_lib/msim/c_shift_ram_v12_0_21
vlib modelsim_lib/msim/mult_gen_v12_0_25
vlib modelsim_lib/msim/floating_point_v7_1_22
vlib modelsim_lib/msim/cmpy_v6_0_28
vlib modelsim_lib/msim/xfft_v9_1_16

vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap xbip_utils_v3_0_16 modelsim_lib/msim/xbip_utils_v3_0_16
vmap axi_utils_v2_0_12 modelsim_lib/msim/axi_utils_v2_0_12
vmap c_reg_fd_v12_0_12 modelsim_lib/msim/c_reg_fd_v12_0_12
vmap xbip_dsp48_wrapper_v3_0_7 modelsim_lib/msim/xbip_dsp48_wrapper_v3_0_7
vmap xbip_pipe_v3_0_12 modelsim_lib/msim/xbip_pipe_v3_0_12
vmap c_addsub_v12_0_22 modelsim_lib/msim/c_addsub_v12_0_22
vmap c_shift_ram_v12_0_21 modelsim_lib/msim/c_shift_ram_v12_0_21
vmap mult_gen_v12_0_25 modelsim_lib/msim/mult_gen_v12_0_25
vmap floating_point_v7_1_22 modelsim_lib/msim/floating_point_v7_1_22
vmap cmpy_v6_0_28 modelsim_lib/msim/cmpy_v6_0_28
vmap xfft_v9_1_16 modelsim_lib/msim/xfft_v9_1_16

vlog -work xpm  -incr -mfcu  -sv "+incdir+../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" \
"D:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"D:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" \
"../../../bd/chain_bd/ip/chain_bd_fe_0/sim/chain_bd_fe_0.v" \
"../../../bd/chain_bd/ip/chain_bd_csi_0/sim/chain_bd_csi_0.v" \
"../../../bd/chain_bd/ip/chain_bd_mti_0/sim/chain_bd_mti_0.v" \

vcom -work xbip_utils_v3_0_16  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/e256/hdl/xbip_utils_v3_0_rfs.vhd" \

vcom -work axi_utils_v2_0_12  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/ad9a/hdl/axi_utils_v2_0_vh_rfs.vhd" \

vcom -work c_reg_fd_v12_0_12  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/3dc5/hdl/c_reg_fd_v12_0_vh_rfs.vhd" \

vcom -work xbip_dsp48_wrapper_v3_0_7  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/9bc6/hdl/xbip_dsp48_wrapper_v3_0_vh_rfs.vhd" \

vcom -work xbip_pipe_v3_0_12  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/fbf9/hdl/xbip_pipe_v3_0_rfs.vhd" \

vcom -work c_addsub_v12_0_22  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/f2c7/hdl/c_addsub_v12_0_rfs.vhd" \

vcom -work c_shift_ram_v12_0_21  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/eba0/hdl/c_shift_ram_v12_0_rfs.vhd" \

vcom -work mult_gen_v12_0_25  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/a82b/hdl/mult_gen_v12_0_rfs.vhd" \

vcom -work floating_point_v7_1_22  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/f10c/hdl/floating_point_v7_1_vh_rfs.vhd" \

vcom -work cmpy_v6_0_28  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/a6b6/hdl/cmpy_v6_0_vh_rfs.vhd" \

vcom -work xfft_v9_1_16  -2008  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/834c/hdl/xfft_v9_1_vh08_rfs.vhd" \

vcom -work xfft_v9_1_16  -93  \
"../../../../fyp_rx.gen/sources_1/bd/chain_bd/ipshared/834c/hdl/xfft_v9_1_vh_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/chain_bd/ip/chain_bd_fft_ofdm_0/sim/chain_bd_fft_ofdm_0.vhd" \
"../../../bd/chain_bd/ip/chain_bd_fft_range_0/sim/chain_bd_fft_range_0.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" \
"../../../bd/chain_bd/sim/chain_bd.v" \

vlog -work xil_defaultlib \
"glbl.v"

