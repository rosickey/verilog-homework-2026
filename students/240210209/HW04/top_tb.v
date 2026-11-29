module top_tb;
	wire [15:0] zq_a = 16'd100;
	wire [7:0] zkb_a = 8'd50;
	wire [15:0] zq_b = 16'd200;
	wire [7:0] zkb_b = 8'd25;
	wire [15:0] zq_c = 16'd400;
	wire [7:0] zkb_c = 8'd75;
	wire clk_a;
	wire clk_b;
	wire clk_c;

	clk_gen_o u_a(zkb_a, zq_a, clk_a);
	clk_gen_o u_b(zkb_b, zq_b, clk_b);
	clk_gen_o u_c(zkb_c, zq_c, clk_c);

	initial
	begin
		$dumpfile("report.vcd");
		$dumpvars;
		#1000 $finish;
	end
endmodule
