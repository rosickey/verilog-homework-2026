`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// 课程：数字集成电路EDA技术
// 作业：HW07  两个 LED 一快一慢闪烁
// 学号：240210233    姓名：李俊杰
// 测试项：clk 周期 20；led_fast 每 5 个时钟翻转（周期 200）；
//         led_slow 每 50 个时钟翻转（周期 2000）；仿真 4200 观察完整对比
//////////////////////////////////////////////////////////////////////////////////

module top_tb;

    wire clk;
    wire led_fast;
    wire led_slow;

    // 端口按位置连接
    clk_gen_o u_clk_gen_o (clk);
    led_blink u_led_blink (clk, led_fast, led_slow);

    initial begin
        #4200;
        $finish;
    end

endmodule
