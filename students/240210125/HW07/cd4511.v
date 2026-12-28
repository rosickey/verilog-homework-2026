`timescale 1ns / 1ps
module cd4511(A3, A2, A1, A0, a, b, c, d, e, f, g);
    input A3, A2, A1, A0;
    output a, b, c, d, e, f, g;
    reg [6:0] y;

    always @(A3 or A2 or A1 or A0)
        case({A3, A2, A1, A0})
            4'h0: y = 7'b1111110;
            4'h1: y = 7'b0110000;
            4'h2: y = 7'b1101101;
            4'h3: y = 7'b1111001;
            4'h4: y = 7'b0110011;
            4'h5: y = 7'b1011011;
            4'h6: y = 7'b1011111;
            4'h7: y = 7'b1110000;
            4'h8: y = 7'b1111111;
            4'h9: y = 7'b1111011;
            default: y = 7'b0000000;
        endcase

    assign {a, b, c, d, e, f, g} = y;
endmodule