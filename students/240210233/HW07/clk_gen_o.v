`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// 课程：数字集成电路EDA技术
// 作业：HW07  两个 LED 一快一慢闪烁
// 学号：240210233    姓名：李俊杰
// 说明：clk_gen_o 产生周期 20 的时钟，led_blink 用两个独立计数器分频，
//       led_fast 每 5 个时钟翻转一次（周期 200），
//       led_slow 每 50 个时钟翻转一次（周期 2000），快慢比 10:1。
//////////////////////////////////////////////////////////////////////////////////

// 时钟产生模块，沿用第四次作业的写法
module clk_gen_o (clk);

    parameter PERIOD = 20;      // 时钟周期，单位 ns
    parameter DUTY   = 50;      // 占空比，单位 %

    output clk;
    reg    clk;

    localparam HIGH = (PERIOD * DUTY) / 100;   // 高电平持续时间
    localparam LOW  = PERIOD - HIGH;           // 低电平持续时间

    initial begin
        clk = 1'b0;
        forever begin
            #(LOW)  clk = 1'b1;
            #(HIGH) clk = 1'b0;
        end
    end

endmodule

// 双 LED 闪烁模块，两个计数器各自独立工作
module led_blink (clk, led_fast, led_slow);

    input      clk;
    output reg led_fast;
    output reg led_slow;

    reg [2:0] cnt_fast;    // 0~4，数满 5 个时钟翻转
    reg [5:0] cnt_slow;    // 0~49，数满 50 个时钟翻转

    initial begin
        led_fast = 1'b0;
        led_slow = 1'b0;
        cnt_fast = 3'd0;
        cnt_slow = 6'd0;
    end

    always @(posedge clk) begin
        // 快闪：每 5 个时钟翻转一次 led_fast
        if (cnt_fast == 3'd4) begin
            cnt_fast <= 3'd0;
            led_fast <= ~led_fast;
        end
        else begin
            cnt_fast <= cnt_fast + 1'b1;
        end

        // 慢闪：每 50 个时钟翻转一次 led_slow
        if (cnt_slow == 6'd49) begin
            cnt_slow <= 6'd0;
            led_slow <= ~led_slow;
        end
        else begin
            cnt_slow <= cnt_slow + 1'b1;
        end
    end

endmodule
