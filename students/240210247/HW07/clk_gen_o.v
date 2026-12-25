`timescale 1ns/1ps
module clk_gen_o(clk, clk_1hz, clk_2hz);
	parameter HALF_2HZ = 125;	// 500Hz 时钟下，2Hz 方波半周期的时钟计数个数
	input clk;
	output clk_1hz, clk_2hz;
	reg clk_1hz, clk_2hz;
	reg [23:0] cnt;

	initial
	begin
		cnt = 24'd0;
		clk_1hz = 1'b0;
		clk_2hz = 1'b0;
	end

	always @(posedge clk)
	begin
		if(cnt == HALF_2HZ - 1)
		begin
			cnt <= 24'd0;
			clk_2hz <= ~clk_2hz;
			if(clk_2hz == 1'b1)
				clk_1hz <= ~clk_1hz;
		end
		else
			cnt <= cnt + 1'b1;
	end
endmodule
