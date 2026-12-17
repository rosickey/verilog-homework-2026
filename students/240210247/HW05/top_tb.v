`timescale 1ns/1ps
module top_tb;
	reg A, B, C, D;
	wire a, b, c, d, e, f, g;

	cd4511 u_cd4511(A, B, C, D, a, b, c, d, e, f, g);

	initial
	begin
		$dumpfile("hw05.vcd");
		$dumpvars(0, top_tb);

		{D, C, B, A} = 4'd0;	#100;
		{D, C, B, A} = 4'd1;	#100;
		{D, C, B, A} = 4'd2;	#100;
		{D, C, B, A} = 4'd3;	#100;
		{D, C, B, A} = 4'd4;	#100;
		{D, C, B, A} = 4'd5;	#100;
		{D, C, B, A} = 4'd6;	#100;
		{D, C, B, A} = 4'd7;	#100;
		{D, C, B, A} = 4'd8;	#100;
		{D, C, B, A} = 4'd9;	#100;
		{D, C, B, A} = 4'd10;	#100;
		{D, C, B, A} = 4'd15;	#100;
		$finish;
	end
endmodule
