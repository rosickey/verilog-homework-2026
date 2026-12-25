`timescale 1ns / 1ps
//==========================================================
// DE1_SoC：数码管档位控制 + LED 闪烁频率调节
//
//   KEY0 -> 档位加 1：0 -> 1 -> 2 -> 0 循环（用 cd4017 计数）
//   HEX0 -> 数码管显示当前档位（用 cd4511 译码）
//   LEDR0-> 档位 0 不亮；档位 1 按 1Hz 闪；档位 2 按 2Hz 闪
//   KEY3 -> 复位，回到档位 0
//
// 三个功能文件分别调用：clk_gen_o.v、cd4017.v、cd4511.v
// 全部采用 Verilog-1995 写法
//==========================================================
module DE1_SoC(CLOCK_50, SW, KEY_N, LEDR,
               HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
    input        CLOCK_50;
    input  [9:0] SW;
    input  [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N;
    output [6:0] HEX1_N;
    output [6:0] HEX2_N;
    output [6:0] HEX3_N;
    output [6:0] HEX4_N;
    output [6:0] HEX5_N;

    // KEY3 低电平有效，作复位用
    wire rst;
    assign rst = ~KEY_N[3];

    //------------------------------------------------------
    // 1. 分频：50MHz -> 1Hz / 2Hz
    //------------------------------------------------------
    wire clk_1hz;
    wire clk_2hz;
    clk_gen_o u_clk_gen(CLOCK_50, rst, clk_1hz, clk_2hz);

    // HDLBoard 里的 iverilog 跑 50MHz 比实时慢约 40 倍，闪烁看不出来，
    // 所以仿真时把分频数缩小 16 倍，眼睛能看清在闪；
    // 真正下载到板子上时把下面两行 defparam 删掉，就是标准的 1Hz / 2Hz
    defparam u_clk_gen.CNT_1HZ = 1562499;
    defparam u_clk_gen.CNT_2HZ = 781249;

    //------------------------------------------------------
    // 2. 按键取下降沿：每按一次 KEY0 产生一个计数脉冲
    //------------------------------------------------------
    reg key_r;

    initial
        key_r = 1'b1;

    always @(posedge CLOCK_50 or posedge rst)
    begin
        if (rst)
            key_r <= 1'b1;
        else
            key_r <= KEY_N[0];
    end

    wire key_pulse;
    assign key_pulse = key_r & ~KEY_N[0];

    //------------------------------------------------------
    // 3. cd4017 计档位：0 -> 1 -> 2 -> 0
    //    数到第 4 个状态(q[3])时立即复位回 q[0]
    //------------------------------------------------------
    wire [9:0] q;
    wire       cout;
    wire       rst_cnt;
    assign rst_cnt = rst | q[3];

    cd4017 u_cd4017(key_pulse, rst_cnt, 1'b0, cout, q);

    //------------------------------------------------------
    // 4. 由 q 得到档位值 0 / 1 / 2
    //------------------------------------------------------
    reg [3:0] gear;

    always @(q[2] or q[1] or q[0])
    begin
        case({q[2], q[1], q[0]})
            3'b001:  gear = 4'd0;
            3'b010:  gear = 4'd1;
            3'b100:  gear = 4'd2;
            default: gear = 4'd0;
        endcase
    end

    //------------------------------------------------------
    // 5. cd4511 译码，用最右边的 HEX0 显示档位
    //------------------------------------------------------
    wire a, b, c, d, e, f, g;
    cd4511 u_cd4511(gear[3], gear[2], gear[1], gear[0], a, b, c, d, e, f, g);

    assign HEX0_N = ~{g, f, e, d, c, b, a};

    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    //------------------------------------------------------
    // 6. LED：档位 0 不亮，档位 1 用 1Hz，档位 2 用 2Hz
    //------------------------------------------------------
    assign LEDR[0]   = (gear == 4'd0) ? 1'b0 :
                       ((gear == 4'd1) ? clk_1hz : clk_2hz);
    assign LEDR[9:1] = 9'b000000000;
endmodule