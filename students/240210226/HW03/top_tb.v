`timescale 1ns / 1ns

module top_tb;

	wire        clk;
	reg         reset;
	wire        unit_cout;
	wire        tens_cout;
	wire [9:0]  unit_q;
	wire [9:0]  tens_q;
	wire        unit_clk;
	wire [3:0]  unit_digit;
	wire [3:0]  tens_digit;

	clk_gen u_clk_gen
	(
		.clk (clk)
	);

	cd4017 u_units
	(
		.clk     (clk),
		.reset   (reset),
		.inhibit (1'b0),
		.cout    (unit_cout),
		.q       (unit_q)
	);

	assign unit_clk = ~unit_cout;

	cd4017 u_tens
	(
		.clk     (unit_clk),
		.reset   (reset),
		.inhibit (1'b0),
		.cout    (tens_cout),
		.q       (tens_q)
	);

	function [3:0] digit;
		input [9:0] q;
		integer k;
		begin
			digit = 4'd0;
			for (k = 0; k < 10; k = k + 1)
				if (q[k]) digit = k;
		end
	endfunction

	assign unit_digit = digit(unit_q);
	assign tens_digit = digit(tens_q);

	initial begin
		$dumpfile("wave.vcd");
		$dumpvars(0, top_tb);

		$display(" time | reset cout | tens unit");
		$monitor("%6t |   %b    %b  |   %0d    %0d", $time, reset, unit_cout, tens_digit, unit_digit);

		reset = 1'b1;

		#25  reset = 1'b0;

		#2075 $finish;
	end

endmodule
