`timescale 1ns/1ps
module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;
	reg key_s0, key_s1, key_d, por;
	wire press, cout, a, b, c, d, e, f, g, blink;
	wire [9:0] q;
	wire [31:0] zq;
	initial por = 1'b1;
	always @(posedge CLOCK_500Hz)
	begin
		key_s0 <= KEY_N[0];
		key_s1 <= key_s0;
		key_d <= key_s1;
		por <= 1'b0;
	end
	assign press = key_d & ~key_s1;
	cd4017 u_count(CLOCK_500Hz, por | |q[9:3], ~press, cout, q);
	cd4511 u_dec(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
	assign zq = q[2] ? 32'd250 : 32'd500;
	clk_gen_o u_clk(CLOCK_500Hz, 8'd50, zq, blink);
	assign HEX0_N = ~{g, f, e, d, c, b, a};
	assign HEX1_N = 7'b1111111;
	assign HEX2_N = 7'b1111111;
	assign HEX3_N = 7'b1111111;
	assign HEX4_N = 7'b1111111;
	assign HEX5_N = 7'b1111111;
	assign LEDR[0] = (q[1] | q[2]) & blink;
	assign LEDR[9:1] = 9'b0;
endmodule
