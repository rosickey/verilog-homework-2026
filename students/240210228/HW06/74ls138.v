`timescale 1ns/1ps

// HW06：74LS138 三八译码器
// A 为最低位、C 为最高位；G1 高电平有效，G2A、G2B 低电平有效。
// 使能有效时，对应输出 Y0~Y7 为低电平，其余输出为高电平。
module ls138 (
    input  wire A,
    input  wire B,
    input  wire C,
    input  wire G1,
    input  wire G2A,
    input  wire G2B,
    output reg  Y0,
    output reg  Y1,
    output reg  Y2,
    output reg  Y3,
    output reg  Y4,
    output reg  Y5,
    output reg  Y6,
    output reg  Y7
);

    always @(*) begin
        {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;

        if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0) begin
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
    end

endmodule
