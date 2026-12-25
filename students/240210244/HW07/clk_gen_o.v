module CLK_GEN_O(CLOCK_50, clk_1hz, clk_2hz);
 input CLOCK_50;
 output reg clk_1hz;
 output reg clk_2hz;
 reg [24:0] div1;
 reg [24:0] div2;
 initial begin
     div1 = 0;
     div2 = 0;
     clk_1hz = 0;
     clk_2hz = 0;
 end
 always @(posedge CLOCK_50) begin
     if(div1 == 24_9999) begin
         div1 <= 0;
         clk_1hz <= ~clk_1hz;
     end else begin
         div1 <= div1 + 1;
     end
 end
 always @(posedge CLOCK_50) begin
     if(div2 == 12_4999) begin
         div2 <= 0;
         clk_2hz <= ~clk_2hz;
     end else begin
         div2 <= div2 + 1;
     end
 end
 endmodule