module m74ls138(Y, A, B, C, G1, G2A, G2B);
    output [7:0] Y;
    input A, B, C;
    input G1, G2A, G2B;
    reg [7:0] Y;

    always @(A or B or C or G1 or G2A or G2B)
    begin
        if ((G1 == 1'b1) && (G2A == 1'b0) && (G2B == 1'b0))
        begin
            case ({C, B, A})
                3'd0: Y = 8'b1111_1110;
                3'd1: Y = 8'b1111_1101;
                3'd2: Y = 8'b1111_1011;
                3'd3: Y = 8'b1111_0111;
                3'd4: Y = 8'b1110_1111;
                3'd5: Y = 8'b1101_1111;
                3'd6: Y = 8'b1011_1111;
                3'd7: Y = 8'b0111_1111;
                default: Y = 8'b1111_1111;
            endcase
        end
        else
        begin
            Y = 8'b1111_1111;
        end
    end
endmodule