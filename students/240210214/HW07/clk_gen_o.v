// 作业7：由在线硬件的 CLOCK_500Hz 产生 LED 所需的 1Hz、2Hz 时钟
// 如改用真实 DE1-SoC 的 CLOCK_50，把 HALF_2HZ 改为 12_500_000 即可
module clk_gen_o(clk, clk_1hz, clk_2hz);
		parameter HALF_2HZ = 125;		// 2Hz 的半周期：0.25s = 125 个 500Hz 时钟
		input clk;
		output clk_1hz, clk_2hz;
		reg clk_1hz, clk_2hz;
		reg [23:0] cnt;

		initial
		begin
			cnt = 24'd0;
			clk_1hz = 1'b0;
			clk_2hz = 1'b0;
		end

		always@(posedge clk)
		begin
			if (cnt == HALF_2HZ - 1)
			begin
				cnt <= 24'd0;
				clk_2hz <= ~clk_2hz;			// 每 0.25s 翻转一次，周期 0.5s，即 2Hz
				if (clk_2hz == 1'b1)
					clk_1hz <= ~clk_1hz;		// 每 0.5s 翻转一次，周期 1s，即 1Hz
			end
			else
				cnt <= cnt + 1'b1;
		end
endmodule
