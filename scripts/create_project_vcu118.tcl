# =============================================================================
# create_project_vcu118.tcl  -  RX chain on the VCU118 (XCVU9P), Vivado 2018.2
# -----------------------------------------------------------------------------
# Same receiver chain and registers as the Zybo design; only the "system" around
# it changes, because the VCU118 has no ARM processor:
#
#   DDR4 (C1, 2 GB used) <-> SmartConnect <-> dma_rx / dma_ref / MicroBlaze (debug only)
#   dma_rx MM2S -> rx_frontend -> FFT 4096 -> csi_est -> IFFT 4096 -> range_mti -> dma_rx S2MM
#   dma_ref MM2S --------------------------^
#   chain clock 122.88 MHz (clk_wiz from the DDR4 UI clock), DDR4 side 300 MHz
#
# The MicroBlaze never runs a program: XSDB halts it and uses its debug port to
# load the test data into DDR4 and to write the registers (run_on_board_vcu118.tcl).
#
# Run (Vivado 2018.2 Tcl console):
#     cd D:/University/fyp2/fpga_rx/scripts
#     source create_project_vcu118.tcl
# Then Generate Bitstream (or source build_vcu118.tcl).
# The address map is written to vivado_vcu118/addr_map.tcl for the board script.
# =============================================================================
set BUILD     0
set PROJ_NAME fyp_rx_vcu118
set PART      xcvu9p-flga2104-2L-e
set CHAIN_MHZ 122.88

set script_dir [file dirname [file normalize [info script]]]
set root       [file normalize "$script_dir/.."]
set proj_dir   "$root/vivado_vcu118"

# ------------------------------------------------------------------ helpers
proc ipv {name} {
    set l [get_ipdefs -quiet -filter "VLNV =~ xilinx.com:ip:${name}:*"]
    if {[llength $l] == 0} { set l [get_ipdefs -quiet -all -filter "VLNV =~ xilinx.com:ip:${name}:*"] }
    if {[llength $l] == 0} { error "IP xilinx.com:ip:$name not found in this Vivado installation" }
    return [lindex [lsort -dictionary $l] end]
}
proc setp {cell plist} {
    if {[catch {set_property -dict $plist $cell} err]} {
        puts "NOTE: setting properties one at a time on $cell ($err)"
        foreach {k v} $plist {
            if {[catch {set_property $k $v $cell} e2]} { puts "WARNING: $cell $k = $v refused: $e2" }
        }
    }
}
proc pin {p} {
    set o [get_bd_pins -quiet $p]
    if {$o eq ""} { error "block-design pin $p not found" }
    return $o
}
proc ipin {p} {
    set o [get_bd_intf_pins -quiet $p]
    if {$o eq ""} { error "block-design interface $p not found" }
    return $o
}

set CFG_PINS {
    dc_bypass  fe   dc_shift   fe   start_skip fe   cp_len     fe
    leak_en    csi  leak_shift csi  csi_shift  csi
    r_keep     mti  mti_bypass mti  mti_shift  mti  pkt_syms   mti
}

proc add_chain {} {
    create_bd_cell -type module -reference rx_frontend fe
    create_bd_cell -type module -reference csi_est     csi
    create_bd_cell -type module -reference range_mti   mti
    foreach n {fft_ofdm fft_range} {
        set c [create_bd_cell -type ip -vlnv [ipv xfft] $n]
        setp $c [list \
            CONFIG.transform_length {4096} \
            CONFIG.implementation_options {pipelined_streaming_io} \
            CONFIG.target_clock_frequency {125} \
            CONFIG.data_format {fixed_point} \
            CONFIG.input_width {16} \
            CONFIG.phase_factor_width {16} \
            CONFIG.scaling_options {scaled} \
            CONFIG.rounding_modes {convergent_rounding} \
            CONFIG.output_ordering {natural_order} \
            CONFIG.throttle_scheme {nonrealtime} \
            CONFIG.aresetn {true} \
            CONFIG.xk_index {false} \
            CONFIG.ovflo {false} \
            CONFIG.cyclic_prefix_insertion {false} \
            CONFIG.run_time_configurable_transform_length {false}]
        puts "INFO: $n config channel is [get_property CONFIG.TDATA_NUM_BYTES [get_bd_intf_pins $n/S_AXIS_CONFIG]] bytes wide"
    }
    connect_bd_intf_net [ipin fe/m_axis]             [ipin fft_ofdm/S_AXIS_DATA]
    connect_bd_intf_net [ipin fft_ofdm/M_AXIS_DATA]  [ipin csi/s_axis_rx]
    connect_bd_intf_net [ipin csi/m_axis]            [ipin fft_range/S_AXIS_DATA]
    connect_bd_intf_net [ipin fft_range/M_AXIS_DATA] [ipin mti/s_axis]
}

