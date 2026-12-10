# =============================================================================
# run_on_board_vcu118.tcl  -  program the VCU118, load the test data into DDR4
#                             over JTAG, run the RX chain once, read the result back
# -----------------------------------------------------------------------------
# Needs: VCU118 powered, USB cable on the USB-JTAG port, Vivado 2018.2 xsdb,
#        data/ from python/gen_vectors.py, bitstream from build_vcu118.tcl.
# Run:   cd D:/University/fyp2/fpga_rx/scripts
#        C:/Xilinx/Vivado/2018.2/bin/xsdb.bat run_on_board_vcu118.tcl
# Result: data/out.bin  ->  python analyze.py --board ../data/out.bin
#
# Data goes through the MicroBlaze debug port (the MicroBlaze is halted and runs
# no program), so loading is slow: roughly 1 minute per 10-30 MB. Use
# gen_vectors.py --symbols 1024 for a first test.
# =============================================================================
set script_dir [file dirname [file normalize [info script]]]
set root       [file normalize "$script_dir/.."]
source $root/data/board_params.tcl
source $root/vivado_vcu118/addr_map.tcl
# the Zybo addresses in board_params.tcl are used as offsets inside DDR4
set ADDR_RX  [expr {$DDR_BASE + $ADDR_RX}]
set ADDR_REF [expr {$DDR_BASE + $ADDR_REF}]
set ADDR_OUT [expr {$DDR_BASE + $ADDR_OUT}]

set MM2S_CR 0x00; set MM2S_SR 0x04; set MM2S_SA 0x18; set MM2S_LEN 0x28
set S2MM_CR 0x30; set S2MM_SR 0x34; set S2MM_DA 0x48; set S2MM_LEN 0x58
proc wr {a d} { mwr -force [format 0x%08X $a] [format 0x%08X $d] }
proc rd {a}   { return [lindex [mrd -force -value [format 0x%08X $a]] 0] }

