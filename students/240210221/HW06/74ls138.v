`timescale 1ns/1ns

// 74LS138：3 线—8 线译码器
// G1 为高电平使能端，G2A、G2B 为低电平使能端；
// 使能有效时，根据 {C,B,A} 使对应输出为低电平，其余输出为高电平。
module ls138(
    input  A,
    input  B,
    input  C,
    input  G1,
    input  G2A,
    input  G2B,
    output reg Y0,
    output reg Y1,
    output reg Y2,
    output reg Y3,
    output reg Y4,
    output reg Y5,
    output reg Y6,
    output reg Y7
);

    always @(*) begin
        if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0) begin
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
        else begin
            // 任一使能条件不满足时，所有输出均为高电平
            {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;
        end
    end

endmodule
