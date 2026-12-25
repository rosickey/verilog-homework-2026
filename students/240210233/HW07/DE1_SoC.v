`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// 课程：数字集成电路EDA技术
// 作业：HW07  一个按键换挡的 LED 闪烁器
// 学号：240210233    姓名：李俊杰
// 说明：KEY0 复位，KEY1 每按一次档位加一，数码管循环显示 0-1-2；
//       0 档 LED 熄灭，1 档 1 Hz 闪烁，2 档 2 Hz 闪烁。
//////////////////////////////////////////////////////////////////////////////////

module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,      // 按键低有效
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,     // 数码管低有效
    output wire [6:0]  HEX1_N,
    output wire [6:0]  HEX2_N,
    output wire [6:0]  HEX3_N,
    output wire [6:0]  HEX4_N,
    output wire [6:0]  HEX5_N
);

    wire        clk_1hz;
    wire        clk_2hz;
    wire        btn;
    wire        rst;
    wire        clr;
    wire        cout;
    wire [9:0]  q;
    wire [1:0]  gear;
    wire [6:0]  seg;

    // 两路可编程激励源：1 s 与 0.5 s 周期
    clk_gen_o #(1_000_000_000, 50) u_clk_1hz (clk_1hz);
    clk_gen_o #(  500_000_000, 50) u_clk_2hz (clk_2hz);

    // KEY1 按下产生一个计数脉冲，KEY0 作复位
    assign btn = ~KEY_N[1];
    assign rst = ~KEY_N[0];

    // 计到 4 时反馈清零，档位在 0-1-2 之间循环
    assign clr  = rst | q[3];
    assign gear = {q[2], q[1]};

    cd4017 u_counter (
        btn, clr, 1'b0,
        cout, q
    );

    // 0 档两路都断开，LED 熄灭；1 档取 1 Hz；2 档取 2 Hz
    assign LEDR[0]  = (q[1] & clk_1hz) | (q[2] & clk_2hz);
    assign LEDR[9:1] = 9'b0;

    // 档位送数码管译码，BCD 输入取 {D,C,B,A} = {0,0,gear[1],gear[0]}
    cd4511 u_display (
        1'b0, 1'b0, gear[1], gear[0],
        1'b0, 1'b1, 1'b1,
        seg[0], seg[1], seg[2], seg[3], seg[4], seg[5], seg[6]
    );

    // cd4511 高电平点亮，板上数码管低有效，需要取反
    assign HEX0_N = ~seg;
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

endmodule