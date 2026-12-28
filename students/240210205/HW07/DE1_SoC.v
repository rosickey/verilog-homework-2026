module DE1_SoC(CLOCK_500Hz, SW, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
    input CLOCK_500Hz; input [9:0] SW; input [3:0] KEY_N;
    output [9:0] LEDR; output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;
    wire rst, btn_in, beat1, beat2; wire [1:0] digit; wire [6:0] segments;
    assign rst = 1'b1; assign btn_in = ~KEY_N[0];
    clk_gen_o u0(CLOCK_500Hz, rst, beat1, beat2);
    cd4017 u1(btn_in, CLOCK_500Hz, rst, digit);
    cd4511 u2(digit, segments);
    assign HEX0_N = segments;
    assign HEX1_N = 7'h7F; assign HEX2_N = 7'h7F; assign HEX3_N = 7'h7F; assign HEX4_N = 7'h7F; assign HEX5_N = 7'h7F;
    assign LEDR[0] = digit[1] ? beat2 : (digit[0] ? beat1 : 1'b0);
    assign LEDR[9:1] = 9'b0;
endmodule
