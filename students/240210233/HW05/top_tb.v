`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// 课程：数字集成电路EDA技术
// 作业：HW05  CD4511 功能测试
// 学号：240210233    姓名：李俊杰
// 测试项：0~9 译码、10~15 非法码消隐、LE 锁存、BI_N 消隐、LT_N 灯测试、优先级
//////////////////////////////////////////////////////////////////////////////////

module top_tb;

    reg        clk;
    reg  [3:0] bcd_in;
    reg        le;
    reg        lt_n;
    reg        bi_n;
    wire [6:0] seg;

    // 端口按位置连接
    cd4511 u_cd4511 (
        bcd_in[3], bcd_in[2], bcd_in[1], bcd_in[0],
        le, lt_n, bi_n,
        seg[6], seg[5], seg[4], seg[3], seg[2], seg[1], seg[0]
    );

    // 40ns 周期时钟
    always #20 clk = ~clk;

    initial begin
        clk    = 1'b0;
        bcd_in = 4'd0;
        le     = 1'b0;
        lt_n   = 1'b1;
        bi_n   = 1'b1;
        #20;

        // 测试一：时钟扫描 0~15 两轮，0~9 正常译码，10~15 自动消隐
        repeat (32) begin
            @(posedge clk);
            bcd_in = bcd_in + 4'd1;
        end

        // 测试二：LE 锁存，锁存期间输入继续变化，显示保持不变
        @(posedge clk);
        bcd_in = 4'd3;
        @(posedge clk);
        le     = 1'b1;
        @(posedge clk);
        bcd_in = 4'd8;
        @(posedge clk);
        bcd_in = 4'd6;
        @(posedge clk);
        le     = 1'b0;
        @(posedge clk);
        bcd_in = 4'd5;
        #40;

        // 测试三：BI_N 消隐
        bi_n   = 1'b0;
        #40;
        bi_n   = 1'b1;
        #40;

        // 测试四：LT_N 灯测试
        lt_n   = 1'b0;
        #40;
        lt_n   = 1'b1;
        #40;

        // 测试五：灯测试优先于消隐
        lt_n   = 1'b0;
        bi_n   = 1'b0;
        #40;
        lt_n   = 1'b1;
        bi_n   = 1'b1;
        #40;

        $finish;
    end

endmodule
