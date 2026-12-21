module top_tb;
    wire clk;
    wire led_fast;
    wire led_slow;
    wire [3:0] cnt_fast;
    wire [5:0] cnt_slow;

    clk_gen_o u_clk(clk);
    led_blink u_led_blink(clk, led_fast, led_slow);

    assign cnt_fast = u_led_blink.cnt_fast;
    assign cnt_slow = u_led_blink.cnt_slow;

    initial
    begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);
        #4000 $finish;
    end
endmodule
