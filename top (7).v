module top(
    input [3:0] sw,
    input btnC,
    output [5:0] led
);
    wire dQ, dQn;
    assign led[0] = dQ;
    assign led[1] = dQn;

    wire jkQ, jkQn;
    assign led[2] = jkQ;
    assign led[3] = jkQn;

    wire tQ, tQn;
    assign led[4] = tQ;
    assign led[5] = tQn;
    
    // D Flip-Flop
    d_flipflop dff_inst(
        .D(sw[0]),
        .clk(btnC),
        .Q(dQ),
        .Qn(dQn)
    );

    // JK Flip-Flop
    jk_flipflop jk_inst(
        .J(sw[1]),
        .K(sw[2]),
        .clk(btnC),
        .Q(jkQ),
        .Qn(jkQn)
    );

    // T Flip-Flop
    t_flipflop t_inst(
        .T(sw[3]),
        .clk(btnC),
        .Q(tQ),
        .Qn(tQn)
    );

endmodule