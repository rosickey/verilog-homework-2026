// cd4511.v
// 七段数码管译码器：输入 BCD 码 D C B A，输出七段 a~g（高电平点亮）
`timescale 1ns/1ps

module cd4511(A, B, C, D, a, b, c, d, e, f, g);

    input  A, B, C, D;                  // BCD 输入，A 为最低位，D 为最高位
    output a, b, c, d, e, f, g;         // 七段输出，高电平点亮对应段
    reg    a, b, c, d, e, f, g;

    always @(A or B or C or D)
    begin
        case ({D, C, B, A})
            4'd0: {a, b, c, d, e, f, g} = 7'b111_1110;   // 0
            4'd1: {a, b, c, d, e, f, g} = 7'b011_0000;   // 1
            4'd2: {a, b, c, d, e, f, g} = 7'b110_1101;   // 2
            4'd3: {a, b, c, d, e, f, g} = 7'b111_1001;   // 3
            4'd4: {a, b, c, d, e, f, g} = 7'b011_0011;   // 4
            4'd5: {a, b, c, d, e, f, g} = 7'b101_1011;   // 5
            4'd6: {a, b, c, d, e, f, g} = 7'b101_1111;   // 6
            4'd7: {a, b, c, d, e, f, g} = 7'b111_0000;   // 7
            4'd8: {a, b, c, d, e, f, g} = 7'b111_1111;   // 8
            4'd9: {a, b, c, d, e, f, g} = 7'b111_1011;   // 9
            default: {a, b, c, d, e, f, g} = 7'b000_0000; // 无效输入，全部熄灭
        endcase
    end

endmodule
