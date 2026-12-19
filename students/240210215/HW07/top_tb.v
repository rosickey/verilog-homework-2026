`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// 课程：数字集成电路EDA技术
// 作业：HW07  两个 LED 一快一慢闪烁
// 学号：240210215    姓名：张立鹏
// 测试项：clk 周期 20ns；led_fast 每 5 个时钟翻转（周期 200ns）；
//         led_slow 每 50 个时钟翻转（周期 2000ns）；仿真 4200ns 观察对比
//////////////////////////////////////////////////////////////////////////////////

module top_tb;

    wire clk;
    wire led_fast;
    wire led_slow;

    // 端口按位置连接
    clk_gen_o  u_clk_gen_o (clk);
    led_blink  u_led_blink (clk, led_fast, led_slow);

    initial begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);
        #4200;
        $finish;
    end

    initial
        $monitor("time=%0t clk=%b led_fast=%b led_slow=%b", $time, clk, led_fast, led_slow);
endmodule
