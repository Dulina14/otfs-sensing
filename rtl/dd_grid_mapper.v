// -----------------------------------------------------------------------------
// dd_grid_mapper.v  -  writes a stream of QPSK symbols onto the delay-Doppler grid
//
// Symbol number i goes to delay bin l and Doppler bin k:
//     ORDER = 0 (delay-first):   l = i mod M,  k = i div M
//     ORDER = 1 (Doppler-first): k = i mod N,  l = i div N
// The grid is stored in a block RAM at address  k*M + l  (= {k, l}, since M and N
// are powers of two). A second port lets the next block (later: the ISFFT) or the
// testbench read the grid.
//
// After M*N symbols the block stops accepting data and raises frame_done.
// A one-cycle 'start' pulse clears frame_done and begins the next frame.
// Must match dd_map() in python/golden_model.py.
// -----------------------------------------------------------------------------
`default_nettype none
module dd_grid_mapper #(
    parameter M     = 64,     // delay bins   (power of two)
    parameter N     = 16,     // Doppler bins (power of two)
    parameter ORDER = 0
) (
    input  wire                         clk,
    input  wire                         rst,
    input  wire                         start,       // begin a new frame
    output reg                          frame_done,  // grid is full
    // symbol input
    input  wire                         s_valid,
    output wire                         s_ready,
    input  wire signed [15:0]           s_i,
    input  wire signed [15:0]           s_q,
    // read port for the grid (1 clock latency)
    input  wire [$clog2(M*N)-1:0]       rd_addr,     // = k*M + l
    output reg  [31:0]                  rd_data      // {I, Q}
);
    localparam LW = $clog2(M);
    localparam KW = $clog2(N);

    reg [LW-1:0] l;            // delay index
    reg [KW-1:0] k;            // Doppler index
    reg          running;

    (* ram_style = "block" *) reg [31:0] grid [0:M*N-1];

    assign s_ready = running;
    wire   fire    = s_valid & s_ready;
    wire   last_l  = (l == M-1);
    wire   last_k  = (k == N-1);

    // write side: address = {k, l}
    always @(posedge clk) begin
        if (fire) grid[{k, l}] <= {s_i, s_q};
    end

    // counters
    always @(posedge clk) begin
        if (rst) begin
            l <= 0; k <= 0; running <= 1'b0; frame_done <= 1'b0;
        end else if (start) begin
            l <= 0; k <= 0; running <= 1'b1; frame_done <= 1'b0;
        end else if (fire) begin
            if (ORDER == 0) begin                 // delay-first
                l <= last_l ? 0 : l + 1'b1;
                if (last_l) k <= last_k ? 0 : k + 1'b1;
            end else begin                        // Doppler-first
                k <= last_k ? 0 : k + 1'b1;
                if (last_k) l <= last_l ? 0 : l + 1'b1;
            end
            if (last_l && last_k) begin           // last symbol of the frame
                running    <= 1'b0;
                frame_done <= 1'b1;
            end
        end
    end

    // read side
    always @(posedge clk) rd_data <= grid[rd_addr];
endmodule
`default_nettype wire
