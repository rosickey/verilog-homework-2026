`timescale 1ns/1ps
module DE1_SoC (
    input  wire        CLOCK_50,
    input  wire [9:0]  SW,
    input  wire [3:0]  KEY_N,
    output wire [9:0]  LEDR,
    output wire [6:0]  HEX0_N,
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

    clk_gen_o #(1_000_000_000, 50) u_clk_1hz (clk_1hz);
    clk_gen_o #(  500_000_000, 50) u_clk_2hz (clk_2hz);

    assign btn = ~KEY_N[1];
    assign rst = ~KEY_N[0];

    assign clr  = rst | q[3];
    assign gear = {q[2], q[1]};

    cd4017 u_counter (
        btn, clr, 1'b0,
        cout, q
    );

    assign LEDR[0]  = (q[1] & clk_1hz) | (q[2] & clk_2hz);
    assign LEDR[9:1] = 9'b0;

    cd4511 u_display (
        1'b0, 1'b0, gear[1], gear[0],
        1'b0, 1'b1, 1'b1,
        seg[0], seg[1], seg[2], seg[3], seg[4], seg[5], seg[6]
    );

    assign HEX0_N = ~seg;
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

endmodule
