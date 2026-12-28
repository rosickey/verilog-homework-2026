`timescale 1ns/1ps
module DE1_SoC(CLOCK_500Hz,KEY,LEDR,HEX0);
input CLOCK_500Hz; input [3:0] KEY;
output [9:0] LEDR; output [6:0] HEX0;
reg rst=1'b1;
wire [9:0] q; wire cout,key_clk,reset,blink; wire [31:0] zq;
wire a,b,c,d,e,f,g;
always @(posedge CLOCK_500Hz) rst<=1'b0;
assign key_clk=~KEY[0]; assign reset=rst|q[3];
assign zq=q[2]?32'd250:32'd500;
cd4017 u_count(key_clk,reset,1'b0,cout,q);
cd4511 u_disp(q[1],q[2],1'b0,1'b0,a,b,c,d,e,f,g);
clk_gen_o u_clk(CLOCK_500Hz,8'd50,zq,blink);
assign LEDR={9'b0,(q[1]|q[2])&blink};
assign HEX0=~{g,f,e,d,c,b,a};
endmodule
