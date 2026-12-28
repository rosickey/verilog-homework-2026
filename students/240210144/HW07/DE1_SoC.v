module DE1_SoC(
	input[9:0] SW,
	input[3:0] KEY_N,
	output[9:0] LEDR,
	output[6:0] HEX0_N,
	output[6:0] HEX1_N,
	output[6:0] HEX2_N,
	output[6:0] HEX3_N,
	output[6:0] HEX4_N,
	output[6:0] HEX5_N
);
	wire clk_scan;
	clk_gen_o u_clk_scan(8'd50, 16'd2, clk_scan);

	reg rst;
	reg[7:0] key_sr;
	reg key_cur;
	reg key_prev;
	wire press;
	initial
	begin
		rst = 1'b1;
		key_sr = 8'hFF;
		key_cur = 1'b0;
		key_prev = 1'b0;
	end
	always@(posedge clk_scan)
		rst <= 1'b0;
	always@(posedge clk_scan)
	begin
		key_sr <= {key_sr[6:0], KEY_N[0]};
		key_cur <= (key_sr == 8'h00);
		key_prev <= key_cur;
	end
	assign press = key_cur & ~key_prev;

	wire[9:0] q_gear;
	wire cout_gear;
	cd4017 u_gear(press, rst | q_gear[3], 1'b0, cout_gear, q_gear);

	wire a, b, c, d, e, f, g;
	cd4511 u_cd4511(1'b0, 1'b0, q_gear[2], q_gear[1], 1'b0, 1'b1, 1'b1, a, b, c, d, e, f, g);
	assign HEX0_N = ~{g, f, e, d, c, b, a};
	assign HEX1_N = 7'b1111111;
	assign HEX2_N = 7'b1111111;
	assign HEX3_N = 7'b1111111;
	assign HEX4_N = 7'b1111111;
	assign HEX5_N = 7'b1111111;

	wire clk_1hz;
	wire clk_2hz;
	clk_gen_o u_clk_1hz(8'd50, 16'd1000, clk_1hz);
	clk_gen_o u_clk_2hz(8'd50, 16'd500, clk_2hz);

	assign LEDR[0] = (clk_1hz & q_gear[1]) | (clk_2hz & q_gear[2]);
	assign LEDR[9:1] = 9'b000000000;
endmodule
