module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	wire[7:0] ybus;
	wire[2:0] abc;
	integer n;

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	assign ybus = {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7};
	assign abc = {C, B, A};

	initial
	begin
		$dumpfile("report");
		$dumpvars(0, top_tb);
		G1 = 1;
		G2A = 0;
		G2B = 0;
		for(n = 0; n < 8; n = n + 1)
		begin
			{C, B, A} = n;
			#50;
		end
		{C, B, A} = 3'd3;
		G1 = 0;
		#50;
		G1 = 1;
		G2A = 1;
		#50;
		G2A = 0;
		G2B = 1;
		#50;
		G2B = 0;
		#50;
		$finish;
	end
endmodule
