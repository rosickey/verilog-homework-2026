module top_tb;
	reg[7:0] zq1;
	reg[7:0] zkb1;
	wire clk1;
	clk_gen_o u_clk1(zkb1, zq1, clk1);
	reg[7:0] zq2;
	reg[7:0] zkb2;
	wire clk2;
	clk_gen_o u_clk2(zkb2, zq2, clk2);

	initial
	begin
		$dumpfile("report");
		$dumpvars(0, top_tb);
		zq1 = 100;
		zkb1 = 50;
		zq2 = 50;
		zkb2 = 20;
		#500 $finish;
	end
endmodule
