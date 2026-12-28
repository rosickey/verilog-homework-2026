module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
		input CLOCK_500Hz;
		input [3:0] KEY_N;
		output [9:0] LEDR;
		output [6:0] HEX0_N;

		wire [9:0] q;
		wire cout;
		wire a, b, c, d, e, f, g;
		wire clk_1hz, clk_2hz;
		reg rst = 1'b1;

		always@(posedge CLOCK_500Hz)
			rst <= 1'b0;

		cd4017 u_cd4017(~KEY_N[0], rst | q[3], 1'b0, cout, q);
		cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
		clk_gen_o u_clk_1hz(CLOCK_500Hz, 8'd50, 8'd100, clk_1hz);
		clk_gen_o u_clk_2hz(CLOCK_500Hz, 8'd50, 8'd50, clk_2hz);

		assign HEX0_N = ~{g, f, e, d, c, b, a};
		assign LEDR = {9'b0, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
endmodule
