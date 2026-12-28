`timescale 1ms/1ms
module DE1_SoC(KEY_N,LEDR,HEX0_N);
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;

	reg por;
	wire cout;
	wire clk_1hz;
	wire clk_2hz;
	wire [9:0] q;
	wire [6:0] seg;

	// 上电复位
	initial
	begin
		por=1'b1;
		#1 por=1'b0;
	end

	// KEY0 低有效，按下时 ~KEY_N[0] 产生上升沿；
	// q3 译码反馈复位，使计数在 0->1->2 后回到 0
	cd4017 u_cd4017(~KEY_N[0], por|q[3], 1'b0, cout, q);

	// zq 为周期(ms)，zkb 为占空比：1000ms 为 1Hz，500ms 为 2Hz
	clk_gen_o u_clk_1hz(8'd50, 16'd1000, clk_1hz);
	clk_gen_o u_clk_2hz(8'd50, 16'd500, clk_2hz);

	// 独热码 q[1]、q[2] 作为 BCD 低位，送 CD4511 译码
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0,
		seg[0], seg[1], seg[2], seg[3], seg[4], seg[5], seg[6]);

	// 数码管低有效，段序 HEX0_N[6:0]={g,f,e,d,c,b,a}
	assign HEX0_N=~seg;

	// 状态0熄灭；状态1输出1Hz；状态2输出2Hz
	assign LEDR={9'b000000000, q[1] ? clk_1hz : (q[2] ? clk_2hz : 1'b0)};
endmodule
