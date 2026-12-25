module top_tb;
	reg [2:0] a;
	reg g1,g2a,g2b;
	wire [7:0] y;

	_74ls138 u1(a[0],a[1],a[2],g1,g2a,g2b,y);

	initial
	begin
		$dumpfile("report.vcd");
		$dumpvars;
		g1 = 1;
		g2a = 0;
		g2b = 0;
		a = 0;
		#100 a = 1;
		#100 a = 2;
		#100 a = 3;
		#100 a = 4;
		#100 a = 5;
		#100 a = 6;
		#100 a = 7;
		#100 g1 = 0;
		#100 g1 = 1;
		#100 g2a = 1;
		#100 g2a = 0;
		#100 g2b = 1;
		#100 $finish;
	end
endmodule
