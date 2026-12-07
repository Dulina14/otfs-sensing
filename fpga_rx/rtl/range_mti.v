// =============================================================================
// range_mti.v  -  keep the first R_KEEP range bins + MTI (static clutter notch)
//                 + output packet framing for the S2MM DMA
// -----------------------------------------------------------------------------
// Input : range profile from the range IFFT, NFFT bins per symbol, bin order.
//         Only bins 0..r_keep-1 are meaningful (CP limits the range to
//         cp_len bins, i.e. 288 x 1.22 m = 351 m); the rest are dropped.
// MTI   : per range bin r, clutter map C[r] (MF fractional bits):
//           c  = C[r] >>> MF
//           y  = sat16(x - c)            (x if mti_bypass)
//           C[r] <= C[r] + ((x <<< MF) - C[r]) >>> g,  g = min(mti_shift, floor(log2(n+1)))
//         = slow-time high-pass (notch at 0 Hz Doppler), time constant 2^mti_shift symbols;
//         n = symbols since reset, so the clutter map starts as a running mean (fast start).
// Output: r_keep samples per symbol, TLAST after every pkt_syms symbols.
// Bit-exact model: python/rx_model.py::range_mti()
// =============================================================================
`timescale 1ns / 1ps
module range_mti #(
    parameter NFFT = 4096,
    parameter LB   = 12,
    parameter RMAX = 1024,      // max r_keep (memory depth)
    parameter RB   = 10,        // log2(RMAX)
    parameter MF   = 8,
    parameter CW   = 26         // clutter-map component width (16 + MF + 2)
)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axis:m_axis, ASSOCIATED_RESET aresetn" *)
    input  wire        aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire        aresetn,
    input  wire [10:0] r_keep,
    input  wire        mti_bypass,
    input  wire [4:0]  mti_shift,
    input  wire [23:0] pkt_syms,
    input  wire [31:0] s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    input  wire        s_axis_tlast,
    output reg  [31:0] m_axis_tdata,
    output reg         m_axis_tvalid,
    input  wire        m_axis_tready,
    output reg         m_axis_tlast,
    output wire [3:0]  m_axis_tkeep,     // all bytes valid (AXI DMA S2MM expects TKEEP)
    output reg         sat,
    output reg  [31:0] sym_count
);
    reg [2*CW-1:0] cmem [0:RMAX-1];
    reg [2*CW-1:0] crd;
    reg            clr;
    reg [RB-1:0]   clr_addr;

    assign m_axis_tkeep = 4'hF;
    wire ce = ~m_axis_tvalid | m_axis_tready;
    assign s_axis_tready = ce & ~clr;
    wire fire = s_axis_tvalid & s_axis_tready;

    reg [LB-1:0] bcnt;
    wire keep = ({1'b0, bcnt} < {{(LB+1-11){1'b0}}, r_keep});

    reg               v1;
    reg [RB-1:0]      b1;
    reg               last_bin1;
    reg signed [15:0] x1r, x1i;
    reg [23:0]        pcnt;
    reg [15:0]        scnt;              // symbols since reset (saturating)

    function [4:0] gear;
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
    wire [4:0] g_eff = gear(scnt, mti_shift);

    wire signed [CW-1:0] cr = crd[CW-1:0];
    wire signed [CW-1:0] ci = crd[2*CW-1:CW];
    wire signed [CW-MF-1:0] cqr = cr >>> MF;
    wire signed [CW-MF-1:0] cqi = ci >>> MF;
    wire signed [31:0] yr = mti_bypass ? x1r : (x1r - cqr);
    wire signed [31:0] yi = mti_bypass ? x1i : (x1i - cqi);
    wire signed [31:0] xsr = x1r;
    wire signed [31:0] xsi = x1i;
    wire signed [31:0] cr32 = cr;
    wire signed [31:0] ci32 = ci;
    wire signed [31:0] cnr = cr32 + (((xsr <<< MF) - cr32) >>> g_eff);
    wire signed [31:0] cni = ci32 + (((xsi <<< MF) - ci32) >>> g_eff);
    wire ovf = (yr > 32767) | (yr < -32768) | (yi > 32767) | (yi < -32768);

    function [15:0] sat16;
        input signed [31:0] v;
        begin
            if (v > 32767)       sat16 = 16'sd32767;
            else if (v < -32768) sat16 = -16'sd32768;
            else                 sat16 = v[15:0];
        end
    endfunction

    always @(posedge aclk) begin
        if (ce) crd <= cmem[bcnt[RB-1:0]];
        if (clr)
            cmem[clr_addr] <= {2*CW{1'b0}};
        else if (ce && v1)
            cmem[b1] <= {cni[CW-1:0], cnr[CW-1:0]};
    end

    always @(posedge aclk) begin
        if (!aresetn) begin
            clr <= 1'b1; clr_addr <= 0;
            bcnt <= 0; v1 <= 1'b0; pcnt <= 0; scnt <= 16'd0;
            m_axis_tvalid <= 1'b0; m_axis_tlast <= 1'b0; m_axis_tdata <= 32'd0;
            sat <= 1'b0; sym_count <= 32'd0;
        end else begin
            if (clr) begin
                clr_addr <= clr_addr + 1'b1;
                if (clr_addr == RMAX-1) clr <= 1'b0;
            end
            sat <= 1'b0;
            if (ce) begin
                // stage 0 -> 1
                v1 <= fire & keep;
                b1 <= bcnt[RB-1:0];
                last_bin1 <= ({1'b0, bcnt} == {{(LB+1-11){1'b0}}, r_keep} - 1);
                x1r <= s_axis_tdata[15:0];
                x1i <= s_axis_tdata[31:16];
                if (fire) bcnt <= bcnt + 1'b1;          // wraps at NFFT
                // stage 1 -> output
                m_axis_tvalid <= v1;
                m_axis_tdata  <= {sat16(yi), sat16(yr)};
                m_axis_tlast  <= 1'b0;
                sat <= v1 & ovf;
                if (v1 && last_bin1) begin
                    sym_count <= sym_count + 1'b1;
                    if (scnt != 16'hFFFF) scnt <= scnt + 1'b1;
                    if (pcnt == pkt_syms - 1) begin
                        pcnt <= 0;
                        m_axis_tlast <= 1'b1;
                    end else begin
                        pcnt <= pcnt + 1'b1;
                    end
                end
            end
        end
    end
endmodule
