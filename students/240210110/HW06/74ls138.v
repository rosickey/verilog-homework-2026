module ls138(A,B,C,G1,G2A,G2B,y0,y1,y2,y3,y4,y5,y6,y7);
    input A,B,C,G1,G2A,G2B;
    output reg y0,y1,y2,y3,y4,y5,y6,y7;

always @(*) begin
    y0 = 1'b1;
    y1 = 1'b1;
    y2 = 1'b1;
    y3 = 1'b1;
    y4 = 1'b1;
    y5 = 1'b1;
    y6 = 1'b1;
    y7 = 1'b1;

   
    if(G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0) begin
        case({A,B,C})
            3'b000: y0 = 1'b0;
            3'b001: y1 = 1'b0;
            3'b010: y2 = 1'b0;
            3'b011: y3 = 1'b0;
            3'b100: y4 = 1'b0;
            3'b101: y5 = 1'b0;
            3'b110: y6 = 1'b0;
            3'b111: y7 = 1'b0;
        endcase
    end
end
endmodule