# =============================================================================
# create_project.tcl  -  Vivado project + block design for the sensing RX chain
#                        target: Digilent Zybo (2014), xc7z010clg400-1 (free tier)
# -----------------------------------------------------------------------------
# Run (Vivado Tcl console):   cd D:/University/fyp2/fpga_rx/scripts
#                             source create_project.tcl
# or from a shell:            vivado -mode batch -source create_project.tcl
#
# Builds two block designs:
#   rx_bd     (synthesis top)  Zynq PS + 2 AXI DMAs + the RX chain + registers
#   chain_bd  (simulation)     the RX chain alone with external ports, driven by
#                              tb/tb_chain_bd.v and compared with the Python model
#
#   DDR --dma_rx MM2S--> rx_frontend --> FFT 4096 --> csi_est --> IFFT 4096 --> range_mti --dma_rx S2MM--> DDR
#   DDR --dma_ref MM2S-------------------------------^   (MMSE weights W, static-cancel gain G)
#   PS GP0 --> rx_regs (0x43C0_0000), dma_rx (0x4040_0000), dma_ref (0x4041_0000)
#
# Set BUILD to 1 to also run synthesis, implementation, bitstream and export
# the XSA (about 10-20 min), or run build.tcl later.
# Moving to the VCU118 later: change PART/BOARD, replace the PS + DMA source of
# rx_frontend with the AD9648 LVDS capture block; the chain itself is unchanged.
# =============================================================================
set BUILD     0
set PROJ_NAME fyp_rx
set PART      xc7z010clg400-1
set FCLK_MHZ  100

set script_dir [file dirname [file normalize [info script]]]
set root       [file normalize "$script_dir/.."]
set proj_dir   "$root/vivado"

