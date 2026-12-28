`timescale 1ns/1ps
// cd4017 十进制计数器：clk 上升沿计数，reset 高电平异步清零，q[0]~q[9] 依次为高
module cd4017(clk, reset, inhibit, cout, q);
	input clk, reset, inhibit;
	output cout;
	output [9:0] q;
	reg [3:0] count;
	initial count = 4'd0;
	always @(posedge clk or posedge reset)
		if (reset)
			count <= 4'd0;
		else if (!inhibit)
			count <= (count == 9) ? 4'd0 : count + 1'b1;
	assign q = 10'b0000_0000_01 << count;
	assign cout = !(count < 9);
endmodule
