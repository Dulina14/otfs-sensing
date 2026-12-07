// =============================================================================
// rx_regs.v  -  AXI4-Lite control/status registers for the sensing RX chain
// -----------------------------------------------------------------------------
// Offset  Name        Access  Reset       Meaning
// 0x00    CTRL        RW      0x0000_0005 [0] soft_reset (1 = hold chain in reset)
//                                          [1] dc_bypass
//                                          [2] leak_en   (subtract static channel)
//                                          [3] mti_bypass
// 0x04    START_SKIP  RW      0           samples dropped at stream start (timing cal.)
// 0x08    CP_LEN      RW      288         cyclic-prefix length in samples
// 0x0C    DC_SHIFT    RW      14          DC-tracker time constant = 2^DC_SHIFT samples
// 0x10    LEAK_SHIFT  RW      6           static-channel IIR time constant 2^n symbols
// 0x14    CSI_SHIFT   RW      3           right shift after Y'*W (CSI scaling)
// 0x18    R_KEEP      RW      256         range bins kept per symbol (1..1024)
// 0x1C    MTI_SHIFT   RW      7           MTI clutter-map time constant 2^n symbols
// 0x20    PKT_SYMS    RW      1024        symbols per output DMA packet (TLAST)
// 0x24    FFT1_CFG    RW      0x0B55      OFDM FFT config {SCALE_SCH=[2,2,2,2,1,1], FWD_INV=1}
// 0x28    FFT2_CFG    RW      0x1554      range IFFT config {SCALE_SCH=[2,2,2,2,2,2], FWD_INV=0}
// 0x2C    STATUS      RO      -           sticky flags (cleared by soft_reset):
//                                          [0] fft1 tlast_unexpected [1] fft1 tlast_missing
//                                          [2] fft2 tlast_unexpected [3] fft2 tlast_missing
//                                          [4] frontend saturation   [5] CSI saturation
//                                          [6] MTI saturation
// 0x30    SYM_IN      RO      -           symbols produced by the front end
// 0x34    SYM_OUT     RO      -           symbols written to the output stream
// 0x38    VERSION     RO      0x5258_0001
//
// chain_aresetn = s_axi_aresetn AND NOT soft_reset. Drive every chain block and
// both FFT cores from it, so one write re-aligns the whole pipeline.
// The FFT config words are presented continuously (tvalid = 1); the FFT cores
// pick them up at the next frame boundary.
// =============================================================================
`timescale 1ns / 1ps
module rx_regs (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 s_axi_aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi:m_axis_fft1cfg:m_axis_fft2cfg, ASSOCIATED_RESET s_axi_aresetn" *)
    input  wire        s_axi_aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 s_axi_aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire        s_axi_aresetn,
    // AXI4-Lite slave
    input  wire [11:0] s_axi_awaddr,
    input  wire [2:0]  s_axi_awprot,
    input  wire        s_axi_awvalid,
    output reg         s_axi_awready,
    input  wire [31:0] s_axi_wdata,
    input  wire [3:0]  s_axi_wstrb,
    input  wire        s_axi_wvalid,
    output reg         s_axi_wready,
    output reg  [1:0]  s_axi_bresp,
    output reg         s_axi_bvalid,
    input  wire        s_axi_bready,
    input  wire [11:0] s_axi_araddr,
    input  wire [2:0]  s_axi_arprot,
    input  wire        s_axi_arvalid,
    output reg         s_axi_arready,
    output reg  [31:0] s_axi_rdata,
    output reg  [1:0]  s_axi_rresp,
    output reg         s_axi_rvalid,
    input  wire        s_axi_rready,
    // chain reset
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 chain_aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    output reg         chain_aresetn,
    // configuration outputs
    output wire        dc_bypass,
    output wire        leak_en,
    output wire        mti_bypass,
    output wire [15:0] start_skip,
    output wire [11:0] cp_len,
    output wire [4:0]  dc_shift,
    output wire [4:0]  leak_shift,
    output wire [4:0]  csi_shift,
    output wire [10:0] r_keep,
    output wire [4:0]  mti_shift,
    output wire [23:0] pkt_syms,
    // FFT configuration channels (AXI4-Stream masters, 16-bit)
    output wire [15:0] m_axis_fft1cfg_tdata,
    output wire        m_axis_fft1cfg_tvalid,
    input  wire        m_axis_fft1cfg_tready,
    output wire [15:0] m_axis_fft2cfg_tdata,
    output wire        m_axis_fft2cfg_tvalid,
    input  wire        m_axis_fft2cfg_tready,
    // status inputs
    input  wire        fft1_tlast_unexpected,
    input  wire        fft1_tlast_missing,
    input  wire        fft2_tlast_unexpected,
    input  wire        fft2_tlast_missing,
    input  wire        fe_sat,
    input  wire        csi_sat,
    input  wire        mti_sat,
    input  wire [31:0] sym_in,
    input  wire [31:0] sym_out
);
    reg [31:0] r_ctrl, r_skip, r_cp, r_dcs, r_lks, r_csis, r_rkeep, r_mtis, r_pkt, r_f1, r_f2;
    reg [6:0]  r_status;

    assign dc_bypass  = r_ctrl[1];
    assign leak_en    = r_ctrl[2];
    assign mti_bypass = r_ctrl[3];
    assign start_skip = r_skip[15:0];
    assign cp_len     = r_cp[11:0];
    assign dc_shift   = r_dcs[4:0];
    assign leak_shift = r_lks[4:0];
    assign csi_shift  = r_csis[4:0];
    assign r_keep     = r_rkeep[10:0];
    assign mti_shift  = r_mtis[4:0];
    assign pkt_syms   = r_pkt[23:0];

    assign m_axis_fft1cfg_tdata  = r_f1[15:0];
    assign m_axis_fft1cfg_tvalid = 1'b1;
    assign m_axis_fft2cfg_tdata  = r_f2[15:0];
    assign m_axis_fft2cfg_tvalid = 1'b1;

    // ---------------- write channel ----------------
    wire wr_fire = s_axi_awvalid & s_axi_wvalid & ~s_axi_bvalid;
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            s_axi_awready <= 1'b0;
            s_axi_wready  <= 1'b0;
            s_axi_bvalid  <= 1'b0;
            s_axi_bresp   <= 2'b00;
            r_ctrl  <= 32'h0000_0005;   // soft_reset=1, leak_en=1
            r_skip  <= 32'd0;
            r_cp    <= 32'd288;
            r_dcs   <= 32'd14;
            r_lks   <= 32'd6;
            r_csis  <= 32'd3;
            r_rkeep <= 32'd256;
            r_mtis  <= 32'd7;
            r_pkt   <= 32'd1024;
            r_f1    <= 32'h0000_0B55;
            r_f2    <= 32'h0000_1554;
        end else begin
            s_axi_awready <= 1'b0;
            s_axi_wready  <= 1'b0;
            if (s_axi_bvalid && s_axi_bready) s_axi_bvalid <= 1'b0;
            if (s_axi_awready) begin            // AW/W handshake completes now
                s_axi_bvalid  <= 1'b1;
                s_axi_bresp   <= 2'b00;
            end
            if (wr_fire && !s_axi_awready) begin
                s_axi_awready <= 1'b1;
                s_axi_wready  <= 1'b1;
                case (s_axi_awaddr[5:2])
                    4'h0: r_ctrl  <= s_axi_wdata;
                    4'h1: r_skip  <= s_axi_wdata;
                    4'h2: r_cp    <= s_axi_wdata;
                    4'h3: r_dcs   <= s_axi_wdata;
                    4'h4: r_lks   <= s_axi_wdata;
                    4'h5: r_csis  <= s_axi_wdata;
                    4'h6: r_rkeep <= s_axi_wdata;
                    4'h7: r_mtis  <= s_axi_wdata;
                    4'h8: r_pkt   <= s_axi_wdata;
                    4'h9: r_f1    <= s_axi_wdata;
                    4'hA: r_f2    <= s_axi_wdata;
                    default: ;
                endcase
            end
        end
    end

    // ---------------- read channel ----------------
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            s_axi_arready <= 1'b0;
            s_axi_rvalid  <= 1'b0;
            s_axi_rresp   <= 2'b00;
            s_axi_rdata   <= 32'd0;
        end else begin
            s_axi_arready <= 1'b0;
            if (s_axi_rvalid && s_axi_rready) s_axi_rvalid <= 1'b0;
            if (s_axi_arready) begin            // AR handshake completes now
                s_axi_rvalid  <= 1'b1;
                s_axi_rresp   <= 2'b00;
            end
            if (s_axi_arvalid && !s_axi_rvalid && !s_axi_arready) begin
                s_axi_arready <= 1'b1;
                case (s_axi_araddr[5:2])
                    4'h0: s_axi_rdata <= r_ctrl;
                    4'h1: s_axi_rdata <= r_skip;
                    4'h2: s_axi_rdata <= r_cp;
                    4'h3: s_axi_rdata <= r_dcs;
                    4'h4: s_axi_rdata <= r_lks;
                    4'h5: s_axi_rdata <= r_csis;
                    4'h6: s_axi_rdata <= r_rkeep;
                    4'h7: s_axi_rdata <= r_mtis;
                    4'h8: s_axi_rdata <= r_pkt;
                    4'h9: s_axi_rdata <= r_f1;
                    4'hA: s_axi_rdata <= r_f2;
                    4'hB: s_axi_rdata <= {25'd0, r_status};
                    4'hC: s_axi_rdata <= sym_in;
                    4'hD: s_axi_rdata <= sym_out;
                    4'hE: s_axi_rdata <= 32'h5258_0001;
                    default: s_axi_rdata <= 32'hDEAD_BEEF;
                endcase
            end
        end
    end

    // ---------------- chain reset and sticky status ----------------
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            chain_aresetn <= 1'b0;
            r_status      <= 7'd0;
        end else begin
            chain_aresetn <= ~r_ctrl[0];
            if (r_ctrl[0])
                r_status <= 7'd0;
            else
                r_status <= r_status | {mti_sat, csi_sat, fe_sat,
                                        fft2_tlast_missing, fft2_tlast_unexpected,
                                        fft1_tlast_missing, fft1_tlast_unexpected};
        end
    end
endmodule
