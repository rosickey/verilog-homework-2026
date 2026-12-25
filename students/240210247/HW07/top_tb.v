`timescale 1ns/1ps
module top_tb;
	reg key;
	reg reset;
	wire a, b, c, d, e, f, g;
	wire led;

	top u_top(key, reset, a, b, c, d, e, f, g, led);

	initial
	begin
		$dumpfile("hw07.vcd");
		$dumpvars(0, top_tb);

		reset = 1'b1;
		key = 1'b0;
		#30 reset = 1'b0;			// 上电复位后显示 0，LED 灭

		#120 key = 1'b1;			// 第一次按键：0→1
		#30 key = 1'b0;

		#120 key = 1'b1;			// 第二次按键：1→2
		#30 key = 1'b0;

		#120 key = 1'b1;			// 第三次按键：2→0
		#30 key = 1'b0;

		#200 $finish;
	end
endmodule
