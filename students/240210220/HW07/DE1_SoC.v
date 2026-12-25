`timescale 10ms/1ns

module top(KEY_N, LEDR, HEX0_N);
	input  [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	reg rst;
	wire [9:0] q;
	wire [6:0] hex;
	wire clk1, clk2;

	initial begin
		rst = 1;
		#1 rst = 0;
	end

	cd4017 u_cd4017(.clk(~KEY_N[0]), .reset(q[3] | rst),
	                .inhibit(1'b0), .cout(), .q(q));
	cd4511 u_cd4511(.A(q[1]), .B(q[2]), .C(1'b0), .D(1'b0),
	                .a(hex[0]), .b(hex[1]), .c(hex[2]), .d(hex[3]),
	                .e(hex[4]), .f(hex[5]), .g(hex[6]));
	clk_gen_o u_clk1(8'd50, 8'd100, clk1);
	clk_gen_o u_clk2(8'd50, 8'd50, clk2);

	assign HEX0_N = ~hex;
	assign LEDR = {9'b0, (q[1] & clk1) | (q[2] & clk2)};
endmodule
