module cd4511(lt,bl,le,d,s);
input lt,bl,le;
input [3:0] d;
output [6:0] s;
reg [6:0] s;
always @(lt or bl or le or d)
if(!lt) s=7'b1111111;
else if(!bl) s=7'b0000000;
else if(!le) case(d)
4'd0:s=7'b0111111;
4'd1:s=7'b0000110;
4'd2:s=7'b1011011;
default:s=7'b0000000;
endcase
endmodule
