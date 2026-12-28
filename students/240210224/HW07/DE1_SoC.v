// 档位控制顶层：KEY0 每按一次 0→1→2→0，档位 1 时 LED 1 Hz 闪，档位 2 时 2 Hz 闪
`timescale 10ms/1ms
module DE1_SoC(CLOCK_50,KEY_N,SW,LEDR,HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N);
	input CLOCK_50; input [3:0] KEY_N; input [9:0] SW;
	output [9:0] LEDR; output [6:0] HEX0_N,HEX1_N,HEX2_N,HEX3_N,HEX4_N,HEX5_N;
	wire clk1,clk2,clkdb; reg p; wire [9:0] q; wire [6:0] s;
	reg [1:0] kr=2'b00; reg [3:0] pc=4'd0;
	clk_gen_o u1(8'd50,8'd100,clk1);		// 1 Hz 闪烁时钟（周期 1 s）
	clk_gen_o u2(8'd50,8'd50,clk2);			// 2 Hz 闪烁时钟（周期 500 ms）
	clk_gen_o u3(8'd50,8'd1,clkdb);			// 10 ms 按键采样时钟（消抖用）
	always@(posedge clkdb) begin kr<={kr[0],~KEY_N[0]}; p<=~KEY_N[0]&~kr[0]; if(pc!=4'hf) pc<=pc+1; end
	cd4017 u4(p,(~&pc)|q[3],1'b0,,q);		// 档位计数，q[3] 反馈复位实现三档循环
	cd4511 u5(q[1],q[2],1'b0,1'b0,s[0],s[1],s[2],s[3],s[4],s[5],s[6]);	// 档位 0/1/2 译码
	assign HEX0_N=~{s[6],s[5],s[4],s[3],s[2],s[1],s[0]};	// cd4511 高电平有效，数码管低电平点亮
	assign HEX1_N=7'h7f;assign HEX2_N=7'h7f;assign HEX3_N=7'h7f;assign HEX4_N=7'h7f;assign HEX5_N=7'h7f;
	assign LEDR={9'b0,(q[1]&clk1)|(q[2]&clk2)};		// 档位 0 熄灭，档位 1/2 分别取 1 Hz / 2 Hz
endmodule
