// HW07 可编程分频激励源：把输入的 500Hz 时钟分成任意频率的方波
// HIGH 为高电平持续的输入时钟周期数，LOW 为低电平持续的输入时钟周期数
// 输出频率 = 输入时钟频率 / (HIGH + LOW)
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
