`timescale 1ns/1ps

module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	wire [2:0] addr;
	wire [7:0] y;
	integer i;

	assign addr = {C, B, A};
	assign y = {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0};

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);

		G1 = 1'b1;
		G2A = 1'b0;
		G2B = 1'b0;
		{C, B, A} = 3'd0;

		for(i = 0; i < 8; i = i + 1)
		begin
			{C, B, A} = i[2:0];
			#20;
		end

		{C, B, A} = 3'd0;
		#20;

		G1 = 1'b0;
		#20;
		G1 = 1'b1;
		#20;

		G2A = 1'b1;
		#20;
		G2A = 1'b0;
		#20;

		G2B = 1'b1;
		#20;
		G2B = 1'b0;
		#20;

		{C, B, A} = 3'd3;
		#20;

		$finish;
	end

	initial
		$monitor("time=%0t addr=%0d G1=%b G2A=%b G2B=%b y=%b", $time, addr, G1, G2A, G2B, y);
endmodule
