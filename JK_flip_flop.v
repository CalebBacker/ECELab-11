module jk_flipflop(
    input J, K,          // JK control inputs
    input clk,           // Rising-edge clock
    output reg Q,        // Stored output
    output Qn            // Inverted output
);

    // startup state
    initial begin
        Q = 0;
    end

//    // Compute D based on JK flip-flop behavior.
//    wire D;
//    assign D = (J & ~Q) | (~K & Q);

//    // Store D on positive edge change.
//    always @(posedge clk)
//        Q <= D;

    always @(posedge clk) begin
        case({J,K})
            2'b00: Q <= Q;
            2'b01: Q <= 0;
            2'b10: Q <= 1;
            2'b11: Q <= ~Q;
        endcase
    end
    
    assign Qn = ~Q;

endmodule