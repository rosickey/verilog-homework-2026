module tb;
    wire led_fast, led_slow;
    led_blink u_led(
        .led_fast(led_fast),
        .led_slow(led_slow)
    );

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars;
        #1000 $finish;
    end
endmodule
