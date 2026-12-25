module top(key, reset, a, b, c, d, e, f, g, led);
	input key;			// 按键，每按一次状态加 1
	input reset;		// 上电复位，显示 0
	output a, b, c, d, e, f, g;	// 七段数码管段码
	output led;			// LED 闪烁指示
	wire [1:0] q;		// 计数器状态码
	wire clk_1hz;		// 1Hz 闪烁时钟
	wire clk_2hz;		// 2Hz 闪烁时钟
	reg led;

	clk_gen u_clk_gen(clk_1hz, clk_2hz);
	cd4017 u_cd4017(key, reset, q);
	cd4511 u_cd4511(q[0], q[1], 1'b0, 1'b0, a, b, c, d, e, f, g);

	always @(*)
	begin
		case(q)
			2'd0: led = 1'b0;	// 数码管显示 0：LED 不亮
			2'd1: led = clk_1hz;	// 数码管显示 1：LED 以 1Hz 闪烁
			2'd2: led = clk_2hz;	// 数码管显示 2：LED 以 2Hz 闪烁
			default: led = 1'b0;
		endcase
	end
endmodule
