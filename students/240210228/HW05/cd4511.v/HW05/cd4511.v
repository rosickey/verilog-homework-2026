`timescale 1ns/1ps

// HW05：CD4511 BCD 码到七段显示码译码器
// A 为最低位，D 为最高位；a~g 为高电平点亮的七段输出。
module cd4511 (
    input  wire A,
    input  wire B,
    input  wire C,
    input  wire D,
    output reg  a,
    output reg  b,
    output reg  c,
    output reg  d,
    output reg  e,
    output reg  f,
    output reg  g
);

    always @(A or B or C or D) begin
        case ({D, C, B, A})
            4'd0: {a, b, c, d, e, f, g} = 7'b1111110;
            4'd1: {a, b, c, d, e, f, g} = 7'b0110000;
            4'd2: {a, b, c, d, e, f, g} = 7'b1101101;
            4'd3: {a, b, c, d, e, f, g} = 7'b1111001;
            4'd4: {a, b, c, d, e, f, g} = 7'b0110011;
            4'd5: {a, b, c, d, e, f, g} = 7'b1011011;
            4'd6: {a, b, c, d, e, f, g} = 7'b1011111;
            4'd7: {a, b, c, d, e, f, g} = 7'b1110000;
            4'd8: {a, b, c, d, e, f, g} = 7'b1111111;
            4'd9: {a, b, c, d, e, f, g} = 7'b1111011;
            default: {a, b, c, d, e, f, g} = 7'b0000000;
        endcase
    end

endmodule
