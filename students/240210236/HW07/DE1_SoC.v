`timescale 1ns/1ns

module DE1_SoC(CLOCK_500Hz, KEY, LEDR, HEX0);
	input CLOCK_500Hz;
	input [3:0] KEY;
	output [9:0] LEDR;
	output [6:0] HEX0;

	reg [5:0] key_buf = 6'b000000;
	reg key_down = 1'b0;
	reg init = 1'b1;
	wire press;
	wire reset;
	wire cout;
	wire [9:0] q;
	wire clk_1hz;
	wire clk_2hz;
	wire blink;
	wire a, b, c, d, e, f, g;

	always @(posedge CLOCK_500Hz)
	begin
		key_buf <= {key_buf[4:0], ~KEY[0]};
		if (&key_buf[5:2])
			key_down <= 1'b1;
		else if (~|key_buf[5:2])
			key_down <= 1'b0;
		init <= 1'b0;
	end

	assign press = (&key_buf[5:2]) & ~key_down;
	assign reset = init | q[3];
	cd4017 u_count(CLOCK_500Hz, reset, ~press, cout, q);
	clk_gen_o u_clk1(8'd50, 16'd1000, clk_1hz);
	clk_gen_o u_clk2(8'd50, 16'd500, clk_2hz);
	cd4511 u_disp(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

	assign blink = q[2] ? clk_2hz : (q[1] ? clk_1hz : 1'b0);
	assign LEDR = {9'b000000000, blink};
	assign HEX0 = ~{g, f, e, d, c, b, a};
endmodule
