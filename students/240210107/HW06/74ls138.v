module _74ls138(A,B,C,G1,G2A,G2B,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
	input A,B,C;                  
	input G1,G2A,G2B;                
	output Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7; 
	wire [2:0] sel;
	wire en;
	reg  [7:0] y;                  
	assign sel = {C,B,A};
	assign en = G1 & ~G2A & ~G2B;
	always @(sel or en) begin
		if (en) begin
			case (sel)
				3'h0: y = 8'b1111_1110;
				3'h1: y = 8'b1111_1101;
				3'h2: y = 8'b1111_1011;
				3'h3: y = 8'b1111_0111;
				3'h4: y = 8'b1110_1111;
				3'h5: y = 8'b1101_1111;
				3'h6: y = 8'b1011_1111;
				3'h7: y = 8'b0111_1111;
				default: y = 8'b1111_1111;
			endcase
		end
		else y = 8'b1111_1111;
	end
	assign {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = y;
endmodule
