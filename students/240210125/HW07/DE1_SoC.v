`timescale 1ns / 1ps
module DE1_SoC(CLOCK_50, SW, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
    input CLOCK_50; input [9:0] SW;
    input [3:0] KEY_N; output [9:0] LEDR;
    output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;
    wire rst, key_pulse, cout, clk_1hz, clk_2hz;
    wire [9:0] q; wire [3:0] gear; wire a, b, c, d, e, f, g;
    reg key_r;
    initial key_r = 1'b1;
    always @(posedge CLOCK_50 or posedge rst)
        if (rst) key_r <= 1'b1;
        else key_r <= KEY_N[0];
    assign rst = ~KEY_N[3];
    assign key_pulse = key_r & ~KEY_N[0];
    assign gear = q[1] ? 4'd1 : (q[2] ? 4'd2 : 4'd0);
    clk_gen_o u_clk_gen(CLOCK_50, rst, clk_1hz, clk_2hz);
    defparam u_clk_gen.CNT_1HZ = 1562499, u_clk_gen.CNT_2HZ = 781249;
    cd4017 u_cd4017(key_pulse, rst | q[3], 1'b0, cout, q);
    cd4511 u_cd4511(gear[3], gear[2], gear[1], gear[0], a, b, c, d, e, f, g);
    assign HEX0_N = ~{g, f, e, d, c, b, a};
    assign {HEX5_N, HEX4_N, HEX3_N, HEX2_N, HEX1_N} = {35{1'b1}};
    assign LEDR = {9'b0, (gear == 4'd0) ? 1'b0 : ((gear == 4'd1) ? clk_1hz : clk_2hz)};
endmodule