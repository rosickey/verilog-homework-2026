// 74ls138.v  3 线 - 8 线译码器（输出低电平有效）
module ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    input A, B, C;             // 三位地址输入，A 为最低位
    input G1, G2A, G2B;        // 使能端：G1 高有效，G2A、G2B 低有效
    output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;   // 八路译码输出，低电平有效
    reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    always @(A or B or C or G1 or G2A or G2B)
    begin
        if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
        begin
            case ({C, B, A})
                3'd0: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b0111_1111;
                3'd1: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1011_1111;
                3'd2: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1101_1111;
                3'd3: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1110_1111;
                3'd4: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_0111;
                3'd5: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1011;
                3'd6: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1101;
                3'd7: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1110;
                default: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1111;
            endcase
        end
        else
            {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b1111_1111;
    end
endmodule
