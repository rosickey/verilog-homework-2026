module top_tb;
	reg A,B,C,D;
	wire a,b,c,d,e,f,g;
	wire [3:0] bcd;
	integer i;

	assign bcd = {D,C,B,A};

	cd4511 uut(A,B,C,D,a,b,c,d,e,f,g);

	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0, top_tb);
		for(i=0;i<16;i=i+1)
		begin
			{D,C,B,A} = i[3:0];
			#20;
		end
		$finish;
	end
endmodule
