// cd4511.v
// 第五次作业：CD4511 七段数码管译码器
// 输入 A B C D（D 为最高位），输出 a b c d e f g，高电平点亮。
// 用 {} 拼接组成 BCD 码，再用 case 语句译码。

module cd4511(A, B, C, D, a, b, c, d, e, f, g);

	input  A, B, C, D;
	output reg a, b, c, d, e, f, g;

	always @(*)
	begin
		case ({D, C, B, A})
			4'd0: {a, b, c, d, e, f, g} = 7'b111_1110;
			4'd1: {a, b, c, d, e, f, g} = 7'b011_0000;
			4'd2: {a, b, c, d, e, f, g} = 7'b110_1101;
			4'd3: {a, b, c, d, e, f, g} = 7'b111_1001;
			4'd4: {a, b, c, d, e, f, g} = 7'b011_0011;
			4'd5: {a, b, c, d, e, f, g} = 7'b101_1011;
			4'd6: {a, b, c, d, e, f, g} = 7'b101_1111;
			4'd7: {a, b, c, d, e, f, g} = 7'b111_0000;
			4'd8: {a, b, c, d, e, f, g} = 7'b111_1111;
			4'd9: {a, b, c, d, e, f, g} = 7'b111_1011;
			default: {a, b, c, d, e, f, g} = 7'b000_0000;
		endcase
	end

endmodule
