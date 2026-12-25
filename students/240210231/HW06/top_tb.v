`timescale 1ns/1ps
module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		// 使能有效，地址 0~7 译码
		G1 = 1'b1; G2A = 1'b0; G2B = 1'b0;
		{C, B, A} = 3'd0; #20;
		{C, B, A} = 3'd1; #20;
		{C, B, A} = 3'd2; #20;
		{C, B, A} = 3'd3; #20;
		{C, B, A} = 3'd4; #20;
		{C, B, A} = 3'd5; #20;
		{C, B, A} = 3'd6; #20;
		{C, B, A} = 3'd7; #20;
		// 使能无效的三种情况，输出应全为高电平
		G1 = 1'b0;             #20;
		G1 = 1'b1; G2A = 1'b1; #20;
		G2A = 1'b0; G2B = 1'b1;#20;
		// 恢复使能有效
		G2B = 1'b0;            #20;
		$finish;
	end
endmodule
