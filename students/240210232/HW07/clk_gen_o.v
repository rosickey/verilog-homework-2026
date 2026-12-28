`timescale 1ns/1ps

// 可编程分频器：把板载 CLOCK_500Hz 分频成所需频率的方波
// zkb : 高电平占空比（百分比 0~100）
// zq  : 输出一个周期包含的输入时钟个数（周期 = zq / 500 s）
// clk : 分频后的方波输出
module clk_gen_o(clk, clk_in, zkb, zq);
	output clk;
	reg clk;
	input clk_in;
	input [6:0] zkb;
	input [9:0] zq;

	reg [9:0] cnt;
	wire [15:0] zq_ext;
	wire [15:0] high;

	assign zq_ext = {6'd0, zq};
	assign high = zq_ext * zkb / 100;

	initial
	begin
		cnt = 10'd0;
		clk = 1'b0;
	end

	always @(posedge clk_in)
	begin
		if (cnt >= zq - 1'b1)
			cnt <= 10'd0;
		else
			cnt <= cnt + 1'b1;

		if (cnt < high)
			clk <= 1'b1;
		else
			clk <= 1'b0;
	end
endmodule
