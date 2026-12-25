// CD4017 : 十进制计数器（HW01/HW02/HW03 课堂订正版模块）
// clk 上升沿计数，reset 异步清零，inhibit 高电平禁止计数
// q[9:0] 一位热码输出，cout 为进位
module cd4017(clk, reset, inhibit, cout, q);
    input clk, reset, inhibit;
    output cout;
    output [9:0] q;
    reg [3:0] count;

    always @(posedge clk or posedge reset)
    begin
        if (reset)
            count <= 0;
        else if (!inhibit)
        begin
            if (count == 9)
                count <= 0;
            else
                count <= count + 1;
        end
    end

    assign q = 10'b0000_0000_01 << count;
    assign cout = !(count < 9);
endmodule
