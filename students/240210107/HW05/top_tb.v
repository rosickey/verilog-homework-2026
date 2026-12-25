module top_tb;
	reg A,B,C,D;
	wire a,b,c,d,e,f,g;
	wire [3:0] bcd;
	wire [6:0] seg;
	cd4511 uut(A,B,C,D,a,b,c,d,e,f,g);
	assign bcd = {A,B,C,D};
	assign seg = {a,b,c,d,e,f,g};
	initial
	begin
		$dumpfile("top_tb.vcd");
		$dumpvars(0,top_tb);
		$monitor("bcd=%b  seg=%b", bcd, seg);
		{A,B,C,D}=4'd0;  #100;
		{A,B,C,D}=4'd1;  #100;
		{A,B,C,D}=4'd2;  #100;
		{A,B,C,D}=4'd3;  #100;
		{A,B,C,D}=4'd4;  #100;
		{A,B,C,D}=4'd5;  #100;
		{A,B,C,D}=4'd6;  #100;
		{A,B,C,D}=4'd7;  #100;
		{A,B,C,D}=4'd8;  #100;
		{A,B,C,D}=4'd9;  #100;
		#100 $finish;
	end
endmodule
