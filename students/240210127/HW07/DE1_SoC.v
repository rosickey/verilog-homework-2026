`timescale 1ns / 1ps

module DE1_SoC(CLOCK_500Hz, KEY, LEDR, HEX0);
	input CLOCK_500Hz;
	input [3:0] KEY;
	output [9:0] LEDR;
	output [6:0] HEX0;

	reg rst = 1'b1;
	wire [9:0] q;
	wire a, b, c, d, e, f, g;
	wire clk_1hz, clk_2hz;

	clk_gen_o #(1000000000,50) u_clk_1hz(clk_1hz);
	clk_gen_o #(500000000,50) u_clk_2hz(clk_2hz);

	always @(posedge CLOCK_500Hz)
		rst <= 1'b0;

	cd4017 u_cd4017(~KEY[0], rst | q[3], 1'b0, , q);
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

	assign HEX0 = ~{g, f, e, d, c, b, a};
	assign LEDR = {9'b0, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
endmodule
