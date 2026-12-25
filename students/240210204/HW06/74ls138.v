module decode3_8(G1,G2A,G2B,A2,A1,A0,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
input G1,G2A,G2B,A2,A1,A0;
output Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
reg Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
always @(G1 or G2A or G2B or A2 or A1 or A0)
	begin
		if(G1 && !G2A && !G2B)
        begin
	case({A2,A1,A0})
3'b000: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111110;
3'b001: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111101;            
3'b010: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111011;            
3'b011: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11110111;           
3'b100: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11101111;         
3'b101: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11011111;            
3'b110: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b10111111;         
3'b111: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b01111111;         
default:{Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111111;           
		endcase
	end
		else
	begin
			{Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111111;
		end
	end
endmodule