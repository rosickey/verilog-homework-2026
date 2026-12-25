`timescale 1ms/1ms

module DE1_SoC(KEY_N, LEDR, HEX0_N);
	input  [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;

	reg por;
	wire cout;
	wire [9:0] q;
	wire [6:0] seg;
	wire clk_1hz;
	wire clk_2hz;

	initial
	begin
		por = 1'b1;
		#1 por = 1'b0;
	end

	cd4017 u_cd4017(~KEY_N[0], por | q[3], 1'b0, cout, q);
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, seg[0], seg[1], seg[2], seg[3], seg[4], seg[5], seg[6]);
	clk_gen_o u_clk_1hz(8'd50, 16'd1000, clk_1hz);
	clk_gen_o u_clk_2hz(8'd50, 16'd500, clk_2hz);

	assign HEX0_N = ~seg;
	assign LEDR = {9'b0, q[1] ? clk_1hz : (q[2] ? clk_2hz : 1'b0)};
endmodule
