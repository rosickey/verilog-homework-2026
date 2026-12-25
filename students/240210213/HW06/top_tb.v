module top_tb;
    reg A, B, C;
    reg G1, G2A, G2B;
    wire [7:0] Y;
    m74ls138 u_74ls138(Y, A, B, C,G1, G2A, G2B);
    initial
    begin
        G1 = 1'b0; G2A = 1'b0; G2B = 1'b0;
        C = 1'b0; B = 1'b0; A = 1'b0;
        #10;
        G1 = 1'b1; G2A = 1'b1; G2B = 1'b0;
        #10;
         G1 = 1'b1; G2A = 1'b0; G2B = 1'b1;
        #10;
        G1 = 1'b1; G2A = 1'b0; G2B = 1'b0;
        C = 1'b0; B = 1'b0; A = 1'b0;
        #10;
        C = 1'b0; B = 1'b0; A = 1'b1;
        #10;
        C = 1'b0; B = 1'b1; A = 1'b0;
        #10;
        C = 1'b0; B = 1'b1; A = 1'b1;
        #10;
        C = 1'b1; B = 1'b0; A = 1'b0;
        #10;
        C = 1'b1; B = 1'b0; A = 1'b1;
        #10;
        C = 1'b1; B = 1'b1; A = 1'b0;
        #10;
        C = 1'b1; B = 1'b1; A = 1'b1;
        #10;
        $finish;
    end
    initial
    begin
    	$dumpfile("report");
    	$dumpvars();
    end
endmodule