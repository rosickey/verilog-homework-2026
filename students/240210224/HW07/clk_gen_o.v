// 时钟发生器（复用 HW04 实验模块，仅补上 time scale）
// zq 为输出时钟的周期，zkb 为高电平占周期的百分比（占空比）
// 本作业时间单位为 10 ms：zq=50、zkb=50 输出 2 Hz（周期 500 ms）
//                         zq=2、 zkb=50 输出 50 Hz（周期 20 ms）
`timescale 10ms/1ms

module clk_gen_o(zkb,zq,clk);
	input [7:0] zkb;
	input [7:0] zq;
	output reg clk;
	integer high;

	initial
	begin
		clk=0;
		forever
		begin
			high=zq*zkb/100;
			#(zq-high) clk=1;
			#(high) clk=0;
		end
	end
endmodule
