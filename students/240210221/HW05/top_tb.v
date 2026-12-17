`timescale 1ns/1ns

module top_tb;
	reg A,B,C,D;
	reg LE,BL,LT;
	wire a,b,c,d,e,f,g;

	cd4511 u_cd4511(A,B,C,D,LE,BL,LT,a,b,c,d,e,f,g);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0,top_tb);

		LT = 1'b1;
		BL = 1'b1;
		LE = 1'b0;
		{D,C,B,A} = 4'd0;

		#100;
		repeat (15)
		begin
			{D,C,B,A} = {D,C,B,A} + 4'd1;
			#100;
		end

		{D,C,B,A} = 4'd3;
		#100;

		LE = 1'b1;
		#100;
		{D,C,B,A} = 4'd8;
		#100;

		LE = 1'b0;
		#100;

		BL = 1'b0;
		#100;
		BL = 1'b1;
		#100;

		LT = 1'b0;
		#100;
		LT = 1'b1;
		#100;

		$finish;
	end
endmodule
