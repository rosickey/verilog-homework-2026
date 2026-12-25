`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// 课程：数字集成电路EDA技术
// 作业：HW05  CD4511 BCD-七段锁存/译码/驱动器
// 学号：240210233    姓名：李俊杰
//////////////////////////////////////////////////////////////////////////////////

module cd4511 (
    input  wire D,        // BCD 输入最高位
    input  wire C,
    input  wire B,
    input  wire A,        // BCD 输入最低位
    input  wire LE,       // 锁存使能，0 透明，1 保持
    input  wire LT_N,     // 灯测试，低有效，全亮显示 "8"
    input  wire BI_N,     // 消隐，低有效，全灭
    output wire a,        // 七段输出，高电平点亮
    output wire b,
    output wire c,
    output wire d,
    output wire e,
    output wire f,
    output wire g
);

    reg [3:0] bcd_reg;
    reg [6:0] seg_code;

    // LE 为低时锁存器透明，LE 为高时保持上一次锁存的 BCD 码
    always @(*) begin
        if (LE == 1'b0) begin
            bcd_reg = {D, C, B, A};
        end
    end

    // BCD 到七段译码，输出顺序 {a, b, c, d, e, f, g}，高电平点亮
    // 1010~1111 为非法码，CD4511 自动消隐
    always @(*) begin
        case (bcd_reg)
            4'd0: seg_code = 7'b1111110;
            4'd1: seg_code = 7'b0110000;
            4'd2: seg_code = 7'b1101101;
            4'd3: seg_code = 7'b1111001;
            4'd4: seg_code = 7'b0110011;
            4'd5: seg_code = 7'b1011011;
            4'd6: seg_code = 7'b1011111;
            4'd7: seg_code = 7'b1110000;
            4'd8: seg_code = 7'b1111111;
            4'd9: seg_code = 7'b1111011;
            default: seg_code = 7'b0000000;
        endcase
    end

    // 优先顺序：灯测试 > 消隐 > 正常译码
    assign {a, b, c, d, e, f, g} = (LT_N == 1'b0) ? 7'b1111111 :
                                   (BI_N == 1'b0) ? 7'b0000000 :
                                                    seg_code;

endmodule
