// CD4511 BCD—七段译码器（纯组合，无锁存）：LT 低有效测试，BI 低有效消隐，seg={a..g} 高有效
module cd4511(bcd, bi_n, lt_n, seg);
    input [3:0] bcd;
    input bi_n, lt_n;
    output reg [6:0] seg;
    always @(*)
        if (!lt_n) seg = 7'b1111111;
        else if (!bi_n) seg = 7'b0000000;
        else case (bcd)
            4'd0: seg = 7'b1111110;  4'd1: seg = 7'b0110000;
            4'd2: seg = 7'b1101101;  4'd3: seg = 7'b1111001;
            4'd4: seg = 7'b0110011;  4'd5: seg = 7'b1011011;
            4'd6: seg = 7'b1011111;  4'd7: seg = 7'b1110000;
            4'd8: seg = 7'b1111111;  4'd9: seg = 7'b1111011;
            default: seg = 7'b0000000;
        endcase
endmodule
