module top_tb;

    reg  A2, A1, A0, G1, G2A_N, G2B_N;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;
    integer k;

    ls138 u_ls138(A2, A1, A0, G1, G2A_N, G2B_N, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, top_tb);

        G1 = 1; G2A_N = 0; G2B_N = 0; 
        for (k = 0; k <= 7; k = k + 1) begin
            {A2, A1, A0} = k[2:0];
            #100;
        end

        G1 = 0;
        #100;
        $finish;
    end

endmodule
