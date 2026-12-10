// =============================================================================
// csi_est.v  -  MMSE data removal + static-channel (leakage + clutter)
//               cancellation, one FFT bin per clock
// -----------------------------------------------------------------------------
// Inputs (per OFDM symbol n, NFFT beats each, FFT bin order k = 0..NFFT-1):
//   s_axis_rx  : Y[k]  received bin              tdata = {Yim[31:16], Yre[15:0]}
//   s_axis_ref : weights made offline (Python)   tdata = {16'd0, G, Wim, Wre}
//       W = conj(X)/(|X|^2 + lambda) * window * 2^13   MMSE weight (complex)
//       G = rho_n / B_(n-1) * 2^12                     static-cancel gain (real)
//           rho_n = Re(X_n W_n) (known), B = the same running mean of rho that the
//           hardware applies to Q below. Guard bins: W = G = 0 -> output 0.
// Output m_axis: CSI[k], TLAST on k = NFFT-1
// sat: output/accumulator saturation, reported only after the first 2^leak_shift symbols
//
//   Q    = rnd( Y * W , csi_shift )                 MMSE estimate incl. static part
//   CSI  = sat16( Q - rnd( Aq * G , 12 ) )          (Q only if leak_en = 0)
//   A   <= A + ( (Q <<< LF) - A ) >>> g             running mean of Q per bin
//   g    = min(leak_shift, floor(log2(n+1)))        "gear shift": plain running mean
//                                                   for the first 2^leak_shift symbols
// Why it works: the static channel h gives Q_static = h * rho_n exactly, so
// A = h * B and A * rho_n / B = h * rho_n cancels it with no data-dependent
// residual (no division needed in hardware - B is known in advance).
// Moving targets (UAV) average out of A and pass through.
// Bit-exact model: python/rx_model.py::csi_est()
// =============================================================================
`timescale 1ns / 1ps
module csi_est #(
    parameter NFFT = 4096,
    parameter LB   = 12,        // log2(NFFT)
    parameter LF   = 8,         // fractional bits of the A accumulator
    parameter QW   = 28,        // width of Q used for the accumulator
    parameter AW   = 36         // accumulator component width (QW + LF)
)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axis_rx:s_axis_ref:m_axis, ASSOCIATED_RESET aresetn" *)
    input  wire        aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire        aresetn,
    input  wire        leak_en,
    input  wire [4:0]  leak_shift,
    input  wire [4:0]  csi_shift,
    input  wire [31:0] s_axis_rx_tdata,
    input  wire        s_axis_rx_tvalid,
    output wire        s_axis_rx_tready,
    input  wire        s_axis_rx_tlast,
    input  wire [63:0] s_axis_ref_tdata,
    input  wire        s_axis_ref_tvalid,
    output wire        s_axis_ref_tready,
    input  wire        s_axis_ref_tlast,
    output reg  [31:0] m_axis_tdata,
    output reg         m_axis_tvalid,
    input  wire        m_axis_tready,
    output reg         m_axis_tlast,
    output reg         sat
);
    // ---------------- helpers ----------------
    function [4:0] gear;                 // min(lim, floor(log2(n+1)))
        input [15:0] n;
        input [4:0]  lim;
        reg   [16:0] n1;
        integer j;
        reg   [4:0]  m;
        begin
            n1 = {1'b0, n} + 17'd1;
            m  = 5'd0;
            for (j = 0; j < 17; j = j + 1)
                if (n1[j]) m = j;
            gear = (m < lim) ? m : lim;
        end
    endfunction

    // ---------------- running-mean memory (BRAM, 4096 x 72) ----------------
    reg [2*AW-1:0] amem [0:NFFT-1];
    reg [2*AW-1:0] ard;
    reg            clr;
    reg [LB-1:0]   clr_addr;

    // ---------------- handshake ----------------
    wire ce = ~m_axis_tvalid | m_axis_tready;
    assign s_axis_rx_tready  = ce & ~clr & s_axis_ref_tvalid;
    assign s_axis_ref_tready = ce & ~clr & s_axis_rx_tvalid;
    wire fire0 = ce & ~clr & s_axis_rx_tvalid & s_axis_ref_tvalid;

    reg [LB-1:0] kcnt;
    reg [15:0]   scnt;                   // symbols since reset (saturating)
    wire [4:0]   g_eff = gear(scnt, leak_shift);
    wire         settled = (scnt >= (16'd1 << leak_shift));

    // stage 1
    reg               v1;
    reg [LB-1:0]      k1;
    reg signed [15:0] y1r, y1i, w1r, w1i, g1;
    // stage 2 : Q = Y * W
    reg               v2;
    reg [LB-1:0]      k2;
    reg signed [33:0] q2r, q2i;
    reg signed [AW-1:0] a2r, a2i;
    reg signed [15:0] g2;
    // stage 3 : scaled Q, quantised A
    reg               v3;
    reg [LB-1:0]      k3;
    reg signed [33:0] q3r, q3i;
    reg signed [AW-1:0] a3r, a3i;
    reg signed [24:0] aq3r, aq3i;
    reg signed [15:0] g3;
    // stage 4 : A * G
    reg               v4;
    reg [LB-1:0]      k4;
    reg signed [33:0] q4r, q4i;
    reg signed [40:0] ag4r, ag4i;
    reg               s4;

    // ---- stage-2 combinational: Q scaling (sized arithmetic for timing) ----
    wire [33:0]        rc_q = (csi_shift == 0) ? 34'd0 : (34'd1 << (csi_shift - 1));
    wire signed [34:0] q2r_r = q2r + $signed({1'b0, rc_q});
    wire signed [34:0] q2i_r = q2i + $signed({1'b0, rc_q});
    wire signed [34:0] qsr = q2r_r >>> csi_shift;
    wire signed [34:0] qsi = q2i_r >>> csi_shift;
    wire signed [AW-LF-1:0] a2r_s = a2r >>> LF;          // A in Q units (28 bits)
    wire signed [AW-LF-1:0] a2i_s = a2i >>> LF;

    // ---- stage-3 combinational: accumulator update (written to memory) ----
    wire signed [QW-1:0] qar = (q3r > ((1 <<< (QW-1)) - 1)) ? ((1 <<< (QW-1)) - 1) :
                               (q3r < -(1 <<< (QW-1)))      ? -(1 <<< (QW-1)) : q3r[QW-1:0];
    wire signed [QW-1:0] qai = (q3i > ((1 <<< (QW-1)) - 1)) ? ((1 <<< (QW-1)) - 1) :
                               (q3i < -(1 <<< (QW-1)))      ? -(1 <<< (QW-1)) : q3i[QW-1:0];
    wire q_ovf = (q3r != qar) | (q3i != qai);
    wire signed [AW+1:0] dr  = {{2{qar[QW-1]}}, qar, {LF{1'b0}}} - {{2{a3r[AW-1]}}, a3r};
    wire signed [AW+1:0] di  = {{2{qai[QW-1]}}, qai, {LF{1'b0}}} - {{2{a3i[AW-1]}}, a3i};
    // NOTE: a concatenation {..} is UNSIGNED in Verilog, and one unsigned operand makes
    // the whole expression unsigned, which turns ">>>" into a LOGICAL shift. Keep the
    // sign-extended A and the shifted step in their own signed wires so the shift is
    // arithmetic. (The old one-line form was wrong for gear >= 3, i.e. from symbol 8.)
    wire signed [AW+1:0] a3r_x = {{2{a3r[AW-1]}}, a3r};
    wire signed [AW+1:0] a3i_x = {{2{a3i[AW-1]}}, a3i};
    wire signed [AW+1:0] drs   = dr >>> g_eff;
    wire signed [AW+1:0] dis   = di >>> g_eff;
    wire signed [AW+1:0] anr   = a3r_x + drs;
    wire signed [AW+1:0] ani   = a3i_x + dis;
    reg               s3;

    // ---- stage-4 combinational: cancellation + output saturation ----
    wire signed [41:0] ag4r_r = ag4r + 42'sd2048;
    wire signed [41:0] ag4i_r = ag4i + 42'sd2048;
    wire signed [29:0] agr = ag4r_r >>> 12;
    wire signed [29:0] agi = ag4i_r >>> 12;
    wire signed [35:0] cr = leak_en ? (q4r - agr) : q4r;
    wire signed [35:0] ci = leak_en ? (q4i - agi) : q4i;
    wire cr_ovf = (cr > 36'sd32767) | (cr < -36'sd32768);
    wire ci_ovf = (ci > 36'sd32767) | (ci < -36'sd32768);
    wire [15:0] cr_s = cr_ovf ? (cr[35] ? 16'h8000 : 16'h7FFF) : cr[15:0];
    wire [15:0] ci_s = ci_ovf ? (ci[35] ? 16'h8000 : 16'h7FFF) : ci[15:0];

    // ---------------- memory ports ----------------
    always @(posedge aclk) begin
        if (ce) ard <= amem[kcnt];
        if (clr)
            amem[clr_addr] <= {2*AW{1'b0}};
        else if (ce && v3)
            amem[k3] <= {ani[AW-1:0], anr[AW-1:0]};
    end

    // ---------------- pipeline ----------------
    always @(posedge aclk) begin
        if (!aresetn) begin
            clr <= 1'b1; clr_addr <= 0; kcnt <= 0; scnt <= 16'd0;
            v1 <= 1'b0; v2 <= 1'b0; v3 <= 1'b0; v4 <= 1'b0;
            m_axis_tvalid <= 1'b0; m_axis_tlast <= 1'b0; m_axis_tdata <= 32'd0;
            sat <= 1'b0;
        end else begin
            if (clr) begin
                clr_addr <= clr_addr + 1'b1;
                if (clr_addr == NFFT-1) clr <= 1'b0;
            end
            sat <= 1'b0;
            if (ce) begin
                // stage 0 -> 1 (memory read of A[k] happens in parallel)
                v1  <= fire0;
                k1  <= kcnt;
                y1r <= s_axis_rx_tdata[15:0];   y1i <= s_axis_rx_tdata[31:16];
                w1r <= s_axis_ref_tdata[15:0];  w1i <= s_axis_ref_tdata[31:16];
                g1  <= s_axis_ref_tdata[47:32];
                if (fire0) kcnt <= kcnt + 1'b1;          // wraps at NFFT (power of 2)
                // stage 1 -> 2 : Q = Y * W
                v2  <= v1; k2 <= k1; g2 <= g1;
                q2r <= y1r * w1r - y1i * w1i;
                q2i <= y1r * w1i + y1i * w1r;
                a2r <= ard[AW-1:0];
                a2i <= ard[2*AW-1:AW];
                // stage 2 -> 3 : scale Q, quantise A
                v3  <= v2; k3 <= k2; g3 <= g2;
                q3r <= qsr[33:0]; q3i <= qsi[33:0];
                a3r <= a2r; a3i <= a2i;
                aq3r <= (a2r_s > 28'sd16777215) ? 25'sd16777215 : (a2r_s < -28'sd16777216) ? -25'sd16777216 : a2r_s[24:0];
                aq3i <= (a2i_s > 28'sd16777215) ? 25'sd16777215 : (a2i_s < -28'sd16777216) ? -25'sd16777216 : a2i_s[24:0];
                // stage 3 -> 4 : A * G (accumulator written to memory above)
                v4  <= v3; k4 <= k3;
                s4  <= v3 & q_ovf;
                q4r <= q3r; q4i <= q3i;
                ag4r <= aq3r * g3;
                ag4i <= aq3i * g3;
                if (v3 && k3 == NFFT-1 && scnt != 16'hFFFF) scnt <= scnt + 1'b1;
                // stage 4 -> output
                m_axis_tvalid <= v4;
                m_axis_tlast  <= v4 & (k4 == NFFT-1);
                m_axis_tdata  <= {ci_s, cr_s};
                sat <= v4 & (s4 | cr_ovf | ci_ovf) & settled;   // ignore the start-up transient
            end
        end
    end
endmodule
