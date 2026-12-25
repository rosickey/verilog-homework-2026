module clk_gen_o(clk_in,c1,c2);
input clk_in;
output c1,c2;
reg c1,c2;
reg [8:0] n1;
reg [7:0] n2;
initial begin n1=0;n2=0;c1=0;c2=0; end
always @(posedge clk_in)
if(n1==249) begin n1=0;c1=~c1; end else n1=n1+1;
always @(posedge clk_in)
if(n2==124) begin n2=0;c2=~c2; end else n2=n2+1;
endmodule
