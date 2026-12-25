module _74ls138(a,b,c,g1,g2a,g2b,y);
	input a,b,c;
	input g1,g2a,g2b;
	output [7:0] y;
	reg [7:0] y;

	always@(a or b or c or g1 or g2a or g2b)
	begin
		if(g1 && !g2a && !g2b)
		begin
			case({c,b,a})
				3'b000: y = 8'b11111110;
				3'b001: y = 8'b11111101;
				3'b010: y = 8'b11111011;
				3'b011: y = 8'b11110111;
				3'b100: y = 8'b11101111;
				3'b101: y = 8'b11011111;
				3'b110: y = 8'b10111111;
				3'b111: y = 8'b01111111;
			endcase
		end
		else
			y = 8'b11111111;
	end
endmodule
