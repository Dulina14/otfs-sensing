// Testbench: rx_regs AXI4-Lite register file (reset values, write/read-back,
// chain reset, read-only registers, sticky status)
`timescale 1ns / 1ps
module tb_rx_regs;
    reg clk = 0, rstn = 0;
    always #5 clk = ~clk;
    reg  [11:0] awaddr, araddr; reg awvalid, wvalid, bready, arvalid, rready;
    reg  [31:0] wdata;
    wire awready, wready, bvalid, arready, rvalid; wire [1:0] bresp, rresp; wire [31:0] rdata;
    wire chain_aresetn;
    wire [15:0] cfg1, cfg2; wire cfg1v, cfg2v;
    reg  fe_sat = 0;
    integer errors = 0;
    reg [31:0] rd;

    rx_regs dut (
        .s_axi_aclk(clk), .s_axi_aresetn(rstn),
        .s_axi_awaddr(awaddr), .s_axi_awprot(3'd0), .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(wdata), .s_axi_wstrb(4'hF), .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bresp(bresp), .s_axi_bvalid(bvalid), .s_axi_bready(bready),
        .s_axi_araddr(araddr), .s_axi_arprot(3'd0), .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(rresp), .s_axi_rvalid(rvalid), .s_axi_rready(rready),
        .chain_aresetn(chain_aresetn),
        .dc_bypass(), .leak_en(), .mti_bypass(), .start_skip(), .cp_len(), .dc_shift(), .leak_shift(),
        .csi_shift(), .r_keep(), .mti_shift(), .pkt_syms(),
        .m_axis_fft1cfg_tdata(cfg1), .m_axis_fft1cfg_tvalid(cfg1v), .m_axis_fft1cfg_tready(1'b1),
        .m_axis_fft2cfg_tdata(cfg2), .m_axis_fft2cfg_tvalid(cfg2v), .m_axis_fft2cfg_tready(1'b1),
        .fft1_tlast_unexpected(1'b0), .fft1_tlast_missing(1'b0), .fft2_tlast_unexpected(1'b0),
        .fft2_tlast_missing(1'b0), .fe_sat(fe_sat), .csi_sat(1'b0), .mti_sat(1'b0),
        .sym_in(32'd123), .sym_out(32'd45));

    task axi_write(input [5:0] a, input [31:0] d);
        begin
            @(posedge clk); awaddr <= a; wdata <= d; awvalid <= 1; wvalid <= 1; bready <= 1;
            @(posedge clk); while (!(awready && wready)) @(posedge clk);
            awvalid <= 0; wvalid <= 0;
            @(posedge clk); while (!bvalid) @(posedge clk);
            @(posedge clk); bready <= 0;
        end
    endtask
    task axi_read(input [5:0] a, output [31:0] d);
        begin
            @(posedge clk); araddr <= a; arvalid <= 1; rready <= 1;
            @(posedge clk); while (!arready) @(posedge clk);
            arvalid <= 0;
            @(posedge clk); while (!rvalid) @(posedge clk);
            d = rdata;
            @(posedge clk); rready <= 0;
        end
    endtask
    task check(input [5:0] a, input [31:0] e);
        begin
            axi_read(a, rd);
            if (rd !== e) begin $display("MISMATCH reg 0x%02h: got %h expected %h", a, rd, e); errors = errors + 1; end
        end
    endtask

    initial begin
        awvalid = 0; wvalid = 0; bready = 0; arvalid = 0; rready = 0;
        repeat (5) @(posedge clk); rstn = 1;
        // reset values
        check(6'h00, 32'h5); check(6'h08, 32'd288); check(6'h10, 32'd6); check(6'h1C, 32'd7);
        check(6'h24, 32'h0B55); check(6'h28, 32'h1554); check(6'h38, 32'h5258_0001);
        check(6'h30, 32'd123); check(6'h34, 32'd45);
        if (chain_aresetn !== 1'b0) begin $display("chain should be held in reset"); errors = errors + 1; end
        // write / read back
        axi_write(6'h04, 32'd37);   check(6'h04, 32'd37);
        axi_write(6'h18, 32'd100);  check(6'h18, 32'd100);
        axi_write(6'h24, 32'h1555); check(6'h24, 32'h1555);
        if (cfg1 !== 16'h1555 || cfg1v !== 1'b1) begin $display("FFT1 cfg stream wrong"); errors = errors + 1; end
        // release the chain, raise a status flag, check sticky + clear
        axi_write(6'h00, 32'h4);
        repeat (3) @(posedge clk);
        if (chain_aresetn !== 1'b1) begin $display("chain not released"); errors = errors + 1; end
        fe_sat = 1; @(posedge clk); fe_sat = 0;
        check(6'h2C, 32'h10);
        axi_write(6'h00, 32'h5); repeat (3) @(posedge clk);
        check(6'h2C, 32'h0);
        if (errors == 0) $display("tb_rx_regs: PASS"); else $display("tb_rx_regs: FAIL (%0d errors)", errors);
        $finish;
    end
endmodule
