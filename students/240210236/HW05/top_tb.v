`timescale 1ns/1ns
module top_tb;
	reg [3:0] bcd;
	wire a, b, c, d, e, f, g;
	wire [6:0] seg;

	cd4511 u_cd4511(bcd[0], bcd[1], bcd[2], bcd[3], a, b, c, d, e, f, g);

	assign seg = {a, b, c, d, e, f, g};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		$monitor("bcd=%0d seg=%b", bcd, seg);
		bcd = 4'd0;
		#50 bcd = 4'd1;
		#50 bcd = 4'd2;
		#50 bcd = 4'd3;
		#50 bcd = 4'd4;
		#50 bcd = 4'd5;
		#50 bcd = 4'd6;
		#50 bcd = 4'd7;
		#50 bcd = 4'd8;
		#50 bcd = 4'd9;
		#50 $finish;
	end
endmodule
