`timescale 1ns/1ns

module top_tb;
	reg [7:0] zkb1;
	reg [7:0] zq1;
	reg [7:0] zkb2;
	reg [7:0] zq2;
	wire clk1;
	wire clk2;

	clk_gen_o u_clk1(zkb1, zq1, clk1);
	clk_gen_o u_clk2(zkb2, zq2, clk2);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0, top_tb);

		zkb1 = 8'd50;
		zq1 = 8'd20;
		zkb2 = 8'd25;
		zq2 = 8'd40;

		#400;
		$finish;
	end
endmodule
