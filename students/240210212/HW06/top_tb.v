module tb_decoder;
	reg a,b,c;
	reg G1,G2A_n,G2B_n;
	wire [7:0] Y;
	decoder_138 uut(a,b,c,G1,G2A_n,G2B_n,Y);
	initial begin
	$dumpfile("wave.vcd");
	$dumpvars();
    G1=1; G2A_n=0; G2B_n=0;
    {c,b,a}=3'b000;
    repeat(8) #10 {c,b,a} = {c,b,a}+1;
    #20 $finish;
	end
endmodule