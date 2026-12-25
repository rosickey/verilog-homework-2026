`timescale 1ns/1ps
module DE1_SoC(CLOCK_50,KEY_N,LEDR,HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
	parameter DIV1=32'd25000000;		// 2Hz 用 DIV1/2
	input CLOCK_50;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N;
	wire key,clk_1hz,clk_2hz,cout,wrap;
	wire [9:0] q;
	wire [6:0] seg;
	assign key=~KEY_N[0];
	assign wrap=q[3]|q[4]|q[5]|q[6]|q[7]|q[8]|q[9];	// 数到 Q3 折回 Q0
	clk_gen_o #(DIV1) u_1hz(CLOCK_50,clk_1hz);
	clk_gen_o #(DIV1/2) u_2hz(CLOCK_50,clk_2hz);
	cd4017 u_cnt(key,wrap,1'b0,cout,q);
	cd4511 u_seg(1'b0,1'b0,q[2],q[1],seg[0],seg[1],seg[2],seg[3],seg[4],seg[5],seg[6]);
	assign LEDR[0]=(q[1]&clk_1hz)|(q[2]&clk_2hz);	assign LEDR[9:1]=9'd0;
	assign HEX0_N=~seg;	assign {HEX5_N,HEX4_N,HEX3_N,HEX2_N,HEX1_N}=35'h7FFFFFFFF;
endmodule
