module cd4511(D, C, B, A, a, b, c, d, e, f, g);
    input D, C, B, A;
    output reg a, b, c, d, e, f, g;
    always @(*) begin
        case ({D, C, B, A})
            4'd0: {g, f, e, d, c, b, a} = 7'b0111111;
            4'd1: {g, f, e, d, c, b, a} = 7'b0000110;
            4'd2: {g, f, e, d, c, b, a} = 7'b1011011;
            default: {g, f, e, d, c, b, a} = 7'b0111111;
        endcase
    end
endmodule
