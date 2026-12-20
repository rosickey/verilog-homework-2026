module cd4511(
    D, C, B, A,
    LE, LT_n, BI_n,
    a, b, c, d, e, f, g
);

input D, C, B, A;
input LE, LT_n, BI_n;
output reg a, b, c, d, e, f, g;

always @(*) begin
    if (!LT_n) begin
        {a, b, c, d, e, f, g} = 7'b1111111;
    end
    else if (!BI_n) begin
        {a, b, c, d, e, f, g} = 7'b0000000;
    end
    else if (!LE) begin
        case({D, C, B, A})
            4'b0000: {a, b, c, d, e, f, g} = 7'b1111110;
            4'b0001: {a, b, c, d, e, f, g} = 7'b0110000;
            4'b0010: {a, b, c, d, e, f, g} = 7'b1101101;
            4'b0011: {a, b, c, d, e, f, g} = 7'b1111001;
            4'b0100: {a, b, c, d, e, f, g} = 7'b0110011;
            4'b0101: {a, b, c, d, e, f, g} = 7'b1011011;
            4'b0110: {a, b, c, d, e, f, g} = 7'b1011111;
            4'b0111: {a, b, c, d, e, f, g} = 7'b1110000;
            4'b1000: {a, b, c, d, e, f, g} = 7'b1111111;
            4'b1001: {a, b, c, d, e, f, g} = 7'b1111011;
            default: {a, b, c, d, e, f, g} = 7'b0000000;
        endcase
    end
end

endmodule