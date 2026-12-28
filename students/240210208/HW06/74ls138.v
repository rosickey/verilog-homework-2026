`timescale 1ns/1ps

module sn74ls138(A,B,C,G1,G2A,G2B,Y);
    input A,B,C,G1,G2A,G2B;
    output [7:0] Y;
    reg [7:0] Y;

    always@(A or B or C or G1 or G2A or G2B)
    begin
        case({G1,G2A,G2B,C,B,A})
            6'b100_000: Y=8'b1111_1110;
            6'b100_001: Y=8'b1111_1101;
            6'b100_010: Y=8'b1111_1011;
            6'b100_011: Y=8'b1111_0111;
            6'b100_100: Y=8'b1110_1111;
            6'b100_101: Y=8'b1101_1111;
            6'b100_110: Y=8'b1011_1111;
            6'b100_111: Y=8'b0111_1111;
            default:    Y=8'b1111_1111;
        endcase
    end
endmodule
