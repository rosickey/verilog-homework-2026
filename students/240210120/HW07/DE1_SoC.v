module DE1_SoC(CLOCK_500hz,KEY_N,LEDR,HEX0_N);
input CLOCK_500hz;
input [3:0] KEY_N;
output [9:0] LEDR;
output [6:0] HEX0_N;
wire c1,c2,q0,q1,q2;
wire [3:0] d;
wire [6:0] s;
reg k1,k2;
always @(posedge CLOCK_500hz) begin
  k1<=~KEY_N[0]; k2<=k1;
end
wire kp=k1&~k2;
clk_gen_o u0(CLOCK_500hz,c1,c2);
cd4017 u1(kp,1'b0,q0,q1,q2);
assign d=q1?4'd1:q2?4'd2:4'd0;
cd4511 u2(1'b1,1'b1,1'b0,d,s);
assign HEX0_N=~s;
assign LEDR={9'b0,q1?c1:q2?c2:1'b0};
endmodule
