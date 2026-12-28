// clk_gen_o.v
// 可编程分频时钟：由输入时钟分频产生 1Hz、2Hz 等闪烁信号
`timescale 1ns/1ps

module clk_gen_o(clk, clk_out);

    input        clk;
    output       clk_out;
    reg          clk_out;
    reg   [31:0] cnt;

    parameter    HIGH = 250;            // 高电平持续的输入时钟周期数
    parameter    LOW  = 250;            // 低电平持续的输入时钟周期数

    initial
    begin
        clk_out = 1'b0;
        cnt     = 32'd0;
    end

    always @(posedge clk)
    begin
        if (clk_out)
        begin
            if (cnt >= HIGH - 1)
            begin
                cnt     <= 0;
                clk_out <= 1'b0;
            end
            else
                cnt <= cnt + 1;
        end
        else
        begin
            if (cnt >= LOW - 1)
            begin
                cnt     <= 0;
                clk_out <= 1'b1;
            end
            else
                cnt <= cnt + 1;
        end
    end

endmodule
