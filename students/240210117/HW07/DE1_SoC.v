`timescale 1ns / 1ps
// 240210117 乐奕子豪  HW07 : 按键切 0/1/2, 数码管显示, LED 1Hz/2Hz 闪烁
module DE1_SoC(KEY_N, LEDR, HEX0_N);
    input  [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N;
    reg  rst = 1'b0;
    initial begin #10 rst = 1'b1; #10 rst = 1'b0; end
    wire [9:0] q;
    wire clk1, clk2, co;
    wire sa, sb, sc, sd, se, sf, sg;
    clk_gen_o #(1000000000, 50) u1(clk1);
    clk_gen_o #(500000000, 50)  u2(clk2);
    cd4017 u3(~KEY_N[0], q[3] | rst, 1'b0, co, q);
    cd4511 u4(q[1], q[2], 1'b0, 1'b0, sa, sb, sc, sd, se, sf, sg);
    assign HEX0_N = ~{sg, sf, se, sd, sc, sb, sa};
    assign LEDR = {9'b0, (q[1] & clk1) | (q[2] & clk2)};
endmodule
