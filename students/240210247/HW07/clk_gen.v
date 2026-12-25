`timescale 1ns/1ps
module clk_gen(clk_1hz, clk_2hz);
	output clk_1hz;		// 1Hz 闪烁方波（仿真按比例缩小，周期 200 ns）
	output clk_2hz;		// 2Hz 闪烁方波（周期 100 ns）
	reg clk_1hz;
	reg clk_2hz;

	initial
	begin
		clk_1hz <= 1'b0;
		forever #100 clk_1hz <= ~clk_1hz;	// 半周期 100 ns
	end

	initial
	begin
		clk_2hz <= 1'b0;
		forever #50 clk_2hz <= ~clk_2hz;	// 半周期 50 ns
	end
endmodule