set bit [lindex [glob -nocomplain $root/vivado_vcu118/fyp_rx_vcu118.runs/impl_1/*.bit] 0]
if {$bit eq ""} { error "no bitstream - run build_vcu118.tcl first" }
puts "bitstream: $bit"
puts [format "DDR4 0x%08X  dma_rx 0x%08X  dma_ref 0x%08X  regs 0x%08X" $DDR_BASE $DMA_RX $DMA_REF $REGS]

# ---------------------------------------------------------------- program + halt the MicroBlaze
connect
targets -set -nocase -filter {name =~ "xcvu9p*"}
fpga -file $bit
after 3000                                   ;# DDR4 calibration
targets -set -nocase -filter {name =~ "MicroBlaze #0*"}
catch {stop}

# ---------------------------------------------------------------- DDR4 sanity check
wr $ADDR_OUT 0x12345678
if {[rd $ADDR_OUT] != 0x12345678} { error "DDR4 read-back failed (calibration not done, or wrong address map)" }
if {[rd [expr {$REGS + 0x38}]] != 0x52580001} { error "rx_regs not found at $REGS" }
puts "DDR4 and registers OK"

# ---------------------------------------------------------------- data -> DDR4
set t0 [clock milliseconds]
puts "downloading rx_in.bin  ([expr {$RX_BYTES >> 20}] MB) ..."
dow -data $root/data/rx_in.bin  $ADDR_RX
puts "downloading ref_in.bin ([expr {$REF_BYTES >> 20}] MB) ..."
dow -data $root/data/ref_in.bin $ADDR_REF
puts "download took [expr {([clock milliseconds] - $t0) / 1000.0}] s"
mwr -force $ADDR_OUT 0xDEADBEEF 64

# ---------------------------------------------------------------- registers
wr [expr {$REGS + 0x00}] $REG_CTRL_RESET
wr [expr {$REGS + 0x04}] $REG_START_SKIP
wr [expr {$REGS + 0x08}] $REG_CP_LEN
wr [expr {$REGS + 0x0C}] $REG_DC_SHIFT
wr [expr {$REGS + 0x10}] $REG_LEAK_SHIFT
wr [expr {$REGS + 0x14}] $REG_CSI_SHIFT
wr [expr {$REGS + 0x18}] $REG_R_KEEP
wr [expr {$REGS + 0x1C}] $REG_MTI_SHIFT
wr [expr {$REGS + 0x20}] $REG_PKT_SYMS
wr [expr {$REGS + 0x24}] $REG_FFT1_CFG
wr [expr {$REGS + 0x28}] $REG_FFT2_CFG
after 10
wr [expr {$REGS + 0x00}] $REG_CTRL_RUN
after 10

# ---------------------------------------------------------------- DMAs
foreach {base off} [list $DMA_RX $MM2S_CR $DMA_RX $S2MM_CR $DMA_REF $MM2S_CR] { wr [expr {$base + $off}] 0x4 }
after 10
foreach {base off} [list $DMA_RX $MM2S_CR $DMA_RX $S2MM_CR $DMA_REF $MM2S_CR] { wr [expr {$base + $off}] 0x1 }
wr [expr {$DMA_RX + $MM2S_SR}] 0x7000; wr [expr {$DMA_RX + $S2MM_SR}] 0x7000; wr [expr {$DMA_REF + $MM2S_SR}] 0x7000
wr [expr {$DMA_RX + $S2MM_DA}]  $ADDR_OUT
wr [expr {$DMA_RX + $S2MM_LEN}] $OUT_BYTES

set CHUNK_SYMS 1024
proc dma_start {base addr len} {
    global MM2S_SA MM2S_LEN
    wr [expr {$base + $MM2S_SA}]  $addr
    wr [expr {$base + $MM2S_LEN}] $len
}
set rx_done 0;  set rx_busy 0
set ref_done 0; set ref_busy 0
set out_done 0; set polls 0
set t0 [clock milliseconds]
while {!$out_done} {
    if {$ref_busy} {
        set sr [rd [expr {$DMA_REF + $MM2S_SR}]]
        if {$sr & 0x70} { error [format "dma_ref error, MM2S_SR = 0x%08X" $sr] }
        if {$sr & 0x1000} { wr [expr {$DMA_REF + $MM2S_SR}] 0x1000; set ref_busy 0 }
    }
    if {!$ref_busy && $ref_done < $REF_BYTES} {
        set n [expr {min($REF_BYTES - $ref_done, $CHUNK_SYMS * $REF_SYM_BYTES)}]
        dma_start $DMA_REF [expr {$ADDR_REF + $ref_done}] $n
        incr ref_done $n; set ref_busy 1
    }
    if {$rx_busy} {
        set sr [rd [expr {$DMA_RX + $MM2S_SR}]]
        if {$sr & 0x70} { error [format "dma_rx MM2S error, MM2S_SR = 0x%08X" $sr] }
        if {$sr & 0x1000} { wr [expr {$DMA_RX + $MM2S_SR}] 0x1000; set rx_busy 0 }
    }
    if {!$rx_busy && $rx_done < $RX_BYTES} {
        set n [expr {min($RX_BYTES - $rx_done, $CHUNK_SYMS * $RX_SYM_BYTES)}]
        dma_start $DMA_RX [expr {$ADDR_RX + $rx_done}] $n
        incr rx_done $n; set rx_busy 1
    }
    set sr [rd [expr {$DMA_RX + $S2MM_SR}]]
    if {$sr & 0x70} { error [format "dma_rx S2MM error, S2MM_SR = 0x%08X" $sr] }
    if {$sr & 0x1000} { set out_done 1 }
    incr polls
    if {$polls % 200 == 0} {
        puts [format "  ... symbols in %d, out %d" [rd [expr {$REGS + 0x30}]] [rd [expr {$REGS + 0x34}]]]
    }
    if {[clock milliseconds] - $t0 > 120000} { puts "TIMEOUT"; break }
}

set status  [rd [expr {$REGS + 0x2C}]]
puts [format "symbols in %d, out %d (expected %d); S2MM wrote %d of %d bytes" \
      [rd [expr {$REGS + 0x30}]] [rd [expr {$REGS + 0x34}]] $N_SYM [rd [expr {$DMA_RX + $S2MM_LEN}]] $OUT_BYTES]
set names {"FFT1 tlast unexpected" "FFT1 tlast missing" "FFT2 tlast unexpected" "FFT2 tlast missing" \
           "front-end saturation" "CSI saturation" "MTI saturation"}
puts [format "STATUS = 0x%02X" $status]
for {set b 0} {$b < 7} {incr b} { if {$status & (1 << $b)} { puts "  flag: [lindex $names $b]" } }

puts "reading out.bin ..."
mrd -force -bin -file $root/data/out.bin $ADDR_OUT [expr {$OUT_BYTES / 4}]
puts "saved $root/data/out.bin  ->  cd ../python ; python analyze.py --board ../data/out.bin"
