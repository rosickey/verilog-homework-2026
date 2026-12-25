`timescale 10ms/10ms

module clk_gen_o(zkb, zq, clk);
	input [7:0] zkb;
	input [7:0] zq;
	output clk;
	reg clk;

	initial
	begin
		clk = 1'b0;
		wait (zkb >= 1 && zkb <= 99 && zq >= 2 && zq <= 255);
		forever
		begin
			#(zq*(100-zkb)/100) clk = 1'b1;
			#(zq*zkb/100) clk = 1'b0;
		end
	end
endmodule
