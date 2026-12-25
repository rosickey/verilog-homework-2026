module CD4017(CLOCK_50, Button, state);
 input CLOCK_50;
 input Button;
 output reg [3:0] state;
 reg [7:0] key;
 reg pressed;
 initial begin
     state = 0;
     key = 8'hFF;
     pressed = 0;
 end
 always @(posedge CLOCK_50) begin
     key <= {key[6:0], Button};
     if(key == 8'h00 && !pressed) begin
         pressed <= 1;
         if(state == 2)
             state <= 0;
         else
             state <= state + 1;
     end
     if(key == 8'hFF)
         pressed <= 0;
 end
 endmodule