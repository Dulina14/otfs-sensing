# =============================================================================
# build_vcu118.tcl  -  synthesis + implementation + bitstream (Vivado 2018.2)
#     vivado -mode batch -source build_vcu118.tcl     (or source it with the project open)
# =============================================================================
set script_dir [file dirname [file normalize [info script]]]
set root       [file normalize "$script_dir/.."]
if {[catch {current_project}]} { open_project $root/vivado_vcu118/fyp_rx_vcu118.xpr }

reset_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "implementation failed - see the impl_1 log" }
open_run impl_1
report_utilization    -file $root/vivado_vcu118/utilization.rpt
report_timing_summary -file $root/vivado_vcu118/timing.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "INFO: worst setup slack = $wns ns (must be >= 0)"
puts "INFO: bitstream: [glob $root/vivado_vcu118/fyp_rx_vcu118.runs/impl_1/*.bit]"
