module clk_gen_o(clk, clk_out);
	parameter HIGH = 250;
	parameter LOW = 250;
	input clk;
	output reg clk_out;
	integer cnt;
	
	initial
	begin
		clk_out = 0;
		cnt = 0;
	end
	
	always @(posedge clk)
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
