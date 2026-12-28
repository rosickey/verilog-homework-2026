`timescale 1ns/1ps

module top_tb;
	reg [3:0] bcd;
	wire a, b, c, d, e, f, g;
	wire [6:0] seg;
	integer i;

	assign seg = {a, b, c, d, e, f, g};

	cd4511 u_cd4511(bcd[0], bcd[1], bcd[2], bcd[3], a, b, c, d, e, f, g);

	initial
	begin
		$dumpfile("report.vcd");
		$dumpvars(0, top_tb);

		for (i = 0; i <= 15; i = i + 1)
		begin
			bcd = i;
			#20;
		end

		#20 $finish;
	end
endmodule
