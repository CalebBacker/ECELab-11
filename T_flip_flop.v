module t_flipflop(
    input T,             // Toggle control
    input clk,           // Clock input
    output reg Q,        // Stored output
    output Qn            // inverted output
);

    //  startup state
    initial begin
        Q = 0;
    end

    // Toggle logic
    always @(posedge clk) begin
        Q <= T ? ~Q : Q;
    end
    
    assign Qn = ~Q;

endmodule