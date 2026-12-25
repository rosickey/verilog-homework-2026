module cd4017(key, reset, q);
	input key;			// 按键，上升沿计数一次
	input reset;		// 上电复位，数码管显示 0
	output [1:0] q;		// 状态码：0→1→2→0 循环
	reg [1:0] q;

	always @(posedge key or posedge reset)
	begin
		if(reset)
			q <= 2'd0;
		else if(q == 2'd2)
			q <= 2'd0;
		else
			q <= q + 1'b1;
	end
endmodule
