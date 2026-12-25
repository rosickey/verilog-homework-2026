module top_tb;
	wire clk;
	reg reset;
	reg inhibit;
	wire cout_ones,cout_tens;
	wire [9:0] q_ones,q_tens;
	clk_gen u_clk(clk);
	cd4017 u_ones(clk,reset,inhibit,cout_ones,q_ones);
	cd4017 u_tens(~cout_ones,reset,inhibit,cout_tens,q_tens);
	initial begin
		$dumpfile("wave.vcd");
		$dumpvars(0,top_tb);
		reset=1;
		inhibit=0;
		#20 reset=0;
		#600 $finish;
	end
endmodule
