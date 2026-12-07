// -----------------------------------------------------------------------------
// tb_otfs_tx_step1.v  -  checks the RTL grid against the Python golden model
//
// 1. run  python/golden_model.py   (writes sim/expected_grid.hex)
// 2. simulate this testbench from the sim/ folder (Vivado or Icarus Verilog)
// Prints PASS if every grid entry matches.
// -----------------------------------------------------------------------------
`timescale 1ns/1ps
module tb_otfs_tx_step1;
    localparam M = 64, N = 16, ORDER = 0;
    localparam AW = $clog2(M*N);

    reg            clk = 0, rst = 1, start = 0;
    wire           frame_done;
    reg  [AW-1:0]  rd_addr = 0;
    wire [31:0]    rd_data;

    reg  [31:0]    expected [0:M*N-1];
    integer        a, errors, cycles;

    always #4.069 clk = ~clk;          // 122.88 MHz

    otfs_tx_step1 #(.M(M), .N(N), .ORDER(ORDER), .SEED(15'h2B4D)) dut (
        .clk(clk), .rst(rst), .start(start), .frame_done(frame_done),
        .rd_addr(rd_addr), .rd_data(rd_data)
    );

    initial begin
        $readmemh("expected_grid.hex", expected);
        $dumpfile("tb_otfs_tx_step1.vcd");
        $dumpvars(0, tb_otfs_tx_step1);

        repeat (5) @(posedge clk);
        rst <= 0;
        @(posedge clk) start <= 1;
        @(posedge clk) start <= 0;

        // wait for the grid to fill
        cycles = 0;
        while (!frame_done) begin @(posedge clk); cycles = cycles + 1; end
        $display("Grid full after %0d clock cycles (%0d symbols)", cycles, M*N);

        // read back every address and compare
        errors = 0;
        for (a = 0; a < M*N; a = a + 1) begin
            rd_addr <= a;
            @(posedge clk); @(posedge clk);          // 1-cycle read latency
            if (rd_data !== expected[a]) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("MISMATCH addr %0d (l=%0d, k=%0d): got %h expected %h",
                             a, a % M, a / M, rd_data, expected[a]);
            end
        end

        if (errors == 0) $display("PASS: all %0d grid entries match the Python model", M*N);
        else             $display("FAIL: %0d mismatches", errors);
        $finish;
    end
endmodule