# ------------------------------------------------------------------ project
create_project $PROJ_NAME $proj_dir -part $PART -force
set bp [lindex [lsort -dictionary [get_board_parts -quiet *:vcu118:*]] end]
if {$bp eq ""} { error "VCU118 board files not found in this Vivado installation" }
set_property board_part $bp [current_project]
puts "INFO: board part $bp"
set_property target_language Verilog [current_project]
add_files -norecurse [glob $root/rtl/*.v]
update_compile_order -fileset sources_1

create_bd_design rx_bd

# ------------------------------------------------------------------ DDR4 (C1) from the board files
set ddr [create_bd_cell -type ip -vlnv [ipv ddr4] ddr4_0]
setp $ddr [list CONFIG.C0_DDR4_BOARD_INTERFACE {ddr4_sdram_c1} \
               CONFIG.C0_CLOCK_BOARD_INTERFACE {default_250mhz_clk1} \
               CONFIG.RESET_BOARD_INTERFACE {reset}]
if {[catch {
        apply_bd_automation -rule xilinx.com:bd_rule:board -config {Board_Interface "ddr4_sdram_c1"} [get_bd_intf_pins ddr4_0/C0_DDR4]
        apply_bd_automation -rule xilinx.com:bd_rule:board -config {Board_Interface "default_250mhz_clk1"} [get_bd_intf_pins ddr4_0/C0_SYS_CLK]
        apply_bd_automation -rule xilinx.com:bd_rule:board -config {Board_Interface "reset"} [get_bd_pins ddr4_0/sys_rst]
    } err]} {
    puts "NOTE: board automation for DDR4 failed ($err); making the pins external instead"
    foreach ip {C0_DDR4 C0_SYS_CLK} {
        if {[llength [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins ddr4_0/$ip]]] == 0} {
            make_bd_intf_pins_external [get_bd_intf_pins ddr4_0/$ip]
        }
    }
    if {[llength [get_bd_nets -quiet -of_objects [get_bd_pins ddr4_0/sys_rst]]] == 0} {
        make_bd_pins_external [get_bd_pins ddr4_0/sys_rst]
    }
}
set ui_clk  [pin ddr4_0/c0_ddr4_ui_clk]
set ui_rst  [pin ddr4_0/c0_ddr4_ui_clk_sync_rst]
set ui_mhz  [expr {[get_property CONFIG.FREQ_HZ $ui_clk] / 1.0e6}]
puts "INFO: DDR4 UI clock $ui_mhz MHz"

# ------------------------------------------------------------------ chain clock 122.88 MHz
set cw [create_bd_cell -type ip -vlnv [ipv clk_wiz] clk_wiz]
setp $cw [list CONFIG.PRIM_SOURCE {No_buffer} CONFIG.PRIM_IN_FREQ $ui_mhz \
              CONFIG.CLKOUT1_REQUESTED_OUT_FREQ $CHAIN_MHZ CONFIG.USE_RESET {true} CONFIG.RESET_TYPE {ACTIVE_HIGH}]
connect_bd_net $ui_clk [pin clk_wiz/clk_in1]
connect_bd_net $ui_rst [pin clk_wiz/reset]
set clk [pin clk_wiz/clk_out1]

set rst  [create_bd_cell -type ip -vlnv [ipv proc_sys_reset] rst_chain]
set rstd [create_bd_cell -type ip -vlnv [ipv proc_sys_reset] rst_ddr]
setp $rst  [list CONFIG.C_EXT_RESET_HIGH {1}]
setp $rstd [list CONFIG.C_EXT_RESET_HIGH {1}]
connect_bd_net $clk    [pin rst_chain/slowest_sync_clk]
connect_bd_net $ui_rst [pin rst_chain/ext_reset_in]
connect_bd_net [pin clk_wiz/locked] [pin rst_chain/dcm_locked]
connect_bd_net $ui_clk [pin rst_ddr/slowest_sync_clk]
connect_bd_net $ui_rst [pin rst_ddr/ext_reset_in]
connect_bd_net [pin rst_ddr/peripheral_aresetn] [pin ddr4_0/c0_ddr4_aresetn]

# ------------------------------------------------------------------ MicroBlaze (debug access only) + 8 KB LMB
set mb [create_bd_cell -type ip -vlnv [ipv microblaze] microblaze_0]
setp $mb [list CONFIG.C_DEBUG_ENABLED {1} CONFIG.C_D_AXI {1} CONFIG.C_D_LMB {1} CONFIG.C_I_LMB {1}]
create_bd_cell -type ip -vlnv [ipv lmb_v10] ilmb
create_bd_cell -type ip -vlnv [ipv lmb_v10] dlmb
create_bd_cell -type ip -vlnv [ipv lmb_bram_if_cntlr] ilmb_ctrl
create_bd_cell -type ip -vlnv [ipv lmb_bram_if_cntlr] dlmb_ctrl
set bram [create_bd_cell -type ip -vlnv [ipv blk_mem_gen] lmb_bram]
setp $bram [list CONFIG.Memory_Type {True_Dual_Port_RAM} CONFIG.use_bram_block {BRAM_Controller}]
connect_bd_intf_net [ipin microblaze_0/ILMB] [ipin ilmb/LMB_M]
connect_bd_intf_net [ipin microblaze_0/DLMB] [ipin dlmb/LMB_M]
connect_bd_intf_net [ipin ilmb/LMB_Sl_0] [ipin ilmb_ctrl/SLMB]
connect_bd_intf_net [ipin dlmb/LMB_Sl_0] [ipin dlmb_ctrl/SLMB]
connect_bd_intf_net [ipin ilmb_ctrl/BRAM_PORT] [ipin lmb_bram/BRAM_PORTA]
connect_bd_intf_net [ipin dlmb_ctrl/BRAM_PORT] [ipin lmb_bram/BRAM_PORTB]
set mdm [create_bd_cell -type ip -vlnv [ipv mdm] mdm_0]
connect_bd_intf_net [ipin mdm_0/MBDEBUG_0] [ipin microblaze_0/DEBUG]
connect_bd_net [pin mdm_0/Debug_SYS_Rst] [pin rst_chain/mb_debug_sys_rst]
connect_bd_net [pin rst_chain/mb_reset] [pin microblaze_0/Reset]
foreach p {ilmb/SYS_Rst dlmb/SYS_Rst ilmb_ctrl/LMB_Rst dlmb_ctrl/LMB_Rst} {
    connect_bd_net [pin rst_chain/bus_struct_reset] [pin $p]
}

# ------------------------------------------------------------------ DMAs, registers, chain
set dma_rx [create_bd_cell -type ip -vlnv [ipv axi_dma] dma_rx]
setp $dma_rx [list CONFIG.c_include_sg {0} CONFIG.c_sg_length_width {26} \
    CONFIG.c_include_mm2s {1} CONFIG.c_m_axi_mm2s_data_width {32} CONFIG.c_m_axis_mm2s_tdata_width {32} CONFIG.c_mm2s_burst_size {16} \
    CONFIG.c_include_s2mm {1} CONFIG.c_m_axi_s2mm_data_width {32} CONFIG.c_s_axis_s2mm_tdata_width {32} CONFIG.c_s2mm_burst_size {16}]
set dma_ref [create_bd_cell -type ip -vlnv [ipv axi_dma] dma_ref]
setp $dma_ref [list CONFIG.c_include_sg {0} CONFIG.c_sg_length_width {26} \
    CONFIG.c_include_mm2s {1} CONFIG.c_m_axi_mm2s_data_width {64} CONFIG.c_m_axis_mm2s_tdata_width {64} CONFIG.c_mm2s_burst_size {16} \
    CONFIG.c_include_s2mm {0}]
create_bd_cell -type module -reference rx_regs regs
add_chain

# one SmartConnect: 4 masters (MicroBlaze, 3 DMA ports) -> DDR4 + 3 register slaves, two clocks
set ic [create_bd_cell -type ip -vlnv [ipv smartconnect] ic]
setp $ic [list CONFIG.NUM_SI {4} CONFIG.NUM_MI {4} CONFIG.NUM_CLKS {2}]
connect_bd_intf_net [ipin microblaze_0/M_AXI_DP] [ipin ic/S00_AXI]
connect_bd_intf_net [ipin dma_rx/M_AXI_MM2S]     [ipin ic/S01_AXI]
connect_bd_intf_net [ipin dma_rx/M_AXI_S2MM]     [ipin ic/S02_AXI]
connect_bd_intf_net [ipin dma_ref/M_AXI_MM2S]    [ipin ic/S03_AXI]
connect_bd_intf_net [ipin ic/M00_AXI] [ipin ddr4_0/C0_DDR4_S_AXI]
connect_bd_intf_net [ipin ic/M01_AXI] [ipin dma_rx/S_AXI_LITE]
connect_bd_intf_net [ipin ic/M02_AXI] [ipin dma_ref/S_AXI_LITE]
connect_bd_intf_net [ipin ic/M03_AXI] [ipin regs/s_axi]
connect_bd_net $clk    [pin ic/aclk]
connect_bd_net $ui_clk [pin ic/aclk1]
connect_bd_net [pin rst_chain/interconnect_aresetn] [pin ic/aresetn]

# streams
connect_bd_intf_net [ipin dma_rx/M_AXIS_MM2S]  [ipin fe/s_axis]
connect_bd_intf_net [ipin dma_ref/M_AXIS_MM2S] [ipin csi/s_axis_ref]
connect_bd_intf_net [ipin mti/m_axis]          [ipin dma_rx/S_AXIS_S2MM]
connect_bd_intf_net [ipin regs/m_axis_fft1cfg] [ipin fft_ofdm/S_AXIS_CONFIG]
connect_bd_intf_net [ipin regs/m_axis_fft2cfg] [ipin fft_range/S_AXIS_CONFIG]

# clocks (chain domain)
foreach p {microblaze_0/Clk ilmb/LMB_Clk dlmb/LMB_Clk ilmb_ctrl/LMB_Clk dlmb_ctrl/LMB_Clk
           regs/s_axi_aclk dma_rx/s_axi_lite_aclk dma_rx/m_axi_mm2s_aclk dma_rx/m_axi_s2mm_aclk
           dma_ref/s_axi_lite_aclk dma_ref/m_axi_mm2s_aclk
           fe/aclk csi/aclk mti/aclk fft_ofdm/aclk fft_range/aclk} {
    connect_bd_net $clk [pin $p]
}
foreach p {regs/s_axi_aresetn dma_rx/axi_resetn dma_ref/axi_resetn} {
    connect_bd_net [pin rst_chain/peripheral_aresetn] [pin $p]
}
foreach c {fe csi mti fft_ofdm fft_range} {
    connect_bd_net [pin regs/chain_aresetn] [pin $c/aresetn]
}

# configuration + status
foreach {name cell} $CFG_PINS { connect_bd_net [pin regs/$name] [pin $cell/$name] }
connect_bd_net [pin fft_ofdm/event_tlast_unexpected]  [pin regs/fft1_tlast_unexpected]
connect_bd_net [pin fft_ofdm/event_tlast_missing]     [pin regs/fft1_tlast_missing]
connect_bd_net [pin fft_range/event_tlast_unexpected] [pin regs/fft2_tlast_unexpected]
connect_bd_net [pin fft_range/event_tlast_missing]    [pin regs/fft2_tlast_missing]
connect_bd_net [pin fe/sat]        [pin regs/fe_sat]
connect_bd_net [pin csi/sat]       [pin regs/csi_sat]
connect_bd_net [pin mti/sat]       [pin regs/mti_sat]
connect_bd_net [pin fe/sym_count]  [pin regs/sym_in]
connect_bd_net [pin mti/sym_count] [pin regs/sym_out]

# ------------------------------------------------------------------ addresses
assign_bd_address
# keep DDR4 inside the 32-bit space: 2 GB at 0x8000_0000 for every master
foreach seg [get_bd_addr_segs] {
    if {[string match "*SEG_ddr4_0*" $seg]} {
        set_property offset 0x80000000 $seg
        set_property range 2G $seg
    }
}
# write the map the board script needs
set f [open "$proj_dir/addr_map.tcl" w]
puts $f "# generated by create_project_vcu118.tcl"
foreach seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces microblaze_0/Data]] {
    set off [get_property offset $seg]
    if {[string match "*dma_rx*" $seg]}  { puts $f "set DMA_RX   $off" }
    if {[string match "*dma_ref*" $seg]} { puts $f "set DMA_REF  $off" }
    if {[string match "*regs*" $seg]}    { puts $f "set REGS     $off" }
    if {[string match "*ddr4_0*" $seg]}  { puts $f "set DDR_BASE $off" }
    puts "INFO: [get_property name $seg]  offset $off  range [get_property range $seg]"
}
close $f

regenerate_bd_layout
validate_bd_design
save_bd_design
set bdfile [get_files rx_bd.bd]
set w [make_wrapper -files $bdfile -top]
if {$w eq ""} { set w [file join [file dirname $bdfile] hdl rx_bd_wrapper.v] }
add_files -norecurse $w
set_property top rx_bd_wrapper [get_filesets sources_1]
update_compile_order -fileset sources_1

puts "\n================================================================"
puts " Project ready: $proj_dir/$PROJ_NAME.xpr"
puts " Address map:   $proj_dir/addr_map.tcl"
puts " Next: Generate Bitstream (or source build_vcu118.tcl)"
puts "================================================================"
if {$BUILD} { source $script_dir/build_vcu118.tcl }
