module ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    input A;
    input B;
    input C;
    input G1;
    input G2A;
    input G2B;
    output Y0;
    output Y1;
    output Y2;
    output Y3;
    output Y4;
    output Y5;
    output Y6;
    output Y7;
    reg Y0;
    reg Y1;
    reg Y2;
    reg Y3;
    reg Y4;
    reg Y5;
    reg Y6;
    reg Y7;

    always @(A or B or C or G1 or G2A or G2B)
    begin
        if (G1 == 1'b1 && G2A == 1'b0 && G2B == 1'b0)
        begin
            case ({C, B, A})
                3'd0: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b01111111;
                3'd1: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b10111111;
                3'd2: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11011111;
                3'd3: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11101111;
                3'd4: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11110111;
                3'd5: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111011;
                3'd6: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111101;
                3'd7: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111110;
                default: {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;
            endcase
        end
        else
            {Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7} = 8'b11111111;
    end

endmodule