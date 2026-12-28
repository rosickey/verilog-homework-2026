module DE1_SoC(CLOCK_500Hz, KEY_N, LEDR, HEX0_N);
	input CLOCK_500Hz;
	input [3:0] KEY_N;
	output [9:0] LEDR;
	output [6:0] HEX0_N;

	reg [3:0] por = 4'd0;
	reg key_s0 = 1'b1;
	reg key_s1 = 1'b1;
	reg key_db = 1'b1;
	reg key_d = 1'b1;
	reg [3:0] db_cnt = 4'd0;

	wire key_press;
	wire [9:0] q;
	wire cout;
	wire clk_1hz;
	wire clk_2hz;
	wire a,b,c,d,e,f,g;

	// 上电复位：前 16 个 500Hz 周期保持复位
	always @(posedge CLOCK_500Hz)
	begin
		if (por != 4'hf)
			por <= por + 1'b1;
	end

	// 按键同步与消抖（KEY_N[0] 按下为 0）
	always @(posedge CLOCK_500Hz)
	begin
		key_s0 <= KEY_N[0];
		key_s1 <= key_s0;
		if (key_db != key_s1)
		begin
			if (db_cnt == 4'd3)
			begin
				key_db <= key_s1;
				db_cnt <= 4'd0;
			end
			else
				db_cnt <= db_cnt + 1'b1;
		end
		else
			db_cnt <= 4'd0;
	end

	always @(posedge CLOCK_500Hz)
		key_d <= key_db;

	// 按下瞬间产生一个时钟周期的高脉冲
	assign key_press = key_d & ~key_db;

	// CD4017：按一次步进一档，q[3] 反馈复位实现 0 -> 1 -> 2 -> 0
	cd4017 u_cd4017(CLOCK_500Hz, (por != 4'hf) | q[3], ~key_press, cout, q);

	// CD4511：q[1] 对应档位 1（BCD=1），q[2] 对应档位 2（BCD=2）
	cd4511 u_cd4511(q[1], q[2], 1'b0, 1'b0, a,b,c,d,e,f,g);

	// 500Hz 分频：250+250 得 1Hz，125+125 得 2Hz
	clk_gen_o #(250,250) u_clk_1hz(CLOCK_500Hz, clk_1hz);
	clk_gen_o #(125,125) u_clk_2hz(CLOCK_500Hz, clk_2hz);

	// 数码管低电平点亮
	assign HEX0_N = ~{g,f,e,d,c,b,a};

	// 档位 0 熄灭；1 以 1Hz 闪烁；2 以 2Hz 闪烁
	assign LEDR[0] = (q[1] & clk_1hz) | (q[2] & clk_2hz);
	assign LEDR[9:1] = 9'b0;
endmodule
