`timescale 1ns/1ps
module clk_gen_o(clk_in,zkb,zq,clk);
input clk_in;
input [7:0] zkb;
input [31:0] zq;
output reg clk;
reg [31:0] cnt=32'd0,last_zq=32'd0;
wire [31:0] high;
assign high=(zq*zkb)/32'd100;
initial clk=1'b0;
always @(posedge clk_in) begin
    cnt <= (zq!=last_zq || cnt>=zq-1'b1)?32'd0:cnt+1'b1;
    clk <= (zq!=last_zq)?1'b0:(cnt<high);
    last_zq <= zq;
end
endmodule
