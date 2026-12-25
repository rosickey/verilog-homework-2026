`timescale 1ns / 1ps

module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	wire [7:0] Y;
	integer checks;
	integer errors;

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	assign Y = {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0};

	task check;
		reg [7:0] expected;
		begin
			#20;
			if (G1 === 1'b1 && G2A === 1'b0 && G2B === 1'b0)
				expected = ~(8'b00000001 << {C, B, A});
			else
				expected = 8'b11111111;
			checks = checks + 1;
			if (Y === expected)
				$display("PASS t=%0t CBA=%b G1=%b G2A=%b G2B=%b Y=%b", $time, {C, B, A}, G1, G2A, G2B, Y);
			else
			begin
				errors = errors + 1;
				$display("FAIL t=%0t CBA=%b G1=%b G2A=%b G2B=%b Y=%b expected=%b", $time, {C, B, A}, G1, G2A, G2B, Y, expected);
			end
		end
	endtask

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		checks = 0;
		errors = 0;
		G1 = 1'b1;
		G2A = 1'b0;
		G2B = 1'b0;
		{C, B, A} = 3'b000;
		check;
		{C, B, A} = 3'b001;
		check;
		{C, B, A} = 3'b010;
		check;
		{C, B, A} = 3'b011;
		check;
		{C, B, A} = 3'b100;
		check;
		{C, B, A} = 3'b101;
		check;
		{C, B, A} = 3'b110;
		check;
		{C, B, A} = 3'b111;
		check;
		G1 = 1'b0;
		check;
		G1 = 1'b1;
		check;
		G2A = 1'b1;
		check;
		G2A = 1'b0;
		check;
		G2B = 1'b1;
		check;
		G2B = 1'b0;
		check;
		if (errors == 0)
			$display("HW06 PASS: %0d checks, %0d errors", checks, errors);
		else
			$display("HW06 FAIL: %0d checks, %0d errors", checks, errors);
		$finish;
	end
endmodule
