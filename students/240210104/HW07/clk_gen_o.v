`timescale 1ns/1ps

module clk_gen(clk);
	output clk;
	reg clk;

	initial begin
		clk = 0;
		forever #10 clk = ~clk;   // 20ns 周期 = 50MHz
	end
endmodule
