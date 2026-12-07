// =============================================================================
// tb_chain_bd.v  -  whole receiver chain (block design "chain_bd": front end,
//                   Xilinx FFT, csi_est, Xilinx IFFT, range_mti) vs Python model
// -----------------------------------------------------------------------------
// Run in Vivado: Flow Navigator > Simulation > Run Behavioral Simulation
// (create_project.tcl makes this the simulation top and adds the .mem files),
// then "run all". Look for "tb_chain_bd: PASS" in the Tcl console.
//
// The Xilinx FFT cores round after every stage, numpy does not, so the check is
// an SNR (model energy / error energy) instead of bit-exact equality.
// Inputs: chain_cfg.mem, chain_rx.mem, chain_ref.mem, chain_out.mem
//         (python/make_tb_vectors.py, board settings, 6 symbols).
// =============================================================================
`timescale 1ns / 1ps
module tb_chain_bd;
    localparam MAXRX = 32768, MAXREF = 6 * 4096, MAXOUT = 6 * 1024;
    reg clk = 0, rstn = 0;
    always #5 clk = ~clk;                      // 100 MHz, same as FCLK0

    reg [31:0] cfg     [0:14];
    reg [31:0] mem_rx  [0:MAXRX-1];
    reg [63:0] mem_ref [0:MAXREF-1];
    reg [31:0] mem_exp [0:MAXOUT-1];

    reg  [31:0] rx_tdata;  reg rx_tvalid;  wire rx_tready;
    reg  [63:0] ref_tdata; reg ref_tvalid; wire ref_tready;
    wire [31:0] o_tdata;   wire o_tvalid, o_tlast; reg o_tready;
    wire c1_tready, c2_tready;

    integer n_sym, n_rx, n_ref, n_out, r_keep;
    integer rx_idx = 0, ref_idx = 0, out_idx = 0, cyc = 0, last_err = 0;
    real e_ref = 0.0, e_err = 0.0, max_err = 0.0, er, ei, xr, xi, snr;

    chain_bd_wrapper dut (
        .aclk(clk), .aresetn(rstn),
        .dc_bypass(cfg[14][0]), .dc_shift(cfg[2][4:0]), .start_skip(cfg[3][15:0]), .cp_len(cfg[4][11:0]),
        .leak_en(cfg[5][0]), .leak_shift(cfg[6][4:0]), .csi_shift(cfg[7][4:0]),
        .r_keep(cfg[8][10:0]), .mti_bypass(cfg[9][0]), .mti_shift(cfg[10][4:0]), .pkt_syms(cfg[11][23:0]),
        .s_axis_fft1cfg_tdata(cfg[12][15:0]), .s_axis_fft1cfg_tvalid(1'b1), .s_axis_fft1cfg_tready(c1_tready),
        .s_axis_fft2cfg_tdata(cfg[13][15:0]), .s_axis_fft2cfg_tvalid(1'b1), .s_axis_fft2cfg_tready(c2_tready),
        .s_axis_rx_tdata(rx_tdata), .s_axis_rx_tvalid(rx_tvalid), .s_axis_rx_tready(rx_tready), .s_axis_rx_tlast(1'b0),
        .s_axis_ref_tdata(ref_tdata), .s_axis_ref_tvalid(ref_tvalid), .s_axis_ref_tready(ref_tready), .s_axis_ref_tlast(1'b0),
        .m_axis_out_tdata(o_tdata), .m_axis_out_tvalid(o_tvalid), .m_axis_out_tready(o_tready), .m_axis_out_tlast(o_tlast));

    function real s16;                         // int16 field -> real
        input [15:0] v;
        begin s16 = $itor($signed(v)); end
    endfunction

    initial begin
        $readmemh("chain_cfg.mem", cfg);
        n_sym = cfg[0]; n_rx = cfg[1]; r_keep = cfg[8];
        n_ref = n_sym * 4096; n_out = n_sym * r_keep;
        $readmemh("chain_rx.mem",  mem_rx,  0, n_rx - 1);
        $readmemh("chain_ref.mem", mem_ref, 0, n_ref - 1);
        $readmemh("chain_out.mem", mem_exp, 0, n_out - 1);
        $display("tb_chain_bd: %0d symbols, %0d ADC samples, r_keep %0d", n_sym, n_rx, r_keep);
        rx_tvalid = 0; ref_tvalid = 0; o_tready = 0;
        repeat (20) @(posedge clk);
        rstn = 1;
    end

    always @(posedge clk) if (rstn) begin
        cyc = cyc + 1;
        // ADC sample stream (as from the DMA)
        if (rx_tvalid && rx_tready) rx_idx = rx_idx + 1;
        if (!rx_tvalid || rx_tready) begin
            if (rx_idx < n_rx && ($random & 7) != 0) begin rx_tvalid <= 1; rx_tdata <= mem_rx[rx_idx]; end
            else rx_tvalid <= 0;
        end
        // reference stream
        if (ref_tvalid && ref_tready) ref_idx = ref_idx + 1;
        if (!ref_tvalid || ref_tready) begin
            if (ref_idx < n_ref && ($random & 7) != 0) begin ref_tvalid <= 1; ref_tdata <= mem_ref[ref_idx]; end
            else ref_tvalid <= 0;
        end
        // output
        if (o_tvalid && o_tready) begin
            xr = s16(mem_exp[out_idx][15:0]);  xi = s16(mem_exp[out_idx][31:16]);
            er = s16(o_tdata[15:0]) - xr;      ei = s16(o_tdata[31:16]) - xi;
            e_ref = e_ref + xr * xr + xi * xi;
            e_err = e_err + er * er + ei * ei;
            if (er * er + ei * ei > max_err) max_err = er * er + ei * ei;
            if (o_tlast !== (out_idx == n_out - 1)) last_err = last_err + 1;
            out_idx = out_idx + 1;
        end
        o_tready <= (($random & 7) != 0);
        if (out_idx == n_out || cyc > 2000000) begin
            snr = 10.0 * $log10(e_ref / (e_err + 1e-9));
            $display("tb_chain_bd: %0d/%0d outputs, SNR vs model %0.1f dB, max |error| %0.1f LSB, TLAST errors %0d",
                     out_idx, n_out, snr, $sqrt(max_err), last_err);
            if (out_idx == n_out && snr > 20.0 && last_err == 0) $display("tb_chain_bd: PASS");
            else $display("tb_chain_bd: FAIL (expect all outputs, SNR > 20 dB, correct TLAST)");
            $finish;
        end
    end
endmodule
