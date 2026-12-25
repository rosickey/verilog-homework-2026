module DE1SoC (CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
   input CLOCK_500Hz;      
   input [3:0] KEY_N;      
   output [9:0] LEDR;      
   output [6:0] HEX0_N;     
   	 wire [9:0] q;
   	 wire cout, clk_1hz, clk_2hz;
   	 wire a, b, c, d, e, f, g;
    	wire [3:0] bcd = q[2] ? 4'd1 : (q[3] ? 4'd2 : 4'd0);  /
   	  reg [1:0] init_cnt = 2'd0;
   	 always @(posedge CLOCK_500Hz)
        if (init_cnt < 2'd2) init_cnt <= init_cnt + 1'b1;
       cd4017 u_key(KEY_N[0], (init_cnt < 2'd2) | q[4], 1'b0, cout, q);
 	   clk_gen_o u_clk(CLOCK_500Hz, clk_1hz, clk_2hz);
  	  cd4511 u_4511(bcd[3], bcd[2], bcd[1], bcd[0], a, b, c, d, e, f, g);
   	 assign HEX0_N = ~{g, f, e, d, c, b, a};            
   	 assign LEDR = {9'd0, (q[2] & clk_1hz) | (q[3] & clk_2hz)};
endmodule