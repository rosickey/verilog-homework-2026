模块 cd4511 (A, B, C, D, A, B, C, D, E, F, G) ;
    输入 A、B、C、D;
    输出 reg a, b, c, d, e, f, g;
    reg [3:0] bcd;
    永远 @(*) 开始
        BCD {D, C, B, A};
        案例 (BCD)
            4'd0: {a, b, c, d, e, f, g}= 7'b111_1110;
            4'd1: {a, b, c, d, e, f, g}= 7'b011_0000;
            4'd2: {a, b, c, d, e, f, g}= 7'b110_1101;
            4'd3: {a, b, c, d, e, f, g}= 7'b111_1001;
            4'd4: {a, b, c, d, e, f, g}= 7'b011_0011;
            4'd5: {a, b, c, d, e, f, g}= 7'b101_1011;
            4'd6: {a, b, c, d, e, f, g}= 7'b101_1111;
            4'd7: {a, b, c, d, e, f, g}= 7'b111_0000;
            4'd8: {a, b, c, d, e, f, g}= 7'b111_1111;
            4'd9: {a, b, c, d, e, f, g}= 7'b111_1011;
            默认: {a, b, c, d, e, f, g}=7'b000_0000;
    结束
端模块
