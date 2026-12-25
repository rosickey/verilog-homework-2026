module ls138(G1, G2A_n, G2B_n, A, B, C,
             Y0_n, Y1_n, Y2_n, Y3_n,
             Y4_n, Y5_n, Y6_n, Y7_n);
input G1, G2A_n, G2B_n, A, B, C;
output reg Y0_n, Y1_n, Y2_n, Y3_n;
output reg Y4_n, Y5_n, Y6_n, Y7_n;

reg [7:0] y;
wire [2:0] addr;
assign addr = {C,B,A};

always @(*) begin
    if(G1 && !G2A_n && !G2B_n) begin
        case(addr)
            3'b000: y = 8'b11111110;
            3'b001: y = 8'b11111101;
            3'b010: y = 8'b11111011;
            3'b011: y = 8'b11110111;
            3'b100: y = 8'b11101111;
            3'b101: y = 8'b11011111;
            3'b110: y = 8'b10111111;
            3'b111: y = 8'b01111111;
            default:y = 8'b11111111;
        endcase
    end
    else
        y = 8'b11111111;
    {Y7_n,Y6_n,Y5_n,Y4_n,Y3_n,Y2_n,Y1_n,Y0_n} = y;
end
endmodule
