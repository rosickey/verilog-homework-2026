module top_tb;
	reg[3:0] bcd;
	reg LE;
	reg LT_N;
	reg BI_N;
	wire[6:0] seg;
	integer n;

	cd4511 u_cd4511(bcd[3], bcd[2], bcd[1], bcd[0], LE, LT_N, BI_N, seg[6], seg[5], seg[4], seg[3], seg[2], seg[1], seg[0]);

	initial
	begin
		$dumpfile("report");
		$dumpvars(0, top_tb);
		LE = 0;
		LT_N = 1;
		BI_N = 1;
		for(n = 0; n < 10; n = n + 1)
		begin
			bcd = n;
			#50;
		end
		bcd = 4'd10;
		#50;
		bcd = 4'd15;
		#50;
		bcd = 4'd8;
		#50;
		LE = 1;
		#50;
		bcd = 4'd3;
		#50;
		bcd = 4'd5;
		#50;
		LE = 0;
		#50;
		BI_N = 0;
		#50;
		BI_N = 1;
		#50;
		LT_N = 0;
		#50;
		LT_N = 1;
		#50;
		BI_N = 0;
		LT_N = 0;
		#50;
		BI_N = 1;
		LT_N = 1;
		#50;
		$finish;
	end
endmodule
