`timescale 1ns/1ps

module _74ls138(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
    input A, B, C, G1, G2A, G2B;
    output Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    reg [7:0] decoded;

    // Only 100 enables decoding. The selected output goes low.
    always @*
    begin
        case ({G1, G2A, G2B, C, B, A})
            6'b100_000: decoded = 8'b1111_1110;
            6'b100_001: decoded = 8'b1111_1101;
            6'b100_010: decoded = 8'b1111_1011;
            6'b100_011: decoded = 8'b1111_0111;
            6'b100_100: decoded = 8'b1110_1111;
            6'b100_101: decoded = 8'b1101_1111;
            6'b100_110: decoded = 8'b1011_1111;
            6'b100_111: decoded = 8'b0111_1111;
            default: decoded = 8'b1111_1111;
        endcase
    end

    assign {Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0} = decoded;
endmodule
