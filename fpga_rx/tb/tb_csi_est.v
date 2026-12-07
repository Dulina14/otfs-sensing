// Testbench: csi_est vs Python model (sim/csi_rx.hex + csi_ref.hex -> csi_out.hex)
`timescale 1ns / 1ps
module tb_csi_est;
`include "tb_cfg.vh"
    localparam NFFT = 4096;
    localparam N    = N_SYM * NFFT;
    reg clk = 0, rstn = 0;
    always #5 clk = ~clk;

    reg  [31:0] mem_rx  [0:N-1];
    reg  [63:0] mem_ref [0:N-1];
    reg  [31:0] mem_exp [0:N-1];
    reg  [31:0] rx_tdata;  reg rx_tvalid;  wire rx_tready;
    reg  [63:0] ref_tdata; reg ref_tvalid; wire ref_tready;
    wire [31:0] m_tdata; wire m_tvalid, m_tlast; reg m_tready;
    wire sat;
    integer rx_idx = 0, ref_idx = 0, out_idx = 0, errors = 0, cyc = 0;

    csi_est #(.NFFT(NFFT)) dut (
        .aclk(clk), .aresetn(rstn), .leak_en(1'b1),
        .leak_shift(LEAK_SHIFT[4:0]), .csi_shift(CSI_SHIFT[4:0]),
        .s_axis_rx_tdata(rx_tdata), .s_axis_rx_tvalid(rx_tvalid), .s_axis_rx_tready(rx_tready), .s_axis_rx_tlast(1'b0),
        .s_axis_ref_tdata(ref_tdata), .s_axis_ref_tvalid(ref_tvalid), .s_axis_ref_tready(ref_tready), .s_axis_ref_tlast(1'b0),
        .m_axis_tdata(m_tdata), .m_axis_tvalid(m_tvalid), .m_axis_tready(m_tready), .m_axis_tlast(m_tlast),
        .sat(sat));

    initial begin
        $readmemh("csi_rx.hex", mem_rx);
        $readmemh("csi_ref.hex", mem_ref);
        $readmemh("csi_out.hex", mem_exp);
        rx_tvalid = 0; ref_tvalid = 0; m_tready = 0;
        repeat (5) @(posedge clk);
        rstn = 1;
    end

    always @(posedge clk) if (rstn) begin
        cyc = cyc + 1;
        if (rx_tvalid && rx_tready) rx_idx = rx_idx + 1;
        if (!rx_tvalid || rx_tready) begin
            if (rx_idx < N && ($random & 3) != 0) begin rx_tvalid <= 1; rx_tdata <= mem_rx[rx_idx]; end
            else rx_tvalid <= 0;
        end
        if (ref_tvalid && ref_tready) ref_idx = ref_idx + 1;
        if (!ref_tvalid || ref_tready) begin
            if (ref_idx < N && ($random & 3) != 0) begin ref_tvalid <= 1; ref_tdata <= mem_ref[ref_idx]; end
            else ref_tvalid <= 0;
        end
        if (m_tvalid && m_tready) begin
            if (m_tdata !== mem_exp[out_idx] || m_tlast !== ((out_idx % NFFT) == NFFT-1)) begin
                if (errors < 10) $display("MISMATCH csi[%0d] (sym %0d bin %0d): got %h, expected %h",
                                          out_idx, out_idx / NFFT, out_idx % NFFT, m_tdata, mem_exp[out_idx]);
                errors = errors + 1;
            end
            out_idx = out_idx + 1;
        end
        m_tready <= (($random & 7) != 0);
        if (out_idx == N || cyc > 4*N + 20000) begin
            if (out_idx == N && errors == 0) $display("tb_csi_est: PASS (%0d bins, %0d symbols)", out_idx, N_SYM);
            else $display("tb_csi_est: FAIL (%0d/%0d bins, %0d errors)", out_idx, N, errors);
            $finish;
        end
    end
endmodule
