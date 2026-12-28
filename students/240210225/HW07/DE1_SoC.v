`timescale 1ns/1ps
// 顶层：KEY0 换档 0→1→2→0；HEX0 显示档位；LEDR[0] 0 档灭、1 档 1 Hz、2 档 2 Hz
module DE1_SoC(CLOCK_50, CLOCK_500Hz, SW, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
	input CLOCK_50, CLOCK_500Hz;
	input [9:0] SW;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;
	wire clk_1hz, clk_2hz;
	wire [9:0] q;
	wire a, b, c, d, e, f, g;
	reg [1:0] key_s;
	initial key_s = 2'b11;
	always @(posedge CLOCK_500Hz) key_s <= {key_s[0], KEY_N[0]};
	wire key_press = key_s[1] & ~key_s[0];
	clk_gen_o u_clk(CLOCK_500Hz, clk_1hz, clk_2hz);
	cd4017 u_cnt(key_press, q[3], 1'b0, , q);
	cd4511 u_seg(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
	assign LEDR = {9'b000000000, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
	assign HEX0_N = ~{g, f, e, d, c, b, a};
	assign {HEX5_N, HEX4_N, HEX3_N, HEX2_N, HEX1_N} = {35{1'b1}};
endmodule
