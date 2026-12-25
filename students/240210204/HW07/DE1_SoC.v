module DE1_SoC(CLOCK_50, SW, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
input CLOCK_50;
input [9:0] SW;
input [3:0] KEY_N;
output [9:0] LEDR;
output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;

wire clk_1hz, clk_2hz, cout;
wire [9:0] q;
wire a, b, c, d, e, f, g;

clk_gen_o U_CLK(CLOCK_50, SW[0], clk_1hz, clk_2hz);
cd4017 U_CNT(~KEY_N[0], q[3] | ~SW[0], 1'b0, cout, q);
cd4511 U_DEC(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

assign LEDR = {9'b0, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
assign HEX0_N = ~{g, f, e, d, c, b, a};
assign {HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N} = {5{7'b1111111}};
endmodule