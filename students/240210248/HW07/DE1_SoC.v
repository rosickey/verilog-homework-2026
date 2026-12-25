// DE1_SoC.v
// 第七次作业综合测试：按键控制数码管循环显示 0-1-2
// 0：LED 熄灭；1：LED 以 1Hz 闪烁；2：LED 以 2Hz 闪烁
`timescale 1ns/1ps

module DE1_SoC(CLOCK_500Hz, KEY, LEDR, HEX0);

    input        CLOCK_500Hz;           // 仿真用 500Hz 时钟
    input  [3:0] KEY;                   // 按键输入，低电平有效
    output [9:0] LEDR;                  // LED 输出，高电平点亮
    output [6:0] HEX0;                  // 七段数码管，低电平点亮

    reg         key_sync0 = 1'b1;       // 按键同步第一级
    reg         key_sync1 = 1'b1;       // 按键同步第二级
    reg  [3:0]  key_hist  = 4'b0000;    // 连续采样历史
    reg         key_down  = 1'b0;       // 消抖后的按下状态
    reg         key_down_d = 1'b0;      // 上一拍按下状态
    reg         init;                   // 上电初始化复位

    wire        press;                  // 单次按键脉冲
    wire        rst;                    // 计数器复位
    wire [9:0]  q;                      // CD4017 十路输出
    wire        cout;                   // CD4017 进位输出
    wire        clk_1hz;                // 1Hz 闪烁时钟
    wire        clk_2hz;                // 2Hz 闪烁时钟
    wire        a, b, c, d, e, f, g;    // 七段输出

    // 按键同步与消抖：连续 4 次采样均为按下才认为按下，连续 4 次释放才认为释放
    always @(posedge CLOCK_500Hz)
    begin
        key_sync0 <= KEY[0];
        key_sync1 <= key_sync0;
        key_hist  <= {key_hist[2:0], ~key_sync1};
        if (key_hist == 4'b1111)
            key_down <= 1'b1;
        else if (key_hist == 4'b0000)
            key_down <= 1'b0;
    end

    always @(posedge CLOCK_500Hz)
        key_down_d <= key_down;

    assign press = key_down & ~key_down_d;  // 上升沿产生一个时钟周期的按键脉冲

    // 上电复位，并用 CD4017 计数 0→1→2→0
    initial
    begin
        init = 1'b0;
        #1   init = 1'b1;
        #1   init = 1'b0;
    end

    assign rst = init | q[3];

    cd4017 u_count(CLOCK_500Hz, rst, ~press, cout, q);

    // 数码管显示：q[1]/q[2] 分别对应 1/2，q[0] 对应 0
    cd4511 u_disp(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

    // 1Hz 和 2Hz 闪烁时钟
    clk_gen_o #(250, 250) u_clk_1hz(CLOCK_500Hz, clk_1hz);
    clk_gen_o #(125, 125) u_clk_2hz(CLOCK_500Hz, clk_2hz);

    assign LEDR = {9'b000000000, (q[1] & clk_1hz) | (q[2] & clk_2hz)};
    assign HEX0 = ~{g, f, e, d, c, b, a};

endmodule
