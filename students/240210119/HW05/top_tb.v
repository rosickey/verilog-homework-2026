module top_tb;
	reg [3:0] bcd;
	reg le;
	reg bi_n;
	reg lt_n;
	wire [6:0] seg;
	integer i;

	cd4511 u_cd4511(.bcd(bcd), .le(le), .bi_n(bi_n), .lt_n(lt_n), .seg(seg));

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);

		bcd = 4'd0;
		le = 1'b0;
		bi_n = 1'b1;
		lt_n = 1'b1;
		#50;

		// BCD 0-15: 10-15 should be blank.
		for(i = 0; i <= 15; i = i + 1)
		begin
			bcd = i;
			#50;
		end

		// Latch test: load 3, hold LE=1, change input to 8.
		bcd = 4'd3;
		#50;
		le = 1'b1;
		#20;
		bcd = 4'd8;
		#50;
		le = 1'b0;
		#20;
		bcd = 4'd5;
		#50;

		// Blanking test.
		bi_n = 1'b0;
		#50;
		bi_n = 1'b1;
		#20;

		// Lamp test.
		lt_n = 1'b0;
		#50;
		lt_n = 1'b1;
		#20;

		$finish;
	end
endmodule
