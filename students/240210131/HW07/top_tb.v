`timescale 1ns/1ns

module top_tb;
	wire clk;
	wire led_fast;
	wire led_slow;

	clk_gen u_clk(clk);
	led_blink u_led_blink(clk, led_fast, led_slow);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0, top_tb);

		#5000;
		$finish;
	end
endmodule
