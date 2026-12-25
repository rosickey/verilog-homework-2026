`timescale 1ns / 1ps
//==========================================================
// cd4017：十进制计数器 / 译码器
// 每个 clk 上升沿计一次数，q 为 10 位循环一位有效
// reset 高有效，inhibit 高电平停止计数
//==========================================================
module cd4017(clk, reset, inhibit, cout, q);
    input  clk, reset, inhibit;
    output cout;
    output [9:0] q;
    reg    [3:0] count;

    initial
        count = 4'd0;

    always @(posedge clk or posedge reset)
    begin
        if (reset)
            count <= 4'd0;
        else if (!inhibit)
        begin
            if (count == 4'd9)
                count <= 4'd0;
            else
                count <= count + 1'b1;
        end
    end

    assign q = 10'b0000_0000_01 << count;
    assign cout = !(count < 4'd9);
endmodule