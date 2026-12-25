`timescale 1ns/1ps

module DE1_SoC(CLOCK_500Hz,KEY,LEDR,HEX0);
	input CLOCK_500Hz;
	input [3:0] KEY;
	output [9:0] LEDR;
	output [6:0] HEX0;

	reg [5:0] key_buf=6'b000000;
	reg key_down=1'b0;
	wire press,cout,blink;
	wire [9:0] q;
	wire [8:0] zq;
	wire a,b,c,d,e,f,g;

	always@(posedge CLOCK_500Hz)
	begin
		key_buf<={key_buf[4:0],~KEY[0]};
		if(&key_buf[5:2])
			key_down<=1'b1;
		else if(~|key_buf[5:2])
			key_down<=1'b0;
	end
	assign press=(&key_buf[5:2]) & ~key_down;

	cd4017 #(4'd2) u_count(CLOCK_500Hz,1'b0,~press,cout,q);
	cd4511 u_disp(q[1],q[2],1'b0,1'b0,a,b,c,d,e,f,g);
	assign HEX0=~{g,f,e,d,c,b,a};

	assign zq=q[2] ? 9'd250 : 9'd500;
	clk_gen u_clk(blink,7'd50,zq,CLOCK_500Hz,press);
	assign LEDR={9'b0,(q[1] | q[2]) & blink};
endmodule
