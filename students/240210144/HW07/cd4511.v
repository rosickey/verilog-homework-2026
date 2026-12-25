module cd4511(D, C, B, A, LE, LT_N, BI_N, a, b, c, d, e, f, g);
	input D, C, B, A;
	input LE, LT_N, BI_N;
	output a, b, c, d, e, f, g;
	reg[3:0] bcd;
	reg[6:0] seg;

	always@(D or C or B or A or LE)
	begin
		if(!LE)
			bcd = {D, C, B, A};
	end

	always@(bcd)
	begin
		case(bcd)
			4'd0: seg = 7'b1111110;
			4'd1: seg = 7'b0110000;
			4'd2: seg = 7'b1101101;
			4'd3: seg = 7'b1111001;
			4'd4: seg = 7'b0110011;
			4'd5: seg = 7'b1011011;
			4'd6: seg = 7'b1011111;
			4'd7: seg = 7'b1110000;
			4'd8: seg = 7'b1111111;
			4'd9: seg = 7'b1111011;
			default: seg = 7'b0000000;
		endcase
	end

	assign {a, b, c, d, e, f, g} = (!LT_N) ? 7'b1111111 : ((!BI_N) ? 7'b0000000 : seg);
endmodule
