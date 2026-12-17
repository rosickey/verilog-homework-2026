module ls138 (G1,G2A,G2B,A,B,C,Y);
	input G1,G2A,G2B,A,B,C;
	output [7:0] Y;
	reg [7:0] Y;
	always @ (G1 or G2A or G2B or A or B or C)
	begin 
		if((G1==1) && (G2A==0) && (G2B==0))
		begin 
			case({C,B,A})
				3'b000:Y=8'b1111_1110;
				3'b001:Y=8'b1111_1101;
				3'b010:Y=8'b1111_1011;
				3'b011:Y=8'b1111_0111;
				3'b100:Y=8'b1110_1111;
				3'b101:Y=8'b1101_1111;
				3'b110:Y=8'b1011_1111;
				3'b111:Y=8'b0111_1111;
				default:Y=8'bx;
		endcase
	end
		else
			begin 
				Y=8'b1111_1111;
			end
	end
endmodule
	
			
	



		