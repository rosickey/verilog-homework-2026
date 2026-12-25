`timescale 1ns / 1ps
// CLK_GEN_O : 频率、占空比可调的方波发生器（HW04 模块）
// PERIOD : 周期（ns）   DUTY : 高电平占周期百分比（%）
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
