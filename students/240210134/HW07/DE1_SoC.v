`timescale 10ms/10ms

module DE1_SoC(CLOCK_50, SW, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
    input CLOCK_50;
    input [9:0] SW;
    input [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;
    reg init_rst;
    wire rst, cout, clk1, clk2;
    wire [9:0] q;
    wire [6:0] seg;
    initial begin init_rst = 1; #2 init_rst = 0; end
    assign rst = init_rst | q[3];
    cd4017 u1(~KEY_N[0], rst, 1'b0, cout, q);
    cd4511 u2(q[1], q[2], 1'b0, 1'b0, seg[0], seg[1], seg[2], seg[3], seg[4], seg[5], seg[6]);
    clk_gen_o u3(8'd50, 8'd100, clk1);
    clk_gen_o u4(8'd25, 8'd50, clk2);
    assign LEDR = {9'b0, (q[1] & clk1) | (q[2] & clk2)};
    assign HEX0_N = ~seg;
    assign {HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N} = {35{1'b1}};
endmodule