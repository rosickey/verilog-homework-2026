module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	integer i;

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("done");
		$dumpvars();

		$display("CBA  G1 G2A G2B  Y0 Y1 Y2 Y3 Y4 Y5 Y6 Y7");
		G1 = 1'b1; G2A = 1'b0; G2B = 1'b0;
		for (i = 0; i < 8; i = i + 1)
		begin
			{C, B, A} = i[2:0];
			#20;
			$display("%b%b%b   %b  %b   %b    %b  %b  %b  %b  %b  %b  %b  %b",
			         C, B, A, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
		end

		G1 = 1'b0;          // 使能无效：G1=0
		#20;
		$display("使能无效(G1=0)        %b  %b  %b  %b  %b  %b  %b  %b", Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

		G1 = 1'b1; G2A = 1'b1;   // 使能无效：G2A=1
		#20;
		$display("使能无效(G2A=1)       %b  %b  %b  %b  %b  %b  %b  %b", Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

		G2A = 1'b0; G2B = 1'b1;  // 使能无效：G2B=1
		#20;
		$display("使能无效(G2B=1)       %b  %b  %b  %b  %b  %b  %b  %b", Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

		#20 $finish;
	end
endmodule
