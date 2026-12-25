module cd4017(clk,reset,inhibit,cout,q);
	input clk;
	input reset;
	input inhibit;
	output cout;
	output reg [9:0] q;
	reg [1:0] count;

	// CD4017 used as a 0-1-2-0 cycle for this design.
	initial
		count = 2'd0;

	always@(posedge clk or posedge reset)
	begin
		if(reset)
			count <= 2'd0;
		else if(!inhibit)
		begin
			if(count == 2'd2)
				count <= 2'd0;
			else
				count <= count + 1'b1;
		end
	end

	always@(*)
	begin
		q = 10'b0000000000;
		q[count] = 1'b1;
	end

	assign cout = (count == 2'd2);
endmodule
