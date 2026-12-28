`timescale 1ns/1ps
// clk_gen_o：由 HW04 可调激励源改为 500 Hz 基准分频，输出 1 Hz（周期 1 s）和 2 Hz（周期 0.5 s）
module clk_gen_o(clk_in, clk_1hz, clk_2hz);
	input clk_in;
	output reg clk_1hz, clk_2hz;
	reg [7:0] cnt1;
	reg [6:0] cnt2;
	initial begin cnt1 = 8'd0; cnt2 = 7'd0; clk_1hz = 1'b0; clk_2hz = 1'b0; end
	always @(posedge clk_in)
		if (cnt1 == 8'd249) begin cnt1 <= 8'd0; clk_1hz <= ~clk_1hz; end
		else cnt1 <= cnt1 + 1'b1;
	always @(posedge clk_in)
		if (cnt2 == 7'd124) begin cnt2 <= 7'd0; clk_2hz <= ~clk_2hz; end
		else cnt2 <= cnt2 + 1'b1;
endmodule
