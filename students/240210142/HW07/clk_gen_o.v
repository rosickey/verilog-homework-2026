// clk_gen_o.v
// 由输入时钟 clk_in 产生周期可调的方波（可综合版本，用于 DE1-SoC）
// zq  : 输出方波周期，单位 = clk_in 的时钟周期数（如 50MHz 下 1Hz = 50000000）
// zkb : 高电平占空比，单位 %
module clk_gen_o(clk_in, zkb, zq, clk);
    input clk_in;
    input [7:0] zkb;
    input [31:0] zq;
    output reg clk;
    reg [31:0] cnt;
    wire [63:0] prod;
    wire [31:0] high;

    assign prod = zq * zkb;
    assign high = prod / 100;

    initial
    begin
        clk = 1'b0;
        cnt = 32'd0;
    end

    always @(posedge clk_in)
    begin
        if (cnt >= zq - 1)
            cnt <= 32'd0;
        else
            cnt <= cnt + 1;
        if (cnt < high)
            clk <= 1'b1;
        else
            clk <= 1'b0;
    end
endmodule
