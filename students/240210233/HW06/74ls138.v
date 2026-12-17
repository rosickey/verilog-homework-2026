`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// 课程：数字集成电路EDA技术
// 作业：HW06  74LS138 三线-八线译码器
// 学号：240210233    姓名：李俊杰
// 说明：G1 高电平使能，G2A_n、G2B_n 低电平使能；
//       使能有效时按 {C,B,A} 选中一路输出低电平，其余输出高电平；
//       使能无效时 Y0~Y7 全部输出高电平。
//////////////////////////////////////////////////////////////////////////////////

module ls138 (
    input  wire G1,       // 高电平使能
    input  wire G2A_n,    // 低电平使能
    input  wire G2B_n,    // 低电平使能
    input  wire C,        // 地址最高位
    input  wire B,
    input  wire A,        // 地址最低位
    output reg  Y0,       // 低有效输出
    output reg  Y1,
    output reg  Y2,
    output reg  Y3,
    output reg  Y4,
    output reg  Y5,
    output reg  Y6,
    output reg  Y7
);

    // 使能有效标志
    wire en;

    assign en = G1 & (~G2A_n) & (~G2B_n);

    // 译码：使能有效时选中一路拉低，否则全部拉高
    always @(*) begin
        if (en == 1'b1) begin
            case ({C, B, A})
                3'b000: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1110;
                3'b001: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1101;
                3'b010: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1011;
                3'b011: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_0111;
                3'b100: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1110_1111;
                3'b101: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1101_1111;
                3'b110: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1011_1111;
                3'b111: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b0111_1111;
                default: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1111;
            endcase
        end
        else begin
            {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b1111_1111;
        end
    end

endmodule
