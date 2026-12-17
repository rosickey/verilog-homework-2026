module decoder3_8(Y,a,b,c,e1,e2,e3);
    output[7:0] Y;
    input a,b,c;
    input e1,e2,e3;
    reg[7:0] Y;

    always @(a or b or c or e1 or e2 or e3)
    begin
        if((e1 == 1)&&(e2 == 0)&&(e3 == 0))
        begin
            case({c,b,a})
                3'd0: Y = 8'b1111_1110;
                3'd1: Y = 8'b1111_1101;
                3'd2: Y = 8'b1111_1011;
                3'd3: Y = 8'b1111_0111;
                3'd4: Y = 8'b1110_1111;
                3'd5: Y = 8'b1101_1111;
                3'd6: Y = 8'b1011_1111;
                3'd7: Y = 8'b0111_1111;
                default: Y = 8'bx;
            endcase
        end
        else
        begin
            Y = 8'b1111_1111;
        end
    end
endmodule
