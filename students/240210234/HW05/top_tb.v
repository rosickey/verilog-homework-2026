`timescale 1ns/1ps

module top_tb;
	reg D,C,B,A;
	wire [3:0] bcd;
	wire a,b,c,d,e,f,g;
	wire [6:0] seg;

	assign bcd={D,C,B,A};
	assign seg={a,b,c,d,e,f,g};

	cd4511 u_cd4511(D,C,B,A,a,b,c,d,e,f,g);

	integer k;

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars();

		for(k=0;k<=15;k=k+1)
		begin
			{D,C,B,A}=k[3:0];
			#100;
		end

		$finish;
	end

endmodule
