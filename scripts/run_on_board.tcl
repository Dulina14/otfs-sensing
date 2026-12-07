# =============================================================================
# run_on_board.tcl  -  load the Zybo over JTAG, push test data into DDR, run the
#                      RX chain once and read the result back (no C program needed)
# -----------------------------------------------------------------------------
# Needs: Zybo boot jumper JP5 on JTAG, USB-JTAG cable, power on.
#        data/ from python/gen_vectors.py, bitstream from build.tcl.
# Run:   open "Vitis/XSDB console" (or run xsdb from the Vivado/Vitis bin folder):
#            cd D:/University/fyp2/fpga_rx/scripts
#            source run_on_board.tcl
# Result: data/out.bin  ->  python analyze.py --board ../data/out.bin
# =============================================================================
set script_dir [file dirname [file normalize [info script]]]
set root       [file normalize "$script_dir/.."]
source $root/data/board_params.tcl

set DMA_RX  0x40400000
set DMA_REF 0x40410000
set REGS    0x43C00000
# AXI DMA (direct register mode) offsets
set MM2S_CR 0x00; set MM2S_SR 0x04; set MM2S_SA 0x18; set MM2S_LEN 0x28
set S2MM_CR 0x30; set S2MM_SR 0x34; set S2MM_DA 0x48; set S2MM_LEN 0x58

proc wr {a d} { mwr -force [format 0x%08X $a] [format 0x%08X $d] }
proc rd {a}   { return [lindex [mrd -force -value [format 0x%08X $a]] 0] }

# ---------------------------------------------------------------- files
set bit [lindex [glob -nocomplain $root/vivado/fyp_rx.runs/impl_1/*.bit] 0]
set ps7init [lindex [concat \
    [glob -nocomplain $root/vivado/fyp_rx.gen/sources_1/bd/rx_bd/ip/*processing_system7*/ps7_init.tcl] \
    [glob -nocomplain $root/vivado/fyp_rx.srcs/sources_1/bd/rx_bd/ip/*processing_system7*/ps7_init.tcl]] 0]
if {$bit eq ""}     { error "no bitstream - run build.tcl first" }
if {$ps7init eq ""} { error "ps7_init.tcl not found under vivado/fyp_rx.gen or .srcs" }
puts "bitstream: $bit"
puts "ps7_init : $ps7init"

# ---------------------------------------------------------------- board bring-up
connect
targets -set -nocase -filter {name =~ "APU*"}
rst -system
after 1000
fpga -file $bit
targets -set -nocase -filter {name =~ "APU*"}
source $ps7init
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
catch {stop}

# ---------------------------------------------------------------- data -> DDR
set t0 [clock milliseconds]
puts "downloading rx_in.bin  ([expr {$RX_BYTES >> 20}] MB) ..."
dow -data $root/data/rx_in.bin  $ADDR_RX
puts "downloading ref_in.bin ([expr {$REF_BYTES >> 20}] MB) ..."
dow -data $root/data/ref_in.bin $ADDR_REF
puts "download took [expr {([clock milliseconds] - $t0) / 1000.0}] s"
mwr -force $ADDR_OUT 0xDEADBEEF 64          ;# marker: shows if nothing was written

# ---------------------------------------------------------------- chain registers
if {[rd [expr {$REGS + 0x38}]] != 0x52580001} { error "rx_regs not found at $REGS (wrong bitstream?)" }
wr [expr {$REGS + 0x00}] $REG_CTRL_RESET       ;# hold chain in reset while configuring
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
wr [expr {$REGS + 0x00}] $REG_CTRL_RUN         ;# release: counters, FFTs and memories restart
after 10

# ---------------------------------------------------------------- DMAs
foreach {base off} [list $DMA_RX $MM2S_CR $DMA_RX $S2MM_CR $DMA_REF $MM2S_CR] { wr [expr {$base + $off}] 0x4 }
after 10
foreach {base off} [list $DMA_RX $MM2S_CR $DMA_RX $S2MM_CR $DMA_REF $MM2S_CR] { wr [expr {$base + $off}] 0x1 }
# clear any stale IOC flags
wr [expr {$DMA_RX + $MM2S_SR}] 0x7000; wr [expr {$DMA_RX + $S2MM_SR}] 0x7000; wr [expr {$DMA_REF + $MM2S_SR}] 0x7000

