`timescale 1ns/1ps

module clk_gen(clk,zkb,zq,clk_in,restart);
	output clk;
	input [6:0] zkb;
	input [8:0] zq;
	input clk_in,restart;
	reg [8:0] count=9'd0;
	wire [15:0] t_high;

	assign t_high=(zq*zkb)/16'd100;
	always@(posedge clk_in)
	begin
		if(restart || count>=zq-1'b1)
			count<=9'd0;
		else
			count<=count+1'b1;
	end
	assign clk=(count<t_high);
endmodule
