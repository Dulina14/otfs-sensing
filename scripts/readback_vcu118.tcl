# =============================================================================
# readback_vcu118.tcl  -  check what is really in DDR4 after run_on_board_vcu118.tcl
# -----------------------------------------------------------------------------
# Run right after run_on_board_vcu118.tcl, WITHOUT power-cycling or reprogramming
# the board (DDR4 keeps the data while the board stays on):
#     cd /d D:\University\fyp2\fpga_rx\scripts
#     C:\Xilinx\Vivado\2018.2\bin\xsdb.bat readback_vcu118.tcl
# Writes data/rb_rx.bin and data/rb_ref.bin (first 1 MB of each input region),
# then does a small address-aliasing test in an unused DDR4 area.
# =============================================================================
set script_dir [file dirname [file normalize [info script]]]
set root       [file normalize "$script_dir/.."]
source $root/data/board_params.tcl
source $root/vivado_vcu118/addr_map.tcl
set ADDR_RX  [expr {$DDR_BASE + $ADDR_RX}]
set ADDR_REF [expr {$DDR_BASE + $ADDR_REF}]
proc wr {a d} { mwr -force [format 0x%08X $a] [format 0x%08X $d] }
proc rd {a}   { return [lindex [mrd -force -value [format 0x%08X $a]] 0] }

connect
targets -set -nocase -filter {name =~ "MicroBlaze #0*"}
catch {stop}
puts [format "VERSION = 0x%08X" [rd [expr {$REGS + 0x38}]]]
puts [format "STATUS  = 0x%08X  SYM_IN = %d  SYM_OUT = %d" \
      [rd [expr {$REGS + 0x2C}]] [rd [expr {$REGS + 0x30}]] [rd [expr {$REGS + 0x34}]]]

# ---- 1) read back the first 1 MB of the two input regions
set NW [expr {(1 << 20) / 4}]
puts "reading 1 MB of rx_in region ..."
mrd -force -bin -file $root/data/rb_rx.bin  $ADDR_RX  $NW
puts "reading 1 MB of ref_in region ..."
mrd -force -bin -file $root/data/rb_ref.bin $ADDR_REF $NW

# ---- 2) aliasing test in an unused area (0x6000_0000 above DDR_BASE)
set T [expr {$DDR_BASE + 0x60000000}]
set offs {0x0 0x10000 0x20000 0x40000 0x80000 0x100000 0x400000 0x1000000 0x4000000}
set i 0
foreach o $offs { wr [expr {$T + $o}] [expr {0xA5000000 + $i}]; incr i }
set i 0; set bad 0
foreach o $offs {
    set v [rd [expr {$T + $o}]]
    set exp [expr {0xA5000000 + $i}]
    if {$v != $exp} { incr bad; puts [format "  ALIAS? offset 0x%08X read 0x%08X expected 0x%08X" $o $v $exp] }
    incr i
}
puts [expr {$bad == 0 ? "aliasing test: OK" : "aliasing test: $bad errors"}]
puts "done -> send data/rb_rx.bin and data/rb_ref.bin back for comparison"
