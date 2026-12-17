`timescale 1ns/1ps
// HW05  CD4511 测试：BCD 0 ~ 15（0 ~ 9 正常译码，10 ~ 15 全灭）
module top_tb;
	reg [3:0] bcd;
	wire a, b, c, d, e, f, g;
	wire [6:0] seg;

	assign seg = {a, b, c, d, e, f, g};

	cd4511 u_cd4511(bcd[0], bcd[1], bcd[2], bcd[3], a, b, c, d, e, f, g);

	integer i;

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		for (i = 0; i <= 15; i = i + 1)
		begin
			bcd = i;
			#20;
		end
		$finish;
	end

	initial
		$monitor("time=%0t bcd=%0d seg=%b", $time, bcd, seg);
endmodule
