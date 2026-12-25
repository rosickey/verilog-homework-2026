`timescale 1ns/1ps

// 74LS138 三线-八线译码器
// A 为最低位、C 为最高位；G1 高电平有效，G2A、G2B 低电平有效
// 使能有效时被选中的 Yi 输出低电平，其余为高电平；使能无效时八个输出全为高电平
module ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
	input A, B, C;
	input G1, G2A, G2B;
	output reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

	always @(*)
	begin
		if (G1 && !G2A && !G2B)
		begin
			case ({C, B, A})
				3'd0: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1110;
				3'd1: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1101;
				3'd2: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1011;
				3'd3: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_0111;
				3'd4: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1110_1111;
				3'd5: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1101_1111;
				3'd6: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1011_1111;
				3'd7: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b0111_1111;
			endcase
		end
		else
			{Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1111;
	end
endmodule
