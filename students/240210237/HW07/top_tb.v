module top_tb;
	wire clk;
	wire led_fast, led_slow;

	clk_gen_o u_clk(clk);
	led_blink u_led(clk, led_fast, led_slow);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		#4000 $finish;
	end
endmodule
