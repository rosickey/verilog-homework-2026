module ls138(
    input  wire       E1,
    input  wire       E2_N,
    input  wire       E3_N,
    input  wire       S2,
    input  wire       S1,
    input  wire       S0,
    output reg [7:0] Y_N
);

    wire [2:0] sel;
    assign sel = {S2, S1, S0};

    always @(*) begin
        Y_N = 8'b1111_1111;

        if (E1 && !E2_N && !E3_N) begin
            case (sel)
                3'b000: Y_N[0] = 1'b0;
                3'b001: Y_N[1] = 1'b0;
                3'b010: Y_N[2] = 1'b0;
                3'b011: Y_N[3] = 1'b0;
                3'b100: Y_N[4] = 1'b0;
                3'b101: Y_N[5] = 1'b0;
                3'b110: Y_N[6] = 1'b0;
                3'b111: Y_N[7] = 1'b0;
            endcase
        end
    end

endmodule
