`timescale 1ns/1ns
// 74LS138：3 线—8 线译码器（输出低电平有效）
// G1 为高电平使能端，G2A、G2B 为低电平使能端；
// 使能有效时，根据 {C,B,A} 选中对应输出 Yi 为低电平，其余为高电平。
module ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    input  A, B, C;          // C 为最高位，A 为最低位
    input  G1, G2A, G2B;     // 使能端：G1 高有效，G2A、G2B 低有效
    output reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    always @(A or B or C or G1 or G2A or G2B)
    begin
        if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
        begin
            case ({C, B, A})
                3'b000: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b01111111;
                3'b001: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b10111111;
                3'b010: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11011111;
                3'b011: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11101111;
                3'b100: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11110111;
                3'b101: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111011;
                3'b110: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111101;
                3'b111: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111110;
                default: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;
            endcase
        end
        else
        begin
            // 使能条件不满足时，所有输出均为高电平
            {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;
        end
    end
endmodule
