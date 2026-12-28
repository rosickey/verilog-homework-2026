`timescale 1ns/1ps
module cd4511(D,C,B,A,a,b,c,d,e,f,g);
	input D,C,B,A;
	output a,b,c,d,e,f,g;
	reg a,b,c,d,e,f,g;
	always@(D or C or B or A)
		case({D,C,B,A})
			4'b0000: {a,b,c,d,e,f,g}=7'b1111110;
			4'b0001: {a,b,c,d,e,f,g}=7'b0110000;
			4'b0010: {a,b,c,d,e,f,g}=7'b1101101;
			default: {a,b,c,d,e,f,g}=7'b1111111;
		endcase
endmodule
