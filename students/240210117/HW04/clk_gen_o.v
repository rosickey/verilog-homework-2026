`timescale 1ns / 1ps
// ============================================================
// 240210117 乐奕子豪  HW04 : 频率、占空比可调的信号发生器
// ------------------------------------------------------------
// PERIOD : 周期（单位 ns），默认 20
// DUTY   : 占空比（高电平占周期的百分比，0~100），默认 50
// clk    : 输出方波，先低后高
// ============================================================
module clk_gen_o(clk);
    parameter PERIOD = 20;
    parameter DUTY   = 50;

    output reg clk;

    localparam HIGH_TIME = (PERIOD * DUTY) / 100;
    localparam LOW_TIME  = PERIOD - HIGH_TIME;

    initial
    begin
        clk = 0;
        forever
        begin
            #LOW_TIME clk = 1;
            #HIGH_TIME clk = 0;
        end
    end
endmodule
