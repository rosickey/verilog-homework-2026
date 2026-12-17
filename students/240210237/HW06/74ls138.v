module ls138(G1,G2A_n,G2B_n,C,B,A,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
	input G1;
	input G2A_n;
	input G2B_n;
	input C;
	input B;
	input A;
	output reg Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;

	always@(G1 or G2A_n or G2B_n or C or B or A)
	begin
		if(G1 && !G2A_n && !G2B_n)
		begin
			case({C,B,A})
				3'b000: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1110;
				3'b001: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1101;
				3'b010: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1011;
				3'b011: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_0111;
				3'b100: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1110_1111;
				3'b101: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1101_1111;
				3'b110: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1011_1111;
				3'b111: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b0111_1111;
				default: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1111;
			endcase
		end
		else
		begin
			{Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0}=8'b1111_1111;
		end
	end
endmodule
