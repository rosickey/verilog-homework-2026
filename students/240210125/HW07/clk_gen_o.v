`timescale 1ns / 1ps
//==========================================================
// clk_gen_o：把 50MHz 板载时钟分频，得到 LED 闪烁用的时钟
//   clk_1hz：周期 1 秒（50 000 000 个时钟翻转两次）
//   clk_2hz：周期 0.5 秒（25 000 000 个时钟翻转两次）
// 两个常数做成 parameter，便于仿真时用 defparam 缩短
//==========================================================
module clk_gen_o(clk, rst, clk_1hz, clk_2hz);
    input  clk;
    input  rst;
    output clk_1hz;
    output clk_2hz;
    reg    clk_1hz;
    reg    clk_2hz;

    // 翻转一次需要的时钟个数 - 1
    parameter CNT_1HZ = 24999999;   // 50MHz / 2 / 1Hz - 1
    parameter CNT_2HZ = 12499999;   // 50MHz / 2 / 2Hz - 1

    reg [24:0] cnt_1hz;
    reg [23:0] cnt_2hz;

    initial
    begin
        cnt_1hz  = 25'd0;
        cnt_2hz  = 24'd0;
        clk_1hz  = 1'b0;
        clk_2hz  = 1'b0;
    end

    // 1Hz：数到 CNT_1HZ 翻转一次
    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            cnt_1hz <= 25'd0;
            clk_1hz <= 1'b0;
        end
        else if (cnt_1hz == CNT_1HZ)
        begin
            cnt_1hz <= 25'd0;
            clk_1hz <= ~clk_1hz;
        end
        else
            cnt_1hz <= cnt_1hz + 1'b1;
    end

    // 2Hz：数到 CNT_2HZ 翻转一次
    always @(posedge clk or posedge rst)
    begin
        if (rst)
        begin
            cnt_2hz <= 24'd0;
            clk_2hz <= 1'b0;
        end
        else if (cnt_2hz == CNT_2HZ)
        begin
            cnt_2hz <= 24'd0;
            clk_2hz <= ~clk_2hz;
        end
        else
            cnt_2hz <= cnt_2hz + 1'b1;
    end
endmodule