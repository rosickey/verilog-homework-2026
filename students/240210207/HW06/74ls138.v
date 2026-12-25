module decoder3_8(Y,C,B,A,G1,G2A,G2B);
output [7:0]Y;
input C,B,A;
input G1,G2A,G2B;
reg[7:0]Y;
always@(C or B or A or G1 or G2A or G2B)
begin
	if((G1==1)&&(G2A==0)&&(G2B==0))
	begin
		case({C,B,A})
			3'd0:Y=8'b11111110;
			3'd1:Y=8'b11111101;
			3'd2:Y=8'b11111011;
			3'd3:Y=8'b11110111;
			3'd4:Y=8'b11101111;
			3'd5:Y=8'b11011111;
			3'd6:Y=8'b10111111;
			3'd7:Y=8'b01111111;
			default:Y=8'bx;
		endcase
	end
	else
	begin
		Y=8'b11111111;
	end
end
endmodule