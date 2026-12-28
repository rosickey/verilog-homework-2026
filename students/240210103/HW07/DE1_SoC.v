// 一个按键(KEY0)、一个数码管(HEX0)、一个 LED(LEDR0)
// 显示 0：LED 不闪；1：1Hz 闪；2：2Hz 闪
module DE1_SoC(CLOCK_500Hz, SW, KEY_N, LEDR,
               HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);

    input        CLOCK_500Hz;
    input  [9:0] SW;
    input  [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N;
    output [6:0] HEX1_N;
    output [6:0] HEX2_N;
    output [6:0] HEX3_N;
    output [6:0] HEX4_N;
    output [6:0] HEX5_N;

    wire        rst_n;
    wire        clk_1hz;
    wire        clk_2hz;
    wire [1:0]  num;
    wire [6:0]  seg0;
    wire        key_in;

    assign rst_n  = 1'b1;
    assign key_in = ~KEY_N[0];

    clk_gen_o u0(CLOCK_500Hz, rst_n, clk_1hz, clk_2hz);
    cd4017    u1(key_in, CLOCK_500Hz, rst_n, num);
    cd4511    u2(num, seg0);

    assign HEX0_N = seg0;
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    assign LEDR[0] = (num == 2'd0) ? 1'b0 :
                     (num == 2'd1) ? clk_1hz : clk_2hz;
    assign LEDR[9:1] = 9'b000000000;

endmodule