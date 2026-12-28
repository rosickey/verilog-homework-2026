`timescale 1ns/1ns

module clk_gen_o(clk_in, clk_out);
	parameter HIGH = 250;
	parameter LOW = 250;

	input clk_in;
	output reg clk_out;
	integer cnt;

	initial
	begin
		clk_out = 0;
		cnt = 0;
	end

	always @(posedge clk_in)
	begin
		if (clk_out)
		begin
			if (cnt >= HIGH - 1)
			begin
				cnt <= 0;
				clk_out <= 0;
			end
			else
				cnt <= cnt + 1;
		end
		else
		begin
			if (cnt >= LOW - 1)
			begin
				cnt <= 0;
				clk_out <= 1;
			end
			else
				cnt <= cnt + 1;
		end
	end
endmodule
