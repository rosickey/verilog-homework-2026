module top_tb;
    reg C, B, A;
    reg G1, G2A_N, G2B_N;
    wire [7:0] Y;
    ls138 uut(C,B,A,G1,G2A_N,G2B_N,Y);
	initial
	begin
       		 $dumpfile("done.vcd");
       		 $dumpvars();
 		G1 = 1'b0;
 		G2A_N = 1'b0;
 		G2B_N = 1'b0;
		 C = 1'b0;
 		B = 1'b0;
 		A = 1'b0;
 		#10;
        G1 = 1'b1;
        G2A_N = 1'b0;
        G2B_N = 1'b0;
        C = 1'b0; B = 1'b0; A = 1'b0; #10;
        C = 1'b0; B = 1'b0; A = 1'b1; #10;
        C = 1'b0; B = 1'b1; A = 1'b0; #10;
        C = 1'b0; B = 1'b1; A = 1'b1; #10;
        C = 1'b1; B = 1'b0; A = 1'b0; #10;
        C = 1'b1; B = 1'b0; A = 1'b1; #10;
        C = 1'b1; B = 1'b1; A = 1'b0; #10;
        C = 1'b1; B = 1'b1; A = 1'b1; #10;
        G1 = 1'b0;
        C = 1'b1;
        B = 1'b1;
        A = 1'b1;
        #10;
        $display("C=%b B=%b A=%b Y=%b", C, B, A, Y);
        $finish;
    end
endmodule
