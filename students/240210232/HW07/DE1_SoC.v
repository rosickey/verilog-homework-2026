`timescale 1ns/1ps

// DE1-SoC 综合测试：一个按键、一个数码管、一个 LED
// 上电数码管显示 0；每按一次按键，状态按 0 -> 1 -> 2 -> 0 循环
// 状态 0：LED 熄灭；状态 1：LED 以 1Hz 闪烁；状态 2：LED 以 2Hz 闪烁
module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;

	wire reset;
	wire press;
	wire cout;
	wire [9:0] q;
	wire a, b, c, d, e, f, g;
	wire clk_1hz;
	wire clk_2hz;

	reg rst;
	reg [1:0] key_sync;
	reg key_stable;
	reg key_prev;
	reg [7:0] db_cnt;

	initial
	begin
		rst = 1'b1;
		key_sync = 2'b00;
		key_stable = 1'b0;
		key_prev = 1'b0;
		db_cnt = 8'd0;
	end

	// 上电复位：板载时钟第一个上升沿后释放
	always @(posedge CLOCK_500Hz)
		rst <= 1'b0;

	// 按键消抖：两级同步，电平连续 10 个时钟一致才认为稳定
	always @(posedge CLOCK_500Hz)
	begin
		key_sync <= {key_sync[0], ~KEY_N[0]};
		if (key_sync[1] != key_stable)
		begin
			if (db_cnt == 8'd9)
			begin
				key_stable <= key_sync[1];
				db_cnt <= 8'd0;
			end
			else
				db_cnt <= db_cnt + 1'b1;
		end
		else
			db_cnt <= 8'd0;
		key_prev <= key_stable;
	end

	// 仅在消抖后的按下瞬间产生一个时钟周期的计数脉冲
	assign press = key_stable & ~key_prev;

	// 用订正的 cd4017 计数：计到 3 时由 q[3] 复位，实现 0->1->2->0 循环
	assign reset = rst | q[3];
	cd4017 u_cd4017(CLOCK_500Hz, reset, ~press, cout, q);

	// 独热码转 BCD：状态 1 时 q[1]=1（BCD=1），状态 2 时 q[2]=1（BCD=2）
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);
	assign HEX0_N = ~{g, f, e, d, c, b, a};

	// 1Hz：500 个时钟一周期；2Hz：250 个时钟一周期；均为 50% 占空比
	clk_gen_o u_clk_1hz(clk_1hz, CLOCK_500Hz, 7'd50, 10'd500);
	clk_gen_o u_clk_2hz(clk_2hz, CLOCK_500Hz, 7'd50, 10'd250);

	assign LEDR[0] = q[1] ? clk_1hz : (q[2] ? clk_2hz : 1'b0);
	assign LEDR[9:1] = 9'b000000000;
endmodule
