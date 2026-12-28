`timescale 1ns / 1ps

module clk_gen_o(clk);
	parameter PERIOD = 20;
	parameter DUTY = 50;
	output reg clk;

	initial
	begin
		clk = 1'b0;
		forever
		begin
			#(1.0 * PERIOD * (100 - DUTY) / 100.0) clk = 1'b1;
			#(1.0 * PERIOD * DUTY / 100.0) clk = 1'b0;
		end
	end
endmodule
