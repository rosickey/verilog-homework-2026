// BCD 七段译码，低电平点亮，位序 {g,f,e,d,c,b,a}
module cd4511(bcd, seg);

    input  [1:0] bcd;
    output [6:0] seg;

    reg [6:0] seg;

    always @(bcd) begin
        case (bcd)
            2'd0:    seg = 7'b1000000;
            2'd1:    seg = 7'b1111001;
            2'd2:    seg = 7'b0100100;
            default: seg = 7'b1111111;
        endcase
    end

endmodule