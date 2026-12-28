`timescale 1ns/1ps
module top_tb;
	reg C, B, A;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	ls138 u_ls138(C, B, A, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("hw06.vcd");
		$dumpvars(0, top_tb);

		G1 = 1'b1; G2A = 1'b0; G2B = 1'b0;
		{C, B, A} = 3'd0;	#20;
		{C, B, A} = 3'd1;	#20;
		{C, B, A} = 3'd2;	#20;
		{C, B, A} = 3'd3;	#20;
		{C, B, A} = 3'd4;	#20;
		{C, B, A} = 3'd5;	#20;
		{C, B, A} = 3'd6;	#20;
		{C, B, A} = 3'd7;	#20;

		// 使能端测试：G1 为低，禁止译码
		G1 = 1'b0;			#20;
		// G2A 为高，禁止译码
		G1 = 1'b1; G2A = 1'b1;		#20;
		// G2B 为高，禁止译码
		G2A = 1'b0; G2B = 1'b1;	#20;
		// 恢复使能，地址 5
		G2B = 1'b0; {C, B, A} = 3'd5;	#20;

		$finish;
	end

	initial
	begin
		$monitor("time=%0t, CBA=%b%b%b, G1=%b, G2A=%b, G2B=%b, Y=%b%b%b%b%b%b%b%b",
			$time, C, B, A, G1, G2A, G2B,
			Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	end
endmodule
