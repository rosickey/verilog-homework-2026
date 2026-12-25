module ls138(A,B,C,G1,G2A,G2B,y0,y1,y2,y3,y4,y5,y6,y7);
	input A,B,C,G1,G2A,G2B;
	output reg y0,y1,y2,y3,y4,y5,y6,y7;

	always@(*)
	begin
		if(G1 && !G2A && !G2B)
		begin
			case({C,B,A})
				3'd0:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b01111111;
				3'd1:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b10111111;
				3'd2:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11011111;
				3'd3:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11101111;
				3'd4:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11110111;
				3'd5:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11111011;
				3'd6:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11111101;
				3'd7:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11111110;
				default:{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11111111;
			endcase
		end
		else
			{y0,y1,y2,y3,y4,y5,y6,y7}=8'b11111111;
	end
endmodule
