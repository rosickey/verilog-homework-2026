`timescale 1ns/1ps
module cd4511 (
    input  wire D,
    input  wire C,
    input  wire B,
    input  wire A,
    input  wire LE,
    input  wire LT_N,
    input  wire BI_N,
    output wire a,
    output wire b,
    output wire c,
    output wire d,
    output wire e,
    output wire f,
    output wire g
);

    reg [3:0] bcd_reg;
    reg [6:0] seg_code;

    always @(*) begin
        if (LE == 1'b0) begin
            bcd_reg = {D, C, B, A};
        end
    end

    always @(*) begin
        case (bcd_reg)
            4'd0: seg_code = 7'b1111110;
            4'd1: seg_code = 7'b0110000;
            4'd2: seg_code = 7'b1101101;
            4'd3: seg_code = 7'b1111001;
            4'd4: seg_code = 7'b0110011;
            4'd5: seg_code = 7'b1011011;
            4'd6: seg_code = 7'b1011111;
            4'd7: seg_code = 7'b1110000;
            4'd8: seg_code = 7'b1111111;
            4'd9: seg_code = 7'b1111011;
            default: seg_code = 7'b0000000;
        endcase
    end

    assign {a, b, c, d, e, f, g} = (LT_N == 1'b0) ? 7'b1111111 :
                                   (BI_N == 1'b0) ? 7'b0000000 :
                                                    seg_code;

endmodule
