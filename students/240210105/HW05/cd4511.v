module CD4511(A0, A1, A2, A3, a, b, c, d, e, f, g, LE, BL_n, LT_n);
    input A0, A1, A2, A3;
    input LE, BL_n, LT_n;
    output a, b, c, d, e, f, g;

    reg a, b, c, d, e, f, g;

    always @(A0 or A1 or A2 or A3 or LE or BL_n or LT_n) begin
        if (LT_n == 1'b0) begin
            {a, b, c, d, e, f, g} = 7'b1111111;
        end else if (BL_n == 1'b0) begin
            {a, b, c, d, e, f, g} = 7'b0000000;
        end else if (LE == 1'b1) begin
            {a, b, c, d, e, f, g} = 7'b0000000;
        end else begin
            case ({A3, A2, A1, A0})
                4'b0000: {a, b, c, d, e, f, g} = 7'b1111110; // 0
                4'b0001: {a, b, c, d, e, f, g} = 7'b0110000; // 1
                4'b0010: {a, b, c, d, e, f, g} = 7'b1101101; // 2
                4'b0011: {a, b, c, d, e, f, g} = 7'b1111001; // 3
                4'b0100: {a, b, c, d, e, f, g} = 7'b0110011; // 4
                4'b0101: {a, b, c, d, e, f, g} = 7'b1011011; // 5
                4'b0110: {a, b, c, d, e, f, g} = 7'b1011111; // 6
                4'b0111: {a, b, c, d, e, f, g} = 7'b1110000; // 7
                4'b1000: {a, b, c, d, e, f, g} = 7'b1111111; // 8
                4'b1001: {a, b, c, d, e, f, g} = 7'b1111011; // 9
                default: {a, b, c, d, e, f, g} = 7'b0000000;
            endcase
        end
    end
endmodule
