module ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	input A, B, C;
	input G1, G2A, G2B;
	output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	reg[7:0] y;

	always@(A or B or C or G1 or G2A or G2B)
	begin
		if(G1 && !G2A && !G2B)
			y = ~(8'b10000000 >> {C, B, A});
		else
			y = 8'b11111111;
	end

	assign {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = y;
endmodule
