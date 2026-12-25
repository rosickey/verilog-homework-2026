module t74ls138(C, B, A, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	input C, B, A;				// 地址输入，A 最低位，C 最高位
	input G1, G2A, G2B;			// 使能端：G1 高有效，G2A、G2B 低有效
	output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;	// 八个输出，低电平有效
	reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	always @(C or B or A or G1 or G2A or G2B)
	begin
		if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
			case ({C, B, A})
				3'd0: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1110;
				3'd1: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1101;
				3'd2: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1011;
				3'd3: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_0111;
				3'd4: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1110_1111;
				3'd5: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1101_1111;
				3'd6: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1011_1111;
				3'd7: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b0111_1111;
			endcase
		else
			{Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1111;	// 禁止时全部输出高电平
	end
endmodule
