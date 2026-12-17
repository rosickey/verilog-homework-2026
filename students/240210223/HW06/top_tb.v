`timescale 1ns/1ps
// top_tb.v  74LS138 译码器测试：遍历地址 0~7，再分别验证三个使能端失效
module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	wire [7:0] ybus;

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	assign ybus = {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7};

	initial
	begin
		$dumpfile("top_tb.vcd");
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
		G1 = 1'b0;		#20;	// G1 失效，输出应全部为高电平
		G1 = 1'b1; G2A = 1'b1;	#20;	// G2A 失效，输出应全部为高电平
		G2A = 1'b0; G2B = 1'b1;	#20;	// G2B 失效，输出应全部为高电平
		G2B = 1'b0;		#20;	// 恢复使能，译码恢复
		$finish;
	end

	initial
		$monitor("time=%0t CBA=%b%b%b G1=%b G2A=%b G2B=%b Y=%b",
			$time, C, B, A, G1, G2A, G2B, ybus);
endmodule
