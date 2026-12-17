module ls138(A2, A1, A0, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	input A2, A1, A0;			// 三路地址输入，A0 为最低位
	input G1, G2A, G2B;			// 使能端，G1 高有效，G2A、G2B 低有效
	output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;	// 八路译码输出，低电平有效
	reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	always @(A2 or A1 or A0 or G1 or G2A or G2B)
	begin
		if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
		begin
			case ({A2, A1, A0})
				3'd0: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1110;
				3'd1: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1101;
				3'd2: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1011;
				3'd3: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_0111;
				3'd4: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1110_1111;
				3'd5: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1101_1111;
				3'd6: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1011_1111;
				3'd7: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b0111_1111;
				default: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1111;
			endcase
		end
		else
			{Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1111;	// 禁止时八路输出全为高电平
	end
endmodule
