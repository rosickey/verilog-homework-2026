`timescale 1ns/1ps
module DE1_SoC(KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N,
               HEX3_N, HEX4_N, HEX5_N);
    input [3:0] KEY_N; output [9:0] LEDR;
    output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N,
                 HEX4_N, HEX5_N;
    reg [1:0] div; reg por;
    wire clk4, key_clk, rst, cout;
    wire [9:0] q; wire a, b, c, d, e, f, g;
    initial begin
        div = 2'd0; por = 1'b0;
        #1 por = 1'b1; #10 por = 1'b0; end
    always @(posedge clk4) div <= div + 2'd1;
    assign key_clk = ~KEY_N[0]; assign rst = por | q[3];
    clk_gen_o u_clk_gen_o(8'd50, 8'd250, clk4);
    cd4017 u_cd4017(key_clk, rst, 1'b0, cout, q);
    cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0,
                    a, b, c, d, e, f, g);
    assign HEX0_N = ~{g, f, e, d, c, b, a};
    assign {HEX5_N, HEX4_N, HEX3_N,
            HEX2_N, HEX1_N} = {35{1'b1}};
    assign LEDR = {9'b0,
        q[1] ? div[1] : q[2] ? div[0] : 1'b0};
endmodule