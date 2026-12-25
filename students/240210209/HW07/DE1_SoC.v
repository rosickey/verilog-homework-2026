module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
		input CLOCK_500Hz;
		input [3:0] KEY_N;
		output [9:0] LEDR;
		output [6:0] HEX0_N;

		wire [9:0] q;
		wire cout;
		wire key_clk;
		wire reset;
		wire a, b, c, d, e, f, g;
		wire clk_1hz, clk_2hz;
		reg [3:0] porcnt;

		clk_gen u_clk_gen(CLOCK_500Hz, clk_1hz, clk_2hz);
		assign key_clk = ~KEY_N[0];
		assign reset = (porcnt != 4'd15) | q[3];
		cd4017 u_cd4017(key_clk, reset, 1'b0, cout, q);
		cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
		assign HEX0_N = ~{g, f, e, d, c, b, a};
		assign LEDR[0] = (q[1] & clk_1hz) | (q[2] & clk_2hz);
		assign LEDR[9:1] = 9'b0;

		initial porcnt = 0;

		always@(posedge CLOCK_500Hz)
			if (porcnt != 4'd15)
				porcnt <= porcnt + 1;
endmodule
