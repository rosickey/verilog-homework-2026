module top_tb;
    wire clk;
    wire led_fast;
    wire led_slow;
    wire [3:0] cnt_fast;
    wire [5:0] cnt_slow;
    reg [127:0] time_str;
    clk_gen u_clk(clk);
    led_blink u_led_blink(
        clk,
        led_fast,
        led_slow
    );
    assign cnt_fast = u_led_blink.cnt_fast;
    assign cnt_slow = u_led_blink.cnt_slow;
    initial begin
        time_str = "time=%0t clk=%b cnt_fast=%0d led_fast=%b cnt_slow=%0d led_slow=%b";
        $dumpfile("report.vcd");
        $dumpvars();
        $monitor(
            time_str,
            $time,
            clk,
            cnt_fast,
            led_fast,
            cnt_slow,
            led_slow
        );
        #4000;
        $finish;
    end
endmodule

