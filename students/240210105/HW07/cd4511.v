// cd4511.v
// BCD 到七段段码译码，低有效，位序 {g,f,e,d,c,b,a}
module cd4511(val, seg_out);

    input  [1:0] val;
    output [6:0] seg_out;

    reg [6:0] seg_out;

    always @(val) begin
        case (val)
            2'd0:    seg_out = 7'b1000000;
            2'd1:    seg_out = 7'b1111001;
            2'd2:    seg_out = 7'b0100100;
            default: seg_out = 7'b1111111;
        endcase
    end

endmodule
