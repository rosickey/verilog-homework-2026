`timescale 1ns/1ns
module DE1_SoC(KEY_N, LEDR, HEX0_N);
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;

	wire [9:0] q;
	wire cout, clk_1hz, clk_2hz;
	wire a, b, c, d, e, f, g;
	reg rst = 1'b1;
	wire key_clk = ~KEY_N[0];
	wire rst_gear = rst | q[3];
	initial #10 rst = 1'b0;

	clk_gen_o #(1000000000, 50) u_clk1(clk_1hz);
	clk_gen_o #(500000000, 50) u_clk2(clk_2hz);
	cd4017 u_cd4017(key_clk, rst_gear, 1'b0, cout, q);
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

	assign HEX0_N = ~{g, f, e, d, c, b, a};
	assign LEDR = {9'b0, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
endmodule
