`timescale 1ns/1ns
module top_tb;
	reg A, B, C;
	reg G1, G2A, G2B;
	wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
	wire [2:0] addr;
	wire [7:0] y;
	integer i;

	ls138 u_ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

	assign addr = {C, B, A};
	assign y = {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7};

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		$monitor("addr=%0d G1=%b G2A=%b G2B=%b Y=%b", addr, G1, G2A, G2B, y);
		G1 = 1'b1;
		G2A = 1'b0;
		G2B = 1'b0;
		for (i = 0; i < 8; i = i + 1)
		begin
			{C, B, A} = i[2:0];
			#50;
		end
		G1 = 1'b0;
		#50;
		G1 = 1'b1;
		G2A = 1'b1;
		#50;
		G2A = 1'b0;
		G2B = 1'b1;
		#50;
		G2B = 1'b0;
		#50;
		$finish;
	end
endmodule
