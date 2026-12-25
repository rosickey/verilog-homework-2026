`timescale 1ns/1ps
module clk_gen_o(clk);
	parameter PERIOD = 20;
	parameter DUTY   = 50;
	output clk;
	reg clk;
	localparam HIGH = (PERIOD / 100) * DUTY + ((PERIOD % 100) * DUTY) / 100;
	localparam LOW  = PERIOD - HIGH;

	initial
	begin
		clk = 0;
		forever
		begin
			#(LOW)  clk = 1;
			#(HIGH) clk = 0;
		end
	end
endmodule
