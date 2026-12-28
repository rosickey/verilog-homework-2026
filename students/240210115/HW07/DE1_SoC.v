module DE1_SoC(
	input CLOCK_500Hz,
	input [3:0] KEY,
	output [9:0] LEDR,
	output [6:0] HEX0
);

	// 上电复位：连续 3 个 500Hz 时钟周期保持复位
	reg [1:0] por_cnt;
	wire sys_rst;

	initial
		por_cnt = 2'b00;

	always @(posedge CLOCK_500Hz)
	begin
		if(por_cnt != 2'b11)
			por_cnt <= por_cnt + 1'b1;
	end

	assign sys_rst = (por_cnt != 2'b11);

	// KEY[0] 同步、消抖、下降沿检测（按下为低电平）
	reg key_ff1, key_ff2;
	reg key_db, key_db_d;
	reg [2:0] db_cnt;
	wire key_press;

	always @(posedge CLOCK_500Hz)
	begin
		if(sys_rst)
		begin
			key_ff1 <= 1'b1;
			key_ff2 <= 1'b1;
			key_db <= 1'b1;
			key_db_d <= 1'b1;
			db_cnt <= 3'd0;
		end
		else
		begin
			key_ff1 <= KEY[0];
			key_ff2 <= key_ff1;
			key_db_d <= key_db;
			if(key_ff2 == key_db)
				db_cnt <= 3'd0;
			else if(db_cnt == 3'd3)
			begin
				key_db <= key_ff2;
				db_cnt <= 3'd0;
			end
			else
				db_cnt <= db_cnt + 1'b1;
		end
	end

	assign key_press = key_db_d & ~key_db;

	// CD4017 实现 0 → 1 → 2 → 0 档位循环（Q3 回接异步复位）
	wire [9:0] mode_q;
	wire mode_cout;

	cd4017 u_mode (
		CLOCK_500Hz,
		sys_rst | mode_q[3],
		~key_press,
		mode_cout,
		mode_q
	);

	// 复用旧实验模块 CLK_GEN_O：产生 1Hz、2Hz 方波
	wire clk_1hz;
	wire clk_2hz;

	clk_gen_o #(1000000000, 50) u_clk_1hz (clk_1hz);
	clk_gen_o #(500000000, 50) u_clk_2hz (clk_2hz);

	// 复用旧实验模块 CD4511：档位 0/1/2 作为 BCD 输入
	wire sa, sb, sc, sd, se, sf, sg;

	cd4511 u_cd4511 (
		mode_q[1], mode_q[2], 1'b0, 1'b0,
		sa, sb, sc, sd, se, sf, sg
	);

	// DE1-SoC 的 HEX0 共阳极、低电平点亮，bit0 = 段 a
	assign HEX0 = {~sg, ~sf, ~se, ~sd, ~sc, ~sb, ~sa};

	// 档位 0：LED 熄灭；档位 1：1Hz 闪烁；档位 2：2Hz 闪烁
	assign LEDR[0] = mode_q[1] ? clk_1hz : (mode_q[2] ? clk_2hz : 1'b0);
	assign LEDR[9:1] = 9'b000000000;

endmodule
