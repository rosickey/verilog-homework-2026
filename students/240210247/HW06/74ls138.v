module ls138(C, B, A, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	input C, B, A;				// 地址输入，A 最低位，C 最高位
	input G1, G2A, G2B;			// 使能端：G1 高有效，G2A、G2B 低有效
	output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;	// 八个输出，低电平有效
	reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	always @(C or B or A or G1 or G2A or G2B)
	begin
		if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
		begin
			case ({C, B, A})
				3'd0: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b01111111;
				3'd1: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b10111111;
				3'd2: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11011111;
				3'd3: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11101111;
				3'd4: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11110111;
				3'd5: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111011;
				3'd6: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111101;
				3'd7: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111110;
				default: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;
			endcase
		end
		else
		begin
			{Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;	// 禁止译码时全部输出高电平
		end
	end
endmodule