# output first (S2MM waits for data), then reference, then ADC samples
wr [expr {$DMA_RX + $S2MM_DA}]  $ADDR_OUT
wr [expr {$DMA_RX + $S2MM_LEN}] $OUT_BYTES

# MM2S transfers in chunks of whole symbols (length register is 26 bits)
set CHUNK_SYMS 1024
proc dma_start {base addr len} {
    global MM2S_SA MM2S_LEN
    wr [expr {$base + $MM2S_SA}]  $addr
    wr [expr {$base + $MM2S_LEN}] $len
}
set rx_done 0;  set rx_total $RX_BYTES;  set rx_busy 0
set ref_done 0; set ref_total $REF_BYTES; set ref_busy 0
set out_done 0
set t0 [clock milliseconds]
set polls 0
while {!$out_done} {
    # reference stream
    if {$ref_busy} {
        set sr [rd [expr {$DMA_REF + $MM2S_SR}]]
        if {$sr & 0x70} { error [format "dma_ref error, MM2S_SR = 0x%08X" $sr] }
        if {$sr & 0x1000} { wr [expr {$DMA_REF + $MM2S_SR}] 0x1000; set ref_busy 0 }
    }
    if {!$ref_busy && $ref_done < $ref_total} {
        set n [expr {min($ref_total - $ref_done, $CHUNK_SYMS * $REF_SYM_BYTES)}]
        dma_start $DMA_REF [expr {$ADDR_REF + $ref_done}] $n
        incr ref_done $n; set ref_busy 1
    }
    # ADC sample stream
    if {$rx_busy} {
        set sr [rd [expr {$DMA_RX + $MM2S_SR}]]
        if {$sr & 0x70} { error [format "dma_rx MM2S error, MM2S_SR = 0x%08X" $sr] }
        if {$sr & 0x1000} { wr [expr {$DMA_RX + $MM2S_SR}] 0x1000; set rx_busy 0 }
    }
    if {!$rx_busy && $rx_done < $rx_total} {
        set n [expr {min($rx_total - $rx_done, $CHUNK_SYMS * $RX_SYM_BYTES)}]
        dma_start $DMA_RX [expr {$ADDR_RX + $rx_done}] $n
        incr rx_done $n; set rx_busy 1
    }
    # output
    set sr [rd [expr {$DMA_RX + $S2MM_SR}]]
    if {$sr & 0x70} { error [format "dma_rx S2MM error, S2MM_SR = 0x%08X" $sr] }
    if {$sr & 0x1000} { set out_done 1 }
    incr polls
    if {$polls % 200 == 0} {
        puts [format "  ... symbols in %d, out %d" [rd [expr {$REGS + 0x30}]] [rd [expr {$REGS + 0x34}]]]
    }
    if {[clock milliseconds] - $t0 > 120000} { puts "TIMEOUT"; break }
}

# ---------------------------------------------------------------- results
set status  [rd [expr {$REGS + 0x2C}]]
set sym_in  [rd [expr {$REGS + 0x30}]]
set sym_out [rd [expr {$REGS + 0x34}]]
set got     [rd [expr {$DMA_RX + $S2MM_LEN}]]
puts [format "symbols in %d, out %d (expected %d); S2MM wrote %d of %d bytes" $sym_in $sym_out $N_SYM $got $OUT_BYTES]
set names {"FFT1 tlast unexpected" "FFT1 tlast missing" "FFT2 tlast unexpected" "FFT2 tlast missing" \
           "front-end saturation" "CSI saturation" "MTI saturation"}
puts [format "STATUS = 0x%02X" $status]
for {set b 0} {$b < 7} {incr b} { if {$status & (1 << $b)} { puts "  flag: [lindex $names $b]" } }

mrd -force -bin -file $root/data/out.bin $ADDR_OUT [expr {$OUT_BYTES / 4}]
puts "saved $root/data/out.bin  ->  cd ../python ; python analyze.py --board ../data/out.bin"
