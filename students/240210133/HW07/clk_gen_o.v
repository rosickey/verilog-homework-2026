`timescale 1ns/1ps
module clk_gen_o(clk_in,clk_out);
	parameter N=32'd25000000;
	input clk_in;
	output clk_out;
	reg clk_out;
	reg [31:0] cnt;
	initial begin cnt=32'd0; clk_out=1'b0; end
	// 每 N 个输入时钟翻转一次，输出频率 = f(clk_in)/(2*N)
	always@(posedge clk_in)
	begin
		if(cnt>=N-1) begin cnt<=32'd0; clk_out<=~clk_out; end
		else cnt<=cnt+1'b1;
	end
endmodule
