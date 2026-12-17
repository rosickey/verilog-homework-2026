module top_tb;
	reg A, B, C, D;
	wire a, b, c, d, e, f, g;
	integer i;

	cd4511 u_cd4511(A, B, C, D, a, b, c, d, e, f, g);

	initial
	begin
		$dumpfile("done");
		$dumpvars();

		$display("BCD  a b c d e f g");
		for (i = 0; i < 10; i = i + 1)
		begin
			{D, C, B, A} = i[3:0];
			#20;
			$display("%0d    %b%b%b%b%b%b%b", i, a, b, c, d, e, f, g);
		end

		{D, C, B, A} = 4'd10;
		#20;
		$display("10   %b%b%b%b%b%b%b", a, b, c, d, e, f, g);

		#20 $finish;
	end
endmodule
