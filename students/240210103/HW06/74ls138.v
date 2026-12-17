module ls138(
    input  A2, A1, A0, G1, G2A_N, G2B_N,
    output reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7
);

    always @(*) begin
        {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;  
        if (G1 == 1'b1 && G2A_N == 1'b0 && G2B_N == 1'b0) begin
            case ({A2, A1, A0})
                3'b000: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b01111111;
                3'b001: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b10111111;
                3'b010: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11011111;
                3'b011: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11101111;
                3'b100: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11110111;
                3'b101: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111011;
                3'b110: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111101;
                3'b111: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111110;
            endcase
        end
    end

endmodule
