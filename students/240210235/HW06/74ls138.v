module decoder_74l138(
    input      [2:0] A,    // A[2]=C, A[1]=B, A[0]=A
    input            G1,
    input            G2N,
    input            G3N,
    output reg [7:0] Y
);

    always @(*) begin
        if (G1 && !G2N && !G3N) begin
            case (A)
                3'd0: Y = 8'b1111_1110; // Y0=0
                3'd1: Y = 8'b1111_1101; // Y1=0
                3'd2: Y = 8'b1111_1011; // Y2=0
                3'd3: Y = 8'b1111_0111; // Y3=0
                3'd4: Y = 8'b1110_1111; // Y4=0
                3'd5: Y = 8'b1101_1111; // Y5=0
                3'd6: Y = 8'b1011_1111; // Y6=0
                3'd7: Y = 8'b0111_1111; // Y7=0
            endcase
        end else begin
            Y = 8'b1111_1111; 
        end
    end

endmodule