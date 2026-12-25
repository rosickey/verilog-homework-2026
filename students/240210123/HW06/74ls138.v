module ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    input A, B, C, G1, G2A, G2B;
    output reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    always @(A or B or C or G1 or G2A or G2B)
    begin
        case ({G1, G2A, G2B, C, B, A})
            6'b100000: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b11111110;
            6'b100001: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b11111101;
            6'b100010: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b11111011;
            6'b100011: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b11110111;
            6'b100100: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b11101111;
            6'b100101: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b11011111;
            6'b100110: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b10111111;
            6'b100111: {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b01111111;
            default:   {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = 8'b11111111;
        endcase
    end
endmodule
