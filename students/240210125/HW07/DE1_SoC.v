`timescale 1ns / 1ps
module DE1_SoC(CLOCK_50, SW, KEY_N, LEDR,
               HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
    input CLOCK_50;
    input [9:0] SW;
    input [3:0] KEY_N;
    output [9:0] LEDR;
    output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;

    wire rst;
    assign rst = ~KEY_N[3];

    wire clk_1hz, clk_2hz;
    clk_gen_o u_clk_gen(CLOCK_50, rst, clk_1hz, clk_2hz);
    defparam u_clk_gen.CNT_1HZ = 1562499;
    defparam u_clk_gen.CNT_2HZ = 781249;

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

    wire [9:0] q;
    wire cout;
    wire rst_cnt;
    assign rst_cnt = rst | q[3];

    cd4017 u_cd4017(key_pulse, rst_cnt, 1'b0, cout, q);

    reg [3:0] gear;

    always @(q[2] or q[1] or q[0])
    begin
        case({q[2], q[1], q[0]})
            3'b001: gear = 4'd0;
            3'b010: gear = 4'd1;
            3'b100: gear = 4'd2;
            default: gear = 4'd0;
        endcase
    end

    wire a, b, c, d, e, f, g;
    cd4511 u_cd4511(gear[3], gear[2], gear[1], gear[0], a, b, c, d, e, f, g);

    assign HEX0_N = ~{g, f, e, d, c, b, a};
    assign HEX1_N = 7'b1111111;
    assign HEX2_N = 7'b1111111;
    assign HEX3_N = 7'b1111111;
    assign HEX4_N = 7'b1111111;
    assign HEX5_N = 7'b1111111;

    assign LEDR[0] = (gear == 4'd0) ? 1'b0 : ((gear == 4'd1) ? clk_1hz : clk_2hz);
    assign LEDR[9:1] = 9'b000000000;
endmodule