module cd4511(A,B,C,D,LE,BL,LT,a,b,c,d,e,f,g);
	input A,B,C,D,LE,BL,LT;
	output a,b,c,d,e,f,g;

	reg [3:0] latch;
	reg [6:0] seg;

	assign a = seg[6];
	assign b = seg[5];
	assign c = seg[4];
	assign d = seg[3];
	assign e = seg[2];
	assign f = seg[1];
	assign g = seg[0];

	always @(*)
	begin
		if (!LE)
			latch = {D,C,B,A};
	end

	function [6:0] bcd_to_seg;
		input [3:0] bcd;
		begin
			case (bcd)
				4'd0: bcd_to_seg = 7'b1111110;
				4'd1: bcd_to_seg = 7'b0110000;
				4'd2: bcd_to_seg = 7'b1101101;
				4'd3: bcd_to_seg = 7'b1111001;
				4'd4: bcd_to_seg = 7'b0110011;
				4'd5: bcd_to_seg = 7'b1011011;
				4'd6: bcd_to_seg = 7'b1011111;
				4'd7: bcd_to_seg = 7'b1110000;
				4'd8: bcd_to_seg = 7'b1111111;
				4'd9: bcd_to_seg = 7'b1111011;
				default: bcd_to_seg = 7'b0000000;
			endcase
		end
	endfunction

	always @(*)
	begin
		if (!LT)
			seg = 7'b1111111;
		else if (!BL)
			seg = 7'b0000000;
		else if (LE)
			seg = bcd_to_seg(latch);
		else
			seg = bcd_to_seg({D,C,B,A});
	end
endmodule
