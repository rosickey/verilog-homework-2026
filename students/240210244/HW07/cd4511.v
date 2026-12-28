module CD4511(D, C, B, A, a, b, c, d, e, f, g);
 input D, C, B, A;
 output reg a, b, c, d, e, f, g;
 always @(*) begin
     case({D, C, B, A})
         4'h0: {a, b, c, d, e, f, g} = 7'b1111110;
         4'h1: {a, b, c, d, e, f, g} = 7'b0110000;
         4'h2: {a, b, c, d, e, f, g} = 7'b1101101;
         default: {a, b, c, d, e, f, g} = 7'b0000000;
     endcase
 end
 endmodule