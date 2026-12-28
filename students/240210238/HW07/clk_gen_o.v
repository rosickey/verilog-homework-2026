`timescale 1ns/1ps
module clk_gen_o(clk_in, zkb, zq, clk);
	input clk_in;
	input [7:0] zkb;
	input [31:0] zq;
	output reg clk;
	reg [31:0] cnt;
	wire [63:0] high;
	assign high = zq * zkb / 100;
	initial begin
		cnt = 32'd0;
		clk = 1'b0;
	end
	always @(posedge clk_in)
	begin
		if(cnt >= zq - 1'b1)
			cnt <= 32'd0;
		else
			cnt <= cnt + 1'b1;
		clk <= (cnt < high[31:0]);
	end
endmodule
