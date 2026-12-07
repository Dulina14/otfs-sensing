// -----------------------------------------------------------------------------
// prbs_gen.v  -  PRBS-15 (x^15 + x^14 + 1) bit generator, 2 bits per clock
//
// One QPSK symbol needs 2 bits, so the LFSR is stepped twice per accepted
// transfer. bits[1] is the FIRST bit in time (b0), bits[0] the second (b1).
// Stream interface: m_valid / m_ready / m_bits (valid is always high after reset;
// the state only advances when the downstream block accepts the bits).
// Must match prbs15() in python/golden_model.py.
// -----------------------------------------------------------------------------
`default_nettype none
module prbs_gen #(
    parameter [14:0] SEED = 15'h2B4D      // any non-zero value
) (
    input  wire       clk,
    input  wire       rst,                // synchronous, active high
    output wire       m_valid,
    input  wire       m_ready,
    output wire [1:0] m_bits              // {b0, b1}
);
    reg  [14:0] s;

    // step 1
    wire        b0 = s[14] ^ s[13];
    wire [14:0] s1 = {s[13:0], b0};
    // step 2
    wire        b1 = s1[14] ^ s1[13];
    wire [14:0] s2 = {s1[13:0], b1};

    assign m_valid = 1'b1;
    assign m_bits  = {b0, b1};

    always @(posedge clk) begin
        if (rst)          s <= SEED;
        else if (m_ready) s <= s2;      // advance only when the bits are taken
    end
endmodule
`default_nettype wire
