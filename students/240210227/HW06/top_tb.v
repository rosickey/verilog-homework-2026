`timescale 1ns/1ps
module top_tb;
	reg [2:0] sel;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	ls138 u_ls138(sel[0], sel[1], sel[2], G1, G2A, G2B,
		Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		G1 = 1'b1;
		G2A = 1'b0;
		G2B = 1'b0;
		sel = 3'd0;
		#20 sel = 3'd1;
		#20 sel = 3'd2;
		#20 sel = 3'd3;
		#20 sel = 3'd4;
		#20 sel = 3'd5;
		#20 sel = 3'd6;
		#20 sel = 3'd7;
		#20 G2A = 1'b1;
		#20 sel = 3'd0;
		#20 G2A = 1'b0;
		#20 G1 = 1'b0;
		#20 $finish;
	end
endmodule
