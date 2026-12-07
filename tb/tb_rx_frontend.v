// Testbench: rx_frontend vs Python model (sim/fe_in.hex -> sim/fe_out.hex)
// Random valid/ready gaps on both sides. Run from the sim/ folder.
`timescale 1ns / 1ps
module tb_rx_frontend;
`include "tb_cfg.vh"
    localparam NFFT  = 4096;
    localparam N_OUT = N_SYM * NFFT;
    reg clk = 0, rstn = 0;
    always #5 clk = ~clk;

    reg  [31:0] mem_in  [0:N_FE_IN-1];
    reg  [31:0] mem_exp [0:N_OUT-1];
    reg  [31:0] s_tdata; reg s_tvalid; wire s_tready;
    wire [31:0] m_tdata; wire m_tvalid, m_tlast; reg m_tready;
    wire sat; wire [31:0] sym_count;
    integer in_idx = 0, out_idx = 0, errors = 0, cyc = 0;

    rx_frontend #(.NFFT(NFFT)) dut (
        .aclk(clk), .aresetn(rstn),
        .dc_bypass(1'b0), .dc_shift(DC_SHIFT[4:0]), .start_skip(START_SKIP[15:0]), .cp_len(CP_LEN[11:0]),
        .s_axis_tdata(s_tdata), .s_axis_tvalid(s_tvalid), .s_axis_tready(s_tready), .s_axis_tlast(1'b0),
        .m_axis_tdata(m_tdata), .m_axis_tvalid(m_tvalid), .m_axis_tready(m_tready), .m_axis_tlast(m_tlast),
        .sat(sat), .sym_count(sym_count));

    initial begin
        $readmemh("fe_in.hex", mem_in);
        $readmemh("fe_out.hex", mem_exp);
        s_tvalid = 0; m_tready = 0; s_tdata = 0;
        repeat (5) @(posedge clk);
        rstn = 1;
    end

    always @(posedge clk) if (rstn) begin
        cyc = cyc + 1;
        // input side
        if (s_tvalid && s_tready) in_idx = in_idx + 1;
        if (!s_tvalid || s_tready) begin
            if (in_idx < N_FE_IN && ($random & 3) != 0) begin
                s_tvalid <= 1'b1; s_tdata <= mem_in[in_idx];
            end else s_tvalid <= 1'b0;
        end
        // output side
        if (m_tvalid && m_tready) begin
            if (m_tdata !== mem_exp[out_idx] || m_tlast !== ((out_idx % NFFT) == NFFT-1)) begin
                if (errors < 10) $display("MISMATCH out[%0d]: got %h last %b, expected %h", out_idx, m_tdata, m_tlast, mem_exp[out_idx]);
                errors = errors + 1;
            end
            out_idx = out_idx + 1;
        end
        m_tready <= (($random & 7) != 0);
        if (out_idx == N_OUT || cyc > 4*N_FE_IN + 1000) begin
            if (out_idx == N_OUT && errors == 0 && sym_count == N_SYM)
                $display("tb_rx_frontend: PASS (%0d samples, %0d symbols)", out_idx, sym_count);
            else
                $display("tb_rx_frontend: FAIL (%0d/%0d samples, %0d errors, sym_count %0d)", out_idx, N_OUT, errors, sym_count);
            $finish;
        end
    end
endmodule
