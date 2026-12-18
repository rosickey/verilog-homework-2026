module top_tb;
    wire clk;
    wire led_fast, led_slow;

    clk_gen u_clk(clk);
    led_blink u_led(clk, led_fast, led_slow);

    initial begin
        $dumpfile("report.vcd");
        $dumpvars();

        #2000 $finish;
    end

    initial
        $monitor("time=%0t  clk=%b  led_fast=%b  led_slow=%b",
                 $time, clk, led_fast, led_slow);
endmodule
