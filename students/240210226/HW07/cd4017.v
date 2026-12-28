`timescale 1ns/1ps

module cd4017(clk,reset,inhibit,cout,q);
	parameter LAST=4'd9;
	input clk,reset,inhibit;
	output cout;
	output [9:0] q;
	reg [3:0] count=4'd0;

	always@(posedge clk or posedge reset)
	begin
		if(reset)
			count<=4'd0;
		else if(!inhibit)
		begin
			if(count>=LAST)
				count<=4'd0;
			else
				count<=count+1'b1;
		end
	end
	assign q=10'b0000_0000_01<<count;
	assign cout=(count==LAST);
endmodule