# ------------------------------------------------------------------ helpers
proc ipv {name} {
    # latest installed version of xilinx.com:ip:<name>
    set l [get_ipdefs -quiet -filter "VLNV =~ xilinx.com:ip:${name}:*"]
    if {[llength $l] == 0} { set l [get_ipdefs -quiet -all -filter "VLNV =~ xilinx.com:ip:${name}:*"] }
    if {[llength $l] == 0} { error "IP xilinx.com:ip:$name not found in this Vivado installation" }
    return [lindex [lsort -dictionary $l] end]
}
proc setp {cell plist} {
    # set CONFIG properties; if the whole list is refused, set them one by one and report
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

# Configuration wiring: name -> cell that uses it
set CFG_PINS {
    dc_bypass  fe   dc_shift   fe   start_skip fe   cp_len     fe
    leak_en    csi  leak_shift csi  csi_shift  csi
    r_keep     mti  mti_bypass mti  mti_shift  mti  pkt_syms   mti
}
set CFG_WIDTH {dc_bypass 1 dc_shift 5 start_skip 16 cp_len 12 leak_en 1 leak_shift 5 csi_shift 5
               r_keep 11 mti_bypass 1 mti_shift 5 pkt_syms 24}

# The chain: rx_frontend -> FFT -> csi_est -> IFFT -> range_mti (cells at the top level)
proc add_chain {} {
    create_bd_cell -type module -reference rx_frontend fe
    create_bd_cell -type module -reference csi_est     csi
    create_bd_cell -type module -reference range_mti   mti
    foreach n {fft_ofdm fft_range} {
        set c [create_bd_cell -type ip -vlnv [ipv xfft] $n]
        setp $c [list \
            CONFIG.transform_length {4096} \
            CONFIG.implementation_options {pipelined_streaming_io} \
            CONFIG.target_clock_frequency $::FCLK_MHZ \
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
        set w [get_property CONFIG.TDATA_NUM_BYTES [get_bd_intf_pins $n/S_AXIS_CONFIG]]
        puts "INFO: $n config channel is $w bytes wide (rx_regs drives 2 bytes)"
    }
    connect_bd_intf_net [ipin fe/m_axis]            [ipin fft_ofdm/S_AXIS_DATA]
    connect_bd_intf_net [ipin fft_ofdm/M_AXIS_DATA] [ipin csi/s_axis_rx]
    connect_bd_intf_net [ipin csi/m_axis]           [ipin fft_range/S_AXIS_DATA]
    connect_bd_intf_net [ipin fft_range/M_AXIS_DATA] [ipin mti/s_axis]
}
proc chain_clk_rst {clk rst} {
    foreach c {fe csi mti fft_ofdm fft_range} {
        connect_bd_net $clk [pin $c/aclk]
        connect_bd_net $rst [pin $c/aresetn]
    }
}

# ------------------------------------------------------------------ project
create_project $PROJ_NAME $proj_dir -part $PART -force
set bp [lindex [lsort -dictionary [get_board_parts -quiet *:zybo:*]] end]
if {$bp eq ""} {
    error "Zybo board files not found (Vivado/data/boards/zybo). Install them or use the Digilent board repo."
}
set_property board_part $bp [current_project]
puts "INFO: board part $bp"
set_property target_language Verilog [current_project]

add_files -norecurse [glob $root/rtl/*.v]
update_compile_order -fileset sources_1

# =================================================================== rx_bd
create_bd_design rx_bd

# --- Zynq PS (board preset: DDR, MIO, clocks for the Zybo) ---
set ps [create_bd_cell -type ip -vlnv [ipv processing_system7] ps7]
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
    -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} $ps
setp $ps [list CONFIG.PCW_USE_M_AXI_GP0 {1} CONFIG.PCW_USE_S_AXI_HP0 {1} CONFIG.PCW_S_AXI_HP0_DATA_WIDTH {64} \
               CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ $FCLK_MHZ CONFIG.PCW_EN_CLK0_PORT {1} CONFIG.PCW_EN_RST0_PORT {1}]
set clk [pin ps7/FCLK_CLK0]

set rst [create_bd_cell -type ip -vlnv [ipv proc_sys_reset] rst_ps7]
connect_bd_net $clk [pin rst_ps7/slowest_sync_clk]
connect_bd_net [pin ps7/FCLK_RESET0_N] [pin rst_ps7/ext_reset_in]
set ic_rstn  [pin rst_ps7/interconnect_aresetn]
set per_rstn [pin rst_ps7/peripheral_aresetn]

# --- DMAs (simple/direct-register mode, no scatter-gather) ---
set dma_rx [create_bd_cell -type ip -vlnv [ipv axi_dma] dma_rx]
setp $dma_rx [list CONFIG.c_include_sg {0} CONFIG.c_sg_length_width {26} \
    CONFIG.c_include_mm2s {1} CONFIG.c_m_axi_mm2s_data_width {32} CONFIG.c_m_axis_mm2s_tdata_width {32} CONFIG.c_mm2s_burst_size {16} \
    CONFIG.c_include_s2mm {1} CONFIG.c_m_axi_s2mm_data_width {32} CONFIG.c_s_axis_s2mm_tdata_width {32} CONFIG.c_s2mm_burst_size {16}]
set dma_ref [create_bd_cell -type ip -vlnv [ipv axi_dma] dma_ref]
setp $dma_ref [list CONFIG.c_include_sg {0} CONFIG.c_sg_length_width {26} \
    CONFIG.c_include_mm2s {1} CONFIG.c_m_axi_mm2s_data_width {64} CONFIG.c_m_axis_mm2s_tdata_width {64} CONFIG.c_mm2s_burst_size {16} \
    CONFIG.c_include_s2mm {0}]

# --- registers + chain ---
create_bd_cell -type module -reference rx_regs regs
add_chain

# --- interconnects ---
# AXI SmartConnect (axi_interconnect is no longer in the 2026.1 catalog)
set ic_gp [create_bd_cell -type ip -vlnv [ipv smartconnect] ic_gp]
setp $ic_gp [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {3}]
set ic_hp [create_bd_cell -type ip -vlnv [ipv smartconnect] ic_hp]
setp $ic_hp [list CONFIG.NUM_SI {3} CONFIG.NUM_MI {1}]

connect_bd_intf_net [ipin ps7/M_AXI_GP0]      [ipin ic_gp/S00_AXI]
connect_bd_intf_net [ipin ic_gp/M00_AXI]      [ipin dma_rx/S_AXI_LITE]
connect_bd_intf_net [ipin ic_gp/M01_AXI]      [ipin dma_ref/S_AXI_LITE]
connect_bd_intf_net [ipin ic_gp/M02_AXI]      [ipin regs/s_axi]
connect_bd_intf_net [ipin dma_rx/M_AXI_MM2S]  [ipin ic_hp/S00_AXI]
connect_bd_intf_net [ipin dma_rx/M_AXI_S2MM]  [ipin ic_hp/S01_AXI]
connect_bd_intf_net [ipin dma_ref/M_AXI_MM2S] [ipin ic_hp/S02_AXI]
connect_bd_intf_net [ipin ic_hp/M00_AXI]      [ipin ps7/S_AXI_HP0]

# --- streams ---
connect_bd_intf_net [ipin dma_rx/M_AXIS_MM2S]  [ipin fe/s_axis]
connect_bd_intf_net [ipin dma_ref/M_AXIS_MM2S] [ipin csi/s_axis_ref]
connect_bd_intf_net [ipin mti/m_axis]          [ipin dma_rx/S_AXIS_S2MM]
connect_bd_intf_net [ipin regs/m_axis_fft1cfg] [ipin fft_ofdm/S_AXIS_CONFIG]
connect_bd_intf_net [ipin regs/m_axis_fft2cfg] [ipin fft_range/S_AXIS_CONFIG]

# --- clocks ---
foreach p {ps7/M_AXI_GP0_ACLK ps7/S_AXI_HP0_ACLK regs/s_axi_aclk
           dma_rx/s_axi_lite_aclk dma_rx/m_axi_mm2s_aclk dma_rx/m_axi_s2mm_aclk
           dma_ref/s_axi_lite_aclk dma_ref/m_axi_mm2s_aclk
           ic_gp/aclk ic_hp/aclk} {
    connect_bd_net $clk [pin $p]
}
# --- resets ---
connect_bd_net $ic_rstn [pin ic_gp/aresetn]
connect_bd_net $ic_rstn [pin ic_hp/aresetn]
foreach p {regs/s_axi_aresetn dma_rx/axi_resetn dma_ref/axi_resetn} {
    connect_bd_net $per_rstn [pin $p]
}
# chain clock + soft reset (CTRL[0])
chain_clk_rst $clk [pin regs/chain_aresetn]

# --- configuration + status ---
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

# --- address map (fixed, run_on_board.tcl relies on it) ---
set ps_data [get_bd_addr_spaces ps7/Data]
assign_bd_address -offset 0x40400000 -range 64K -target_address_space $ps_data [get_bd_addr_segs dma_rx/S_AXI_LITE/Reg]
assign_bd_address -offset 0x40410000 -range 64K -target_address_space $ps_data [get_bd_addr_segs dma_ref/S_AXI_LITE/Reg]
assign_bd_address -offset 0x43C00000 -range 4K  -target_address_space $ps_data \
    [get_bd_addr_segs -of_objects [get_bd_intf_pins regs/s_axi]]
assign_bd_address        ;# DMA masters -> DDR through HP0

regenerate_bd_layout
validate_bd_design
save_bd_design
set rx_bd_file [get_files rx_bd.bd]
set wrapper [make_wrapper -files $rx_bd_file -top]
add_files -norecurse $wrapper
set_property top rx_bd_wrapper [get_filesets sources_1]

# =================================================================== chain_bd (simulation only)
create_bd_design chain_bd
add_chain

proc axis_port {name mode bytes has_last} {
    set p [create_bd_intf_port -mode $mode -vlnv xilinx.com:interface:axis_rtl:1.0 $name]
    if {$mode eq "Slave"} {
        set_property -dict [list CONFIG.TDATA_NUM_BYTES $bytes CONFIG.HAS_TLAST $has_last CONFIG.HAS_TREADY 1 \
                                 CONFIG.FREQ_HZ [expr {$::FCLK_MHZ * 1000000}]] $p
    } else {
        set_property CONFIG.FREQ_HZ [expr {$::FCLK_MHZ * 1000000}] $p
    }
    return $p
}
set p_clk [create_bd_port -dir I -type clk -freq_hz [expr {$FCLK_MHZ * 1000000}] aclk]
set p_rst [create_bd_port -dir I -type rst aresetn]
set_property CONFIG.POLARITY ACTIVE_LOW $p_rst
set_property CONFIG.ASSOCIATED_RESET aresetn $p_clk
set_property CONFIG.ASSOCIATED_BUSIF {s_axis_rx:s_axis_ref:m_axis_out:s_axis_fft1cfg:s_axis_fft2cfg} $p_clk
connect_bd_intf_net [axis_port s_axis_rx      Slave 4 1] [ipin fe/s_axis]
connect_bd_intf_net [axis_port s_axis_ref     Slave 8 1] [ipin csi/s_axis_ref]
connect_bd_intf_net [axis_port s_axis_fft1cfg Slave 2 0] [ipin fft_ofdm/S_AXIS_CONFIG]
connect_bd_intf_net [axis_port s_axis_fft2cfg Slave 2 0] [ipin fft_range/S_AXIS_CONFIG]
connect_bd_intf_net [axis_port m_axis_out     Master 4 1] [ipin mti/m_axis]
chain_clk_rst $p_clk $p_rst
foreach {name cell} $CFG_PINS {
    set w [dict get $CFG_WIDTH $name]
    if {$w == 1} { set p [create_bd_port -dir I $name] } else { set p [create_bd_port -dir I -from [expr {$w-1}] -to 0 $name] }
    connect_bd_net $p [pin $cell/$name]
}
regenerate_bd_layout
validate_bd_design
save_bd_design
set chain_bd_file [get_files chain_bd.bd]
set cwrap [make_wrapper -files $chain_bd_file -top]
add_files -norecurse $cwrap
foreach f [list $chain_bd_file $cwrap] {
    set_property USED_IN_SYNTHESIS false [get_files $f]
    set_property USED_IN_IMPLEMENTATION false [get_files $f]
}

# --- simulation set: whole-chain testbench + vectors ---
add_files -fileset sim_1 -norecurse $root/tb/tb_chain_bd.v
add_files -fileset sim_1 -norecurse [glob $root/sim/chain_*.mem]
set_property top tb_chain_bd [get_filesets sim_1]
set_property -name {xsim.simulate.runtime} -value {5ms} -objects [get_filesets sim_1]   ;# tb calls \$finish (~0.6 ms)
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

# open the main design for viewing
open_bd_design $rx_bd_file
puts "\n================================================================"
puts " Project ready: $proj_dir/$PROJ_NAME.xpr"
puts " Block designs: rx_bd (hardware), chain_bd (simulation)"
puts " Next: Run Behavioral Simulation (expects 'tb_chain_bd: PASS'),"
puts "       then Generate Bitstream (or source build.tcl)."
puts "================================================================"

if {$BUILD} { source $script_dir/build.tcl }
