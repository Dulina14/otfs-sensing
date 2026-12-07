// =============================================================================
// rx_frontend.v  -  DC-offset removal + cyclic-prefix removal / symbol framing
// -----------------------------------------------------------------------------
// Input : ADC samples, one complex sample per beat, tdata = {Q[31:16], I[15:0]}
//         (14-bit AD9648 data left-justified to 16 bits). TLAST is ignored.
// Output: NFFT samples per OFDM symbol (CP removed), TLAST on the last sample
//         of each symbol -> straight into the Xilinx FFT (same tdata format).
//
// 1) DC removal (zero-IF LO leakage):  dc = acc >>> dc_shift
//                                       y  = sat16(x - dc)
//                                       acc <= acc + x - dc
//    i.e. a first-order IIR with time constant 2^dc_shift samples (dc_shift <= 20).
// 2) After reset the first `start_skip` samples are dropped (fixed system delay,
//    found by calibration). Then every symbol is cp_len + NFFT samples: the first
//    cp_len are dropped, the next NFFT are passed on.
// Bit-exact model: python/rx_model.py::frontend()
// =============================================================================
`timescale 1ns / 1ps
module rx_frontend #(
    parameter NFFT = 4096
)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axis:m_axis, ASSOCIATED_RESET aresetn" *)
    input  wire        aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire        aresetn,
    // configuration
    input  wire        dc_bypass,
    input  wire [4:0]  dc_shift,
    input  wire [15:0] start_skip,
    input  wire [11:0] cp_len,
    // input stream (from DMA now, from the LVDS ADC capture later)
    input  wire [31:0] s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    input  wire        s_axis_tlast,
    // output stream (to FFT)
    output reg  [31:0] m_axis_tdata,
    output reg         m_axis_tvalid,
    input  wire        m_axis_tready,
    output reg         m_axis_tlast,
    // status
    output reg         sat,          // sticky-able pulse: output saturated
    output reg  [31:0] sym_count     // symbols emitted
);
    localparam AW = 40;              // accumulator width

    assign s_axis_tready = ~m_axis_tvalid | m_axis_tready;
    wire fire = s_axis_tvalid & s_axis_tready;

    reg signed [AW-1:0] acc_i, acc_q;
    reg [15:0] skip_cnt;
    reg [12:0] pos;                  // position inside the cp_len+NFFT symbol
    wire [12:0] sym_len = {1'b0, cp_len} + NFFT;

    wire signed [15:0] x_i = s_axis_tdata[15:0];
    wire signed [15:0] x_q = s_axis_tdata[31:16];
    wire signed [AW-1:0] dc_i = acc_i >>> dc_shift;
    wire signed [AW-1:0] dc_q = acc_q >>> dc_shift;
    wire signed [AW-1:0] d_i  = dc_bypass ? {{(AW-16){x_i[15]}}, x_i} : ({{(AW-16){x_i[15]}}, x_i} - dc_i);
    wire signed [AW-1:0] d_q  = dc_bypass ? {{(AW-16){x_q[15]}}, x_q} : ({{(AW-16){x_q[15]}}, x_q} - dc_q);

    function [15:0] sat16;
        input signed [AW-1:0] v;
        begin
            if (v > 32767)       sat16 = 16'sd32767;
            else if (v < -32768) sat16 = -16'sd32768;
            else                 sat16 = v[15:0];
        end
    endfunction
    wire ovf = (d_i > 32767) | (d_i < -32768) | (d_q > 32767) | (d_q < -32768);

    always @(posedge aclk) begin
        if (!aresetn) begin
            acc_i <= 0; acc_q <= 0;
            skip_cnt <= start_skip;
            pos <= 0;
            m_axis_tvalid <= 1'b0;
            m_axis_tlast  <= 1'b0;
            m_axis_tdata  <= 32'd0;
            sat <= 1'b0;
            sym_count <= 32'd0;
        end else begin
            sat <= 1'b0;
            if (m_axis_tvalid && m_axis_tready) m_axis_tvalid <= 1'b0;
            if (fire) begin
                // DC tracker always runs (also on dropped samples)
                acc_i <= acc_i + {{(AW-16){x_i[15]}}, x_i} - dc_i;
                acc_q <= acc_q + {{(AW-16){x_q[15]}}, x_q} - dc_q;
                if (skip_cnt != 0) begin
                    skip_cnt <= skip_cnt - 1'b1;
                end else begin
                    if (pos >= {1'b0, cp_len}) begin
                        m_axis_tdata  <= {sat16(d_q), sat16(d_i)};
                        m_axis_tvalid <= 1'b1;
                        m_axis_tlast  <= (pos == sym_len - 1);
                        sat <= ovf;
                    end
                    if (pos == sym_len - 1) begin
                        pos <= 0;
                        sym_count <= sym_count + 1'b1;
                    end else begin
                        pos <= pos + 1'b1;
                    end
                end
            end
        end
    end
endmodule
