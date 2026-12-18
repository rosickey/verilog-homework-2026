module top_tb;
    wire clk;
    wire LED_fast;
    wire LED_slow;
    clk_gen u_clk(clk);
    led_blink u_led(clk, LED_fast, LED_slow);
	 initial
	 begin
       		 #2000 
		$finish;
    end
	 initial
	 begin
        $dumpfile("done.vcd");
        $dumpvars();
    end
endmodule
