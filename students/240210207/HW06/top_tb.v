module top_tb;
reg C,B,A;
reg G1,G2A,G2B;
wire [7:0] Y;
decoder3_8 uut(Y,C,B,A,G1,G2A,G2B);
initial
begin
	$dumpfile("wave.vcd");
	$dumpvars(0,top_tb);
	G1=1'b1;G2A=1'b0;G2B=1'b0;
	C=0;B=0;A=0;#10;
	C=0;B=0;A=1;#10;
	C=0;B=1;A=0;#10;
	C=0;B=1;A=1;#10;
	C=1;B=0;A=0;#10;
	C=1;B=0;A=1;#10;
	C=1;B=1;A=0;#10;
	C=1;B=1;A=1;#10;
	G1=1'b0;#10;
	G1=1'b1;G2A=1'b0;#10;
	G1=1'b1;G2A=1'b0;G2B=1'b1;#10;
	$finish;
end
endmodule