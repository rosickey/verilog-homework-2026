module top_tb;
	reg G1,G2A_n,G2B_n;
	reg C,B,A;
	wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;

	ls138 u_ls138(G1,G2A_n,G2B_n,C,B,A,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		G1=1; G2A_n=0; G2B_n=0;
		{C,B,A}=3'b000; #20;
		{C,B,A}=3'b001; #20;
		{C,B,A}=3'b010; #20;
		{C,B,A}=3'b011; #20;
		{C,B,A}=3'b100; #20;
		{C,B,A}=3'b101; #20;
		{C,B,A}=3'b110; #20;
		{C,B,A}=3'b111; #20;
		G1=0; #20;
		G1=1; G2A_n=1; #20;
		$finish;
	end
endmodule
