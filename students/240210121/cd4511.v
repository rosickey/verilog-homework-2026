module cd4511(digit, cat);

    input  [1:0] digit;
    output [6:0] cat;

    reg [6:0] cat;

    always @(digit) begin
        if (digit == 2'd0)
            cat = 7'b1000000;
        else if (digit == 2'd1)
            cat = 7'b1111001;
        else if (digit == 2'd2)
            cat = 7'b0100100;
        else
            cat = 7'b1111111;
    end

endmodule