module DE1_SoC(CLOCK_50, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
    input CLOCK_50;
    input [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;

    wire clk_1hz, clk_2hz, cout, reset, blink;
    wire [9:0] q;
    wire sa, sb, sc, sd, se, sf, sg;

    assign reset = q[3];
    assign blink = (q[1] & clk_1hz) | (q[2] & clk_2hz);
    assign LEDR = {9'b000_000_000, blink};
    assign HEX0_N = ~{sg, sf, se, sd, sc, sb, sa};
    assign {HEX5_N, HEX4_N, HEX3_N, HEX2_N, HEX1_N} = {35{1'b1}};

    clk_gen_o u_clk_gen(CLOCK_50, clk_1hz, clk_2hz);
    cd4017 u_cd4017(~KEY_N[0], reset, 1'b0, cout, q);
    cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, sa, sb, sc, sd, se, sf, sg);
endmodule