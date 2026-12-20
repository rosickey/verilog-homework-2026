`timescale 1ns/1ps
module top_tb;
	wire clk;
	wire led_fast;
	wire led_slow;

	clk_gen_o u_clk(clk);
	led_blink u_led(clk, led_fast, led_slow);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		#4000;
		$finish;
	end

	initial
	begin
		$monitor("time=%0t, clk=%b, led_fast=%b, led_slow=%b",
			$time, clk, led_fast, led_slow);
	end
endmodule
