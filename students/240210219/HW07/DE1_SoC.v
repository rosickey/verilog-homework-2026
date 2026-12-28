module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;
	
	reg [3:0] por = 4'd0;
	reg key_d = 1'b1;
	wire press;
	wire rst_cnt;
	wire cout;
	wire [9:0] q;
	wire clk_1hz;
	wire clk_2hz;
	wire a,b,c,d,e,f,g;
	wire led;
	
	always @(posedge CLOCK_500Hz)
	begin
		if (por != 4'hf)
			por <= por + 1'b1;
	end
	
	always @(posedge CLOCK_500Hz)
		key_d <= KEY_N[0];
	
	assign press = key_d & ~KEY_N[0];
	
	assign rst_cnt = (por != 4'hf) | q[3];
	
	cd4017 u_cd4017(CLOCK_500Hz, rst_cnt, ~press, cout, q);
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a,b,c,d,e,f,g);
	clk_gen_o #(250,250) u_clk_1hz(CLOCK_500Hz, clk_1hz);
	clk_gen_o #(125,125) u_clk_2hz(CLOCK_500Hz, clk_2hz);
	
	assign HEX0_N = ~{g,f,e,d,c,b,a};
	assign led = (q[1] & clk_1hz) | (q[2] & clk_2hz);
	assign LEDR = {9'b0, led};
endmodule
