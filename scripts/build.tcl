# =============================================================================
# build.tcl  -  synthesis + implementation + bitstream + XSA for the RX chain
# Run in the Vivado Tcl console with the project open, or:
#     vivado -mode batch -source build.tcl
# =============================================================================
set script_dir [file dirname [file normalize [info script]]]
set root       [file normalize "$script_dir/.."]
if {[catch {current_project}]} { open_project $root/vivado/fyp_rx.xpr }

reset_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 4
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} { error "implementation failed - see the impl_1 log" }

open_run impl_1
report_utilization    -file $root/vivado/utilization.rpt
report_timing_summary -file $root/vivado/timing.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
puts "INFO: worst setup slack = $wns ns (must be >= 0)"
write_hw_platform -fixed -include_bit -force $root/vivado/rx_bd.xsa
puts "INFO: bitstream: [glob $root/vivado/fyp_rx.runs/impl_1/*.bit]"
puts "INFO: reports:   $root/vivado/utilization.rpt, timing.rpt"
