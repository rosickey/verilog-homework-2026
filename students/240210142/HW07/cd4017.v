// cd4017.v
// 十进制计数/分配器：clk 上升沿计数，reset 异步清零，inhibit 高电平时暂停
module cd4017(clk, reset, inhibit, cout, q);
    input clk, reset, inhibit;
    output cout;
    output [9:0] q;
    reg [3:0] count;

    initial
        count = 4'd0;

    always@(posedge clk or posedge reset)
    begin
        if(reset)
            count<=0;
        else if(!inhibit)
        begin
            if(count==9)
                count<=0;
            else
                count<=count+1;
        end
    end
    assign q=10'b0000_0000_01<<count;
    assign cout=!(count<9);
endmodule
