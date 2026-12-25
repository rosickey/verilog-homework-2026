`timescale 1ns/1ps

module top_tb;
	reg [2:0] sel;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	wire [7:0] Y;
	integer i;

	assign Y = {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7};

	ls138 u_ls138(sel[0], sel[1], sel[2], G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("report.vcd");
		$dumpvars(0, top_tb);

		G1 = 1'b1; G2A = 1'b0; G2B = 1'b0;

		for (i = 0; i < 8; i = i + 1)
		begin
			sel = i;
			#20;
		end

		sel = 3'd7;
		G1 = 1'b0; #20;			// G1 无效
		G1 = 1'b1; G2A = 1'b1; #20;	// G2A 无效
		G2A = 1'b0; G2B = 1'b1; #20;	// G2B 无效
		G2B = 1'b0; #20;		// 恢复正常

		$finish;
	end
endmodule
