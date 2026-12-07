// -----------------------------------------------------------------------------
// otfs_tx_step1.v  -  top level for step 1:  PRBS -> QPSK -> delay-Doppler grid
// -----------------------------------------------------------------------------
`default_nettype none
module otfs_tx_step1 #(
    parameter        M     = 64,
    parameter        N     = 16,
    parameter        ORDER = 0,
    parameter [14:0] SEED  = 15'h2B4D
) (
    input  wire                   clk,
    input  wire                   rst,
    input  wire                   start,
    output wire                   frame_done,
    input  wire [$clog2(M*N)-1:0] rd_addr,
    output wire [31:0]            rd_data
);
    // PRBS -> QPSK
    wire       bits_valid, bits_ready;
    wire [1:0] bits;
    // QPSK -> grid
    wire              sym_valid, sym_ready;
    wire signed [15:0] sym_i, sym_q;

    prbs_gen #(.SEED(SEED)) u_prbs (
        .clk(clk), .rst(rst),
        .m_valid(bits_valid), .m_ready(bits_ready), .m_bits(bits)
    );

    qpsk_mapper u_qpsk (
        .clk(clk), .rst(rst),
        .s_valid(bits_valid), .s_ready(bits_ready), .s_bits(bits),
        .m_valid(sym_valid),  .m_ready(sym_ready),  .m_i(sym_i), .m_q(sym_q)
    );

    dd_grid_mapper #(.M(M), .N(N), .ORDER(ORDER)) u_grid (
        .clk(clk), .rst(rst), .start(start), .frame_done(frame_done),
        .s_valid(sym_valid), .s_ready(sym_ready), .s_i(sym_i), .s_q(sym_q),
        .rd_addr(rd_addr), .rd_data(rd_data)
    );
endmodule
`default_nettype wire
