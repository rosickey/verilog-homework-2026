`timescale 1ns/1ps

module cd4017(clk, reset, inhibit, cout, q);
	input clk;
	input reset;
	input inhibit;
	output cout;
	output [9:0] q;

	reg [3:0] count;

	assign q = 10'b0000_0000_01 << count;
	assign cout = !(count < 9);

	always @(posedge clk or posedge reset)
	begin
		if (reset)
			count <= 4'd0;
		else if (!inhibit)
		begin
			if (count == 4'd9)
				count <= 4'd0;
			else
				count <= count + 4'd1;
		end
	end
endmodule
