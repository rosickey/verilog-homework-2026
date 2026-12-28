`timescale 1ns/1ps

module top_tb;
	reg [3:0] bcd;
	wire a, b, c, d, e, f, g;
	wire [6:0] seg;
	integer i;

	cd4511 u_cd4511(
		.A(bcd[0]),
		.B(bcd[1]),
		.C(bcd[2]),
		.D(bcd[3]),
		.a(a),
		.b(b),
		.c(c),
		.d(d),
		.e(e),
		.f(f),
		.g(g)
	);

	assign seg = {a, b, c, d, e, f, g};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);

		bcd = 4'd0;
		for (i = 0; i <= 15; i = i + 1)
		begin
			bcd = i[3:0];
			#20;
		end

		$finish;
	end
endmodule
