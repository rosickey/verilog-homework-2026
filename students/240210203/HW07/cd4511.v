module cd4511(A3,A2,A1,A0,a,b,c,d,e,f,g);
    input A3,A2,A1,A0;
    output a,b,c,d,e,f,g;
    reg a,b,c,d,e,f,g;

    always @(A3,A2,A1,A0)
    begin
        case({A3,A2,A1,A0})
        4'b0000: {a,b,c,d,e,f,g}<=7'b1111110;  //7E - 0
        4'b0001: {a,b,c,d,e,f,g}<=7'b0110000;  //30 - 1
        4'b0010: {a,b,c,d,e,f,g}<=7'b1101101;  //6D - 2
        4'b0011: {a,b,c,d,e,f,g}<=7'b1111001;  //79 - 3
        4'b0100: {a,b,c,d,e,f,g}<=7'b0110011;  //33 - 4
        4'b0101: {a,b,c,d,e,f,g}<=7'b1011011;  //5B - 5
        4'b0110: {a,b,c,d,e,f,g}<=7'b1011111;  //5F - 6
        4'b0111: {a,b,c,d,e,f,g}<=7'b1110000;  //70 - 7
        4'b1000: {a,b,c,d,e,f,g}<=7'b1111111;  //7F - 8
        4'b1001: {a,b,c,d,e,f,g}<=7'b1111011;  //7B - 9
        default: {a,b,c,d,e,f,g}<=7'b0000000;
        endcase
    end
endmodule