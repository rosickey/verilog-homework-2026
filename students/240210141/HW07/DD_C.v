module DD_C #(parameter CLK_HZ = 50000000)(
	CLOCK_50,
	KEY_N,
	SW,
	LEDR,
	HEX0_N,
	HEX1_N,
	HEX2_N,
	HEX3_N,
	HEX4_N,
	HEX5_N
);
	input CLOCK_50;
	input [3:0] KEY_N;
	input [9:0] SW;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	output [6:0] HEX1_N;
	output [6:0] HEX2_N;
	output [6:0] HEX3_N;
	output [6:0] HEX4_N;
	output [6:0] HEX5_N;

	wire clk_1hz;
	wire clk_2hz;
	wire key_pulse;
	wire [9:0] q;
	wire [3:0] bcd;
	wire [6:0] seg;

	CRK_G1 #(.CLK_HZ(CLK_HZ)) u_crk_g1(
		.clk(CLOCK_50),
		.key_n(KEY_N[0]),
		.clk_1hz(clk_1hz),
		.clk_2hz(clk_2hz),
		.key_pulse(key_pulse)
	);

	cd4017 u_cd4017(
		.clk(key_pulse),
		.reset(1'b0),
		.inhibit(1'b0),
		.cout(),
		.q(q)
	);

	// q[0], q[1], q[2] -> BCD 0, 1, 2.
	assign bcd = {2'b00, q[2], q[1]};

	cd4511 u_cd4511(
		.bcd(bcd),
		.le(1'b0),
		.bi_n(1'b1),
		.lt_n(1'b1),
		.seg(seg)
	);

	// CD4511 seg[6:0] = {a,b,c,d,e,f,g}.
	// DE1-SoC HEX0_N[6:0] = {g,f,e,d,c,b,a}, active low.
	assign HEX0_N = ~{seg[0], seg[1], seg[2], seg[3], seg[4], seg[5], seg[6]};

	// State 0: LED on steady; state 1: 1Hz; state 2: 2Hz.
	assign LEDR[0] = q[0] ? 1'b1 : (q[1] ? ~clk_1hz : (q[2] ? ~clk_2hz : 1'b0));
	assign LEDR[9:1] = 9'b000000000;

	// Unused 7-segment displays are off.
	assign HEX1_N = 7'h7f;
	assign HEX2_N = 7'h7f;
	assign HEX3_N = 7'h7f;
	assign HEX4_N = 7'h7f;
	assign HEX5_N = 7'h7f;
endmodule
