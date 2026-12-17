module cd4511(A,B,C,D,a,b,c,d,e,f,g);
	input A,B,C,D;            
	output a,b,c,d,e,f,g;          
	wire [3:0] bcd;
	reg  [6:0] seg;               
	assign bcd = {A,B,C,D};
	always @(bcd) begin
		case (bcd)
			4'h0: seg = 7'b111_1110;
			4'h1: seg = 7'b011_0000;
			4'h2: seg = 7'b110_1101;
			4'h3: seg = 7'b111_1001;
			4'h4: seg = 7'b011_0011;
			4'h5: seg = 7'b101_1011;
			4'h6: seg = 7'b101_1111;
			4'h7: seg = 7'b111_0000;
			4'h8: seg = 7'b111_1111;
			4'h9: seg = 7'b111_1011;
			default: seg = 7'b000_0000;
		endcase
	end
	assign {a,b,c,d,e,f,g} = seg;
endmodule
