// ==========================================================
//  HW07   LED 快慢闪烁          240210132  熊金涛
//  clk_gen 产生 20ns 周期时钟，led_blink 内部两级分频
//  led_fast : 每 5 个时钟沿翻转一次
//  led_slow : 每 50 个时钟沿翻转一次
// ==========================================================

module led_blink(led_fast, led_slow);

        parameter FAST_TOP = 5;         // 快闪分频比
        parameter SLOW_TOP = 50;        // 慢闪分频比

        output led_fast, led_slow;
        reg    led_fast, led_slow;

        reg [3:0] cnt_fast;
        reg [5:0] cnt_slow;
        wire      clk;

        clk_gen u_clk(clk);

        initial
        begin
                cnt_fast = 4'd0;
                cnt_slow = 6'd0;
                led_fast = 1'b0;
                led_slow = 1'b0;
        end

        always @(posedge clk)
        begin
                if (cnt_fast == FAST_TOP - 1)
                begin
                        cnt_fast <= 4'd0;
                        led_fast <= ~led_fast;
                end
                else
                        cnt_fast <= cnt_fast + 4'd1;
        end

        always @(posedge clk)
        begin
                if (cnt_slow == SLOW_TOP - 1)
                begin
                        cnt_slow <= 6'd0;
                        led_slow <= ~led_slow;
                end
                else
                        cnt_slow <= cnt_slow + 6'd1;
        end

endmodule


module clk_gen(clk);

        parameter HALF = 10;            // 半周期 10ns -> 周期 20ns

        output clk;
        reg    clk;

        initial
                clk = 1'b0;

        always #(HALF) clk = ~clk;

endmodule
