module top_tb;
	reg A,B,C,G1,G2A,G2B;
	wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
	wire [2:0] sel;
	wire [7:0] y;
	wire en;
	_74ls138 uut(A,B,C,G1,G2A,G2B,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
	assign sel = {C,B,A};
	assign y = {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0};
	assign en = G1 & ~G2A & ~G2B;
	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		$monitor("sel=%b  en=%b  y=%b", sel, en, y);
		G1=1'b1; G2A=1'b0; G2B=1'b0;
		{C,B,A}=3'd0; #100;
		{C,B,A}=3'd1; #100;
		{C,B,A}=3'd2; #100;
		{C,B,A}=3'd3; #100;
		{C,B,A}=3'd4; #100;
		{C,B,A}=3'd5; #100;
		{C,B,A}=3'd6; #100;
		{C,B,A}=3'd7; #100;
		G1=1'b0; #100;
		G1=1'b1; G2A=1'b1; #100;
		G2A=1'b0; G2B=1'b1; #100;
		#100 $finish;
	end
endmodule
