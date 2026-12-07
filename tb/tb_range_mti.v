// Testbench: range_mti vs Python model (sim/mti_in.hex -> mti_out.hex), incl. TLAST framing
`timescale 1ns / 1ps
module tb_range_mti;
`include "tb_cfg.vh"
    localparam NFFT  = 4096;
    localparam N_IN  = N_SYM * NFFT;
    localparam N_OUT = N_SYM * R_KEEP;
    reg clk = 0, rstn = 0;
    always #5 clk = ~clk;

    reg  [31:0] mem_in  [0:N_IN-1];
    reg  [31:0] mem_exp [0:N_OUT-1];
    reg  [31:0] s_tdata; reg s_tvalid; wire s_tready;
    wire [31:0] m_tdata; wire m_tvalid, m_tlast; reg m_tready;
    wire sat; wire [31:0] sym_count;
    integer in_idx = 0, out_idx = 0, errors = 0, cyc = 0;

    range_mti #(.NFFT(NFFT)) dut (
        .aclk(clk), .aresetn(rstn),
        .r_keep(R_KEEP[10:0]), .mti_bypass(1'b0), .mti_shift(MTI_SHIFT[4:0]), .pkt_syms(PKT_SYMS[23:0]),
        .s_axis_tdata(s_tdata), .s_axis_tvalid(s_tvalid), .s_axis_tready(s_tready), .s_axis_tlast(1'b0),
        .m_axis_tdata(m_tdata), .m_axis_tvalid(m_tvalid), .m_axis_tready(m_tready), .m_axis_tlast(m_tlast),
        .sat(sat), .sym_count(sym_count));

    initial begin
        $readmemh("mti_in.hex", mem_in);
        $readmemh("mti_out.hex", mem_exp);
        s_tvalid = 0; m_tready = 0;
        repeat (5) @(posedge clk);
        rstn = 1;
    end

    always @(posedge clk) if (rstn) begin
        cyc = cyc + 1;
        if (s_tvalid && s_tready) in_idx = in_idx + 1;
        if (!s_tvalid || s_tready) begin
            if (in_idx < N_IN && ($random & 3) != 0) begin s_tvalid <= 1; s_tdata <= mem_in[in_idx]; end
            else s_tvalid <= 0;
        end
        if (m_tvalid && m_tready) begin
            if (m_tdata !== mem_exp[out_idx] ||
                m_tlast !== (((out_idx + 1) % (R_KEEP * PKT_SYMS)) == 0)) begin
                if (errors < 10) $display("MISMATCH out[%0d]: got %h last %b, expected %h",
                                          out_idx, m_tdata, m_tlast, mem_exp[out_idx]);
                errors = errors + 1;
            end
            out_idx = out_idx + 1;
        end
        m_tready <= (($random & 7) != 0);
        if ((out_idx == N_OUT && in_idx == N_IN) || cyc > 4*N_IN + 5000) begin
            if (out_idx == N_OUT && errors == 0 && sym_count == N_SYM)
                $display("tb_range_mti: PASS (%0d samples, %0d symbols, TLAST every %0d symbols)", out_idx, sym_count, PKT_SYMS);
            else $display("tb_range_mti: FAIL (%0d/%0d samples, %0d errors, sym_count %0d)", out_idx, N_OUT, errors, sym_count);
            $finish;
        end
    end
endmodule
