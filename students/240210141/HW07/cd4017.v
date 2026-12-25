module cd4017(clk,reset,inhibit,cout,q);
input clk,reset,inhibit;
output cout;
output [9:0] q;
reg [3:0] count;
always@(posedge clk or posedge reset)
if(reset) count<=0;
else if(!inhibit) count<=(count==9)?0:count+1;
assign q=10'b0000_0000_01<<count;
assign cout=!(count<9);
endmodule