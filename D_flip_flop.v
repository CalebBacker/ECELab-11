module d_flipflop(
    input D,             // Data input to store
    input clk,           // Clock input (posedge triggers state change)
    output reg Q,        // Stored output
    output Qn            // Inverted output
);

    // defined startup state
    initial  begin
        Q = 0;
    end

    // Edge-sensitive behavior:
    // Trigger ONLY when clk transitions from 0 → 1. (This is the posedge call)
    always @(posedge clk)
        Q <= D;

    // Continuous assignment for logical inversion of Q
    assign Qn = ~Q;

endmodule