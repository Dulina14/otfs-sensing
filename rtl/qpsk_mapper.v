// -----------------------------------------------------------------------------
// qpsk_mapper.v  -  QPSK mapping as in 3GPP TS 38.211 section 5.1.3
//
//     d = [ (1 - 2*b0) + j (1 - 2*b1) ] / sqrt(2)
//
// Output is signed Q1.15: +/-23170 = +/-0.7071. One register stage with
// valid/ready handshake (a standard pipeline register).
// Must match qpsk_map() in python/golden_model.py.
// -----------------------------------------------------------------------------
`default_nettype none
module qpsk_mapper (
    input  wire               clk,
    input  wire               rst,
    // input: 2 bits per transfer, {b0, b1}
    input  wire               s_valid,
    output wire               s_ready,
    input  wire        [1:0]  s_bits,
    // output: one complex symbol per transfer
    output reg                m_valid,
    input  wire               m_ready,
    output reg  signed [15:0] m_i,
    output reg  signed [15:0] m_q
);
    localparam signed [15:0] A = 16'sd23170;   // 1/sqrt(2) in Q1.15

    // accept a new input when the output register is empty or being emptied
    assign s_ready = ~m_valid | m_ready;

    always @(posedge clk) begin
        if (rst) begin
            m_valid <= 1'b0;
            m_i     <= 16'sd0;
            m_q     <= 16'sd0;
        end else if (s_ready) begin
            m_valid <= s_valid;
            if (s_valid) begin
                m_i <= s_bits[1] ? -A : A;   // b0 -> real part
                m_q <= s_bits[0] ? -A : A;   // b1 -> imaginary part
            end
        end
    end
endmodule
`default_nettype wire
