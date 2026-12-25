// HW07 综合测试：一个按键、一个数码管、一个 LED
// 每按一次按键，数码管循环显示 0 -> 1 -> 2 -> 0
// 数字为 0 时 LED 熄灭；为 1 时 LED 以 1Hz 闪烁；为 2 时以 2Hz 闪烁
module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;

	reg [3:0] por;
	reg key_d;
	wire press;
	wire rst_cnt;
	wire cout;
	wire [9:0] q;
	wire clk_1hz;
	wire clk_2hz;
	wire a, b, c, d, e, f, g;
	wire led;

	initial
	begin
		por = 4'd0;
		key_d = 1'b1;
	end

	always @(posedge CLOCK_500Hz)
	begin
		if (por != 4'hf)
			por <= por + 1'b1;
	end

	always @(posedge CLOCK_500Hz)
		key_d <= KEY_N[0];

	// 按键按下瞬间产生一个时钟周期的高脉冲
	assign press = key_d & ~KEY_N[0];

	// 上电期间复位，计数到 3 时 q[3] 反馈复位，使循环为 0-1-2
	assign rst_cnt = (por != 4'hf) | q[3];

	cd4017 u_cd4017 (CLOCK_500Hz, rst_cnt, ~press, cout, q);

	// 用 q[1]、q[2] 作为 BCD 的 A、B 输入，对应显示 1、2；其余为 0
	cd4511 u_cd4511 (q[1], q[2], 1'b0, 1'b0, a, b, c, d, e, f, g);

	// 500Hz 分频：HIGH+LOW=500 得 1Hz，HIGH+LOW=250 得 2Hz
	clk_gen_o #(250, 250) u_clk_1hz (CLOCK_500Hz, clk_1hz);
	clk_gen_o #(125, 125) u_clk_2hz (CLOCK_500Hz, clk_2hz);

	// HDLBoard 默认板的七段数码管为低电平点亮
	assign HEX0_N = ~{g, f, e, d, c, b, a};

	// 0：熄灭；1：1Hz 闪烁；2：2Hz 闪烁
	assign led = (q[1] & clk_1hz) | (q[2] & clk_2hz);
	assign LEDR = {9'b0, led};
endmodule
