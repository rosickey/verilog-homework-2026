module cd4511(bcd,le,bi_n,lt_n,seg);
	input [3:0] bcd;
	input le;
	input bi_n;
	input lt_n;
	output reg [6:0] seg;
	reg [3:0] bcd_latch;

	// LE = 0: transparent; LE = 1: hold the last BCD value.
	always@(le or bcd)
	begin
		if(!le)
			bcd_latch <= bcd;
	end

	// LT has priority over BI. Invalid BCD codes 10-15 blank the display.
	always@(*)
	begin
		if(!lt_n)
			seg = 7'b1111111;
		else if(!bi_n)
			seg = 7'b0000000;
		else
		begin
			case(bcd_latch)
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
	end
endmodule
