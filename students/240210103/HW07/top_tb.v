`timescale 1ns/1ns

module top_tb;

	wire led_fast;
	wire led_slow;
	wire [3:0] cnt_fast;
	wire [5:0] cnt_slow;

	led_blink u_led_blink(led_fast, led_slow);

	assign cnt_fast = u_led_blink.cnt_fast;
	assign cnt_slow = u_led_blink.cnt_slow;

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0, top_tb);		

		$monitor("t=%0t  cnt_fast=%0d led_fast=%b  cnt_slow=%0d led_slow=%b",
		         $time, cnt_fast, led_fast, cnt_slow, led_slow);

		#10000 $finish;
	end

endmodule
