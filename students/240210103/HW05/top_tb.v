module top_tb;

    reg  D, C, B, A;
    wire a, b, c, d, e, f, g;
    integer k;

    cd4511 u_cd4511(D, C, B, A, a, b, c, d, e, f, g);

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, top_tb);

        for (k = 0; k <= 9; k = k + 1) begin
            {D, C, B, A} = k[3:0];
            #100;
        end

        #100;
        $finish;
    end

endmodule
