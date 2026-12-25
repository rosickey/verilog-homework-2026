module top_tb;
	// zq 为方波周期，zkb 为高电平占周期的百分比（占空比）
	// 下面同时例化四个 clk_gen_o，用 2 种周期 × 2 种占空比 交叉验证
	reg [7:0] zq_a;
	reg [7:0] zkb_a;
	reg [7:0] zq_b;
	reg [7:0] zkb_b;
	reg [7:0] zq_c;
	reg [7:0] zkb_c;
	reg [7:0] zq_d;
	reg [7:0] zkb_d;
	wire clk_a;
	wire clk_b;
	wire clk_c;
	wire clk_d;

	clk_gen_o u_clk_a(zkb_a,zq_a,clk_a);
	clk_gen_o u_clk_b(zkb_b,zq_b,clk_b);
	clk_gen_o u_clk_c(zkb_c,zq_c,clk_c);
	clk_gen_o u_clk_d(zkb_d,zq_d,clk_d);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars();
		zq_a  = 8'd20;		// 周期 20
		zkb_a = 8'd50;		// 占空比 50%
		zq_b  = 8'd20;		// 周期 20
		zkb_b = 8'd25;		// 占空比 25%
		zq_c  = 8'd40;		// 周期 40
		zkb_c = 8'd50;		// 占空比 50%
		zq_d  = 8'd40;		// 周期 40
		zkb_d = 8'd25;		// 占空比 25%
		#200 $finish();
	end
endmodule
