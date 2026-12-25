module top_tb;
	reg A;
	reg B;
	reg C;
	reg G1;
	reg G2A;
	reg G2B;
	wire y0;
	wire y1;
	wire y2;
	wire y3;
	wire y4;
	wire y5;
	wire y6;
	wire y7;
	wire [2:0] abc;

	ls138 u_ls138(A,B,C,G1,G2A,G2B,y0,y1,y2,y3,y4,y5,y6,y7);
	assign abc={C,B,A};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars();
		G1=1;
		G2A=0;
		G2B=0;
		{C,B,A}=3'd0;
		#100 {C,B,A}=3'd1;
		#100 {C,B,A}=3'd2;
		#100 {C,B,A}=3'd3;
		#100 {C,B,A}=3'd4;
		#100 {C,B,A}=3'd5;
		#100 {C,B,A}=3'd6;
		#100 {C,B,A}=3'd7;
		#100 {C,B,A}=3'd0;
		G1=0;
		#100 G1=1;
		G2A=1;
		#100 G2A=0;
		G2B=1;
		#100 $finish();
	end
endmodule
