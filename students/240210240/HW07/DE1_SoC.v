module DE1_SoC(
    input CLOCK_500Hz,
    input [9:0] SW,
    input [3:0] KEY_N,
    output [9:0] LEDR,
    output [6:0] HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);

    wire [9:0] q;
    wire [6:0] s;
    wire [3:0] b;
    wire rst,p,c1,c2;

    clk_gen_o u0(
        .clk(CLOCK_500Hz),
        .key(KEY_N[0]),
        .q3(q[3]),
        .rst(rst),
        .press(p),
        .c1(c1),
        .c2(c2) );

    cd4017 u1(
        .clk(CLOCK_500Hz),
        .reset(rst),
        .inhibit(~p),
        .q(q) );

    assign b = q[1] ? 4'd1 : q[2] ? 4'd2 : 4'd0;

    cd4511 u2(
        .A(b[0]),.B(b[1]),.C(b[2]),.D(b[3]),
        .a(s[0]),.b(s[1]),.c(s[2]),.d(s[3]),
        .e(s[4]),.f(s[5]),.g(s[6])  );

    assign HEX0_N = ~s;
    assign {HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N} = {5{7'h7f}};
    assign LEDR = {8'b0, q[1] ? c1 : q[2] ? c2 : 1'b0, 1'b0};

endmodule
