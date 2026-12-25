module clk_gen(clk,clk_1hz,clk_2hz);
input clk;
output reg clk_1hz,clk_2hz;
reg [7:0] c1; reg [6:0] c2;
initial begin c1=0; c2=0; clk_1hz=0; clk_2hz=0; end
always@(posedge clk) if(c1==249) begin c1<=0; clk_1hz<=~clk_1hz; end else c1<=c1+1;
always@(posedge clk) if(c2==124) begin c2<=0; clk_2hz<=~clk_2hz; end else c2<=c2+1;
endmodule