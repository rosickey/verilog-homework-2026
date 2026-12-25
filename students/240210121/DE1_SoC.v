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

    wire        reset_n;
    wire        press;
    wire        w_1hz;
    wire        w_2hz;
    wire [1:0]  dig;
    wire [6:0]  seg_line;

    assign reset_n = 1'b1;
    assign press   = ~KEY_N[0];

    clk_gen_o u0(CLOCK_500Hz, reset_n, w_1hz, w_2hz);
    cd4017    u1(press, CLOCK_500Hz, reset_n, dig);
    cd4511    u2(dig, seg_line);

    assign HEX0_N = seg_line;
    assign HEX1_N = 7'h7F;
    assign HEX2_N = 7'h7F;
    assign HEX3_N = 7'h7F;
    assign HEX4_N = 7'h7F;
    assign HEX5_N = 7'h7F;

    assign LEDR[0] = (dig == 2'd0) ? 1'b0 :
                     (dig == 2'd1) ? w_1hz : w_2hz;
    assign LEDR[9:1] = 9'b0;

endmodule