module top_tb;
    reg A, B, C, G1, G2A, G2B;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    ls138 uut(A, B, C, G1, G2A, G2B, Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7);

    initial begin
        $dumpfile("report.vcd");
        $dumpvars();

        G1 = 1; G2A = 0; G2B = 0;

        {C, B, A} = 3'b000; #20;
        {C, B, A} = 3'b001; #20;
        {C, B, A} = 3'b010; #20;
        {C, B, A} = 3'b011; #20;
        {C, B, A} = 3'b100; #20;
        {C, B, A} = 3'b101; #20;
        {C, B, A} = 3'b110; #20;
        {C, B, A} = 3'b111; #20;

        G1 = 0; G2A = 0; G2B = 0; {C, B, A} = 3'b000; #20;
        G1 = 1; G2A = 1; G2B = 0; {C, B, A} = 3'b000; #20;
        G1 = 1; G2A = 0; G2B = 1; {C, B, A} = 3'b000; #20;

        $finish;
    end

    initial
        $monitor("time=%0t  G1=%b G2A=%b G2B=%b  CBA=%b%b%b  Y7..Y0=%b%b%b%b%b%b%b%b",
                 $time, G1, G2A, G2B, C, B, A, Y7, Y6, Y5, Y4, Y3, Y2, Y1, Y0);
endmodule
