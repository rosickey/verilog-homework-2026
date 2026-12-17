module ls138 (A0, A1, A2, E1, E2, E3, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    input A0, A1, A2;
    input E1, E2, E3;
    output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    reg Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    always @(A0 or A1 or A2 or E1 or E2 or E3) begin
        if (E1 == 1'b1 && E2 == 1'b0 && E3 == 1'b0) begin
            case ({A2, A1, A0})
                3'b000: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b01111111;
                3'b001: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b10111111;
                3'b010: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11011111;
                3'b011: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11101111;
                3'b100: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11110111;
                3'b101: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111011;
                3'b110: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111101;
                3'b111: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111110;
                default: {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111111;
            endcase
        end else begin
            {Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7} <= 8'b11111111;
        end
    end
endmodule