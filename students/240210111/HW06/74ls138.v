module ls138(C,B,A,G1,G2A_N,G2B_N,Y);
    input  wire  C,B,A,G1,G2A_N,G2B_N;
    output reg [7:0] Y;
    wire [2:0] sel;
    assign sel = {C, B, A};
	 always @(*)
	 begin
       		 if (G1 == 1'b1 && G2A_N == 1'b0 && G2B_N == 1'b0) begin
            case (sel)
                3'b000: Y = 8'b1111_1110; 
                3'b001: Y = 8'b1111_1101; 
                3'b010: Y = 8'b1111_1011; 
                3'b011: Y = 8'b1111_0111; 
                3'b100: Y = 8'b1110_1111; 
                3'b101: Y = 8'b1101_1111; 
                3'b110: Y = 8'b1011_1111; 
                3'b111: Y = 8'b0111_1111; 
          endcase
        		end else 	
	begin
            	Y = 8'b1111_1111; 
        end
    end
endmodule
