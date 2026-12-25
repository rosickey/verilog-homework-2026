`timescale 1ns/1ps
module clk_gen_o(clk);
	parameter PERIOD = 20;
	parameter DUTY = 50;
	output reg clk;
	real high_time;
	real low_time;

	initial
	begin
		clk = 1'b1;
		high_time = PERIOD * (DUTY / 100.0);
		low_time = PERIOD - high_time;
		forever
		begin
			#(high_time) clk = 1'b0;
			#(low_time) clk = 1'b1;
		end
	end
endmodule
