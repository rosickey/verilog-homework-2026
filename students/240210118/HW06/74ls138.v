module ls138( input A,B,C,G1,G2A,G2B,
              output reg Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);

always @(*) begin
    {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1111;   // 未使能时输出全高
    if(G1 && !G2A && !G2B)                     // 三个使能同时有效才工作
    begin
        case({C,B,A})
            3'd0: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1110;   // Y0 低
            3'd1: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1101;   // Y1 低
            3'd2: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_1011;   // Y2 低
            3'd3: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1111_0111;   // Y3 低
            3'd4: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1110_1111;   // Y4 低
            3'd5: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1101_1111;   // Y5 低
            3'd6: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b1011_1111;   // Y6 低
            3'd7: {Y7,Y6,Y5,Y4,Y3,Y2,Y1,Y0} = 8'b0111_1111;   // Y7 低
        endcase
    end
end
endmodule
