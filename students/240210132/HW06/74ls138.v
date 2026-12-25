module ls138(A,B,C,G1,G2A,G2B,Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7);
        input A,B,C;
        input G1,G2A,G2B;
        output reg Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;

        always @(A or B or C or G1 or G2A or G2B)
        begin
                if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
                begin
                        case({C,B,A})
                                3'b000: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b01111111;
                                3'b001: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b10111111;
                                3'b010: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11011111;
                                3'b011: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11101111;
                                3'b100: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11110111;
                                3'b101: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111011;
                                3'b110: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111101;
                                3'b111: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111110;
                                default: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'bx;
                        endcase
                end
                else
                        {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111111;
        end
endmodule
