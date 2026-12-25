module top_tb;
reg A0,A1,A2,A3;
wire a,b,c,d,e,f,g;
decode4_7 u1(A0,A1,A2,A3,a,b,c,d,e,f,g);
report u2(A0,A1,A2,A3,a,b,c,d,e,f,g);
initial
begin
	A3=0;A2=0;A1=0;A0=0;
	#1;
	A3=0;A2=0;A1=0;A0=1;
	#1;
	A3=0;A2=0;A1=1;A0=0;
	#1;
	A3=0;A2=0;A1=1;A0=1;
	#1;
	A3=0;A2=1;A1=0;A0=0;
	#1;
	A3=0;A2=1;A1=0;A0=1;
	#1;
	A3=0;A2=1;A1=1;A0=0;
	#1;
	A3=0;A2=1;A1=1;A0=1;
	#1;
	A3=1;A2=0;A1=0;A0=0;
	#1;
	A3=1;A2=0;A1=0;A0=1;
	#1;
	A3=1;A2=0;A1=1;A0=0;
	#1;
	A3=1;A2=0;A1=1;A0=1;
	#1;
	A3=1;A2=1;A1=0;A0=0;
	#1;
	A3=1;A2=1;A1=0;A0=1;
	#1;
	A3=1;A2=1;A1=1;A0=0;
	#1;
	A3=1;A2=1;A1=1;A0=1;
	#1;
	$finish;
end
initial
begin
	$dumpfile("wave.vcd");
	$dumpvars;
end
endmodule