module ls138(
    input G1,
    input G2A,
    input G2B,
    input A2, A1, A0,
    output reg Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7
);

always @(*) begin
    if(G1 && !G2A && !G2B) begin
        {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11111111;
        case({A2,A1,A0})
            3'b000: Y0 = 1'b0;
            3'b001: Y1 = 1'b0;
            3'b010: Y2 = 1'b0;
            3'b011: Y3 = 1'b0;
            3'b100: Y4 = 1'b0;
            3'b101: Y5 = 1'b0;
            3'b110: Y6 = 1'b0;
            3'b111: Y7 = 1'b0;
        endcase
    end
    else begin
        {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} = 8'b11111111;
    end
end

endmodule
 
