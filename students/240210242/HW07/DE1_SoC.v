// DE1_SoC.v
// 第七次作业：综合测试
// 一个按键（KEY_N[0]，低电平有效）控制 cd4017 在 0、1、2 三个状态循环；
// 状态送到 cd4511 译码后驱动 HEX0_N；LEDR[0] 在状态 1 时按 1 Hz 闪烁、
// 状态 2 时按 2 Hz 闪烁、状态 0 时熄灭。

`timescale 1ns/1ps

module DE1_SoC(KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);

	input  [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;

	wire [9:0] q;
	wire cout;
	wire clk_1hz, clk_2hz;
	wire key_clk, rst;
	wire a, b, c, d, e, f, g;
	reg  rst_pwr;

	initial
	begin
		rst_pwr = 1'b1;
		#20 rst_pwr = 1'b0;
	end

	assign key_clk = ~KEY_N[0];
	assign rst = rst_pwr | q[3];

	cd4017 u_cd4017(key_clk, rst, 1'b0, cout, q);
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

	clk_gen_o #(1000000000, 50) u_clk_1hz(clk_1hz);
	clk_gen_o #(500000000, 50)  u_clk_2hz(clk_2hz);

	assign HEX0_N = ~{g, f, e, d, c, b, a};
	assign {HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N} = {5{7'h7f}};

	assign LEDR[0] = (q[1] & clk_1hz) | (q[2] & clk_2hz);
	assign LEDR[9:1] = 9'b0;

endmodule
