module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N);
input CLOCK_500Hz;
input [3:0] KEY_N;
output [9:0] LEDR;
output [6:0] HEX0_N, HEX1_N, HEX2_N, HEX3_N, HEX4_N, HEX5_N;

reg [4:0] rst_cnt = 5'd0;
always @(posedge CLOCK_500Hz) if(!rst_cnt[4]) rst_cnt <= rst_cnt + 1'b1;

wire [9:0] Q;
wire [6:0] SEG;
wire CLK1, CLK2;
wire MR = Q[3] | (rst_cnt[3] & ~rst_cnt[4]);

CD4017 u_CD4017(~KEY_N[0], MR, Q);
CD4511 u_CD4511(Q[1] ? 4'd1 : Q[2] ? 4'd2 : 4'd0, SEG);
CLK_GEN_O #(25'd249, 25'd124) u_CLK(CLOCK_500Hz, rst_cnt[4], CLK1, CLK2);

assign HEX0_N = ~SEG;
assign {HEX5_N, HEX4_N, HEX3_N, HEX2_N, HEX1_N} = {5{7'h7F}};
assign LEDR = {9'd0, Q[1] ? CLK1 : Q[2] ? CLK2 : 1'b0};

endmodule
