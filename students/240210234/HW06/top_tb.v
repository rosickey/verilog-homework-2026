`timescale 1ns/1ps

module top_tb;
	reg A,B,C;
	reg G1,G2A,G2B;
	wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
	wire [2:0] addr;
	wire [7:0] ybus;

	assign addr={C,B,A};
	assign ybus={Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7};

	ls138 u_ls138(A,B,C,G1,G2A,G2B,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);

	integer k;

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars();

		G1=1;
		G2A=0;
		G2B=0;

		for(k=0;k<=7;k=k+1)
		begin
			{C,B,A}=k[2:0];
			#100;
		end

		G1=0;
		#100;
		G1=1;
		G2A=1;
		#100;
		G2A=0;
		G2B=1;
		#100;
		G2B=0;
		#100;

		$finish;
	end

endmodule
