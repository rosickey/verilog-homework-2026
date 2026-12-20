`timescale 1ns / 1ps

//==========================================================
// clk_gen：仿真用时钟发生器
// clk 初始为 0，每 10ns 翻转一次 -> 周期 20ns（50MHz）
//==========================================================
module clk_gen(clk);
    output clk;
    reg    clk;

    initial
    begin
        clk = 1'b0;
        forever #10 clk = ~clk;
    end
endmodule


//==========================================================
// led_blink：两个 LED 快慢闪烁
//   led_fast：cnt_fast 数到 4 翻转一次（每 5 个时钟 = 100ns）
//   led_slow：cnt_slow 数到 49 翻转一次（每 50 个时钟 = 1000ns）
//==========================================================
module led_blink(clk, led_fast, led_slow);
    input  clk;
    output led_fast, led_slow;
    reg    led_fast, led_slow;
    reg    [3:0] cnt_fast;
    reg    [5:0] cnt_slow;

    initial
    begin
        cnt_fast = 4'd0;
        cnt_slow = 6'd0;
        led_fast = 1'b0;
        led_slow = 1'b0;
    end

    always @(posedge clk)
    begin
        if (cnt_fast == 4'd4)
        begin
            cnt_fast <= 4'd0;
            led_fast <= ~led_fast;
        end
        else
            cnt_fast <= cnt_fast + 1'b1;
    end

    always @(posedge clk)
    begin
        if (cnt_slow == 6'd49)
        begin
            cnt_slow <= 6'd0;
            led_slow <= ~led_slow;
        end
        else
            cnt_slow <= cnt_slow + 1'b1;
    end
endmodule